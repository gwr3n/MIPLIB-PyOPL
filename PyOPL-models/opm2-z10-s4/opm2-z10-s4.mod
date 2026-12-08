/* Binary shard selection with resource caps and entanglement prerequisites. */
int nProjects = ...;
int nResources = ...;
float resourceCapacity = ...;
range Projects = 1..nProjects;
range Resources = 1..nResources;
float quantumYield[Projects] = ...;
float resourceUse[Resources][Projects] = ...;

tuple Dependency {
  int project;
  int requiredProject;
}
{Dependency} dependencies = ...;

dvar boolean activateShard[Projects];

maximize TotalQuantumCoherenceYield:
  sum(p in Projects) quantumYield[p] * activateShard[p];

subject to {
  // Keep each system vector under its common saturation limit.
  forall(r in Resources)
    SystemVectorCapacity:
      sum(p in Projects) resourceUse[r][p] * activateShard[p] <= resourceCapacity;

  // Activating a shard requires activating its paired dependency.
  forall(d in dependencies)
    EntanglementDependency:
      activateShard[d.project] <= activateShard[d.requiredProject];
}
