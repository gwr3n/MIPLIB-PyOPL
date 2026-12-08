# neos-3611689-kaihu

Assume you are the fleet manager of an automated logistics center. Your electric vehicles need to traverse a route consisting of N_steps segments. Along the route, there are N_chargers potential charging stations. The battery capacity limit at each segment node is provided in Table C1. The energy dynamics between sequential nodes are strictly defined by the inequality: (Energy_Next - Energy_Prev) <= (Charging_Gain_Coeff * Charging_Decision) + Baseline_Flux_Limit. These parameters are detailed in Table C2. The service cost for using each charging station is listed in Table C3. Additionally, the route is divided into multiple stages, and the energy continuity rules between stages are defined in Table C4. There is a fixed system operating cost of C_fixed. Your goal is to determine the charging strategy that minimizes the total cost while ensuring the battery level never drops below zero and strictly adheres to all consumption and continuity rules.

## Formulation notes

Energy is continuous and nonnegative, bounded above by C1. C2 compressor IDs map to shared binary charger variables; ID 0 contributes no boost. C4 stage links use the explicitly specified next-start <= previous-end relation.
