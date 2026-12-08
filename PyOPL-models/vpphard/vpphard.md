# vpphard

A mobility operator needs to reposition a fleet overnight so that vehicles are in the right places by morning. The city is represented by a set of locations, and the repositioning plan is executed over {W} dispatch waves.

For each individual vehicle, the operator must choose exactly one pre-approved relocation option. An option specifies which vehicle is moved, which destination location it will end up at, and which dispatch wave it is executed in.

Operational capability is governed by multiple independent quota pools. Every relocation option is pre-assigned to exactly one quota pool, and each pool requires selecting an exact number of options from within that pool. Each quota pool is tagged with a resource class.

Some locations are designated as exchange-only hubs in specific waves: during those waves, the number of vehicles arriving at the hub must match the number leaving it, reflecting a strict in–out accounting rule at critical transfer points.

Each relocation option also consumes several fine-grained operational steps (such as traversing restricted corridors, using a staging bay, or occupying a yard operation window). Each operational window provides a baseline allowance, and paying to open the window activates one additional unit of capacity.

Data contract (important): build the optimization model only from the contract tables in the files list. Some additional tables are provided for audit/reporting and may contain duplicates, noise, or inconsistencies; they must not change feasibility/optimality.

## Formulation notes

Uses contract tables for 160 units, 5036 relocation options, 32 quota pools, 493 exchange rules, and 46435 operational windows. Step use is aggregated by option/window; opening a window adds one capacity. Audit-only tables are excluded.
