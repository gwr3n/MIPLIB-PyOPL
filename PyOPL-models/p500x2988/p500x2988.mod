/* Minimum-cost fixed-charge directed flow network. */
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

minimize TotalImmediateDeploymentCost:
    sum(e in Edges) fixedCost[e] * activate[e]
  + sum(e in Edges) flowCost[e] * flow[e];

subject to {
  // Flow uses only activated corridors; aggregate supply is a valid upper bound.
  forall(e in Edges)
    ActivatedCorridorFlow:
      flow[e] <= totalSupply * activate[e];

  // Positive node values are supplies; negative values are demand.
  forall(n in Nodes)
    NodeFlowBalance:
        sum(e in Edges: source[e] == n) flow[e]
      - sum(e in Edges: target[e] == n) flow[e]
      == netSupply[n];
}
