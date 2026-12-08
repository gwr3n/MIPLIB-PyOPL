/*
Binary selection model with linked choices and grouped policy rules.

The objective sums each decision's net cost, which may be positive or negative.
Sparse indexed tuple sets represent group memberships and generic linear terms.
Mix limits bound the fraction of all selected decisions carrying each policy flag.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nDecisions = ...;
int nLinkPairs = ...;
int nBalanceGroups = ...;
int nConflictGroups = ...;
int nCoverageGroups = ...;
int nCapGroups = ...;
int nMixDimensions = ...;
int nGenericConstraints = ...;

range Decisions = 1..nDecisions;
range LinkPairIds = 1..nLinkPairs;
range BalanceGroups = 1..nBalanceGroups;
range ConflictGroups = 1..nConflictGroups;
range CoverageGroups = 1..nCoverageGroups;
range CapGroups = 1..nCapGroups;
range MixDimensions = 1..nMixDimensions;
range GenericConstraints = 1..nGenericConstraints;

float netCost[Decisions] = ...;
float coverageMinimum[CoverageGroups] = ...;
float cardinalityMaximum[CapGroups] = ...;
float maximumShare[MixDimensions] = ...;

// Generic senses: 1 = <=, 2 = equality, 3 = >=.
int genericSense[GenericConstraints] = ...;
float genericRhs[GenericConstraints] = ...;

// Sparse relation of choices required to have identical on/off status.
tuple LinkPair {
  int decisionA;
  int decisionB;
};
{LinkPair} LinkPairs = ...;

// Sparse per-group memberships; side is split into positive and negative sets.
tuple DecisionMember {
  int decisionId;
};
{DecisionMember} BalancePositive[BalanceGroups] = ...;
{DecisionMember} BalanceNegative[BalanceGroups] = ...;
{DecisionMember} ConflictMembers[ConflictGroups] = ...;
{DecisionMember} CoverageMembers[CoverageGroups] = ...;
{DecisionMember} CardinalityCapMembers[CapGroups] = ...;
{DecisionMember} MixOneFlags[MixDimensions] = ...;

// Generic constraint terms, indexed by generic constraint.
tuple DecisionTerm {
  int decisionId;
  float coefficient;
};
{DecisionTerm} GenericTerms[GenericConstraints] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean selectDecision[Decisions];

//-------------------------
// Objective: minimize total net cost
//-------------------------

minimize TotalNetCost:
  sum(d in Decisions) netCost[d] * selectDecision[d];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Synchronized representations of a commitment must agree.
  forall(l in LinkPairs)
    LinkConsistency:
      selectDecision[l.decisionA] == selectDecision[l.decisionB];

  // Selected counts on the positive and negative sides must balance.
  forall(g in BalanceGroups)
    Balance:
      sum(m in BalancePositive[g]) selectDecision[m.decisionId]
      ==
      sum(m in BalanceNegative[g]) selectDecision[m.decisionId];

  // Mutually incompatible choices may not be selected together.
  forall(g in ConflictGroups)
    ConflictLimit:
      sum(m in ConflictMembers[g]) selectDecision[m.decisionId] <= 1;

  // Meet minimum selection expectations in each coverage group.
  forall(g in CoverageGroups)
    CoverageMinimum:
      sum(m in CoverageMembers[g]) selectDecision[m.decisionId]
      >= coverageMinimum[g];

  // Respect each protected subset's cardinality cap.
  forall(g in CapGroups)
    CardinalityCap:
      sum(m in CardinalityCapMembers[g]) selectDecision[m.decisionId]
      <= cardinalityMaximum[g];

  // Each dimension's selected flagged choices cannot exceed its allowed share.
  forall(d in MixDimensions)
    MixShareLimit:
      sum(m in MixOneFlags[d]) selectDecision[m.decisionId]
      <= maximumShare[d] * sum(i in Decisions) selectDecision[i];

  // Apply additional generic linear constraints.
  forall(g in GenericConstraints: genericSense[g] == 1)
    GenericUpper:
      sum(term in GenericTerms[g])
        term.coefficient * selectDecision[term.decisionId]
      <= genericRhs[g];
  forall(g in GenericConstraints: genericSense[g] == 2)
    GenericEquality:
      sum(term in GenericTerms[g])
        term.coefficient * selectDecision[term.decisionId]
      == genericRhs[g];
  forall(g in GenericConstraints: genericSense[g] == 3)
    GenericLower:
      sum(term in GenericTerms[g])
        term.coefficient * selectDecision[term.decisionId]
      >= genericRhs[g];
}