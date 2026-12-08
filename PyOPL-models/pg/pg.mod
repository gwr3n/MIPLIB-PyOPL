/* Fractional project realization across capacity-limited facilities. */
int nProjects = ...;
int nFacilities = ...;
int nAssignmentVariables = ...;
range Projects = 0..nProjects-1;
range Facilities = 0..nFacilities-1;
range AssignmentVariables = 1..nAssignmentVariables;
float fixedCost[Projects] = ...;
float projectDemand[Projects] = ...;
float fUpperBound[Projects] = ...;
float facilityCapacity[Facilities] = ...;
float assignmentProfit[Projects][Facilities] = ...;
float facilityDemandCoefficient[Projects][Facilities] = ...;

dvar boolean activateProject[Projects];
dvar float+ assignment[Projects][Facilities];
dvar float+ realizedAmount[Projects];

maximize NetOperationalYield:
    sum(i in Projects) sum(j in Facilities)
      assignmentProfit[i][j] * assignment[i][j]
  - sum(i in Projects) fixedCost[i] * activateProject[i];

subject to {
  // Total distributed assignment equals each project's realized amount.
  forall(i in Projects)
    ProjectAllocation:
      sum(j in Facilities) assignment[i][j] == realizedAmount[i];

  // A project can realize no more than its supplied upper bound unless activated.
  forall(i in Projects)
    ProjectActivationLimit:
      realizedAmount[i] <= fUpperBound[i] * activateProject[i];

  // Facility load is the sum of assignment amounts weighted by demand coefficients.
  forall(j in Facilities)
    FacilityCapacity:
      sum(i in Projects) facilityDemandCoefficient[i][j] * assignment[i][j]
      <= facilityCapacity[j];
}
