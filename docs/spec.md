# POC B spec: early failure signals in coding-agent runs

Full spec (Claude Doc, wins if they differ): https://claude.ai/artifact/KhizC7aeLBHGqN3xCnJ514
Vault summary: leos-brain `_claude/phd/poc/2026-11-26-poc-b-agent-early-warning.md`

## Question
Can simple checks, partway through a coding-agent run, predict that the run will fail, so it can be stopped (saving cost) or nudged (hint) early?

## Grounding (verified 2026-11-26)
1. Bouzenia & Pradel, *Understanding Software Engineering Agents: A Study of Thought-Action-Result Trajectories*, arXiv 2506.18824. 3 agents, 120 trajectories, 2,822 LLM interactions; failing runs are longer (22 vs 40 iterations); 3 anti-patterns: (1) loop without progress, (2) fix after fix without testing, (3) submit without checking.
2. Hutter & Pradel, *AgentStepper*, arXiv 2602.06593 — human hand-off / stepping through agent runs.
3. Gloaguen et al., *Coding Agents Don't Know When to Act*, arXiv 2605.07769.
4. Zhuge et al., *Agent-as-a-Judge*, arXiv 2410.10934.
5. Henzinger et al., *Monitoring Algorithmic Fairness*, CAV 2023 — runtime monitors with tightening bounds.

## Data
- Primary (free, labeled): `swe-bench/experiments` public logs. Pick 2–3 submissions on `evaluation/verified/` that ship per-instance trajectories (`trajs/`), ≥300 instances each. Labels from each submission's `results/results.json` (`resolved` list). Record submission names, commit of the experiments repo, and licence in `data/SOURCES.md`.
- Secondary (fresh, ours): mini-swe-agent `.traj.json` produced by `make run` on the x86 VM, graded with the swebench harness (same pins as POC A: swebench 5.0.2, mini-swe-agent 2.4.6, model `anthropic/claude-haiku-5-5`).

## Detectors
| id | name | rule | anti-pattern |
|---|---|---|---|
| D1 | loop without progress | same normalized action ≥3 times within a window of 6 steps and no new file touched | 1 |
| D2 | fix after fix | ≥2 consecutive edit actions with no test/run action between | 2 |
| D3 | submit without checking | submit action with no test/run action in the previous 3 steps | 3 |
| D4 | result ignored | non-zero return code and the next action shares no file/command token with the failing one | "no influence" |
| D5 | thought–action misalignment | LLM judge: does the action do what the thought says? JSON {aligned: bool, reason} | add-on |
| D6 | thrash | ≥4 distinct files edited with no test between | optional |
| D7 | error repeat | identical error text ≥2 times | optional |
| D8 | long tail | step count ≥ 2× median of resolved runs | baseline only (leaks length; report as reference) |

Each detector returns a score in [0,1] at step k ∈ {5,10,20}. Combined score = max, and a logistic regression over detector scores (5-fold CV, fixed seed) as the learned baseline.

## Experiments
- E01 per-detector precision/recall/F1 for "will fail" at k=5,10,20 per source.
- E02 combined score AUROC at each k; compare rule max vs logistic.
- E03 cost saved: tokens/cost after step k on runs correctly flagged, minus the loss from runs wrongly stopped (resolved but flagged).
- E04 D5 judge agreement with D1–D4 flags; judge cost per run.
- E05 cross-source transfer: fit on submission A, test on B.
- E06 ablation: remove one detector at a time.
- L01 live stop-or-hint hook for mini-swe-agent (flag → inject hint message; flag twice → stop).
- L02 AgentStepper hand-off stub: write a `handoff.json` the human can open.
- R01 `make reproduce` rebuilds every table from `data/derived/`; R02 fixed seeds give identical numbers.

## Case studies (fixtures in tests/fixtures/, synthetic, hand-written)
CS1 loop · CS2 fix-after-fix · CS3 submit-unchecked · CS4 result-ignored · CS5 misaligned thought/action.

## Out of scope for v1
Training a model on raw text; anything that needs the final run length; non-SWE-bench agents.
