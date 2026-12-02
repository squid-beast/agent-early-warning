# Overnight mode

Owner (Leo) approved on 2026-12-01 that `run.sh` builds, reviews and merges PRs 01–07 without a human in the loop, on the PayPilotLabs VM, billed to the Anthropic API credit expiring 2026-12-02 19:00 EST.

- One task = one prompt in `prompts/`, one branch `task/<name>`, one squash-merged PR.
- Gate: `make check` must be green; the reviewer prompt may fix, never skip.
- Stops on the first BLOCKED. Logs in `overnight/log/` (gitignored).
- Budgets: `EWS_BUDGET_PER_TASK` (default $8 build) + $4 repair + $4 review. Data runs: `SPEND_CAP_USD` in `.env`.
- Leo reviews every merged PR the next morning; anything wrong gets a follow-up PR, never a history rewrite.
