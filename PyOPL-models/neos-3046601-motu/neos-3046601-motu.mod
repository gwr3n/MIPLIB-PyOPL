/* Sequence-dependent single-robot scheduling as a Hamiltonian path. */
int nLocations = ...;
float bigM = ...;
float processEfficiencyConstant = ...;
range Locations = 1..nLocations;
float deadline[Locations] = ...;
float minArrival[Locations] = ...;
float setupTime[Locations][Locations] = ...;

dvar boolean precedes[Locations][Locations];
dvar int order[Locations];
dvar float startTime[Locations];
dvar float+ tardiness[Locations];

minimize TotalSchedulingCost:
    sum(i in Locations) tardiness[i]
  + sum(i in Locations) startTime[i]
  - processEfficiencyConstant;

subject to {
  // Each location has at most one immediate predecessor and successor.
  forall(i in Locations) {
    NoSelfTransition: precedes[i][i] == 0;
    AtMostOneSuccessor: sum(j in Locations) precedes[i][j] <= 1;
    AtMostOnePredecessor: sum(j in Locations) precedes[j][i] <= 1;
    EarliestStart: startTime[i] >= minArrival[i];
    TardinessLowerBound: tardiness[i] >= startTime[i] - deadline[i];
    OrderLowerBound: order[i] >= 1;
    OrderUpperBound: order[i] <= nLocations;
  }

  // A full sequence of N locations has N-1 transitions and no subtours.
  TotalTransitions:
    sum(i in Locations) sum(j in Locations) precedes[i][j] == nLocations - 1;
  forall(i in Locations, j in Locations)
    SubtourElimination:
      order[j] >= order[i] + 1 - nLocations * (1 - precedes[i][j]);

  // Enforce setup-time continuity on each selected transition.
  forall(i in Locations, j in Locations)
    SetupTimeContinuity:
      startTime[j] >= startTime[i] + setupTime[i][j]
        - bigM * (1 - precedes[i][j]);
}
