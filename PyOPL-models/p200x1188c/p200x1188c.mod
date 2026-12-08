/* Minimum-CAPEX directed network design with balanced commodity flow. */
int nNodes = ...;
int nEdges = ...;
float totalSupply = ...;
range Nodes = 0..nNodes-1;
range Edges = 1..nEdges;
float netSupply[Nodes] = ...;
int source[Edges] = ...;
int target[Edges] = ...;
float constructionCost[Edges] = ...;

dvar boolean buildLink[Edges];
dvar float+ flow[Edges];

minimize TotalCapitalExpenditure:
  sum(e in Edges) constructionCost[e] * buildLink[e];

subject to {
  // Flow can use a link only if it is built; total system supply is a valid bound.
  forall(e in Edges)
    BuiltLinkFlowBound:
      flow[e] <= totalSupply * buildLink[e];

  // Positive node values are supplies; negative values are demand.
  forall(n in Nodes)
    NodeFlowBalance:
        sum(e in Edges: source[e] == n) flow[e]
      - sum(e in Edges: target[e] == n) flow[e]
      == netSupply[n];
}
