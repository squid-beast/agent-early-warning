Task PR1: scaffold the repo so `make check` passes on an empty codebase.

Read CLAUDE.md, docs/spec.md, docs/test-cases.md first. Mirror the structure and pins of ~/PhD/reuse-aware-agent where it exists on this machine (if it does not, use the pins listed in CLAUDE.md of that repo as quoted below).

Deliver:
- pyproject.toml: name agent-early-warning, requires-python ">=3.11,<3.12", deps pinned exactly: httpx==0.28.1, litellm==1.109.1, numpy==2.4.6, pyarrow==26.0.1, python-dotenv==1.2.4, scikit-learn==1.9.1, mini-swe-agent==2.4.6 ; dev group: pytest==9.2.0, ruff==0.17.5, pre-commit==4.7.0 ; harness group: swebench==5.0.2 ; [tool.uv] package=false, exclude-newer="2026-11-13T00:00:00Z". ruff: line-length 100, select E,F,I,UP,B. pytest: testpaths tests, markers integration.
- .python-version = 3.11 ; run `uv sync` and commit uv.lock.
- Packages ews/, eval/, data/, integrations/ with __init__.py. ews/schema.py with Run and Step dataclasses (fields in CLAUDE.md) and a validate() that raises on missing fields (T01).
- Makefile targets: setup, lint, fmt, test, test-integration, check (lint + test), report (python -m eval.report), reproduce.
- .env.example with ANTHROPIC_API_KEY=, SPEND_CAP_USD=10, LLM_CACHE_DIR=, EWS_JUDGE_MODEL=anthropic/claude-haiku-5-5. .gitignore covers .env, data/raw, data/derived, runs/**/calls.jsonl is kept, .venv, reports/.
- .claude/settings.json: deny Read(./.env) and Read(./.env.*); attribution off.
- docs/adr/0001-pins-and-uv.md (one page: why uv, exclude-newer, why rule-based detectors first).
- tests/unit/test_schema.py with test_T01_*. results/LOG.md with one line.
- README.md: title, one-paragraph what, status "building", AI-use statement placeholder.
Run `make check`. Fix until green. Commit (subject ≤50 chars, no prefix, no trailer).
