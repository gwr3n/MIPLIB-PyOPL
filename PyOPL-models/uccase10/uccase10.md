# uccase10

A district heating and power operator manages a fleet of Combined Heat and Power (CHP) and thermal units to supply district energy demand. The planning horizon consists of T=168 consecutive time intervals (1 week). Each unit has specific operating modes with distinct thermal and electrical output capabilities. The operator must satisfy the district's energy demand while maintaining a thermal reserve margin. Operational constraints include minimum runtime/downtime and boiler ignition/shutdown logic. All cost data is provided in Euros (EUR), but the operator's financial reporting and objective function must be calculated in US Dollars (USD).

## Formulation notes

Uses the policy-rule and term tables as the linear constraint source, adding their explicit system generation and reserve-capacity terms. Each unit is modeled with online/start/stop/stage binaries, generation, startup-cost, and piecewise operating-cost variables. Start/stop window costs and unserved-energy penalty are included; all costs, including the penalty, are multiplied by the EUR-to-USD rate. Zero placeholder mode costs and decoy metadata are not used.
