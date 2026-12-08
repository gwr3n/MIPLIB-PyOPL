/* Employee schedules follow the time-layered rulebook when assigned. */
int nEmployees = ...;
int nTimeSlots = ...;
int nStates = ...;
int nEdges = ...;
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
range States = 0..nStates-1;
range Edges = 1..nEdges;
int edgeTime[Edges] = ...;
int edgeFrom[Edges] = ...;
int edgeTo[Edges] = ...;
int edgeLabel[Edges] = ...;
int requiredStaff[ServiceSlots] = ...;
float underPenalty[ServiceSlots] = ...;
float overPenalty[ServiceSlots] = ...;
float workCost[Employees][ServiceSlots] = ...;

dvar boolean assigned[Employees];
dvar boolean longShift[Employees];
dvar boolean useEdge[Employees][Edges];
dvar float+ understaffing[ServiceSlots];
dvar float+ overstaffing[ServiceSlots];

minimize DailyOperatingCost:
    sum(e in Employees, a in Edges: edgeLabel[a] == 1)
      workCost[e][edgeTime[a]] * useEdge[e][a]
  + sum(t in ServiceSlots) underPenalty[t] * understaffing[t]
  + sum(t in ServiceSlots) overPenalty[t] * overstaffing[t];

subject to {
  // Assigned employees take exactly one rulebook transition at every time layer.
  forall(e in Employees, t in Transitions)
    OneTransitionPerLayer:
      sum(a in Edges: edgeTime[a] == t) useEdge[e][a] == assigned[e];

  // Every assigned path begins in q0; unassigned employees bypass the rulebook.
  forall(e in Employees)
    InitialRulebookState:
      sum(a in Edges: edgeTime[a] == 0 && edgeFrom[a] == initialState)
        useEdge[e][a] == assigned[e];

  // Link consecutive time layers through the state-flow conservation equations.
  forall(e in Employees, t in LaterTransitions, s in States)
    RulebookStateContinuity:
      sum(a in Edges: edgeTime[a] == t-1 && edgeTo[a] == s) useEdge[e][a]
      == sum(a in Edges: edgeTime[a] == t && edgeFrom[a] == s) useEdge[e][a];

  // Work, shift class, and break totals apply only to assigned employees.
  forall(e in Employees) {
    longShift[e] <= assigned[e];
    MinimumWork: sum(a in Edges: edgeLabel[a] == 1) useEdge[e][a]
      >= minWorkSlots * assigned[e];
    MaximumWork: sum(a in Edges: edgeLabel[a] == 1) useEdge[e][a]
      <= maxWorkSlots * assigned[e];
    ShortOrLongWorkClass:
      sum(a in Edges: edgeLabel[a] == 1) useEdge[e][a]
      <= shortShiftMaxWorkSlots * assigned[e]
        + (maxWorkSlots - shortShiftMaxWorkSlots) * longShift[e];
    LongShiftMinimum:
      sum(a in Edges: edgeLabel[a] == 1) useEdge[e][a]
      >= longShiftMinWorkSlots * longShift[e];
    RequiredShortBreaks:
      sum(a in Edges: edgeLabel[a] == 2) useEdge[e][a]
      == shortBreakSlotsShortShift * (assigned[e] - longShift[e])
        + shortBreakSlotsLongShift * longShift[e];
    RequiredMealBreak:
      sum(a in Edges: edgeLabel[a] == 3) useEdge[e][a]
      == mealBreakSlotsLongShift * longShift[e];
  }

  // Penalize time-dependent under- and overstaffing in the service window.
  forall(t in ServiceSlots)
    StaffingDeviation:
      sum(e in Employees, a in Edges: edgeTime[a] == t && edgeLabel[a] == 1)
        useEdge[e][a]
      + understaffing[t] - overstaffing[t] == requiredStaff[t];
}
