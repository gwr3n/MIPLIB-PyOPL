/* Minimum-distance connected subgraph spanning all core hubs (Steiner tree). */
int nCities = ...;
int nCoreCenters = ...;
int nEdges = ...;
int rootCity = ...;
range Cities = 0..nCities-1;
range Edges = 1..nEdges;
int edgeU[Edges] = ...;
int edgeV[Edges] = ...;
float edgeDistance[Edges] = ...;
int flowBalance[Cities] = ...;

dvar boolean buildEdge[Edges];
dvar float+ flowUV[Edges];
dvar float+ flowVU[Edges];

minimize TotalTunnelLength:
  sum(e in Edges) edgeDistance[e] * buildEdge[e];

subject to {
  // Route one unit of connectivity flow to each non-root core hub.
  forall(e in Edges)
    FlowUsesBuiltTunnel:
      flowUV[e] + flowVU[e] <= (nCoreCenters - 1) * buildEdge[e];

  // Flow conservation connects every core hub to the selected root; other cities may relay.
  forall(c in Cities)
    CityFlowBalance:
      sum(e in Edges: edgeU[e] == c) flowUV[e]
      + sum(e in Edges: edgeV[e] == c) flowVU[e]
      - sum(e in Edges: edgeV[e] == c) flowUV[e]
      - sum(e in Edges: edgeU[e] == c) flowVU[e]
      == flowBalance[c];
}
