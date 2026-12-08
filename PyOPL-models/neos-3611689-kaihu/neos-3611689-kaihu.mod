/* Battery-state planning with optional charging interventions. */
int nNodes = ...;
int nSegments = ...;
int nChargers = ...;
int nContinuity = ...;
float fixedBaseCost = ...;
range Nodes = 1..nNodes;
range Segments = 1..nSegments;
range Chargers = 1..nChargers;
range ContinuityRows = 1..nContinuity;
float maximumEnergy[Nodes] = ...;
float chargerCost[Chargers] = ...;
int segmentUpstream[Segments] = ...;
int segmentDownstream[Segments] = ...;
float baselineFluxLimit[Segments] = ...;
float chargeBoost[Segments][Chargers] = ...;
int continuityPreviousEnd[ContinuityRows] = ...;
int continuityNextStart[ContinuityRows] = ...;

dvar float+ energy[Nodes];
dvar boolean activateCharger[Chargers];

minimize TotalChargingCost:
  fixedBaseCost + sum(c in Chargers) chargerCost[c] * activateCharger[c];

subject to {
  // Keep battery energy nonnegative and below every node's capacity.
  forall(n in Nodes)
    EnergyCapacity:
      energy[n] <= maximumEnergy[n];

  // A charging intervention relaxes the segment's baseline energy change.
  forall(e in Segments)
    SegmentEnergyDynamics:
      energy[segmentDownstream[e]] - energy[segmentUpstream[e]]
      - sum(c in Chargers) chargeBoost[e][c] * activateCharger[c]
      <= baselineFluxLimit[e];

  // Link the energy states between the supplied stage endpoints.
  forall(r in ContinuityRows)
    StageContinuity:
      energy[continuityNextStart[r]] <= energy[continuityPreviousEnd[r]];
}
