# MIPLIB-PyOPL

Date: 2026-12-08
Author: Roberto Rossi

We used Rhetor skills in [`.github/skills/`](.github/skills/), and
GPT-6 Luna to to generate PyOPL model (`.mod`) and data (`.dat`) 
files for the benchmark natural language descriptions and data from
[MIPLIB-NL](https://github.com/optsuite/MIPLIB-NL). 

The generated pairs are solved with Gurobi, and available solver results are compared with the benchmark references.

## Repository contents

- [`MIPLIB-NL/`](MIPLIB-NL/) — benchmark instances, natural-language
  descriptions, and reference data from MIPLIB-NL.
- [`PyOPL-models/`](PyOPL-models/) — generated PyOPL model and data pairs,
  organized by benchmark instance.
- [`SyntAGM/`](SyntAGM/) — batch solver results, the report generator, and a
  detailed overview of the experiment.

## Results at a glance

The generation ledger records **219 of 223** benchmark instances with model
and data pairs that compiled successfully. Four instances remained unresolved because required data or model details were missing or underspecified.
The separate solve-comparison report covers **177** cases with usable solver results and reports a Pass@1 of **127/177 (71.75%)**, counting both objective-value matches and matches on infeasibility. The [SyntAGM README](SyntAGM/README.md) and [per-instance report](SyntAGM/BATCH_RESULTS_REPORT.md) explain the scope and limitations of these figures.