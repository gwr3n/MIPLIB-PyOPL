/*
Policy-aware service placement across server clusters.

Each listed service is assumed to be deployed exactly once. A service can use
a cluster only when all of its required policies are loaded there. A policy
may be loaded in at most two clusters; the second copy incurs one licensing
surcharge. Cluster activation follows service placement.
*/

//-------------------------
// Dimensions and requirement data
//-------------------------

int nServices = ...;
int nRacks = ...;
int nPolicies = ...;
int minPoliciesPerRack = ...;

range Services = 0..nServices-1;
range Racks = 0..nRacks-1;
range Policies = 0..nPolicies-1;

tuple ServicePolicy {
  int serviceId;
  int policyId;
};
{ServicePolicy} ServicePolicies = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean deployService[Services][Racks];
dvar boolean loadPolicy[Policies][Racks];
dvar boolean activeRack[Racks];
dvar boolean replicatedPolicy[Policies];

//-------------------------
// Objective: maximize active-cluster score less licensing surcharges
//-------------------------

maximize GridUtility:
    minPoliciesPerRack * sum(r in Racks) activeRack[r]
  - sum(p in Policies) replicatedPolicy[p];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Deploy each listed service once.
  forall(s in Services)
    DeployEachServiceOnce:
      sum(r in Racks) deployService[s][r] == 1;

  // A deployed service requires every policy listed for that service.
  forall(link in ServicePolicies, r in Racks)
    ServiceRequiresPolicy:
      deployService[link.serviceId][r] <= loadPolicy[link.policyId][r];

  // A policy is loaded only where at least one dependent service is deployed.
  forall(p in Policies, r in Racks)
    LoadPolicyOnlyWhenNeeded:
      loadPolicy[p][r]
      <= sum(link in ServicePolicies: link.policyId == p)
           deployService[link.serviceId][r];

  // A cluster is active exactly when it hosts at least one service.
  forall(s in Services, r in Racks)
    ServiceActivatesRack:
      deployService[s][r] <= activeRack[r];
  forall(r in Racks)
    ActiveRackHasService:
      activeRack[r] <= sum(s in Services) deployService[s][r];

  // Policies may be loaded in one or two clusters, never more.
  forall(p in Policies)
    PolicyReplicationLimit:
      sum(r in Racks) loadPolicy[p][r] <= 2;

  // A second copy of a policy incurs one licensing surcharge.
  forall(p in Policies)
    ReplicationPenalty:
      replicatedPolicy[p] >= sum(r in Racks) loadPolicy[p][r] - 1;

  // Average loaded policies per active cluster meets the minimum density.
  MinimumAveragePolicyDensity:
    sum(p in Policies, r in Racks) loadPolicy[p][r]
    >= minPoliciesPerRack * sum(r in Racks) activeRack[r];
}
