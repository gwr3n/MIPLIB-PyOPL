/*
Minimum-cost crew-package set cover.

Select packages so every train task is covered at least once. Easy packages
cost 1 and hard packages cost 2. Carbon estimates and the audit fee payable
in the next financial year are outside the current-quarter direct-cost
objective.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nPackages = ...;
int nTasks = ...;

range Packages = 1..nPackages;
range Tasks = 1..nTasks;

int packageCost[Packages] = ...;

tuple PackageReference {
  int packageId;
};
{PackageReference} PackagesCoveringTask[Tasks] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean selectPackage[Packages];

//-------------------------
// Objective: minimize current-quarter direct package cost
//-------------------------

minimize TotalPackageCost:
  sum(p in Packages) packageCost[p] * selectPackage[p];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Every train task must be served by at least one selected package.
  forall(t in Tasks)
    CoverEveryTask:
      sum(reference in PackagesCoveringTask[t])
        selectPackage[reference.packageId] >= 1;
}
