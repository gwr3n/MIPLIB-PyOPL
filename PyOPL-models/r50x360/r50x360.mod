/* Fixed-charge bidirectional distribution flow with directional costs. */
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

minimize TotalImplementationOutlay:
    sum(e in Edges) fixedCostFwd[e] * activateFwd[e]
  + sum(e in Edges) variableCostFwd[e] * flowFwd[e]
  + sum(e in Edges) fixedCostBwd[e] * activateBwd[e]
  + sum(e in Edges) variableCostBwd[e] * flowBwd[e];

subject to {
  // Each directional flow is capped and must pay its direction-specific activation fee.
  forall(e in Edges) {
    ForwardFlowLimit: flowFwd[e] <= edgeCapacity * activateFwd[e];
    BackwardFlowLimit: flowBwd[e] <= edgeCapacity * activateBwd[e];
  }

  // Positive net demand is inflow; negative values supply the network.
  forall(n in Nodes)
    NodeFlowBalance:
        sum(e in Edges: target[e] == n) flowFwd[e]
      + sum(e in Edges: source[e] == n) flowBwd[e]
      - sum(e in Edges: source[e] == n) flowFwd[e]
      - sum(e in Edges: target[e] == n) flowBwd[e]
      == netDemand[n];
}
