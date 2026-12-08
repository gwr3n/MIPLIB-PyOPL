/* Binary project selection with resource caps and prerequisite dependencies. */
int nProjects = ...;
int nResources = ...;
float resourceCapacity = ...;
range Projects = 1..nProjects;
range Resources = 1..nResources;
float netPresentValue[Projects] = ...;
float resourceUse[Resources][Projects] = ...;

tuple Dependency {
  int project;
  int requiredProject;
}
{Dependency} dependencies = ...;

dvar boolean selectProject[Projects];

maximize TotalNetPresentValue:
  sum(p in Projects) netPresentValue[p] * selectProject[p];

subject to {
  // Keep each resource pool under its common saturation limit.
  forall(r in Resources)
    SystemResourceCapacity:
      sum(p in Projects) resourceUse[r][p] * selectProject[p] <= resourceCapacity;

  // Selecting a project requires selecting its prerequisite.
  forall(d in dependencies)
    ProjectDependency:
      selectProject[d.project] <= selectProject[d.requiredProject];
}
