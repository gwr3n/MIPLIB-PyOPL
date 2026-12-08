/* Cyclic crew roster maximizing equal shifts per engineer. */
int nCrew = ...;
int nSlots = ...;
int nEngineerPairs = ...;
int nFixedAssignments = ...;
int windowSize = ...;
int minOnDuty = ...;
int maxOnDuty = ...;
int maxShiftsInWindow = ...;
range Engineers = 1..nCrew;
range Phases = 1..nSlots;
range EngineerPairs = 1..nEngineerPairs;
range FixedAssignments = 1..nFixedAssignments;
range WindowStarts = 1..nSlots;
range WindowOffsets = 0..windowSize-1;
int nextPhase[Phases] = ...;
int windowPhase[WindowStarts][WindowOffsets] = ...;
int pairFirst[EngineerPairs] = ...;
int pairSecond[EngineerPairs] = ...;
int fixedEngineer[FixedAssignments] = ...;
int fixedPhase[FixedAssignments] = ...;

dvar boolean roster[Engineers][Phases];
dvar boolean pairedDuty[EngineerPairs][Phases];
dvar int+ equalShiftsPerEngineer;

maximize MaximumEqualShifts:
  equalShiftsPerEngineer;

subject to {
  // Respect staffing bounds in every phase and equalize total shifts per engineer.
  forall(t in Phases) {
    MinimumStaffing: sum(e in Engineers) roster[e][t] >= minOnDuty;
    MaximumStaffing: sum(e in Engineers) roster[e][t] <= maxOnDuty;
  }
  forall(e in Engineers)
    EqualEngineerWorkload:
      sum(t in Phases) roster[e][t] == equalShiftsPerEngineer;

  // No engineer may work consecutive phases, including the cycle boundary.
  forall(e in Engineers, t in Phases)
    NoConsecutivePhases:
      roster[e][t] + roster[e][nextPhase[t]] <= 1;

  // Enforce the maximum number of shifts in every cyclic rolling window.
  forall(e in Engineers, w in WindowStarts)
    RollingWindowLimit:
      sum(k in WindowOffsets) roster[e][windowPhase[w][k]] <= maxShiftsInWindow;

  // Fix the operationally mandated first-phase assignments.
  forall(q in FixedAssignments)
    FixedCrewAssignments:
      roster[fixedEngineer[q]][fixedPhase[q]] == 1;

  // Linearize pairwise co-service and require every pair to serve together.
  forall(q in EngineerPairs, t in Phases) {
    PairDutyFirstUpper: pairedDuty[q][t] <= roster[pairFirst[q]][t];
    PairDutySecondUpper: pairedDuty[q][t] <= roster[pairSecond[q]][t];
    PairDutyLower:
      pairedDuty[q][t] >= roster[pairFirst[q]][t] + roster[pairSecond[q]][t] - 1;
  }
  forall(q in EngineerPairs)
    EveryPairServesTogether:
      sum(t in Phases) pairedDuty[q][t] >= 1;
}
