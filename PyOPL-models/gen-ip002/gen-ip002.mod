/* Illustrative polar-expedition equipment procurement model. */
int nEquipment = ...;
int nResources = ...;
int nPerformance = ...;
range Equipment = 1..nEquipment;
range Resources = 1..nResources;
range Performance = 1..nPerformance;
float unitCost[Equipment] = ...;
float resourceUse[Equipment][Resources] = ...;
float resourceLimit[Resources] = ...;
float performanceContribution[Equipment][Performance] = ...;
float performanceMinimum[Performance] = ...;

dvar int+ quantity[Equipment];

minimize TotalCost:
  sum(i in Equipment) unitCost[i] * quantity[i];

subject to {
  // Respect each resource capacity.
  forall(r in Resources)
    ResourceCapacity:
      sum(i in Equipment) resourceUse[i][r] * quantity[i] <= resourceLimit[r];

  // Meet every required performance standard.
  forall(p in Performance)
    PerformanceRequirement:
      sum(i in Equipment) performanceContribution[i][p] * quantity[i]
        >= performanceMinimum[p];
}