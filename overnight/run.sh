#!/usr/bin/env bash
# Overnight PR loop: one branch → Claude Code builds → make check → PR → Claude reviews/fixes → merge.
# Owner-approved unattended mode (2026-12-01). Runs on the VM only. Stops on BLOCKED or budget.
set -euo pipefail
cd "$(dirname "$0")/.."
: "${ANTHROPIC_API_KEY:?set ANTHROPIC_API_KEY}"
MODEL="${EWS_BUILD_MODEL:-sonnet}"
BUDGET_PER_TASK="${EWS_BUDGET_PER_TASK:-8}"
LOG=overnight/log; mkdir -p "$LOG"
START=${1:-01}; END=${2:-07}

run_claude() { # $1 prompt file, $2 label, $3 budget
  claude -p "$(cat "$1")" --model "$MODEL" --dangerously-skip-permissions \
    --max-budget-usd "$3" --output-format json > "$LOG/$2.json" 2> "$LOG/$2.err" || true
  python3 -c 'import json,sys; d=json.load(open(sys.argv[1])); print(d.get("result",""))' "$LOG/$2.json" 2>/dev/null || cat "$LOG/$2.err"
}

for f in overnight/prompts/*.md; do
  n=$(basename "$f" | cut -d- -f1); [[ "$n" < "$START" || "$n" > "$END" ]] && continue
  name=$(basename "$f" .md); br="task/$name"
  echo "=== $(date -u +%FT%TZ) START $name" | tee -a "$LOG/run.log"
  git checkout -q main && git pull -q --ff-only && git checkout -q -B "$br"
  run_claude "$f" "$name-build" "$BUDGET_PER_TASK" | tail -20
  if ! make check > "$LOG/$name-check.txt" 2>&1; then
    echo "check failed, one repair pass" | tee -a "$LOG/run.log"
    printf 'make check fails. Output:\n%s\nFix it, keep the task scope, re-run make check, commit.\n' "$(tail -60 "$LOG/$name-check.txt")" > "$LOG/$name-repair.md"
    run_claude "$LOG/$name-repair.md" "$name-repair" 4 | tail -5
    make check > "$LOG/$name-check2.txt" 2>&1 || { echo "BLOCKED $name: check red" | tee -a "$LOG/run.log"; exit 1; }
  fi
  git push -q -u origin "$br"
  gh pr create --base main --head "$br" --title "$name" --body "$(printf 'Overnight task %s.\n\nPrompt: overnight/prompts/%s.md\nChecks: make check green (overnight/log/%s-check*.txt)\n' "$n" "$name" "$name")" > /dev/null
  verdict=$(run_claude overnight/review.md "$name-review" 4 | grep -m1 '^VERDICT:' || echo "VERDICT: BLOCKED no verdict")
  echo "$verdict" | tee -a "$LOG/run.log"
  case "$verdict" in
    *APPROVE*|*FIXED*)
      git push -q origin "$br"
      gh pr merge "$br" --squash --delete-branch --body "" || { echo "BLOCKED $name: merge failed" | tee -a "$LOG/run.log"; exit 1; } ;;
    *) echo "stopping at $name" | tee -a "$LOG/run.log"; exit 1 ;;
  esac
  echo "=== $(date -u +%FT%TZ) DONE $name" | tee -a "$LOG/run.log"
done
git checkout -q main && git pull -q --ff-only
echo "ALL DONE $(date -u +%FT%TZ)" | tee -a "$LOG/run.log"
