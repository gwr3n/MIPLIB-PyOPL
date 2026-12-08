/* Minimize sum of start times under arrival, group-order, and start-gap rules. */
int nJobs = ...;
int nGroups = ...;
int nSameGroupPairs = ...;
int nSwitchPairs = ...;
float sameGroupGap = ...;
float switchGap = ...;
float startUpperBound = ...;
float bigM = ...;
range Jobs = 0..nJobs-1;
range SameGroupPairs = 1..nSameGroupPairs;
range SwitchPairs = 1..nSwitchPairs;
int jobGroup[Jobs] = ...;
float arrivalTime[Jobs] = ...;
int sameGroupPrevious[SameGroupPairs] = ...;
int sameGroupNext[SameGroupPairs] = ...;
int switchLeft[SwitchPairs] = ...;
int switchRight[SwitchPairs] = ...;

dvar float startTime[Jobs];
dvar boolean leftBeforeRight[SwitchPairs];

minimize SumOfStartTimes:
  sum(j in Jobs) startTime[j];

subject to {
  // All starts respect release times and a safe finite schedule horizon.
  forall(j in Jobs) {
    ReleaseTime: startTime[j] >= arrivalTime[j];
    StartHorizon: startTime[j] <= startUpperBound;
  }

  // Jobs within each group remain in increasing job-ID sequence.
  forall(q in SameGroupPairs)
    OrderedGroupJobs:
      startTime[sameGroupNext[q]]
      >= startTime[sameGroupPrevious[q]] + sameGroupGap;

  // Different-group jobs have the stated minimum absolute start-time separation.
  forall(q in SwitchPairs) {
    LeftBeforeRight:
      startTime[switchLeft[q]] + switchGap
      <= startTime[switchRight[q]] + bigM * (1 - leftBeforeRight[q]);
    RightBeforeLeft:
      startTime[switchRight[q]] + switchGap
      <= startTime[switchLeft[q]] + bigM * leftBeforeRight[q];
  }
}
