/* Minimum-cost Hamiltonian cycle visiting every location once. */
int nLocations = ...;
range Locations = 1..nLocations;
float travelCost[Locations][Locations] = ...;

dvar boolean travel[Locations][Locations];
dvar int order[Locations] in 1..nLocations;

minimize TotalTravelCost:
  sum(i in Locations) sum(j in Locations) travelCost[i][j] * travel[i][j];

subject to {
  // The vehicle departs from and arrives at each location exactly once.
  forall(i in Locations) {
    OneDeparture: sum(j in Locations) travel[i][j] == 1;
    OneArrival: sum(j in Locations) travel[j][i] == 1;
    NoSelfVisit: travel[i][i] == 0;
  }

  // Fix the depot position and eliminate subtours among the other locations.
  DepotOrder: order[1] == 1;
  forall(i in Locations, j in Locations: i != j && i != 1 && j != 1)
    SubtourElimination:
      order[i] - order[j] + nLocations * travel[i][j] <= nLocations - 1;
}
