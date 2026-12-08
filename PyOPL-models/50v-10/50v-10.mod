/*
Capacitated transmission-corridor design model.

Each listed corridor is undirected and may carry signed power flow. Select
integer numbers of parallel cable lines by cable type; the total capacity of
the selected lines bounds the absolute corridor flow. Low-capacity cable types
may be installed at most once per corridor, while the highest-capacity type
may be installed up to maxHighLines times.

The city value is net generation (positive) or net load (negative). Flow
conservation requires each city's net outgoing flow to equal its net generation.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nCities = ...;
int nCorridors = ...;
int nCableTypes = ...;
int maxHighLines = ...;

range Cities = 1..nCities;
range Corridors = 1..nCorridors;
range CableTypes = 1..nCableTypes;

// Net generation by city; negative values denote net demand.
int netGeneration[Cities] = ...;

// Corridor endpoints and physical length.
int endpoint1[Corridors] = ...;
int endpoint2[Corridors] = ...;
int corridorLength[Corridors] = ...;

// Cable nameplate capacity and acquisition tariff per unit length.
int cableCapacity[CableTypes] = ...;
float cableTariff[CableTypes] = ...;

//-------------------------
// Decision variables
//-------------------------

// Number of parallel cable lines of each type installed on each corridor.
dvar int+ lines[Corridors][CableTypes];

// Signed power flow on each undirected corridor, positive endpoint1 -> endpoint2.
dvar float flow[Corridors];

//-------------------------
// Objective: minimize total line acquisition cost
//-------------------------

minimize TotalCapitalExpenditure:
  sum(e in Corridors, c in CableTypes)
    corridorLength[e] * cableTariff[c] * lines[e][c];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Every city balances its net generation against outgoing and incoming flow.
  forall(i in Cities)
    CityPowerBalance:
      sum(e in Corridors: endpoint1[e] == i) flow[e]
      - sum(e in Corridors: endpoint2[e] == i) flow[e]
      == netGeneration[i];

  // Flow in either direction cannot exceed the total capacity of installed lines.
  forall(e in Corridors)
    ForwardCapacity:
      flow[e] <= sum(c in CableTypes) cableCapacity[c] * lines[e][c];
  forall(e in Corridors)
    ReverseCapacity:
      -flow[e] <= sum(c in CableTypes) cableCapacity[c] * lines[e][c];

  // Each of the lower-capacity cable types may be installed at most once per corridor.
  forall(e in Corridors, c in CableTypes: c < nCableTypes)
    SingleLowCapacityLine:
      lines[e][c] <= 1;

  // The highest-capacity cable type may be installed up to the supplied limit.
  forall(e in Corridors)
    HighestCapacityLineLimit:
      lines[e][nCableTypes] <= maxHighLines;
}