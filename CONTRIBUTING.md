# Working in this repository

Our commit history goes into the report (Appendix B) and the peer review, so everyone commits their own work from their own GitHub account.

## Rules

- Pull `main` before you start.
- One task per branch, one pull request per branch. Nothing goes straight to `main`.
- Another member reviews the pull request before it is merged.
- Merge with **Create a merge commit**, so everyone's commits stay in the history.
- Never force-push and never delete the repository.
- Do not edit the CSV by hand. Every change to the data happens in R.
- Commit messages are one short line that says what changed.

## Order of work

| Step | Branch | Owner | Reviewer |
|---|---|---|---|
| 1 | `setup` | Chandrakanth | Naga |
| 2 | `load-clean` | Chandrakanth | Tejaswi |
| 3 | `contingency-table` | Naga | Kalyan |
| 4 | `bar-chart` | Kalyan | Venkateswarlu |
| 5 | `chi-square` | Tejaswi | Chandrakanth |
| 6 | `timeline` | Venkateswarlu | Naga |
| 7 | `run-outputs` | Chandrakanth | Tejaswi |

Each step starts only after the previous pull request is merged. Each code step adds its script and one `source()` line to `run_all.R`, so `run_all.R` runs after every merge.

## Reviewing

Pull the branch, source `run_all.R` and check:

- it runs with no errors;
- base R only, no absolute paths;
- figures have a title, axis labels with units and a legend;
- the RQ and hypotheses wording is unchanged.

Then leave one comment saying what you checked, and approve.
