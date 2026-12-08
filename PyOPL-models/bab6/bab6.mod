/*
Transportation planning model with network flow, activity pacing, and gated
choice families.

The objective minimizes net costs across all selectable decisions. Sparse
indexed tuple sets represent node flow, start options, windows, and grouped
policy rules.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nDecisions = ...;
int nFlowNodes = ...;
int nStartSlots = ...;
int nWindows = ...;
int nMixDimensions = ...;
int nCoverageGroups = ...;
int nConflictGroups = ...;
int nDependencyGroups = ...;
int nGuardedGroups = ...;
int nCardinalityCaps = ...;

range Decisions = 1..nDecisions;
range FlowNodes = 1..nFlowNodes;
range StartSlots = 1..nStartSlots;
range Windows = 1..nWindows;
range MixDimensions = 1..nMixDimensions;
range CoverageGroups = 1..nCoverageGroups;
range ConflictGroups = 1..nConflictGroups;
range DependencyGroups = 1..nDependencyGroups;
range GuardedGroups = 1..nGuardedGroups;
range CardinalityCaps = 1..nCardinalityCaps;

float netCost[Decisions] = ...;
float flowRhs[FlowNodes] = ...;
float windowMinimum[Windows] = ...;
float windowMaximum[Windows] = ...;
float windowHardCap[Windows] = ...;
float maximumShare[MixDimensions] = ...;
float coverageMinimum[CoverageGroups] = ...;
float cardinalityMaximum[CardinalityCaps] = ...;
int dependencyParent[DependencyGroups] = ...;
int guardedGate[GuardedGroups] = ...;
int guardedMemberCount[GuardedGroups] = ...;

tuple DecisionMember {
  int decisionId;
};
tuple FlowExceptionTerm {
  int decisionId;
  float coefficient;
};

{DecisionMember} StartOptions[StartSlots] = ...;
{DecisionMember} FlowIncoming[FlowNodes] = ...;
{DecisionMember} FlowOutgoing[FlowNodes] = ...;
{FlowExceptionTerm} FlowExceptions[FlowNodes] = ...;
{DecisionMember} WindowMembers[Windows] = ...;
{DecisionMember} MixOneFlags[MixDimensions] = ...;
{DecisionMember} CoverageMembers[CoverageGroups] = ...;
{DecisionMember} ConflictMembers[ConflictGroups] = ...;
{DecisionMember} DependencyChildren[DependencyGroups] = ...;
{DecisionMember} GuardedMembers[GuardedGroups] = ...;
{DecisionMember} CardinalityCapMembers[CardinalityCaps] = ...;
{int} MixDecisions = ...;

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
  // Each independent starting requirement selects exactly one option.
  forall(s in StartSlots)
    OneStartOption:
      sum(m in StartOptions[s]) selectDecision[m.decisionId] == 1;

  // A directed arc contributes +1 at its origin and -1 at its destination.
  forall(n in FlowNodes)
    FlowBalance:
      sum(a in FlowOutgoing[n]) selectDecision[a.decisionId]
      - sum(a in FlowIncoming[n]) selectDecision[a.decisionId]
      + sum(e in FlowExceptions[n])
          e.coefficient * selectDecision[e.decisionId]
      == flowRhs[n];

  // Keep activity counts within each pacing band and hard limit.
  forall(w in Windows)
    WindowMinimum:
      sum(m in WindowMembers[w]) selectDecision[m.decisionId]
      >= windowMinimum[w];
  forall(w in Windows)
    WindowMaximum:
      sum(m in WindowMembers[w]) selectDecision[m.decisionId]
      <= windowMaximum[w];
  forall(w in Windows)
    WindowHardCap:
      sum(m in WindowMembers[w]) selectDecision[m.decisionId]
      <= windowHardCap[w];

  // Mix limits use the decisions represented by the complete flag matrix.
  forall(d in MixDimensions)
    MixShareLimit:
      sum(m in MixOneFlags[d]) selectDecision[m.decisionId]
      <= maximumShare[d] * sum(i in MixDecisions) selectDecision[i];

  // Meet minimum coverage requirements.
  forall(g in CoverageGroups)
    CoverageMinimum:
      sum(m in CoverageMembers[g]) selectDecision[m.decisionId]
      >= coverageMinimum[g];

  // Mutually incompatible choices may not be selected together.
  forall(g in ConflictGroups)
    ConflictLimit:
      sum(m in ConflictMembers[g]) selectDecision[m.decisionId] <= 1;

  // A selected parent choice requires at least one supporting continuation.
  forall(g in DependencyGroups)
    ParentHasContinuation:
      selectDecision[dependencyParent[g]]
      <= sum(m in DependencyChildren[g]) selectDecision[m.decisionId];

  // Members of a guarded family can be selected only when its gate is active.
  forall(g in GuardedGroups)
    GuardRequiresGate:
      sum(m in GuardedMembers[g]) selectDecision[m.decisionId]
      <= guardedMemberCount[g] * selectDecision[guardedGate[g]];

  // Respect each protected subset's cardinality cap.
  forall(g in CardinalityCaps)
    CardinalityCap:
      sum(m in CardinalityCapMembers[g]) selectDecision[m.decisionId]
      <= cardinalityMaximum[g];
}
