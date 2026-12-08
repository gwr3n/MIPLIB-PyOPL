/*
Secure habitation assignment for specialists with overlapping cluster
memberships. Each specialist may occupy at most one module or remain in the
General Assembly Area. Members of a cluster assigned to modules must all use
the same module; other members may remain in the assembly area.
*/

//-------------------------
// Dimensions and membership data
//-------------------------

int nSpecialists = ...;
int nClusters = ...;
int nModules = ...;
int moduleCapacity = ...;

range Specialists = 0..nSpecialists-1;
range Clusters = 0..nClusters-1;
range Modules = 1..nModules;

tuple ClusterMembership {
  int clusterId;
  int specialistId;
};
{ClusterMembership} ClusterMemberships = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean assignSpecialist[Specialists][Modules];
dvar boolean clusterModule[Clusters][Modules];

//-------------------------
// Objective: maximize secure-module assignments
//-------------------------

maximize MaximumSecureAssignments:
  sum(s in Specialists, m in Modules) assignSpecialist[s][m];

//-------------------------
// Constraints
//-------------------------

subject to {
  // A specialist may occupy at most one secure module.
  forall(s in Specialists)
    AtMostOneModulePerSpecialist:
      sum(m in Modules) assignSpecialist[s][m] <= 1;

  // Respect each module's capacity.
  forall(m in Modules)
    ModuleCapacityLimit:
      sum(s in Specialists) assignSpecialist[s][m] <= moduleCapacity;

  // Each mission cluster may designate at most one secure module.
  forall(g in Clusters)
    OneModulePerCluster:
      sum(m in Modules) clusterModule[g][m] <= 1;

  // All module-assigned members of a cluster use its designated module.
  forall(member in ClusterMemberships, m in Modules)
    ClusterModuleConsistency:
      assignSpecialist[member.specialistId][m]
      <= clusterModule[member.clusterId][m];
}
