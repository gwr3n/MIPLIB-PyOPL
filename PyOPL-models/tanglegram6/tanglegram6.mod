/* Minimize weighted parity violations over binary entity orientations. */
int nEntities = ...;
int nEvidence = ...;
float violationUnitCost = ...;
range Entities = 0..nEntities-1;
range Evidence = 1..nEvidence;
int evidenceU[Evidence] = ...;
int evidenceV[Evidence] = ...;
int expectedDifferent[Evidence] = ...;
float evidenceWeight[Evidence] = ...;

dvar boolean orientation[Entities];
dvar boolean endpointsDiffer[Evidence];

minimize WeightedIncompatibility:
  violationUnitCost * (
      sum(e in Evidence: expectedDifferent[e] == 0)
        evidenceWeight[e] * endpointsDiffer[e]
    + sum(e in Evidence: expectedDifferent[e] == 1)
        evidenceWeight[e] * (1 - endpointsDiffer[e])
  );

subject to {
  // Linearize whether the two endpoint orientations differ.
  forall(e in Evidence) {
    XorLowerU: endpointsDiffer[e] >= orientation[evidenceU[e]] - orientation[evidenceV[e]];
    XorLowerV: endpointsDiffer[e] >= orientation[evidenceV[e]] - orientation[evidenceU[e]];
    XorUpperSum: endpointsDiffer[e] <= orientation[evidenceU[e]] + orientation[evidenceV[e]];
    XorUpperComplement:
      endpointsDiffer[e] <= 2 - orientation[evidenceU[e]] - orientation[evidenceV[e]];
  }
}
