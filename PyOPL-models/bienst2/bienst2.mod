/*
Multi-commodity network planning with mixed lane activations.

The objective minimizes the maximum total shipment volume carried by any
single lane. Each stream has its own node balances and lane-activation
capacity, while lane activation amounts satisfy per-site degree requirements.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nNodes = ...;
int nArcs = ...;
int nCommodities = ...;

range Nodes = 1..nNodes;
range Arcs = 1..nArcs;
range Commodities = 1..nCommodities;

float activationLower[Arcs] = ...;
float activationUpper[Arcs] = ...;
float degreeOut[Nodes] = ...;
float degreeIn[Nodes] = ...;

tuple ArcReference {
  int arcId;
};
tuple CommodityDemand {
  int nodeId;
  float netInflow;
};
tuple CapacityTerm {
  int commodityId;
  int arcId;
  float capacityMultiplier;
};
tuple CommodityArcPair {
  int commodityId;
  int arcId;
};

{int} IntegerArcs = ...;
{int} ContinuousArcs = ...;
{ArcReference} OutgoingArcs[Nodes] = ...;
{ArcReference} IncomingArcs[Nodes] = ...;
{CommodityDemand} DemandRequirements[Commodities] = ...;
{CapacityTerm} CapacityLimits = ...;
{CommodityArcPair} ForbiddenPairs = ...;

//-------------------------
// Decision variables
//-------------------------

dvar int+ integerActivation[Arcs];
dvar float+ continuousActivation[Arcs];
dvar float+ shipment[Commodities][Arcs];
dvar float+ maximumLaneLoad;

//-------------------------
// Objective: minimize maximum lane load
//-------------------------

minimize MinimumCongestion:
  maximumLaneLoad;

//-------------------------
// Constraints
//-------------------------

subject to {
  // Keep the integer and continuous activation domains separate by arc.
  forall(a in IntegerArcs)
    IntegerActivationLower:
      integerActivation[a] >= activationLower[a];
  forall(a in IntegerArcs)
    IntegerActivationUpper:
      integerActivation[a] <= activationUpper[a];
  forall(a in IntegerArcs)
    NoContinuousPartOnIntegerArc:
      continuousActivation[a] == 0;
  forall(a in ContinuousArcs)
    ContinuousActivationLower:
      continuousActivation[a] >= activationLower[a];
  forall(a in ContinuousArcs)
    ContinuousActivationUpper:
      continuousActivation[a] <= activationUpper[a];
  forall(a in ContinuousArcs)
    NoIntegerPartOnContinuousArc:
      integerActivation[a] == 0;

  // The degree requirements apply to the supplied activation amounts.
  forall(n in Nodes)
    OutgoingActivationDegree:
      sum(a in OutgoingArcs[n])
        (integerActivation[a.arcId] + continuousActivation[a.arcId])
      == degreeOut[n];
  forall(n in Nodes)
    IncomingActivationDegree:
      sum(a in IncomingArcs[n])
        (integerActivation[a.arcId] + continuousActivation[a.arcId])
      == degreeIn[n];

  // Enforce product-stream balance at every site; origin supply is included
  // as the balancing negative net inflow in the input data.
  forall(k in Commodities, n in Nodes)
    CommodityFlowBalance:
      sum(a in IncomingArcs[n]) shipment[k][a.arcId]
      - sum(a in OutgoingArcs[n]) shipment[k][a.arcId]
      == sum(d in DemandRequirements[k] : d.nodeId == n) d.netInflow;

  // A product stream may use only listed lanes and is bounded by the
  // activation-scaled capacity multiplier for each listed pair.
  forall(p in CapacityLimits)
    ProductLaneCapacity:
      shipment[p.commodityId][p.arcId]
      <= p.capacityMultiplier
         * (integerActivation[p.arcId] + continuousActivation[p.arcId]);
  forall(p in ForbiddenPairs)
    ForbiddenProductLane:
      shipment[p.commodityId][p.arcId] == 0;

  // The congestion indicator bounds total shipment over all streams on each
  // lane.
  forall(a in Arcs)
    LaneCongestion:
      sum(k in Commodities) shipment[k][a] <= maximumLaneLoad;
}
