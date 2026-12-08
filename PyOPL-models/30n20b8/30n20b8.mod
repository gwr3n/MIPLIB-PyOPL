/*
Multimode workforce-constrained project scheduling model.

Each job is non-preemptive and uses one selected staffing mode for its full
duration. A job's mode specifies how many specialists of its required type it
uses. Headcounts are fixed for the full project horizon, and active jobs share
the available headcount of their specialist type.

Time starts at 0. Job intervals are [start, start + duration), and all jobs
must finish by the deadline. A start is permitted when its offset within a
25-unit cycle is no greater than the job/mode's supplied safe-window limit.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nJobs = ...;
int deadline = ...;
int cycleLength = ...;

range Jobs = 1..nJobs;
range Modes = 1..3;
range Times = 0..deadline-1;
range ResourceTypes = 1..2; // 1 = Mechaniker, 2 = Techniker

// Processing duration by job and staffing mode; 0 means the mode is unavailable.
int duration[Jobs][Modes] = ...;

// Maximum permitted start offset within a cycle; -1 for unavailable modes.
int startOffsetLimit[Jobs][Modes] = ...;

// Required specialist type for each job (1 = Mechaniker, 2 = Techniker).
int resourceType[Jobs] = ...;

// Precedence matrix: 1 means the row job must finish before the column job starts.
int precedence[Jobs][Jobs] = ...;

// One-time hiring cost per specialist, ordered by ResourceTypes.
int hiringCost[ResourceTypes] = ...;

// The cycle offset is computed as input data, so modulo is not used in a
// solver constraint.
param int cycleOffset[t in Times] = t % cycleLength;

//-------------------------
// Decision variables
//-------------------------

// Select one feasible (mode, start time) pair for every job.
dvar boolean select[Jobs][Modes][Times];

// Fixed project headcount hired at the outset by specialist type.
dvar int+ headcount[ResourceTypes];

//-------------------------
// Objective: minimize total one-time hiring cost
//-------------------------

minimize TotalHiringCost:
  sum(r in ResourceTypes) hiringCost[r] * headcount[r];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Select exactly one available mode and safe start time for each job.
  forall(j in Jobs)
    SelectOneModeAndStart:
      sum(m in Modes, t in Times:
            duration[j][m] > 0
            && t + duration[j][m] <= deadline
            && cycleOffset[t] <= startOffsetLimit[j][m])
        select[j][m][t] == 1;

  // Disallow unavailable modes, starts past the deadline, and unsafe starts.
  forall(j in Jobs, m in Modes, t in Times:
           duration[j][m] == 0
           || t + duration[j][m] > deadline
           || cycleOffset[t] > startOffsetLimit[j][m])
    FeasibleModeAndStart:
      select[j][m][t] == 0;

  // Each job may use only the headcount of its required specialist type.
  // Mode m consumes m specialists throughout the job's processing interval.
  forall(r in ResourceTypes, tau in Times)
    SpecialistCapacity:
      sum(j in Jobs, m in Modes, s in Times:
            resourceType[j] == r
            && s <= tau
            && tau < s + duration[j][m])
        m * select[j][m][s] <= headcount[r];

  // Every successor starts no earlier than the completion of its predecessor.
  forall(i in Jobs, j in Jobs: precedence[i][j] == 1)
    Precedence:
      sum(m in Modes, t in Times) t * select[j][m][t]
      >=
      sum(m in Modes, t in Times)
        (t + duration[i][m]) * select[i][m][t];
}