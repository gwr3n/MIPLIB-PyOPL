# uccase9

An industrial cogeneration plant manager schedules a fleet of steam and power generation units to meet process demands. The planning horizon consists of T consecutive time intervals. Each unit has specific technical capabilities (min/max output) and fuel consumption characteristics. The plant must maintain a backup generation margin at all times. Operational constraints include process stability limits (min up/down times) and boiler ignition costs. The goal is to minimize the total cost of fuel and activation while satisfying all demand and stability requirements.

## Formulation notes

Uses the supplied policy rules and terms, one active mode per online unit, mode-specific fuel cost derived as consumption rate times fuel price, plus fixed, startup, event, and unserved-energy costs. Generation and reserve policies use the explicit implicit-scope coefficients in the rule table.
