/* Exact slot coverage with adjustable segments, actions, and expensive fallback. */
int nSlots = ...;
int nSegments = ...;
int nActions = ...;
int nNodes = ...;
int nEquations = ...;
int nActionContributions = ...;
int nEquationTerms = ...;
float fallbackUnitPrice = ...;
range Slots = 0..nSlots-1;
range Segments = 1..nSegments;
range Actions = 1..nActions;
range Nodes = 1..nNodes;
range Equations = 1..nEquations;
range ActionContributions = 1..nActionContributions;
range EquationTerms = 1..nEquationTerms;
float slotRequirement[Slots] = ...;
int segmentSlot[Segments] = ...;
int segmentNode[Segments] = ...;
float segmentLow[Segments] = ...;
float segmentHigh[Segments] = ...;
float segmentUnitPrice[Segments] = ...;
int actionNode[Actions] = ...;
float actionFixedPrice[Actions] = ...;
int actionContributionSlot[ActionContributions] = ...;
int actionContributionAction[ActionContributions] = ...;
float actionContribution[ActionContributions] = ...;
float nodePrice[Nodes] = ...;
float equationRhs[Equations] = ...;
int termEquation[EquationTerms] = ...;
int termNode[EquationTerms] = ...;
int termSign[EquationTerms] = ...;

dvar boolean nodeSelected[Nodes];
dvar float+ segmentDelivery[Segments];
dvar float+ fallbackCoverage[Slots];

minimize TotalCoverageCost:
    sum(s in Segments) segmentUnitPrice[s] * segmentDelivery[s]
  + sum(a in Actions) actionFixedPrice[a] * nodeSelected[actionNode[a]]
  + sum(t in Slots) fallbackUnitPrice * fallbackCoverage[t]
  + sum(n in Nodes) nodePrice[n] * nodeSelected[n];

subject to {
  // Activated segments deliver within their thresholds; inactive segments deliver zero.
  forall(s in Segments) {
    SegmentMinimumDelivery:
      segmentDelivery[s] >= segmentLow[s] * nodeSelected[segmentNode[s]];
    SegmentMaximumDelivery:
      segmentDelivery[s] <= segmentHigh[s] * nodeSelected[segmentNode[s]];
  }

  // Match every slot's required coverage exactly; fallback only fills shortfall.
  forall(t in Slots)
    ExactSlotCoverage:
      sum(s in Segments: segmentSlot[s] == t) segmentDelivery[s]
      + sum(q in ActionContributions: actionContributionSlot[q] == t)
          actionContribution[q] * nodeSelected[actionContributionAction[q]]
      + fallbackCoverage[t] == slotRequirement[t];

  // Enforce each signed binary-node balance identity.
  forall(e in Equations)
    SignedPolicyBalance:
      sum(q in EquationTerms: termEquation[q] == e)
        termSign[q] * nodeSelected[termNode[q]] == equationRhs[e];
}
