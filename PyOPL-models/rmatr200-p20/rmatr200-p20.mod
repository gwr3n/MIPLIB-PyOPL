/* Cluster-head selection minimizing first-active chain hop counts. */
int nNodes = ...;
int nClusterHeads = ...;
int precedenceBigM = ...;
range Nodes = 0..nNodes-1;
range Heads = 0..nNodes-1;
int hopOrder[Nodes][Heads] = ...;
int eligible[Nodes][Heads] = ...;

dvar boolean activeHead[Heads];
dvar boolean assignHead[Nodes][Heads];

minimize TotalEnergyEfficiencyScore:
  sum(i in Nodes) sum(j in Heads) hopOrder[i][j] * assignHead[i][j];

subject to {
  // Activate exactly the specified number of cluster heads.
  sum(j in Heads) activeHead[j] == nClusterHeads;

  // Every source uses one candidate cluster head.
  forall(i in Nodes)
    AssignOneHead:
      sum(j in Heads) assignHead[i][j] == 1;
  forall(i in Nodes, j in Heads) {
    EligibleHeadOnly: assignHead[i][j] <= eligible[i][j];
    AssignedHeadIsActive: assignHead[i][j] <= activeHead[j];
    // The assigned head is the earliest active head on the source's fallback path.
    FirstActiveHead:
      sum(k in Heads: eligible[i][k] == 1 && hopOrder[i][k] < hopOrder[i][j])
        activeHead[k]
      <= precedenceBigM * (1 - assignHead[i][j]);
  }
}
