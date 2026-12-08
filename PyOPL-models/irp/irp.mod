/* Minimum-cost set partitioning over candidate delivery schedules. */
int nRoutes = ...;
int nRequirements = ...;
range Routes = 1..nRoutes;
range Requirements = 1..nRequirements;
float routeCost[Routes] = ...;
int covers[Routes][Requirements] = ...;

dvar boolean selectRoute[Routes];

minimize MinimumScheduleCost:
  sum(r in Routes) routeCost[r] * selectRoute[r];

subject to {
  // Each service requirement is covered by exactly one selected schedule.
  forall(c in Requirements)
    CoverRequirementExactlyOnce:
      sum(r in Routes) covers[r][c] * selectRoute[r] == 1;
}
