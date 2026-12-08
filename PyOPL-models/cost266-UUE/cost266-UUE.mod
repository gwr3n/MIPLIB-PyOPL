/*
Capacitated multicommodity network design.

Each candidate link may be inactive or equipped with one capacity module.
Continuous commodity flows may split across routes; the capacity of an active
link is shared by traffic in both directions. The objective includes one-time
module costs and immediate routing costs.

The later-year maintenance levy and core-cluster map coloring are not part of
the stated immediate-cost optimization objective.
*/

//-------------------------
// Dimensions and index sets
//-------------------------

int nNodes = ...;
int nLinks = ...;
int nDemands = ...;
int nCapacityLevels = ...;

range Nodes = 1..nNodes;
range Links = 1..nLinks;
range Demands = 1..nDemands;
range CapacityLevels = 1..nCapacityLevels;

//-------------------------
// Input data
//-------------------------

float capacities[CapacityLevels] = ...;
float routingCost[Links] = ...;
float fixedCost[Links][CapacityLevels] = ...;
float demandBalance[Demands][Nodes] = ...;

tuple IncidentLink {
  int linkId;
  int sign;
};
{IncidentLink} IncidentLinks[Nodes] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean installModule[Links][CapacityLevels];
dvar float+ flowForward[Demands][Links];
dvar float+ flowReverse[Demands][Links];

//-------------------------
// Objective: minimize launch and immediate routing costs
//-------------------------

minimize TotalLaunchCost:
    sum(l in Links, k in CapacityLevels)
      fixedCost[l][k] * installModule[l][k]
  + sum(d in Demands, l in Links)
      routingCost[l] * (flowForward[d][l] + flowReverse[d][l]);

//-------------------------
// Constraints
//-------------------------

subject to {
  // A candidate corridor is either inactive or equipped with one module.
  forall(l in Links)
    AtMostOneModule:
      sum(k in CapacityLevels) installModule[l][k] <= 1;

  // Total traffic in both directions shares the installed link capacity.
  // With no module selected, this also forces the corridor's flow to zero.
  forall(l in Links)
    SharedBidirectionalCapacity:
      sum(d in Demands)
        (flowForward[d][l] + flowReverse[d][l])
      <= sum(k in CapacityLevels)
          capacities[k] * installModule[l][k];

  // Conserve each commodity at every node. Positive incidence signs identify
  // link origins; negative signs identify destinations. Demand balance is
  // positive at its origin, negative at its destination, and zero elsewhere.
  forall(d in Demands, n in Nodes)
    CommodityFlowBalance:
      sum(a in IncidentLinks[n])
        a.sign * (flowForward[d][a.linkId] - flowReverse[d][a.linkId])
      == demandBalance[d][n];
}
