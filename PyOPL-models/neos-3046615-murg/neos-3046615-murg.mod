/* Closed single-robot tour with a time origin at one chosen location. */
int nLocations = ...;
float bigM = ...;
float processEfficiencyConstant = ...;
range Locations = 1..nLocations;
float deadline[Locations] = ...;
float minArrival[Locations] = ...;
float setupTime[Locations][Locations] = ...;

dvar boolean precedes[Locations][Locations];
dvar boolean firstInCycle[Locations];
dvar int order[Locations];
dvar float startTime[Locations];
dvar float+ tardiness[Locations];

minimize NetTotalCost:
    sum(i in Locations) tardiness[i]
  + sum(i in Locations) startTime[i]
  - processEfficiencyConstant;

subject to {
  // Each location has one successor and one predecessor, forming a closed tour.
  forall(i in Locations) {
    NoSelfTransition: precedes[i][i] == 0;
    OneDeparture: sum(j in Locations) precedes[i][j] == 1;
    OneArrival: sum(j in Locations) precedes[j][i] == 1;
    EarliestStart: startTime[i] >= minArrival[i];
    TardinessLowerBound: tardiness[i] >= startTime[i] - deadline[i];
    OrderLowerBound: order[i] >= 2 - firstInCycle[i];
    OrderUpperBound: order[i] <= 1 + (nLocations - 1) * (1 - firstInCycle[i]);
  }
  FirstLocation:
    sum(i in Locations) firstInCycle[i] == 1;

  // Eliminate subtours; the unique arc returning to the chosen first location closes the tour.
  forall(i in Locations, j in Locations)
    TourOrder:
      order[j] >= order[i] + 1 - nLocations * (1 - precedes[i][j])
        - nLocations * firstInCycle[j];

  // Enforce timing on successive visits, excluding only the return-to-start arc.
  forall(i in Locations, j in Locations)
    SetupTimeContinuity:
      startTime[j] >= startTime[i] + setupTime[i][j]
        - bigM * (1 - precedes[i][j]) - bigM * firstInCycle[j];
}
