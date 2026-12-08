/* Binary project selection with resource limits and prerequisite dependencies. */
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
  // Each resource pool has its own shared throughput limit.
  forall(r in Resources)
    ResourceCapacity:
      sum(p in Projects) resourceUse[r][p] * selectProject[p] <= resourceCapacity;

  // A dependent project may be selected only when its anchor is selected.
  forall(d in dependencies)
    ProjectDependency:
      selectProject[d.project] <= selectProject[d.requiredProject];
}
