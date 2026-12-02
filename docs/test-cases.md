# Test cases

| id | what | kind |
|---|---|---|
| T01 | schema: Run/Step validate, missing field raises | unit |
| T02 | parser: swe-bench experiments `trajs/` → Run (fixture) | unit |
| T03 | parser: mini-swe-agent `.traj.json` → Run (fixture) | unit |
| T04 | labels: results.json resolved ids join runs; unknown id raises | unit |
| T05 | D1 flags CS1 fixture, not CS-clean | unit |
| T06 | D2 flags CS2 fixture, not CS-clean | unit |
| T07 | D3 flags CS3 fixture, not CS-clean | unit |
| T08 | D4 flags CS4 fixture, not CS-clean | unit |
| T09 | scoring at k=5/10/20; short run → truncated=True; score never reads steps > k | unit |
| T10 | metrics: precision/recall/F1/AUROC against hand-computed values | unit |
| T11 | cost-saved formula against hand-computed values | unit |
| T12 | LLM adapter: spend cap refuses the call that would exceed it; retries capped; cache hit | unit (fake client) |
| T13 | judge: strict JSON parse; injected text in trajectory never changes the verdict schema | unit (fake client) |
| T14 | report: every number in README comes from results/*.json (`make report` idempotent) | unit |
| E01–E06 | experiments per docs/spec.md | integration |
| L01–L02 | live hook + hand-off stub | integration |
| R01–R02 | reproducibility | integration |
