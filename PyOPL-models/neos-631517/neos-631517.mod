/* Exactly-one task-mode assignment with penalized resource overages. */
int nTasks = ...;
int nModes = ...;
int nGlobalResources = ...;
int nLocalResources = ...;
float globalSlackScale = ...;
float globalSlackPenalty = ...;
float localSlackPenalty = ...;
range Tasks = 1..nTasks;
range Modes = 1..nModes;
range GlobalResources = 1..nGlobalResources;
range LocalResources = 1..nLocalResources;
int taskOfMode[Modes] = ...;
float globalLimit[GlobalResources] = ...;
float localLimit[LocalResources] = ...;
float globalConsumption[Modes][GlobalResources] = ...;
float localConsumption[Modes][LocalResources] = ...;

dvar boolean selectMode[Modes];
dvar float+ globalSlack[GlobalResources];
dvar float+ localSlack[LocalResources];

minimize TotalOveragePenalty:
    globalSlackPenalty * sum(r in GlobalResources) globalSlack[r]
  + localSlackPenalty * sum(r in LocalResources) localSlack[r];

subject to {
  // Select exactly one execution mode per task.
  forall(t in Tasks)
    SelectOneMode:
      sum(m in Modes: taskOfMode[m] == t) selectMode[m] == 1;

  // Global overages use the specified 1000-to-1 slack scaling.
  forall(r in GlobalResources)
    GlobalResourceLimit:
      sum(m in Modes) globalConsumption[m][r] * selectMode[m]
      - globalSlackScale * globalSlack[r] <= globalLimit[r];

  // Local overages use direct one-to-one slack.
  forall(r in LocalResources)
    LocalResourceLimit:
      sum(m in Modes) localConsumption[m][r] * selectMode[m]
      - localSlack[r] <= localLimit[r];
}
