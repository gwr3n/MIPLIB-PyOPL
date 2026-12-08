/* Integer multi-period production model from supplied coefficient tables. */
int nPeriods = ...;
int nVariables = ...;
int nStructuralEQ = ...;
int nStructuralLE = ...;
range Periods = 1..nPeriods;
range Variables = 1..nVariables;
range StructuralEQ = 1..nStructuralEQ;
range StructuralLE = 1..nStructuralLE;
float objectiveCoefficient[Variables] = ...;
float lowerBound[Variables] = ...;
float upperBound[Variables] = ...;
float resourceLimit[Periods] = ...;
float demandRequirement[Periods] = ...;
float minimumProduction[Periods] = ...;
float inventoryLimit[Periods] = ...;
float resourceCoefficient[Periods][Variables] = ...;
float demandCoefficient[Periods][Variables] = ...;
float minProductionCoefficient[Periods][Variables] = ...;
float inventoryCoefficient[Periods][Variables] = ...;
float structuralEQCoefficient[StructuralEQ][Variables] = ...;
float structuralEQRHS[StructuralEQ] = ...;
float structuralLECoefficient[StructuralLE][Variables] = ...;
float structuralLERHS[StructuralLE] = ...;

dvar int decision[Variables];

minimize TotalOperationalCost:
  sum(v in Variables) objectiveCoefficient[v] * decision[v];

subject to {
  // Apply each variable's supplied integer bounds.
  forall(v in Variables) {
    VariableLowerBound: decision[v] >= lowerBound[v];
    VariableUpperBound: decision[v] <= upperBound[v];
  }

  // Periodic resource, demand, minimum-production, and inventory rows.
  forall(t in Periods) {
    ResourceCapacity:
      sum(v in Variables) resourceCoefficient[t][v] * decision[v] <= resourceLimit[t];
    DemandSatisfaction:
      sum(v in Variables) demandCoefficient[t][v] * decision[v] >= demandRequirement[t];
    MinimumProduction:
      sum(v in Variables) minProductionCoefficient[t][v] * decision[v] >= minimumProduction[t];
    InventoryCapacity:
      sum(v in Variables) inventoryCoefficient[t][v] * decision[v] <= inventoryLimit[t];
  }

  // Enforce the supplied non-periodic equalities and upper-bound logic rows.
  forall(c in StructuralEQ)
    StructuralEquality:
      sum(v in Variables) structuralEQCoefficient[c][v] * decision[v] == structuralEQRHS[c];
  forall(c in StructuralLE)
    StructuralUpperBound:
      sum(v in Variables) structuralLECoefficient[c][v] * decision[v] <= structuralLERHS[c];
}
