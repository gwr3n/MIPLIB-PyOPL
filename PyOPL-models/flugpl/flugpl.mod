/*
Six-period aircraft fleet planning.

The standard fleet starts at the supplied initial balance. From period 2
onward, retained aircraft cannot exceed the stated retention fraction of the
previous period's fleet, and any replacement/additional aircraft are modeled
as new standard units. Standard and rental fleet counts are integer; overtime
is continuous flight hours. Standard-aircraft cost is charged per active
aircraft-period because no separate acquisition charge is supplied.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nPeriods = ...;
int initialFleet = ...;

float standardAircraftCost = ...;
float rentalAircraftCost = ...;
float overtimeCost = ...;
float standardAircraftHours = ...;
float rentalAircraftHours = ...;
int maxRentalAircraft = ...;
float aircraftRetentionRate = ...;
int minStandardAircraft = ...;
int maxStandardAircraft = ...;

range Periods = 1..nPeriods;
range PeriodsAfterFirst = 2..nPeriods;

float flightHourRequirement[Periods] = ...;
float maxOvertime[Periods] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar int+ standardFleet[Periods];
dvar int+ retainedFleet[PeriodsAfterFirst];
dvar int+ newStandardFleet[PeriodsAfterFirst];
dvar int+ rentalFleet[Periods];
dvar float+ overtimeHours[Periods];

//-------------------------
// Objective: minimize fleet and overtime costs
//-------------------------

minimize TotalOperatingCost:
    sum(t in Periods) standardAircraftCost * standardFleet[t]
  + sum(t in Periods) rentalAircraftCost * rentalFleet[t]
  + sum(t in Periods) overtimeCost * overtimeHours[t];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Start with the available standard fleet.
  InitialStandardFleet:
    standardFleet[1] == initialFleet;

  // Retain at most the allowed fraction and replace/add aircraft as needed.
  forall(t in PeriodsAfterFirst)
    StandardFleetTransition:
      standardFleet[t] == retainedFleet[t] + newStandardFleet[t];
  forall(t in PeriodsAfterFirst)
    StandardFleetRetention:
      retainedFleet[t] <= aircraftRetentionRate * standardFleet[t-1];

  // Apply the regulatory fleet-size bounds after the initial period.
  forall(t in PeriodsAfterFirst)
    StandardFleetLowerBound:
      standardFleet[t] >= minStandardAircraft;
  forall(t in PeriodsAfterFirst)
    StandardFleetUpperBound:
      standardFleet[t] <= maxStandardAircraft;

  // Rentals and overtime are limited by the supplied period-level bounds.
  forall(t in Periods)
    RentalFleetLimit:
      rentalFleet[t] <= maxRentalAircraft;
  forall(t in Periods)
    OvertimeLimit:
      overtimeHours[t] <= maxOvertime[t];

  // Available aircraft and overtime must meet required flight hours.
  forall(t in Periods)
    MeetFlightHourRequirement:
      standardAircraftHours * standardFleet[t]
      + rentalAircraftHours * rentalFleet[t]
      + overtimeHours[t] >= flightHourRequirement[t];
}
