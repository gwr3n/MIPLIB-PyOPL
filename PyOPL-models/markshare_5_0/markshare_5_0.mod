/* Binary relief-package selection maximizing the fulfilled-demand ratio. */
int nPackages = ...;
int nMarkets = ...;
float totalDemand = ...;
range Packages = 0..nPackages-1;
range Markets = 0..nMarkets-1;
int exposure[Packages][Markets] = ...;
int targetUnits[Markets] = ...;

dvar boolean acceptPackage[Packages];

maximize GlobalFulfillmentRatio:
  sum(p in Packages) sum(m in Markets)
    exposure[p][m] * acceptPackage[p] / totalDemand;

subject to {
  // Enforce each zone's zero-waste capacity: delivery cannot exceed its target.
  forall(m in Markets)
    MarketCapacity:
      sum(p in Packages) exposure[p][m] * acceptPackage[p] <= targetUnits[m];
}
