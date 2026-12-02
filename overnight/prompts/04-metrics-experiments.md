Task PR4: metrics + experiments E01–E03, E05, E06 on the public data.

Deliver:
- ews/metrics.py: precision, recall, F1, AUROC (sklearn), cost_saved (spec E03). Hand-checked tests T10, T11.
- eval/experiments.py with functions e01..e03, e05, e06 reading data/derived/scores_*.parquet and writing results/<exp>.json (tables as lists of rows with every input named). Logistic baseline: sklearn LogisticRegression, 5-fold StratifiedKFold, random_state=0.
- eval/report.py: renders results/*.json into results/REPORT.md tables and rewrites the "Results" section of README.md between <!-- results:start --> and <!-- results:end --> markers. Offline. T14.
- Makefile: `make experiments` (all), `make report`.
Then run for real: `make data` (full download, all chosen submissions), `make score` for each source, `make experiments`, `make report`. Add the LOG line. Commit code and results/*.json + REPORT.md (data/ stays gitignored).
