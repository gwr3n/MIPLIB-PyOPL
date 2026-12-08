/* Minimum-cost directed network design with fixed-charge links. */
int nNodes = ...;
int nEdges = ...;
float totalSupply = ...;
range Nodes = 0..nNodes-1;
range Edges = 1..nEdges;
float netSupply[Nodes] = ...;
int source[Edges] = ...;
int target[Edges] = ...;
float flowCost[Edges] = ...;
float fixedCost[Edges] = ...;

dvar boolean activate[Edges];
dvar float+ flow[Edges];

minimize TotalImmediateCost:
    sum(e in Edges) fixedCost[e] * activate[e]
  + sum(e in Edges) flowCost[e] * flow[e];

subject to {
  // The aggregate supply is an upper bound on flow through any active link.
  forall(e in Edges)
    ActivatedLinkBound:
      flow[e] <= totalSupply * activate[e];

  // Positive node values supply the network; negative values consume flow.
  forall(n in Nodes)
    NodeFlowBalance:
        sum(e in Edges: source[e] == n) flow[e]
      - sum(e in Edges: target[e] == n) flow[e]
      == netSupply[n];
}
