/*
Multi-quarter project investment scheduling.

Choose fund/hold status independently for each supplied project-quarter.
Maximize projected return while respecting mutually exclusive groups,
capital-deployment smoothing over the stated batch indices 2 through T-1,
and nonnegative net ESG impact for every metric.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nProjects = ...;
int nQuarters = ...;
int nConflictGroups = ...;
int nEsgMetrics = ...;
float minCapitalRatio = ...;
float maxCapitalRatio = ...;

range Projects = 0..nProjects-1;
range Quarters = 0..nQuarters-1;
range SmoothingQuarters = 2..nQuarters-1;
range ConflictGroups = 1..nConflictGroups;
range EsgMetrics = 1..nEsgMetrics;

float projectedReturn[Projects][Quarters] = ...;
float capitalRequirement[Projects][Quarters] = ...;

tuple ProjectQuarter {
  int projectId;
  int quarter;
};
{ProjectQuarter} ConflictingInvestments[ConflictGroups] = ...;

tuple EsgImpact {
  float impact;
  int projectId;
  int quarter;
};
{EsgImpact} EsgImpacts[EsgMetrics] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean fund[Projects][Quarters];

//-------------------------
// Objective: maximize total projected return
//-------------------------

maximize TotalProjectedReturn:
  sum(p in Projects, q in Quarters)
    projectedReturn[p][q] * fund[p][q];

//-------------------------
// Constraints
//-------------------------

subject to {
  // At most one listed investment in each strategic conflict group.
  forall(g in ConflictGroups)
    MutuallyExclusiveInvestments:
      sum(activity in ConflictingInvestments[g])
        fund[activity.projectId][activity.quarter] <= 1;

  // Smooth total capital deployment over the stated intermediate quarters.
  forall(q in SmoothingQuarters)
    CapitalDeploymentLowerTransition:
      sum(p in Projects)
        capitalRequirement[p][q] * fund[p][q]
      >= minCapitalRatio
          * sum(p in Projects)
              capitalRequirement[p][q-1] * fund[p][q-1];
  forall(q in SmoothingQuarters)
    CapitalDeploymentUpperTransition:
      sum(p in Projects)
        capitalRequirement[p][q] * fund[p][q]
      <= maxCapitalRatio
          * sum(p in Projects)
              capitalRequirement[p][q-1] * fund[p][q-1];

  // Every ESG metric must have nonnegative net impact.
  forall(k in EsgMetrics)
    EsgBalance:
      sum(effect in EsgImpacts[k])
        effect.impact
        * fund[effect.projectId][effect.quarter] >= 0;
}
