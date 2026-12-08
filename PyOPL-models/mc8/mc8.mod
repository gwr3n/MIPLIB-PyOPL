/* Fixed-charge bidirectional network flow with edge-direction costs. */
int nNodes = ...;
int nEdges = ...;
float edgeCapacity = ...;
range Nodes = 1..nNodes;
range Edges = 1..nEdges;
float netDemand[Nodes] = ...;
int source[Edges] = ...;
int target[Edges] = ...;
float fixedCostFwd[Edges] = ...;
float variableCostFwd[Edges] = ...;
float fixedCostBwd[Edges] = ...;
float variableCostBwd[Edges] = ...;

dvar boolean activateFwd[Edges];
dvar boolean activateBwd[Edges];
dvar float+ flowFwd[Edges];
dvar float+ flowBwd[Edges];

minimize TotalNetworkCost:
    sum(e in Edges) fixedCostFwd[e] * activateFwd[e]
  + sum(e in Edges) variableCostFwd[e] * flowFwd[e]
  + sum(e in Edges) fixedCostBwd[e] * activateBwd[e]
  + sum(e in Edges) variableCostBwd[e] * flowBwd[e];

subject to {
  // Direction-specific flows require the corresponding commissioned route.
  forall(e in Edges) {
    ForwardCapacity: flowFwd[e] <= edgeCapacity * activateFwd[e];
    BackwardCapacity: flowBwd[e] <= edgeCapacity * activateBwd[e];
  }

  // Positive net demand means inflow; negative values represent supply.
  forall(n in Nodes)
    NodeFlowBalance:
        sum(e in Edges: target[e] == n) flowFwd[e]
      + sum(e in Edges: source[e] == n) flowBwd[e]
      - sum(e in Edges: source[e] == n) flowFwd[e]
      - sum(e in Edges: target[e] == n) flowBwd[e]
      == netDemand[n];
}
