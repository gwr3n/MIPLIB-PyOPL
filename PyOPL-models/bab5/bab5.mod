/*
Transportation planning model with vehicle and crew transitions.

The objective minimizes net costs across all selectable decisions. Sparse
indexed tuple sets represent node flow, start options, package boundaries,
window membership, and grouped policy rules.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nDecisions = ...;
int nFlowNodes = ...;
int nStartSlots = ...;
int nPackages = ...;
int nWindows = ...;
int nMixDimensions = ...;
int nCoverageGroups = ...;
int nConflictGroups = ...;
int nExactChoiceGroups = ...;
int nCardinalityCaps = ...;
int nDependencyGroups = ...;
int nRedundantBounds = ...;

range Decisions = 1..nDecisions;
range FlowNodes = 1..nFlowNodes;
range StartSlots = 1..nStartSlots;
range Packages = 1..nPackages;
range Windows = 1..nWindows;
range MixDimensions = 1..nMixDimensions;
range CoverageGroups = 1..nCoverageGroups;
range ConflictGroups = 1..nConflictGroups;
range ExactChoiceGroups = 1..nExactChoiceGroups;
range CardinalityCaps = 1..nCardinalityCaps;
range DependencyGroups = 1..nDependencyGroups;
range RedundantBounds = 1..nRedundantBounds;

float netCost[Decisions] = ...;
float flowRhs[FlowNodes] = ...;
float windowMinimum[Windows] = ...;
float windowMaximum[Windows] = ...;
float windowHardCap[Windows] = ...;
float maximumShare[MixDimensions] = ...;
float coverageMinimum[CoverageGroups] = ...;
float exactChoiceRequired[ExactChoiceGroups] = ...;
float cardinalityMaximum[CardinalityCaps] = ...;
float redundantUpperBound[RedundantBounds] = ...;
int packageDecision[Packages] = ...;
int dependencyParent[DependencyGroups] = ...;
int redundantDecision[RedundantBounds] = ...;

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
{DecisionMember} PackageCandidates[Packages] = ...;
{DecisionMember} WindowMembers[Windows] = ...;
{DecisionMember} MixOneFlags[MixDimensions] = ...;
{DecisionMember} CoverageMembers[CoverageGroups] = ...;
{DecisionMember} ConflictMembers[ConflictGroups] = ...;
{DecisionMember} ExactChoiceMembers[ExactChoiceGroups] = ...;
{DecisionMember} CardinalityCapMembers[CardinalityCaps] = ...;
{DecisionMember} DependencyChildren[DependencyGroups] = ...;
{int} VehicleDecisions = ...;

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

  // An opened operational block must select exactly two boundary choices.
  forall(p in Packages)
    PackageBoundaryCount:
      sum(m in PackageCandidates[p]) selectDecision[m.decisionId]
      == 2 * selectDecision[packageDecision[p]];

  // Keep vehicle-side activity within each pacing band and hard limit.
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

  // Bound each flagged vehicle-side attribute's share of selected vehicle
  // transitions.
  forall(d in MixDimensions)
    MixShareLimit:
      sum(m in MixOneFlags[d]) selectDecision[m.decisionId]
      <= maximumShare[d]
         * sum(v in VehicleDecisions) selectDecision[v];

  // Meet minimum coverage requirements.
  forall(g in CoverageGroups)
    CoverageMinimum:
      sum(m in CoverageMembers[g]) selectDecision[m.decisionId]
      >= coverageMinimum[g];

  // Mutually incompatible choices may not be selected together.
  forall(g in ConflictGroups)
    ConflictLimit:
      sum(m in ConflictMembers[g]) selectDecision[m.decisionId] <= 1;

  // Enforce the instance's exact selected count in each designated group.
  forall(g in ExactChoiceGroups)
    ExactChoiceCount:
      sum(m in ExactChoiceMembers[g]) selectDecision[m.decisionId]
      == exactChoiceRequired[g];

  // A selected parent choice requires at least one supporting continuation.
  forall(g in DependencyGroups)
    ParentHasContinuation:
      selectDecision[dependencyParent[g]]
      <= sum(m in DependencyChildren[g]) selectDecision[m.decisionId];

  // Respect each protected subset's cardinality cap.
  forall(g in CardinalityCaps)
    CardinalityCap:
      sum(m in CardinalityCapMembers[g]) selectDecision[m.decisionId]
      <= cardinalityMaximum[g];

  // Preserve the supplied traceability bounds (implied by binary domains).
  forall(b in RedundantBounds)
    RedundantUpperBound:
      selectDecision[redundantDecision[b]] <= redundantUpperBound[b];
}
