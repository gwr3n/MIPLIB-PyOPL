# uccase7

A sustainable energy grid operator manages a portfolio of generation assets to meet demand while ensuring grid stability. The planning horizon consists of T consecutive time intervals. Each asset has specific technical capabilities (min/max output) and economic parameters (marginal/fixed costs). The grid must maintain a reliability margin (spinning reserve) at all times. Operational constraints include thermal stress limits (min up/down times) and activation surcharges. The goal is to minimize the total cost of operation and activation while satisfying all demand and stability requirements.

## Formulation notes

Uses one selected operating mode per online unit, per user clarification; generation bounds and costs are mode-specific. Policy rules/terms encode unit commitment, startup/shutdown trajectories, reserve, demand, and ramp logic. Startup/event costs and unserved-energy penalty are included in dollars.
