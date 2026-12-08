# mas74

A paper mill needs to fulfill customer demand for {M} different finished-width item types. Each jumbo roll can be processed according to one of {N} pre-approved cutting plans; a plan specifies how much of each item type would be obtained if that single roll is cut in that particular way.

In the planning period, the mill can schedule at most {R} jumbo rolls using these pre-approved plans. For each plan, the decision is whether to use it (at most once) or not. Selecting a plan incurs a small fixed processing cost of {regular_plan_cost}. The total supply of each item type is the sum of the outputs from all selected plans.

If, after selecting up to {R} plans, some item types are still short, the mill can rely on an extremely expensive emergency purchase option. This emergency option behaves like buying a standardized “assortment pack”: every unit purchased provides one additional unit of every item type simultaneously. Its unit cost is {penalty_pattern_cost}, far higher than the cost of any regular plan, so it is used only to cover any remaining gaps.

The goal is to choose which cutting plans to use and how much emergency supply to purchase so that all demands are met at minimum total cost.

## Formulation notes

Pattern choices are binary and limited in total by R. The common emergency assortment quantity is continuous and supplies one unit of every item per unit purchased; no integrality requirement for this quantity is stated.
