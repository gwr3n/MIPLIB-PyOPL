/*
Edge coloring for the specified modular cluster network.

Each connection receives exactly one wavelength, and connections incident
to the same processing unit must use different wavelengths. The objective
minimizes the number of wavelengths used.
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
// Objective: minimize the number of used wavelengths
//-------------------------

minimize NumberOfWavelengths:
  sum(c in Colors) useColor[c];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Assign exactly one wavelength to every connection.
  forall(e in Edges)
    OneWavelengthPerEdge:
      sum(c in Colors) edgeUsesColor[e][c] == 1;

  // Connections incident to the same unit cannot share a wavelength.
  forall(v in Nodes, c in Colors)
    NoInterference:
      sum(e in IncidentEdges[v]) edgeUsesColor[e.edgeId][c] <= 1;

  // A wavelength is counted as used whenever any edge uses it.
  forall(e in Edges, c in Colors)
    UsedWavelengthLink:
      edgeUsesColor[e][c] <= useColor[c];
}
