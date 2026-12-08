# uccase12

A microgrid operator manages a fleet of Distributed Energy Resources (DERs) to balance local demand and maintain islanding capability. The planning horizon consists of T=168 consecutive time intervals (1 week). Each DER has specific technical capabilities (min/max output, ramp rates) and economic parameters. The microgrid must maintain an islanding reserve margin at all times. Operational constraints include battery cycle limits (min up/down times) and inverter synchronization costs. The goal is to minimize the total cost of operation and activation while satisfying all demand and stability requirements.

## Formulation notes

Uses the policy rule/term tables for operational constraints, adds implicit generation and reserve-capacity expressions, and uses DER production-cost segments. Startup/event costs and unserved-energy penalty are included in USD; the instance's costs are already denominated in dollars.
