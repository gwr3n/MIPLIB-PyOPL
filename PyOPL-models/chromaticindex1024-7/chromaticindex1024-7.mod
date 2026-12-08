/*
Edge coloring for the specified modular quantum-link network.

Each connection receives exactly one frequency channel, and incident
connections must use different channels. The objective minimizes the number
of channels used.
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
// Objective: minimize the number of used channels
//-------------------------

minimize NumberOfChannels:
  sum(c in Colors) useColor[c];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Assign exactly one frequency channel to every connection.
  forall(e in Edges)
    OneChannelPerEdge:
      sum(c in Colors) edgeUsesColor[e][c] == 1;

  // Connections incident to the same qubit cannot share a channel.
  forall(v in Nodes, c in Colors)
    NoCrosstalk:
      sum(e in IncidentEdges[v]) edgeUsesColor[e.edgeId][c] <= 1;

  // A channel is counted as used whenever any edge is assigned to it.
  forall(e in Edges, c in Colors)
    UsedChannelLink:
      edgeUsesColor[e][c] <= useColor[c];

}
