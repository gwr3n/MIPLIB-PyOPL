/* Fixed-charge directed flow network with supply-demand conservation. */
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

minimize TotalAcquisitionCost:
    sum(e in Edges) fixedCost[e] * activate[e]
  + sum(e in Edges) flowCost[e] * flow[e];

subject to {
  // Flow can use a corridor only when commissioned.
  forall(e in Edges)
    ActivatedCorridorFlow:
      flow[e] <= totalSupply * activate[e];

  // Positive net values supply flow; negative values demand flow.
  forall(n in Nodes)
    NodeFlowBalance:
        sum(e in Edges: source[e] == n) flow[e]
      - sum(e in Edges: target[e] == n) flow[e]
      == netSupply[n];
}
