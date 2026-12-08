/* Minimum-cost binary action selection with group limits and target coverage. */
int nOptions = ...;
int nGroups = ...;
int nTargets = ...;
int maxChoicesPerGroup = ...;
range Options = 1..nOptions;
range Groups = 1..nGroups;
range Targets = 1..nTargets;
float unitCost[Options] = ...;
int groupOfOption[Options] = ...;
float minimumRequired[Targets] = ...;
float contribution[Targets][Options] = ...;

dvar boolean adopt[Options];

minimize TotalActionCost:
  sum(o in Options) unitCost[o] * adopt[o];

subject to {
  // Limit selected actions in each menu.
  forall(g in Groups)
    GroupSelectionLimit:
      sum(o in Options: groupOfOption[o] == g) adopt[o] <= maxChoicesPerGroup;

  // Meet every organization-wide target threshold.
  forall(t in Targets)
    MeetTarget:
      sum(o in Options) contribution[t][o] * adopt[o] >= minimumRequired[t];
}
