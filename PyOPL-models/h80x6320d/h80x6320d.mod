/* Minimum-cost rooted water pipeline network with single-parent uplinks and flow balance. */
int nNodes = ...;
int nEdges = ...;
int sourceNode = ...;
float totalSupply = ...;
range Nodes = 1..nNodes;
range Edges = 1..nEdges;
float nodeSupply[Nodes] = ...;
int edgeU[Edges] = ...;
int edgeV[Edges] = ...;
float fixedCost[Edges] = ...;
float variableCost[Edges] = ...;

dvar boolean uplinkUV[Edges];
dvar boolean uplinkVU[Edges];
dvar float+ flowUV[Edges];
dvar float+ flowVU[Edges];
dvar int depth[Nodes];

minimize TotalCapitalExpenditure:
    sum(e in Edges) fixedCost[e] * (uplinkUV[e] + uplinkVU[e])
  + sum(e in Edges) variableCost[e] * (flowUV[e] + flowVU[e]);

subject to {
  // A physical link is oriented in at most one uplink direction.
  forall(e in Edges)
    SingleUplinkDirection:
      uplinkUV[e] + uplinkVU[e] <= 1;

  // Every non-source node has one parent; the source is the root.
  forall(n in Nodes)
    IncomingUplinkCount:
      sum(e in Edges: edgeV[e] == n) uplinkUV[e]
      + sum(e in Edges: edgeU[e] == n) uplinkVU[e]
      == ((n == sourceNode) ? 0 : 1);

  // Strictly increasing depth eliminates cycles and connects all nodes to the root.
  forall(n in Nodes) {
    DepthLowerBound: depth[n] >= 0;
    DepthUpperBound: depth[n] <= nNodes - 1;
  }
  SourceDepth: depth[sourceNode] == 0;
  forall(e in Edges) {
    DepthLinkUV:
      depth[edgeV[e]] >= depth[edgeU[e]] + 1 - nNodes * (1 - uplinkUV[e]);
    DepthLinkVU:
      depth[edgeU[e]] >= depth[edgeV[e]] + 1 - nNodes * (1 - uplinkVU[e]);
  }

  // Flow can use either direction of an activated undirected link.
  forall(e in Edges)
    FlowRequiresUplink:
      flowUV[e] + flowVU[e] <= totalSupply * (uplinkUV[e] + uplinkVU[e]);

  // Balance each node using its supplied net bandwidth value.
  forall(n in Nodes)
    NodeFlowBalance:
        sum(e in Edges: edgeU[e] == n) flowUV[e]
      + sum(e in Edges: edgeV[e] == n) flowVU[e]
      - sum(e in Edges: edgeV[e] == n) flowUV[e]
      - sum(e in Edges: edgeU[e] == n) flowVU[e]
      == nodeSupply[n];

  // Cap the root hub's total outbound bandwidth.
  sum(e in Edges: edgeU[e] == sourceNode) flowUV[e]
  + sum(e in Edges: edgeV[e] == sourceNode) flowVU[e]
  <= totalSupply;
}
