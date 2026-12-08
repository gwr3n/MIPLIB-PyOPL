/* Radar surveillance activity optimization. */
int nActions = ...;
int nCoveragePackages = ...;
int nConfigurationPackages = ...;
int nCheckpoints = ...;
int nDisabledActions = ...;
int nCoverageOptions = ...;
int nConfigurationOptions = ...;
int nEnterTerms = ...;
int nLeaveTerms = ...;
int nTimePolicies = ...;
int nBudgetTerms = ...;
int quantityStart = ...;
int quantityEnd = ...;
int shareStart = ...;
int shareEnd = ...;
int commitmentStart = ...;
int commitmentEnd = ...;
float timeWindowRhs = ...;
range Actions = 1..nActions;
range QuantityActions = quantityStart..quantityEnd;
range ShareActions = shareStart..shareEnd;
range CommitmentActions = commitmentStart..commitmentEnd;
range CoveragePackages = 1..nCoveragePackages;
range ConfigurationPackages = 1..nConfigurationPackages;
range Checkpoints = 1..nCheckpoints;
range DisabledEntries = 1..nDisabledActions;
range CoverageOptions = 1..nCoverageOptions;
range ConfigurationOptions = 1..nConfigurationOptions;
range EnterTerms = 1..nEnterTerms;
range LeaveTerms = 1..nLeaveTerms;
range TimePolicies = 1..nTimePolicies;
range BudgetTerms = 1..nBudgetTerms;
float objectiveWeight[Actions] = ...;
int disabledAction[DisabledEntries] = ...;
int coveragePackage[CoverageOptions] = ...;
int coverageAction[CoverageOptions] = ...;
int configurationPackage[ConfigurationOptions] = ...;
int configurationAction[ConfigurationOptions] = ...;
int enterCheckpoint[EnterTerms] = ...;
int enterAction[EnterTerms] = ...;
int leaveCheckpoint[LeaveTerms] = ...;
int leaveAction[LeaveTerms] = ...;
int budgetPolicy[BudgetTerms] = ...;
int budgetAction[BudgetTerms] = ...;
float budgetCoefficient[BudgetTerms] = ...;

dvar float+ activity[Actions];
dvar boolean commitment[CommitmentActions];

minimize MissionCost:
  sum(a in Actions) objectiveWeight[a] * activity[a];

subject to {
  // Enforce the quantity, share, and commitment interpretation ranges.
  forall(a in ShareActions) ShareUpperBound: activity[a] <= 1;
  forall(a in CommitmentActions) CommitmentBinaryLink: activity[a] == commitment[a];

  // Actions in disabled blocks and the disabled tail remain inactive.
  forall(q in DisabledEntries) DisabledAction: activity[disabledAction[q]] == 0;

  // Each package allocates a unit total across its listed continuous share options.
  forall(p in CoveragePackages)
    CoveragePackageAllocation:
      sum(q in CoverageOptions: coveragePackage[q] == p)
        activity[coverageAction[q]] == 1;
  forall(p in ConfigurationPackages)
    ConfigurationPackageAllocation:
      sum(q in ConfigurationOptions: configurationPackage[q] == p)
        activity[configurationAction[q]] == 1;

  // Activity entering and leaving each route checkpoint must balance.
  forall(c in Checkpoints)
    RouteContinuity:
      sum(q in EnterTerms: enterCheckpoint[q] == c) activity[enterAction[q]]
      == sum(q in LeaveTerms: leaveCheckpoint[q] == c) activity[leaveAction[q]];

  // Time-window budget for each ordered pair of distinct time blocks.
  forall(t in TimePolicies)
    TimeWindowBudget:
      sum(q in BudgetTerms: budgetPolicy[q] == t)
        budgetCoefficient[q] * activity[budgetAction[q]] <= timeWindowRhs;
}
