# MIPLIB-PyOPL

![Author](https://img.shields.io/badge/Author-Roberto_Rossi-blue.svg)
![Dataset](https://img.shields.io/badge/Dataset-219_Instances-7A5AF8.svg)
[![License: CC BY-SA 4.0](https://img.shields.io/badge/License-CC_BY--SA_4.0-lightgrey.svg)](https://creativecommons.org/licenses/by-sa/4.0/)
![Date](https://img.shields.io/badge/Date-2026--12--08-blue.svg)

We used Rhetor skills in [`.github/skills/`](.github/skills/), and
GPT-6 Luna to to generate PyOPL model (`.mod`) and data (`.dat`) 
files for the benchmark natural language descriptions and data from
[MIPLIB-NL](https://github.com/optsuite/MIPLIB-NL). MIPLIB-NL is
 a benchmark of 223 instances reverse-engineered from the MIPLIB 
 Benchmark Set.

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