# SyntAGM

## What this project is about

Optimization problems are often described in natural language, but solving
them requires a precise mathematical model. This project explores how well
Rhetor skills can turn those written descriptions into PyOPL models and data,
and whether the resulting models reproduce the published benchmark results.

We used [Rhetor](https://gwr3n.github.io/rhetor/) skills in [`.github/skills/`](../.github/skills/) together with GPT-6 Luna to convert natural language descriptions and reference data in [the `MIPLIB-NL/` benchmark directory](../MIPLIB-NL/) from [MIPLIB-NL](https://github.com/optsuite/MIPLIB-NL) into PyOPL [`PyOPL-models/`](../PyOPL-models/).

## Current findings

- **219 of 223** tracked benchmark instances have generated model/data pairs
  that compile successfully.
- The solve-comparison report includes **177** cases with generated,
  successfully compiled models and usable solver results.
- **Pass@1 is 127 of 177 (71.75%)**, counting both the **118**
  objective-value matches and **9** cases where both the solver and benchmark
  say the problem is infeasible. The denominator is all 177 listed cases,
  including those marked not comparable.
- **33** cases have objective mismatches, **8** have feasibility mismatches,
  and **9** are marked not comparable because their data is incomplete or
  illustrative. Another **42** runs were omitted because they were
  interrupted, timed out, or ended in another non-optimal status.

## Details

- [Generation and compilation ledger](../PyOPL-models/GENERATION_STATISTICS.md)
- [Per-instance solve comparison](BATCH_RESULTS_REPORT.md)