/* Integer portfolio model generated from gen-ip036/instance.json. */
int nItems = ...;
int nRisks = ...;
range Items = 0..nItems-1;
range Risks = 0..nRisks-1;
float expectedYield[Items] = ...;
float impact[Items][Risks] = ...;
float maxExposure[Risks] = ...;

dvar int+ holdingQuantity[Items];

maximize TotalValue:
  sum(i in Items) expectedYield[i] * holdingQuantity[i];

subject to {
  // Aggregate signed impacts must remain within every supplied risk limit.
  forall(r in Risks)
    RespectRiskLimit:
      sum(i in Items) impact[i][r] * holdingQuantity[i] <= maxExposure[r];
}
