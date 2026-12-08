/* Facility selection minimizing first-open priority-chain ranks. */
int nSites = ...;
int nOpenFacilities = ...;
int precedenceBigM = ...;
range Sites = 0..nSites-1;
range Facilities = 0..nSites-1;
int serviceRank[Sites][Facilities] = ...;
int eligible[Sites][Facilities] = ...;

dvar boolean openFacility[Facilities];
dvar boolean assignService[Sites][Facilities];

minimize TotalNetworkLatencyPenalty:
  sum(i in Sites) sum(j in Facilities) serviceRank[i][j] * assignService[i][j];

subject to {
  // Open exactly the allowed number of primary acceleration nodes.
  sum(j in Facilities) openFacility[j] == nOpenFacilities;

  // Assign each owner to one eligible service node.
  forall(i in Sites)
    AssignOneService:
      sum(j in Facilities) assignService[i][j] == 1;
  forall(i in Sites, j in Facilities) {
    EligibleServiceOnly: assignService[i][j] <= eligible[i][j];
    ServiceFacilityOpen: assignService[i][j] <= openFacility[j];
    // No earlier candidate in this owner's failover sequence may be open.
    FirstOpenService:
      sum(k in Facilities: eligible[i][k] == 1 && serviceRank[i][k] < serviceRank[i][j])
        openFacility[k]
      <= precedenceBigM * (1 - assignService[i][j]);
  }
}
