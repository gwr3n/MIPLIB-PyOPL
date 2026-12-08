/*
Single-resource, nonpreemptive task scheduling with makespan minimization.

Each task starts once within its release/latest-start window and consumes its
resource demand throughout the half-open interval [start, start + duration).
The makespan is the latest task completion time; capacity is enforced over all
possible occupied ticks, through the latest allowed completion.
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

//-------------------------
// Decision variables
//-------------------------

dvar boolean startAt[Tasks][StartTimes];
dvar int+ makespan;

//-------------------------
// Objective: minimize the last task completion time
//-------------------------

minimize MinimumMakespan:
  makespan;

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

  // The makespan bounds every selected task's completion time.
  forall(j in Tasks)
    CompletionBeforeMakespan:
      makespan >=
        sum(s in StartTimes)
          (s + duration[j]) * startAt[j][s];

  // Each active task consumes its fixed resource demand throughout processing.
  forall(t in UsageTimes)
    SharedResourceCapacity:
      sum(j in Tasks, s in StartTimes:
            s <= t && t < s + duration[j])
        resourceDemand[j] * startAt[j][s] <= resourceCapacity;
}
