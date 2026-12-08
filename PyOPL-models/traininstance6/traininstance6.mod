/* Delay-limited train timetable with weighted arrival/departure cost. */
int nTrains = ...;
int nStations = ...;
int nEvents = ...;
int nHeadwayPairs = ...;
int nRunningPairs = ...;
int nDeadlines = ...;
int maxDelayedTrains = ...;
int maxDelaySteps = ...;
int delayTimeStep = ...;
float headway = ...;
float maxTimeHorizon = ...;
range Trains = 1..nTrains;
range Events = 1..nEvents;
range HeadwayPairs = 1..nHeadwayPairs;
range RunningPairs = 1..nRunningPairs;
range Deadlines = 1..nDeadlines;
int eventTrain[Events] = ...;
float scheduledArrival[Events] = ...;
float scheduledDeparture[Events] = ...;
float arrivalWeight[Events] = ...;
float departureWeight[Events] = ...;
int headwayPrevious[HeadwayPairs] = ...;
int headwayNext[HeadwayPairs] = ...;
int runningPrevious[RunningPairs] = ...;
int runningNext[RunningPairs] = ...;
float runningTime[RunningPairs] = ...;
int deadlineEvent[Deadlines] = ...;
int deadlineType[Deadlines] = ...;
float deadlineValue[Deadlines] = ...;

dvar int+ delaySteps[Trains];
dvar boolean delayed[Trains];

minimize WeightedEventTimes:
    sum(e in Events) arrivalWeight[e] *
      (scheduledArrival[e] + delayTimeStep * delaySteps[eventTrain[e]])
  + sum(e in Events) departureWeight[e] *
      (scheduledDeparture[e] + delayTimeStep * delaySteps[eventTrain[e]]);

subject to {
  // Use 1..maxDelaySteps discrete increments for a delayed train.
  forall(t in Trains) {
    DelayStepUpper: delaySteps[t] <= maxDelaySteps * delayed[t];
    DelayStepLower: delaySteps[t] >= delayed[t];
  }
  sum(t in Trains) delayed[t] <= maxDelayedTrains;

  // Preserve train-ID order with the minimum headway for arrival and departure times.
  forall(q in HeadwayPairs) {
    ArrivalHeadway:
      scheduledArrival[headwayPrevious[q]]
        + delayTimeStep * delaySteps[eventTrain[headwayPrevious[q]]] + headway
      <= scheduledArrival[headwayNext[q]]
        + delayTimeStep * delaySteps[eventTrain[headwayNext[q]]];
    DepartureHeadway:
      scheduledDeparture[headwayPrevious[q]]
        + delayTimeStep * delaySteps[eventTrain[headwayPrevious[q]]] + headway
      <= scheduledDeparture[headwayNext[q]]
        + delayTimeStep * delaySteps[eventTrain[headwayNext[q]]];
  }

  // The common per-train shift preserves the nominal segment running times.
  forall(q in RunningPairs)
    SegmentRunningTime:
      scheduledArrival[runningNext[q]]
        + delayTimeStep * delaySteps[eventTrain[runningNext[q]]]
      >= scheduledDeparture[runningPrevious[q]]
        + delayTimeStep * delaySteps[eventTrain[runningPrevious[q]]]
        + runningTime[q];

  // Enforce arrival/departure deadlines and the planning horizon.
  forall(q in Deadlines: deadlineType[q] == 0)
    ArrivalDeadline:
      scheduledArrival[deadlineEvent[q]]
        + delayTimeStep * delaySteps[eventTrain[deadlineEvent[q]]]
      <= deadlineValue[q];
  forall(q in Deadlines: deadlineType[q] == 1)
    DepartureDeadline:
      scheduledDeparture[deadlineEvent[q]]
        + delayTimeStep * delaySteps[eventTrain[deadlineEvent[q]]]
      <= deadlineValue[q];
  forall(e in Events) {
    ArrivalHorizon:
      scheduledArrival[e] + delayTimeStep * delaySteps[eventTrain[e]] <= maxTimeHorizon;
    DepartureHorizon:
      scheduledDeparture[e] + delayTimeStep * delaySteps[eventTrain[e]] <= maxTimeHorizon;
  }
}
