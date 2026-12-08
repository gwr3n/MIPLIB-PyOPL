/* Delay-limited train timetable with station headways and arrival-time cost. */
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
int eventStation[Events] = ...;
float scheduledArrival[Events] = ...;
float scheduledDeparture[Events] = ...;
float objectiveWeight[Events] = ...;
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

minimize WeightedArrivalTimes:
  sum(e in Events) objectiveWeight[e] *
    (scheduledArrival[e] + delayTimeStep * delaySteps[eventTrain[e]]);

subject to {
  // A delayed train uses 1..maxDelaySteps discrete increments; at most two are delayed.
  forall(t in Trains) {
    DelayStepUpper: delaySteps[t] <= maxDelaySteps * delayed[t];
    DelayStepLower: delaySteps[t] >= delayed[t];
  }
  sum(t in Trains) delayed[t] <= maxDelayedTrains;

  // Maintain the accepted train-ID order and minimum headway for arrival and departure.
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

  // Preserve nominal segment running times after shifting a train's timetable.
  forall(q in RunningPairs)
    SegmentRunningTime:
      scheduledArrival[runningNext[q]]
        + delayTimeStep * delaySteps[eventTrain[runningNext[q]]]
      >= scheduledDeparture[runningPrevious[q]]
        + delayTimeStep * delaySteps[eventTrain[runningPrevious[q]]]
        + runningTime[q];

  // Apply hard event deadlines and the planning horizon.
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
