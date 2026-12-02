Task PR7: README, reproducibility, CITATION.

Deliver:
- README.md: what, why (1 paragraph each, cite the 5 papers in docs/spec.md with arXiv links), how to reproduce (`make setup && make data && make score && make experiments && make report`), Results section (generated), limitations (public logs only, rule detectors, no length leakage by design, judge cost), AI-use statement (Claude Code wrote most code under owner review; owner checked results), licence MIT, data licences from data/SOURCES.md.
- `make reproduce`: rebuilds results/ from data/derived/ and diffs against committed results (R01). R02: run twice, assert identical.
- CITATION.cff. ARCHITECTURE.md (directory map, flow, Makefile targets, gotchas).
- results/LOG.md line. `make check`, `make reproduce`. Commit.
