# proteindesign121hz512p9

A molecular redesign task considers {num_sites} interacting units. Each unit must be assigned exactly one microstate signature from a local catalog. For each interacting unit pair, exactly one interaction record must be selected from a catalog. An interaction record is valid only if its endpoint signatures match the selected signatures of the two units. The total stability score is computed by summing the contributions of the selected local and interaction records, and the goal is to minimize this total score.

## Formulation notes

Uses 12 sites, 588 local options, 66 bundles, and 158466 compatible interaction options. Each energy contribution is the sum of its referenced base and adjustment terms; status and reported-score columns are informational and excluded.
