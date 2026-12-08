/* Mixed-integer network design from variable and sparse constraint tables. */
int nFlows = ...;
int nFacilities = ...;
int nNetworkRows = ...;
int nLinkRows = ...;
int nAggregateRows = ...;
int nDemandRows = ...;
range Flows = 1..nFlows;
range Facilities = 1..nFacilities;
range NetworkRows = 1..nNetworkRows;
range LinkRows = 1..nLinkRows;
range AggregateRows = 1..nAggregateRows;
range DemandRows = 1..nDemandRows;
float flowObjective[Flows] = ...;
float flowLower[Flows] = ...;
float flowUpper[Flows] = ...;
int flowHasUpper[Flows] = ...;
float facilityObjective[Facilities] = ...;
float networkFlowCoeff[NetworkRows][Flows] = ...;
float networkFacilityCoeff[NetworkRows][Facilities] = ...;
float linkFlowCoeff[LinkRows] = ...;
float linkFacilityCoeff[LinkRows] = ...;
int linkFlowIndex[LinkRows] = ...;
int linkFacilityIndex[LinkRows] = ...;
float aggregateFlowCoeff[AggregateRows][Flows] = ...;
float aggregateFacilityCoeff[AggregateRows][Facilities] = ...;
float demandFlowCoeff[DemandRows][Flows] = ...;
float demandFacilityCoeff[DemandRows][Facilities] = ...;
float demandRHS[DemandRows] = ...;

dvar float+ flow[Flows];
dvar boolean facilityOpen[Facilities];

minimize TotalNetworkCost:
    sum(f in Flows) flowObjective[f] * flow[f]
  + sum(g in Facilities) facilityObjective[g] * facilityOpen[g];

subject to {
  // Apply all supplied continuous-flow bounds.
  forall(f in Flows)
    FlowLowerBound:
      flow[f] >= flowLower[f];
  forall(f in Flows)
    if (flowHasUpper[f] == 1)
      FlowUpperBound:
        flow[f] <= flowUpper[f];

  // Enforce network flow conservation at each topology row.
  forall(r in NetworkRows)
      sum(f in Flows) networkFlowCoeff[r][f] * flow[f]
    + sum(g in Facilities) networkFacilityCoeff[r][g] * facilityOpen[g] == 0;

  // A linked flow can be used only when its control facility is activated.
  forall(r in LinkRows)
    FlowFacilityLink:
      linkFlowCoeff[r] * flow[linkFlowIndex[r]]
      + linkFacilityCoeff[r] * facilityOpen[linkFacilityIndex[r]] >= 0;

  // Aggregate shared-capacity rows use capacity-minus-flow coefficients.
  forall(r in AggregateRows)
      sum(f in Flows) aggregateFlowCoeff[r][f] * flow[f]
    + sum(g in Facilities) aggregateFacilityCoeff[r][g] * facilityOpen[g] >= 0;

  // Meet each fixed-demand equality.
  forall(r in DemandRows)
      sum(f in Flows) demandFlowCoeff[r][f] * flow[f]
    + sum(g in Facilities) demandFacilityCoeff[r][g] * facilityOpen[g] == demandRHS[r];
}
