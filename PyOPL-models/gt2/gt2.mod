/* Integer vehicle assignment with location-specific capacities and costs. */
int nVehicles = ...;
int nLocations = ...;
range Vehicles = 1..nVehicles;
range Locations = 1..nLocations;
int availableVehicles[Vehicles] = ...;
float transportCost[Vehicles][Locations] = ...;
float capacity[Vehicles][Locations] = ...;
float requiredGoods[Locations] = ...;

dvar int+ assignedTrucks[Vehicles][Locations];

minimize TotalTransportationCost:
  sum(v in Vehicles)
    sum(l in Locations) transportCost[v][l] * assignedTrucks[v][l];

subject to {
  // Do not assign more trucks of a type than are available.
  forall(v in Vehicles)
    VehicleAvailability:
      sum(l in Locations) assignedTrucks[v][l] <= availableVehicles[v];

  // Assigned truck capacity must cover each destination's requirement.
  forall(l in Locations)
    MeetLocationDemand:
      sum(v in Vehicles) capacity[v][l] * assignedTrucks[v][l] >= requiredGoods[l];
}
