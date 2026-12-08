/* Select facilities and route each site to its first opened priority choice. */
int nSites = ...;
int nOpenFacilities = ...;
int precedenceBigM = ...;
range Sites = 0..nSites-1;
range Facilities = 0..nSites-1;
int serviceRank[Sites][Facilities] = ...;
int eligible[Sites][Facilities] = ...;

dvar boolean openFacility[Facilities];
dvar boolean assignService[Sites][Facilities];

minimize TotalTransmissionLag:
  sum(i in Sites) sum(j in Facilities) serviceRank[i][j] * assignService[i][j];

subject to {
  // Open exactly the authorized number of primary uplink facilities.
  sum(j in Facilities) openFacility[j] == nOpenFacilities;

  // Route every site to exactly one eligible service facility.
  forall(i in Sites)
    AssignOneService:
      sum(j in Facilities) assignService[i][j] == 1;
  forall(i in Sites, j in Facilities) {
    EligibleServiceOnly: assignService[i][j] <= eligible[i][j];
    ServiceMustBeOpen: assignService[i][j] <= openFacility[j];
    // If j is assigned, no facility earlier in i's chain can be open.
    FirstOpenFacility:
      sum(k in Facilities: eligible[i][k] == 1 && serviceRank[i][k] < serviceRank[i][j])
        openFacility[k]
      <= precedenceBigM * (1 - assignService[i][j]);
  }
}
