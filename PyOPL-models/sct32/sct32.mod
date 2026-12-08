/* PCB assembly workload allocation and checkpoint optimization. */
int nOperations = ...;
int nStations = ...;
int nVariants = ...;
int nCheckpoints = ...;
int nRoutes = ...;
int nRateEntries = ...;
int nBudgetEntries = ...;
int nPolicies = ...;
int nPolicyEntries = ...;
int priorityBudget = ...;
float checkpointUpperBound = ...;
float staffingWeight = ...;
float minimumCheckpointWeight = ...;
float aggregate1Weight = ...;
float aggregate2Weight = ...;
float discreteScoreWeight = ...;
range Operations = 0..nOperations-1;
range Stations = 0..nStations-1;
range Variants = 0..nVariants-1;
range Checkpoints = 0..nCheckpoints-1;
range Routes = 1..nRoutes;
range RateEntries = 1..nRateEntries;
range BudgetEntries = 1..nBudgetEntries;
range Policies = 0..nPolicies-1;
range PolicyEntries = 1..nPolicyEntries;

float baseCapacity[Stations] = ...;
float crewCapacity[Stations] = ...;
int routeOperation[Routes] = ...;
int routeStation[Routes] = ...;
int routeType[Routes] = ...;
float routeWorkload[Routes] = ...;
int priorityEligible[Routes] = ...;
float routeScore[Routes] = ...;
float checkpointWeight[Checkpoints] = ...;
float rateDenominator[Variants][Checkpoints] = ...;
float rateRhs[Variants][Checkpoints] = ...;
int rateSense[Variants][Checkpoints] = ...;
float budgetCoefficient[Variants][Checkpoints] = ...;
float budgetRhs[Variants][Checkpoints] = ...;
int budgetSense[Variants][Checkpoints] = ...;
int rateVariant[RateEntries] = ...;
int rateCheckpoint[RateEntries] = ...;
int rateRoute[RateEntries] = ...;
float rateContribution[RateEntries] = ...;
int budgetVariant[BudgetEntries] = ...;
int budgetCheckpoint[BudgetEntries] = ...;
int budgetRoute[BudgetEntries] = ...;
float budgetContribution[BudgetEntries] = ...;
float policyRhs[Policies] = ...;
int policySense[Policies] = ...;
int policyId[PolicyEntries] = ...;
int policyRoute[PolicyEntries] = ...;
float policyContribution[PolicyEntries] = ...;

dvar float+ routeShare[Routes];
dvar boolean discreteChoice[Routes];
dvar boolean priorityToken[Routes];
dvar int+ crewUnits;
dvar float rateIndicator[Variants][Checkpoints];
dvar float budgetIndicator[Variants][Checkpoints];
dvar float minimumCheckpoint;

minimize TotalLineCost:
    staffingWeight * crewUnits
  - minimumCheckpointWeight * minimumCheckpoint
  - aggregate1Weight * sum(v in Variants) sum(c in Checkpoints)
      checkpointWeight[c] * rateIndicator[v][c]
  - aggregate2Weight * sum(v in Variants) sum(c in Checkpoints)
      checkpointWeight[c] * budgetIndicator[v][c]
  - discreteScoreWeight * sum(r in Routes: routeType[r] == 0)
      routeScore[r] * routeShare[r];

subject to {
  // Allocate each operation completely across its listed routing options.
  forall(o in Operations)
    CompleteOperationAllocation:
      sum(r in Routes: routeOperation[r] == o) routeShare[r] == 1;

  // Discrete choices are all-or-nothing; splittable options can take any share.
  forall(r in Routes: routeType[r] == 0)
    DiscreteShare: routeShare[r] == discreteChoice[r];
  forall(r in Routes: routeType[r] == 1) {
    SplittableChoiceNotBinary: discreteChoice[r] == 0;
    SplittableShareLimit: routeShare[r] <= 1;
  }

  // Fixed capacity is augmented by the shared nonnegative integer crew proxy.
  forall(s in Stations)
    StationCapacity:
      sum(r in Routes: routeStation[r] == s) routeWorkload[r] * routeShare[r]
      <= baseCapacity[s] + crewCapacity[s] * crewUnits;

  // Tokens can only relieve selected eligible discrete routing choices.
  forall(r in Routes) {
    PriorityRequiresEligibleChoice: priorityToken[r] <= priorityEligible[r];
    PriorityRequiresDiscreteSelection: priorityToken[r] <= discreteChoice[r];
  }
  sum(r in Routes) priorityToken[r] <= priorityBudget;

  // The minimum incentive spans both family-specific indicator arrays.
  forall(v in Variants, c in Checkpoints) {
    RateCheckpointUpperBound: rateIndicator[v][c] <= checkpointUpperBound;
    BudgetCheckpointUpperBound: budgetIndicator[v][c] <= checkpointUpperBound;
    MinimumRateCheckpoint: minimumCheckpoint <= rateIndicator[v][c];
    MinimumBudgetCheckpoint: minimumCheckpoint <= budgetIndicator[v][c];
  }

  // Family 1: routed contribution minus denominator times its indicator.
  forall(v in Variants, c in Checkpoints: rateSense[v][c] == 0)
    RateRuleLE:
      sum(q in RateEntries: rateVariant[q] == v && rateCheckpoint[q] == c)
        rateContribution[q] * routeShare[rateRoute[q]]
      - rateDenominator[v][c] * rateIndicator[v][c] <= rateRhs[v][c];
  forall(v in Variants, c in Checkpoints: rateSense[v][c] == 1)
    RateRuleGE:
      sum(q in RateEntries: rateVariant[q] == v && rateCheckpoint[q] == c)
        rateContribution[q] * routeShare[rateRoute[q]]
      - rateDenominator[v][c] * rateIndicator[v][c] >= rateRhs[v][c];

  // Family 2: budget term plus routed contribution after priority relief.
  forall(v in Variants, c in Checkpoints: budgetSense[v][c] == 0)
    BudgetRuleLE:
      budgetCoefficient[v][c] * budgetIndicator[v][c]
      + sum(q in BudgetEntries: budgetVariant[q] == v && budgetCheckpoint[q] == c)
          budgetContribution[q] *
            (routeShare[budgetRoute[q]] - priorityToken[budgetRoute[q]])
      <= budgetRhs[v][c];
  forall(v in Variants, c in Checkpoints: budgetSense[v][c] == 1)
    BudgetRuleGE:
      budgetCoefficient[v][c] * budgetIndicator[v][c]
      + sum(q in BudgetEntries: budgetVariant[q] == v && budgetCheckpoint[q] == c)
          budgetContribution[q] *
            (routeShare[budgetRoute[q]] - priorityToken[budgetRoute[q]])
      >= budgetRhs[v][c];

  // Additional policy checks apply to selected discrete routing choices.
  forall(p in Policies: policySense[p] == 0)
    PolicyRuleLE:
      sum(q in PolicyEntries: policyId[q] == p)
        policyContribution[q] * discreteChoice[policyRoute[q]] <= policyRhs[p];
  forall(p in Policies: policySense[p] == 1)
    PolicyRuleGE:
      sum(q in PolicyEntries: policyId[q] == p)
        policyContribution[q] * discreteChoice[policyRoute[q]] >= policyRhs[p];
}
