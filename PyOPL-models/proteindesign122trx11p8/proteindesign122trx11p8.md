# proteindesign122trx11p8

A molecular redesign task considers {num_sites} interacting units. Each unit must be assigned exactly one microstate signature from a local catalog. For each interacting unit pair, exactly one interaction record must be selected from a catalog. An interaction record is valid only if its endpoint signatures match the selected signatures of the two units. The total stability score is computed by summing the contributions of the selected local and interaction records, and the goal is to minimize this total score.

## Formulation notes

Uses 11 sites, 528 local states, 55 pairs, and 126720 endpoint-compatible interaction records. Energy contributions are reconstructed from the term lookup; status and screening scores are ignored.
