Task PR2: data download + parsers → common Run schema.

Deliver:
- data/download.py: clones github.com/swe-bench/experiments at a pinned commit (record the commit in data/SOURCES.md) into data/raw/experiments (gitignored) if absent, lists `evaluation/verified/*` submissions, and picks up to 3 that ship per-instance trajectories (a `trajs/` directory or equivalent) with ≥300 instances. Use the repo's own `python -m analysis.download_logs evaluation/verified/<submission>` for logs when needed. Fail loudly if none qualify. Write chosen names, counts, licences into data/SOURCES.md.
- ews/parsers/experiments.py: parse one submission's trajectory files into Run objects. Classify each step's action_kind ∈ {read, search, edit, run_tests, run_other, submit, other} by regex over the action text (document the regexes). Set return_code when parseable, files_touched from edit/read actions, tests_ran when action_kind == run_tests. Label resolved from results/results.json; a run with no label is kept with resolved=None and excluded from metrics.
- ews/parsers/minisweagent.py: same for mini-swe-agent `.traj.json` (messages list with role/content; actions are bash blocks).
- ews/io.py: write/read data/derived/<source>.jsonl of Runs.
- Fixtures: tests/fixtures/experiments_min/ and tests/fixtures/minisweagent_min/ — 2 tiny synthetic trajectories each (one resolved, one not), hand-written, no real data copied.
- Tests T02, T03, T04 in tests/unit/.
- Makefile: `make data` (download + parse all) and `make data-sample N=20` for smoke.
Run `make check`; then `make data-sample N=20` for real (network allowed in this task) and print counts per source. Commit.
