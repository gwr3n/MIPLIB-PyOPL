/* Minimum-cost support-case selection satisfying each requirement threshold. */
int nCases = ...;
int nRequirements = ...;
int nRelationships = ...;
range Cases = 1..nCases;
range Requirements = 1..nRequirements;
range Relationships = 1..nRelationships;
float deploymentCost[Cases] = ...;
float coverageThreshold[Requirements] = ...;
int relationshipCase[Relationships] = ...;
int relationshipRequirement[Relationships] = ...;
float coverageValue[Relationships] = ...;

dvar boolean selectCase[Cases];

minimize TotalDeploymentCost:
  sum(c in Cases) deploymentCost[c] * selectCase[c];

subject to {
  // Combined selected-case coverage must meet each requirement threshold.
  forall(r in Requirements)
    RequirementCoverage:
      sum(q in Relationships: relationshipRequirement[q] == r)
        coverageValue[q] * selectCase[relationshipCase[q]]
      >= coverageThreshold[r];
}
