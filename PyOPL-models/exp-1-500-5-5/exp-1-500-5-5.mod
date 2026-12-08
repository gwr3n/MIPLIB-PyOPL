/*
Single-furnace capacitated lot sizing with inventory and backlog.

At most one alloy is produced in each period. Production requires a setup
and respects that product's throughput limit. Inventory and backlog carry
forward through the standard net-inventory balance; both start and end at
zero. Production, inventory, and backlog quantities are continuous because
the instance does not specify indivisible units.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nProducts = ...;
int nPeriods = ...;

range Products = 1..nProducts;
range Periods = 1..nPeriods;

float capacity[Products] = ...;
float demand[Products][Periods] = ...;
float productionCost[Products][Periods] = ...;
float setupCost[Products][Periods] = ...;
float holdingCost[Products][Periods] = ...;
float backlogCost[Products][Periods] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar float+ production[Products][Periods];
dvar boolean setup[Products][Periods];
dvar float+ inventory[Products][Periods];
dvar float+ backlog[Products][Periods];

//-------------------------
// Objective: minimize production, setup, inventory, and backlog costs
//-------------------------

minimize TotalOperatingCost:
    sum(p in Products, t in Periods)
      productionCost[p][t] * production[p][t]
    + sum(p in Products, t in Periods)
      setupCost[p][t] * setup[p][t]
    + sum(p in Products, t in Periods)
      holdingCost[p][t] * inventory[p][t]
    + sum(p in Products, t in Periods)
      backlogCost[p][t] * backlog[p][t];

//-------------------------
// Constraints
//-------------------------

subject to {
  // The single furnace can process at most one alloy in a period.
  forall(t in Periods)
    OneAlloyPerPeriod:
      sum(p in Products) setup[p][t] <= 1;

  // Production is possible only after setup and within throughput capacity.
  forall(p in Products, t in Periods)
    ProductionCapacity:
      production[p][t] <= capacity[p] * setup[p][t];

  // Start with no inventory or backlog; balance supply, demand, and carryover.
  forall(p in Products)
    FirstPeriodBalance:
      production[p][1] + backlog[p][1]
      == demand[p][1] + inventory[p][1];

  forall(p in Products, t in 2..nPeriods)
    InventoryBacklogBalance:
      production[p][t] + inventory[p][t-1] + backlog[p][t]
      == demand[p][t] + inventory[p][t] + backlog[p][t-1];

  // All accounts must be balanced at the end of the planning horizon.
  forall(p in Products)
    NoEndingInventory:
      inventory[p][nPeriods] == 0;
  forall(p in Products)
    NoEndingBacklog:
      backlog[p][nPeriods] == 0;
}
