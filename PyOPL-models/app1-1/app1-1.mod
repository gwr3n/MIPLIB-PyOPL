/*
Common-weight supplier scoring model.

Choose nonnegative metric weights summing to one. A target region counts as a
win only when its incumbent's weighted score is strictly below every other
supplier's score in that region. The target file omits two regions, so only
regions with an explicitly supplied incumbent are included; no incumbent is
inferred for missing entries.

Strict inequality is represented with the supplied positive strictMargin.
The benchmark does not specify a numerical tolerance, so this is an explicit
numerical modeling assumption.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nRegions = ...;
int nSuppliers = ...;
int nMetrics = ...;
int nTargets = ...;

range Regions = 1..nRegions;
range Suppliers = 1..nSuppliers;
range Metrics = 1..nMetrics;
range Targets = 1..nTargets;

// KPI value for each region, supplier, and metric.
float bidScore[Regions][Suppliers][Metrics] = ...;

// Regions and incumbent suppliers explicitly listed in the target data.
int targetRegion[Targets] = ...;
int incumbentSupplier[Targets] = ...;

// Numerical representation of strict score separation and its safe relaxation.
float strictMargin = ...;
float bigM = ...;

//-------------------------
// Decision variables
//-------------------------

// Common nonnegative metric weights and a strict-win indicator per known target.
dvar float+ weight[Metrics];
dvar boolean win[Targets];

//-------------------------
// Objective: maximize the number of incumbent regions that win
//-------------------------

maximize IncumbentWins:
  sum(r in Targets) win[r];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Normalize the common KPI importance weights.
  WeightNormalization:
    sum(k in Metrics) weight[k] == 1;

  // A counted win requires the incumbent to strictly beat every competitor.
  forall(r in Targets, s in Suppliers: s != incumbentSupplier[r])
    IncumbentStrictlyBest:
      sum(k in Metrics)
        bidScore[targetRegion[r]][incumbentSupplier[r]][k] * weight[k]
      + strictMargin
      <=
      sum(k in Metrics) bidScore[targetRegion[r]][s][k] * weight[k]
      + bigM * (1 - win[r]);
}
