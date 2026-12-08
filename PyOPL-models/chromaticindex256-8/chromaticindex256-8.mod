/*
Edge coloring for the specified modular optical-interconnect network.

Each connection receives exactly one frequency, and incident connections
must use different frequencies. The objective minimizes the number of
frequencies used.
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
// Objective: minimize the number of used frequencies
//-------------------------

minimize NumberOfFrequencies:
  sum(c in Colors) useColor[c];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Assign exactly one frequency to every connection.
  forall(e in Edges)
    OneFrequencyPerEdge:
      sum(c in Colors) edgeUsesColor[e][c] == 1;

  // Incident fiber links cannot share a frequency.
  forall(v in Nodes, c in Colors)
    NoInterference:
      sum(e in IncidentEdges[v]) edgeUsesColor[e.edgeId][c] <= 1;

  // A frequency is counted as used whenever any edge uses it.
  forall(e in Edges, c in Colors)
    UsedFrequencyLink:
      edgeUsesColor[e][c] <= useColor[c];
}
