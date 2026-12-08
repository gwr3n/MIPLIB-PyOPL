/* Illustrative pressure network with binary compressor activation. */
int nNodes = ...;
int nPumps = ...;
int nSegments = ...;
float baseCost = ...;
range Nodes = 1..nNodes;
range Pumps = 1..nPumps;
range Segments = 1..nSegments;
float maxPressure[Nodes] = ...;
float pumpCost[Pumps] = ...;
int upstream[Segments] = ...;
int downstream[Segments] = ...;
float naturalDropLimit[Segments] = ...;
float pumpBoost[Segments][Pumps] = ...;

dvar float+ pressure[Nodes];
dvar boolean activatePump[Pumps];

minimize TotalCost:
  baseCost + sum(p in Pumps) pumpCost[p] * activatePump[p];

subject to {
  // Respect the maximum safe pressure at every node.
  forall(n in Nodes)
    NodePressureUpperBound:
      pressure[n] <= maxPressure[n];

  // Compressor activation relaxes the segment's natural pressure-drop limit.
  forall(e in Segments)
    SegmentPressureDrop:
      pressure[downstream[e]] - pressure[upstream[e]]
      <= naturalDropLimit[e] + sum(p in Pumps) pumpBoost[e][p] * activatePump[p];
}
