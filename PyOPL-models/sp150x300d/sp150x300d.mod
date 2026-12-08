/* Minimum-arc directed flow satisfying all location balances. */
int nLocations = ...;
int nRoutes = ...;
float usefulFlowBound = ...;
range Locations = 1..nLocations;
range Routes = 1..nRoutes;
float netDemand[Locations] = ...;
int routeSource[Routes] = ...;
int routeTarget[Routes] = ...;

dvar boolean routeActive[Routes];
dvar float+ routeFlow[Routes];

minimize NumberOfStabilizers:
  sum(r in Routes) routeActive[r];

subject to {
  // Link flow to route activation using total positive demand as a valid useful-flow bound.
  forall(r in Routes)
    ActiveRouteFlow:
      routeFlow[r] <= usefulFlowBound * routeActive[r];

  // Positive net demand is met by net incoming flow; negative demand is supply.
  forall(i in Locations)
    LocationBalance:
      sum(r in Routes: routeTarget[r] == i) routeFlow[r]
      - sum(r in Routes: routeSource[r] == i) routeFlow[r]
      == netDemand[i];
}
