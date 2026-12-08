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

minimize TotalRecoveryLatency:
  sum(i in Sites) sum(j in Facilities) serviceRank[i][j] * assignService[i][j];

subject to {
  // Upgrade exactly the authorized number of availability zones.
  sum(j in Facilities) openFacility[j] == nOpenFacilities;

  // Route each zone to one eligible recovery anchor.
  forall(i in Sites)
    AssignOneAnchor:
      sum(j in Facilities) assignService[i][j] == 1;
  forall(i in Sites, j in Facilities) {
    EligibleAnchorOnly: assignService[i][j] <= eligible[i][j];
    AssignedAnchorIsActive: assignService[i][j] <= openFacility[j];
    // An assigned anchor must have no active predecessor in this zone's chain.
    FirstActiveAnchor:
      sum(k in Facilities: eligible[i][k] == 1 && serviceRank[i][k] < serviceRank[i][j])
        openFacility[k]
      <= precedenceBigM * (1 - assignService[i][j]);
  }
}
