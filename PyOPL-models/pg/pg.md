# pg

A global clean energy consortium is evaluating a portfolio of potential power generation initiatives to be commissioned across a network of regional grids. The overarching mission is to construct a balanced energy portfolio that maximizes economic efficiency,defined as the net operational yield (revenue from power delivery minus initial setup expenditures). Rather than treating projects as monolithic entities locked to a single location, the consortium employs a distributed deployment model: a single initiative can be fractionally realized across multiple grids, allowing for granular resource allocation.

However, this flexibility is constrained by physical realities. Each regional grid has a hard ceiling on the total load it can support, necessitating careful distribution of generation tasks. Furthermore, the act of 'greenlighting' an initiative incurs a one-time activation cost, regardless of how widely it is distributed. The strategic challenge lies in simultaneously selecting the most viable initiatives and determining their precise fractional contribution to each regional grid, ensuring that the collective output aligns with capacity limits while optimizing the financial bottom line.

## Formulation notes

Uses the user-approved interpretation that each project's continuous realized amount equals the sum of its facility allocations and is bounded by f_upper_bound times its binary activation. The supplied project demand values are retained in data but do not add another constraint because the chosen formulation uses the explicit f_upper_bound cap.
