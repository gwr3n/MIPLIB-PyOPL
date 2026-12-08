/* Binary subcontractor assignment with global and zonal resource limits. */
int nTasks = ...;
int nSubcontractors = ...;
int nZones = ...;
float totalPotentialValue = ...;
range Tasks = 1..nTasks;
range Subcontractors = 1..nSubcontractors;
range Zones = 1..nZones;
float capacity[Subcontractors] = ...;
float profit[Tasks][Subcontractors] = ...;
float globalUse[Tasks][Subcontractors] = ...;
float localUse[Tasks][Subcontractors] = ...;
int taskZone[Tasks] = ...;
float localLimit[Zones] = ...;

dvar boolean assign[Tasks][Subcontractors];

minimize UnrealizedProjectProfit:
  totalPotentialValue
  - sum(t in Tasks) sum(s in Subcontractors) profit[t][s] * assign[t][s];

subject to {
  // Each task is assigned to at most one subcontractor.
  forall(t in Tasks)
    OneAssignmentAtMost:
      sum(s in Subcontractors) assign[t][s] <= 1;

  // Respect each subcontractor's capacity across all assigned tasks.
  forall(s in Subcontractors)
    SubcontractorCapacity:
      sum(t in Tasks) globalUse[t][s] * assign[t][s] <= capacity[s];

  // Respect local resource limits within every consecutive task zone.
  forall(z in Zones)
    ZoneResourceLimit:
      sum(t in Tasks: taskZone[t] == z)
        sum(s in Subcontractors) localUse[t][s] * assign[t][s] <= localLimit[z];
}
