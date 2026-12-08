# uccase8

A regional operator plans the day-ahead operation of a thermal conversion asset fleet over consecutive time steps. Each asset can either stay offline or operate in one of its available technical configuration profiles; each profile comes with an admissible power range and an operating-cost structure. Some assets follow multi-step temporal stability trajectories, and these operational policies are provided as a standardized rule list. For every time step, the operator must supply system demand; if demand cannot be fully met, limited load curtailment is allowed but is penalized. The operator must also maintain a dynamic security margin for reliability. The goal is to minimize total operating cost and start-related surcharges while meeting demand and reliability requirements and respecting all operational policies.

## Formulation notes

The rule table defines constraints; equilibrium generation terms are scaled by 1,000 to convert MW to kW, while reserve terms remain in MW. Exactly one mode is selected when a unit is online, per the mode-choice interpretation; mode costs, event surcharges, startup costs, and unserved penalty are included in dollars.
