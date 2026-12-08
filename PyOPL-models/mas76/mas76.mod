/* Select unique cutting plans and purchase a common emergency assortment pack. */
int nItems = ...;
int nPatterns = ...;
int maxPatterns = ...;
float regularPlanCost = ...;
float emergencyPackCost = ...;
range Items = 0..nItems-1;
range Patterns = 0..nPatterns-1;
float demand[Items] = ...;
float production[Patterns][Items] = ...;

dvar boolean usePattern[Patterns];
dvar float+ emergencyPacks;

minimize TotalSupplyCost:
    regularPlanCost * sum(p in Patterns) usePattern[p]
  + emergencyPackCost * emergencyPacks;

subject to {
  // Use no more than the allowed number of jumbo-roll cutting plans.
  sum(p in Patterns) usePattern[p] <= maxPatterns;

  // Regular patterns plus a common emergency pack must meet every item demand.
  forall(i in Items)
    MeetItemDemand:
      sum(p in Patterns) production[p][i] * usePattern[p] + emergencyPacks >= demand[i];
}
