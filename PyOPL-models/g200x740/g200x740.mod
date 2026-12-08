/*
Fixed-charge directed network flow.

Positive node demand is net required inflow; negative demand is available
surplus, so each node's inflow minus outflow equals its supplied net demand.
Activating a corridor incurs its fixed fee, and each unit of flow incurs its
variable transport cost, subject to the corridor's throughput limit.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nNodes = ...;
int nEdges = ...;
float corridorCapacity = ...;

range Nodes = 1..nNodes;
range Edges = 1..nEdges;

float netDemand[Nodes] = ...;
int source[Edges] = ...;
int target[Edges] = ...;
float fixedCost[Edges] = ...;
float variableCost[Edges] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean activate[Edges];
dvar float+ flow[Edges];

//-------------------------
// Objective: minimize fixed activation and variable flow costs
//-------------------------

minimize TotalNetworkCost:
    sum(e in Edges) fixedCost[e] * activate[e]
  + sum(e in Edges) variableCost[e] * flow[e];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Flow is permitted only on an activated corridor and is capacity-limited.
  forall(e in Edges)
    ActivatedCorridorCapacity:
      flow[e] <= corridorCapacity * activate[e];

  // Balance each depot: inflow minus outflow equals its net demand.
  forall(n in Nodes)
    DepotFlowBalance:
      sum(e in Edges: target[e] == n) flow[e]
      - sum(e in Edges: source[e] == n) flow[e]
      == netDemand[n];
}
