Task PR3: detectors D1–D4 + scoring at k.

Deliver:
- ews/detectors/base.py: `Detector.score(steps: list[Step]) -> float` in [0,1], pure, reads only the steps it is given.
- ews/detectors/d1_loop.py, d2_fix_after_fix.py, d3_submit_unchecked.py, d4_result_ignored.py per the rules in docs/spec.md. Normalize actions (strip whitespace/ids/line numbers) for D1. Each file has a module docstring citing the anti-pattern it implements.
- ews/scoring.py: `score_run(run, k) -> dict[detector_id, float]` using steps[:k] only; `truncated = len(steps) < k`; `combined_max`. Assert at runtime that no detector receives more than k steps (T09).
- tests/fixtures/cases/cs1_loop.json, cs2_fix_after_fix.json, cs3_submit_unchecked.json, cs4_result_ignored.json, clean.json (synthetic, 8–15 steps each).
- Tests T05–T09.
- Makefile: `make score SOURCE=<name>` writes data/derived/scores_<source>.parquet (run_id, k, detector, score, resolved, truncated, cost_after_k).
Run `make check`. Commit.
