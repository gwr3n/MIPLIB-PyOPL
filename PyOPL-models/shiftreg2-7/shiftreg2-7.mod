/* Multi-line employee scheduling on a time-expanded rulebook. */
int nEmployees = ...;
int nTimeSlots = ...;
int nActivities = ...;
int nStates = ...;
int nEdges = ...;
int nDemandRows = ...;
int workWindowStart = ...;
int workWindowEnd = ...;
int initialState = ...;
int minWorkSlots = ...;
int maxWorkSlots = ...;
int shortShiftMaxWorkSlots = ...;
int longShiftMinWorkSlots = ...;
int shortBreakSlotsShortShift = ...;
int shortBreakSlotsLongShift = ...;
int mealBreakSlotsLongShift = ...;
range Employees = 0..nEmployees-1;
range TimeSlots = 0..nTimeSlots-1;
range Transitions = 0..nTimeSlots-2;
range LaterTransitions = 1..nTimeSlots-2;
range ServiceSlots = workWindowStart..workWindowEnd;
range Activities = 0..nActivities-1;
range States = 0..nStates-1;
range Edges = 1..nEdges;
range DemandRows = 1..nDemandRows;
int edgeTime[Edges] = ...;
int edgeFrom[Edges] = ...;
int edgeTo[Edges] = ...;
int edgeLabel[Edges] = ...;
int edgeActivity[Edges] = ...;
int demandTime[DemandRows] = ...;
int demandActivity[DemandRows] = ...;
int requiredStaff[DemandRows] = ...;
float underPenalty[DemandRows] = ...;
float overPenalty[DemandRows] = ...;
float workCostOnEdge[Employees][Edges] = ...;

dvar boolean assigned[Employees];
dvar boolean longShift[Employees];
dvar boolean useEdge[Employees][Edges];
dvar float+ understaffing[DemandRows];
dvar float+ overstaffing[DemandRows];

minimize DailyOperatingCost:
    sum(e in Employees, a in Edges)
      workCostOnEdge[e][a] * useEdge[e][a]
  + sum(q in DemandRows) underPenalty[q] * understaffing[q]
  + sum(q in DemandRows) overPenalty[q] * overstaffing[q];

subject to {
  // Assigned employees take exactly one rulebook transition per time layer.
  forall(e in Employees, t in Transitions)
    OneTransitionPerLayer:
      sum(a in Edges: edgeTime[a] == t) useEdge[e][a] == assigned[e];

  // Assigned paths start in q0; unassigned employees take no transitions.
  forall(e in Employees)
    InitialRulebookState:
      sum(a in Edges: edgeTime[a] == 0 && edgeFrom[a] == initialState)
        useEdge[e][a] == assigned[e];

  // Preserve state continuity between consecutive time layers.
  forall(e in Employees, t in LaterTransitions, s in States)
    RulebookStateContinuity:
      sum(a in Edges: edgeTime[a] == t-1 && edgeTo[a] == s) useEdge[e][a]
      == sum(a in Edges: edgeTime[a] == t && edgeFrom[a] == s) useEdge[e][a];

  // Enforce work totals, shift class, and exact break requirements.
  forall(e in Employees) {
    longShift[e] <= assigned[e];
    MinimumWork: sum(a in Edges: edgeActivity[a] >= 0) useEdge[e][a]
      >= minWorkSlots * assigned[e];
    MaximumWork: sum(a in Edges: edgeActivity[a] >= 0) useEdge[e][a]
      <= maxWorkSlots * assigned[e];
    ShortOrLongWorkClass:
      sum(a in Edges: edgeActivity[a] >= 0) useEdge[e][a]
      <= shortShiftMaxWorkSlots * assigned[e]
        + (maxWorkSlots - shortShiftMaxWorkSlots) * longShift[e];
    LongShiftMinimum:
      sum(a in Edges: edgeActivity[a] >= 0) useEdge[e][a]
      >= longShiftMinWorkSlots * longShift[e];
    RequiredShortBreaks:
      sum(a in Edges: edgeLabel[a] == 1) useEdge[e][a]
      == shortBreakSlotsShortShift * (assigned[e] - longShift[e])
        + shortBreakSlotsLongShift * longShift[e];
    RequiredMealBreak:
      sum(a in Edges: edgeLabel[a] == 2) useEdge[e][a]
      == mealBreakSlotsLongShift * longShift[e];
  }

  // Match staffing separately for each open activity/time pair, penalizing deviations.
  forall(q in DemandRows)
    ActivityStaffingDeviation:
      sum(e in Employees, a in Edges:
            edgeTime[a] == demandTime[q] && edgeActivity[a] == demandActivity[q])
        useEdge[e][a]
      + understaffing[q] - overstaffing[q] == requiredStaff[q];
}
