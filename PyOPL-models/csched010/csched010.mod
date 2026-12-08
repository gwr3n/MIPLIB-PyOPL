/*
Single-resource, nonpreemptive task scheduling with service-delay penalties.

Each task starts once within its release/latest-start window and consumes its
resource demand throughout the half-open interval [start, start + duration).
Capacity is enforced through the final completion tick, including any task
completion tails beyond the stated latest-start calendar bound.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nTasks = ...;
int resourceCapacity = ...;
int minTime = ...;
int maxTime = ...;
int lastUsageTime = ...;

range Tasks = 1..nTasks;
range StartTimes = minTime..maxTime;
range UsageTimes = minTime..lastUsageTime;

int duration[Tasks] = ...;
int resourceDemand[Tasks] = ...;
int releaseTime[Tasks] = ...;
int latestStart[Tasks] = ...;
int targetStart[Tasks] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean startAt[Tasks][StartTimes];

//-------------------------
// Objective: minimize total positive delay after target starts
//-------------------------

minimize TotalServiceDelay:
  sum(j in Tasks, s in StartTimes: s > targetStart[j])
    (s - targetStart[j]) * startAt[j][s];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Choose exactly one start in each task's allowed release window.
  forall(j in Tasks)
    ChooseOneAllowedStart:
      sum(s in StartTimes:
            s >= releaseTime[j] && s <= latestStart[j])
        startAt[j][s] == 1;

  // Starts outside a task's release/latest-start window are not allowed.
  forall(j in Tasks, s in StartTimes:
           s < releaseTime[j] || s > latestStart[j])
    DisallowOutsideWindow:
      startAt[j][s] == 0;

  // Each active task consumes its fixed resource demand throughout processing.
  forall(t in UsageTimes)
    SharedResourceCapacity:
      sum(j in Tasks, s in StartTimes:
            s <= t && t < s + duration[j])
        resourceDemand[j] * startAt[j][s] <= resourceCapacity;
}
