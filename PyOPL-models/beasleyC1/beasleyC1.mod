/*
Fixed-charge network design for a directed logistics backbone.

An arc can carry flow only when its fixed operating cost is paid and it is
activated. Node balances use positive values for net supply and negative
values for net demand.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nNodes = ...;
int nArcs = ...;
float capacityPerArc = ...;

range Nodes = 1..nNodes;
range Arcs = 1..nArcs;

float fixedCost[Arcs] = ...;
float flowBalance[Nodes] = ...;

tuple ArcReference {
  int arcId;
};
{ArcReference} OutgoingArcs[Nodes] = ...;
{ArcReference} IncomingArcs[Nodes] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean activateArc[Arcs];
dvar float+ arcFlow[Arcs];

//-------------------------
// Objective: minimize fixed activation cost
//-------------------------

minimize TotalOperatingCost:
  sum(a in Arcs) fixedCost[a] * activateArc[a];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Flow is possible only on activated arcs and is limited by arc capacity.
  forall(a in Arcs)
    ActivatedArcCapacity:
      arcFlow[a] <= capacityPerArc * activateArc[a];

  // Outflow minus inflow equals the site's net supply.
  forall(n in Nodes)
    SiteFlowBalance:
      sum(a in OutgoingArcs[n]) arcFlow[a.arcId]
      - sum(a in IncomingArcs[n]) arcFlow[a.arcId]
      == flowBalance[n];
}
