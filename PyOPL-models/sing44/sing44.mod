/* Exact coverage with adjustable segments, actions, and bounded fallbacks. */
int nSlots = ...;
int nSegments = ...;
int nActions = ...;
int nFallbacks = ...;
int nBoundedFallbacks = ...;
int nNodes = ...;
int nEquations = ...;
int nActionContributions = ...;
int nEquationTerms = ...;
range Slots = 0..nSlots-1;
range Segments = 1..nSegments;
range Actions = 1..nActions;
range Fallbacks = 1..nFallbacks;
range BoundedFallbacks = 1..nBoundedFallbacks;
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
int fallbackSlot[Fallbacks] = ...;
float fallbackUnitPrice[Fallbacks] = ...;
int boundedFallbackIndex[BoundedFallbacks] = ...;
float fallbackMinimum[BoundedFallbacks] = ...;
float fallbackMaximum[BoundedFallbacks] = ...;
float nodePrice[Nodes] = ...;
float equationRhs[Equations] = ...;
int termEquation[EquationTerms] = ...;
int termNode[EquationTerms] = ...;
int termSign[EquationTerms] = ...;

dvar boolean nodeSelected[Nodes];
dvar float+ segmentDelivery[Segments];
dvar float+ fallbackAmount[Fallbacks];

minimize TotalCoverageCost:
    sum(s in Segments) segmentUnitPrice[s] * segmentDelivery[s]
  + sum(a in Actions) actionFixedPrice[a] * nodeSelected[actionNode[a]]
  + sum(f in Fallbacks) fallbackUnitPrice[f] * fallbackAmount[f]
  + sum(n in Nodes) nodePrice[n] * nodeSelected[n];

subject to {
  // Activated segments deliver within their thresholds; inactive segments deliver zero.
  forall(s in Segments) {
    SegmentMinimumDelivery:
      segmentDelivery[s] >= segmentLow[s] * nodeSelected[segmentNode[s]];
    SegmentMaximumDelivery:
      segmentDelivery[s] <= segmentHigh[s] * nodeSelected[segmentNode[s]];
  }

  // Apply the explicit purchase bounds only to listed fallback options.
  forall(b in BoundedFallbacks) {
    FallbackMinimumPurchase:
      fallbackAmount[boundedFallbackIndex[b]] >= fallbackMinimum[b];
    FallbackMaximumPurchase:
      fallbackAmount[boundedFallbackIndex[b]] <= fallbackMaximum[b];
  }

  // Match every slot's required coverage exactly.
  forall(t in Slots)
    ExactSlotCoverage:
      sum(s in Segments: segmentSlot[s] == t) segmentDelivery[s]
      + sum(q in ActionContributions: actionContributionSlot[q] == t)
          actionContribution[q] * nodeSelected[actionContributionAction[q]]
      + sum(f in Fallbacks: fallbackSlot[f] == t) fallbackAmount[f]
      == slotRequirement[t];

  // Enforce each signed binary-node balance identity.
  forall(e in Equations)
    SignedPolicyBalance:
      sum(q in EquationTerms: termEquation[q] == e)
        termSign[q] * nodeSelected[termNode[q]] == equationRhs[e];
}
