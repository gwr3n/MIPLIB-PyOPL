/* Integer equipment procurement with resource and performance requirements. */
int nEquipment = ...;
int nResources = ...;
int nPerformance = ...;
range Equipment = 0..nEquipment-1;
range Resources = 0..nResources-1;
range Performance = 0..nPerformance-1;
float unitCost[Equipment] = ...;
float resourceUse[Equipment][Resources] = ...;
float resourceLimit[Resources] = ...;
float performanceContribution[Equipment][Performance] = ...;
float performanceMinimum[Performance] = ...;

dvar int+ quantity[Equipment];

minimize TotalCost:
  sum(i in Equipment) unitCost[i] * quantity[i];

subject to {
  // Stay within every supplied resource limit.
  forall(r in Resources)
    ResourceCapacity:
      sum(i in Equipment) resourceUse[i][r] * quantity[i] <= resourceLimit[r];

  // Meet every supplied performance target.
  forall(p in Performance)
    PerformanceRequirement:
      sum(i in Equipment) performanceContribution[i][p] * quantity[i]
        >= performanceMinimum[p];
}
