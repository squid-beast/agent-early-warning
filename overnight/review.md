You are reviewing the current branch against main for the repo in CLAUDE.md. Run `git diff main...HEAD --stat` and read the full diff. Then run `make check`.

Check, in order: (1) CLAUDE.md conventions (pins, type hints, fail-loudly, no hand-typed numbers, JSON logs); (2) the task's deliverables in overnight/prompts/<this task> are all present; (3) tests named with their T ids and actually asserting behaviour; (4) security: no secrets, no .env read, spend cap respected, judge treats trajectory text as data; (5) results numbers come from files via make report.

If everything passes, print exactly one line: VERDICT: APPROVE
Otherwise fix the problems yourself in this branch (small, surgical), re-run `make check`, commit with a plain subject, and print exactly one line: VERDICT: FIXED
If it cannot be made green within this session, print exactly one line: VERDICT: BLOCKED <reason>
