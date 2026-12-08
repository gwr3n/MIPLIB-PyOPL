/* Caching-node selection minimizing first-active hierarchy penalties. */
int nZones = ...;
int nCachingNodes = ...;
int precedenceBigM = ...;
range Zones = 0..nZones-1;
range Nodes = 0..nZones-1;
int hierarchyOrder[Zones][Nodes] = ...;
int eligible[Zones][Nodes] = ...;

dvar boolean activeCache[Nodes];
dvar boolean assignCache[Zones][Nodes];

minimize TotalEfficiencyPenalty:
  sum(i in Zones) sum(j in Nodes) hierarchyOrder[i][j] * assignCache[i][j];

subject to {
  // Deploy exactly the authorized number of caching nodes.
  sum(j in Nodes) activeCache[j] == nCachingNodes;

  // Every traffic zone uses its first active candidate in the hierarchy.
  forall(i in Zones)
    AssignOneCache:
      sum(j in Nodes) assignCache[i][j] == 1;
  forall(i in Zones, j in Nodes) {
    EligibleCacheOnly: assignCache[i][j] <= eligible[i][j];
    AssignedCacheIsActive: assignCache[i][j] <= activeCache[j];
    // An assigned cache cannot have an active predecessor in the zone's list.
    FirstActiveCache:
      sum(k in Nodes: eligible[i][k] == 1 && hierarchyOrder[i][k] < hierarchyOrder[i][j])
        activeCache[k]
      <= precedenceBigM * (1 - assignCache[i][j]);
  }
}
