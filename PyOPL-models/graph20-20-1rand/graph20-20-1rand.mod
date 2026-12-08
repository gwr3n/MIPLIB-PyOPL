/* Pack edge-disjoint nonempty graph cuts as ecological barrier layers. */
int nNodes = ...;
int nEdges = ...;
range Nodes = 0..nNodes-1;
range Edges = 1..nEdges;
range Layers = 1..nEdges;
int edgeU[Edges] = ...;
int edgeV[Edges] = ...;

dvar boolean active[Layers];
dvar boolean side[Layers][Nodes];
dvar boolean crossing[Layers][Edges];

maximize MaximumBarrierLayers:
  sum(k in Layers) active[k];

subject to {
  // Fix one node to remove the equivalent complement representation.
  forall(k in Layers)
    FixReferenceZone:
      side[k][0] == 0;

  // Active layers divide nodes into two nonempty zones.
  forall(k in Layers)
    NonemptySecondZone:
      sum(v in Nodes) side[k][v] >= active[k];

  // Inactive layers have no zone assignments or crossing trails.
  forall(k in Layers, v in Nodes)
    ActiveZoneLink:
      side[k][v] <= active[k];
  forall(k in Layers, e in Edges)
    ActiveCrossingLink:
      crossing[k][e] <= active[k];

  // A crossing indicator equals the XOR of the endpoint zones.
  forall(k in Layers, e in Edges) {
    CrossingLowerBoundForward:
      crossing[k][e] >= side[k][edgeU[e]] - side[k][edgeV[e]];
    CrossingLowerBoundReverse:
      crossing[k][e] >= side[k][edgeV[e]] - side[k][edgeU[e]];
    CrossingUpperBoundTogether:
      crossing[k][e] <= side[k][edgeU[e]] + side[k][edgeV[e]];
    CrossingUpperBoundApart:
      crossing[k][e] <= 2 - side[k][edgeU[e]] - side[k][edgeV[e]];
  }

  // Every active layer consumes at least one trail.
  forall(k in Layers)
    NonemptyBarrier:
      sum(e in Edges) crossing[k][e] >= active[k];

  // A trail can carry scanner hardware for at most one barrier layer.
  forall(e in Edges)
    TrailCapacity:
      sum(k in Layers) crossing[k][e] <= 1;
}
