/*
Policy-aware service placement across isolated racks.

Each listed service is assumed to be deployed exactly once. A service can use
a rack only when all of its required policies are loaded there. A loaded
policy may be present in at most two racks; the second copy incurs one point
of synchronization penalty. Rack activation follows service placement.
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
// Objective: maximize active-rack score less replication penalties
//-------------------------

maximize ResilienceScore:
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

  // A rack is active exactly when it hosts at least one service.
  forall(s in Services, r in Racks)
    ServiceActivatesRack:
      deployService[s][r] <= activeRack[r];
  forall(r in Racks)
    ActiveRackHasService:
      activeRack[r] <= sum(s in Services) deployService[s][r];

  // Policies may be loaded in one or two racks, never more.
  forall(p in Policies)
    PolicyReplicationLimit:
      sum(r in Racks) loadPolicy[p][r] <= 2;

  // A second copy of a policy incurs one synchronization penalty.
  forall(p in Policies)
    ReplicationPenalty:
      replicatedPolicy[p] >= sum(r in Racks) loadPolicy[p][r] - 1;

  // The average number of active policy loads per active rack meets the
  // minimum density requirement.
  MinimumAveragePolicyDensity:
    sum(p in Policies, r in Racks) loadPolicy[p][r]
    >= minPoliciesPerRack * sum(r in Racks) activeRack[r];
}
