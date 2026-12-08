/*
Edge coloring for the specified modular satellite-link network.

Each connection receives exactly one frequency band, and incident
connections must use different bands. The objective minimizes the number
of bands used.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nNodes = ...;
int nEdges = ...;
int nColors = ...;

range Nodes = 1..nNodes;
range Edges = 1..nEdges;
range Colors = 1..nColors;

tuple EdgeReference {
  int edgeId;
};
{EdgeReference} IncidentEdges[Nodes] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean edgeUsesColor[Edges][Colors];
dvar boolean useColor[Colors];

//-------------------------
// Objective: minimize the number of used frequency bands
//-------------------------

minimize NumberOfBands:
  sum(c in Colors) useColor[c];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Assign exactly one band to every connection.
  forall(e in Edges)
    OneBandPerEdge:
      sum(c in Colors) edgeUsesColor[e][c] == 1;

  // Connections incident to the same transceiver cannot share a band.
  forall(v in Nodes, c in Colors)
    NoInterference:
      sum(e in IncidentEdges[v]) edgeUsesColor[e.edgeId][c] <= 1;

  // A band is counted as used whenever any edge uses it.
  forall(e in Edges, c in Colors)
    UsedBandLink:
      edgeUsesColor[e][c] <= useColor[c];
}
