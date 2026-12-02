Task PR6: live stop-or-hint hook for mini-swe-agent (L01) + hand-off stub (L02).

Deliver:
- integrations/live.py: a wrapper around mini-swe-agent's step loop (subclass or callback; inspect the installed 2.4.6 package to find the right hook) that scores steps[:i] after every step with D1–D4; on first flag ≥ threshold inject a one-line hint as a user message ("You repeated the same command 3 times without progress; run the tests or inspect the error before editing again."); on second flag, stop the run and write runs/<run_id>/handoff.json (task, last 5 steps, flags, suggested next action) for a human (AgentStepper-style hand-off).
- `make run-live TASKS=<file> MODEL=anthropic/claude-haiku-5-5 LIMIT=10`: runs mini-swe-agent on SWE-bench Verified tasks (dataset princeton-nlp/SWE-bench_Verified, split test) with the hook, dumping .traj.json and preds.json under runs/<run_id>/; no Docker image pulls unless EWS_ALLOW_DOCKER=1.
- Integration tests L01, L02 (marked integration) using a fake model that replays a CS1 fixture.
Run `make check`. Do not run paid live runs in this task. Commit.
