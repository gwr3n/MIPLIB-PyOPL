/* Minimum-cost set cover with a hard-package count limit. */
int nPackages = ...;
int nTasks = ...;
int nIncidences = ...;
int hardPackageLimit = ...;
range Packages = 1..nPackages;
range Tasks = 1..nTasks;
range Incidences = 1..nIncidences;
int packageCost[Packages] = ...;
int packageIsHard[Packages] = ...;
int incidencePackage[Incidences] = ...;
int incidenceTask[Incidences] = ...;

dvar boolean selectPackage[Packages];

minimize TotalCapitalExpenditure:
  sum(p in Packages) packageCost[p] * selectPackage[p];

subject to {
  // Every service task must be covered by at least one selected package.
  forall(t in Tasks)
    TaskCoverage:
      sum(q in Incidences: incidenceTask[q] == t)
        selectPackage[incidencePackage[q]] >= 1;

  // Respect the import quota on hard (Gen-2) packages.
  sum(p in Packages) packageIsHard[p] * selectPackage[p] <= hardPackageLimit;
}
