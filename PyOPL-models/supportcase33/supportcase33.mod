/* Parallel-arm scheduling with optional repeated processing per part. */
int nParts = ...;
int nArms = ...;
int nTasks = ...;
int nRepeatPairs = ...;
int nOperationPairs = ...;
int nMutexPairs = ...;
float maxGap = ...;
float horizon = ...;
float bigM = ...;
range Parts = 0..nParts-1;
range Arms = 0..nArms-1;
range Tasks = 1..nTasks;
range RepeatPairs = 1..nRepeatPairs;
range OperationPairs = 1..nOperationPairs;
range MutexPairs = 1..nMutexPairs;
float processingTime[Arms] = ...;
float partDemand[Parts] = ...;
float partRecovery[Parts] = ...;
float partWindowStart[Parts] = ...;
float partWindowEnd[Parts] = ...;
int maxOperations[Parts] = ...;
int firstTask[Parts] = ...;
int taskPart[Tasks] = ...;
int taskOrdinal[Tasks] = ...;
int repeatPrevious[RepeatPairs] = ...;
int repeatNext[RepeatPairs] = ...;
int pairFirst[OperationPairs] = ...;
int pairSecond[OperationPairs] = ...;
float setupForward[OperationPairs] = ...;
float setupReverse[OperationPairs] = ...;
int mutexFirst[MutexPairs] = ...;
int mutexSecond[MutexPairs] = ...;

dvar boolean selected[Parts];
dvar boolean taskPresent[Tasks];
dvar boolean useArm[Tasks][Arms];
dvar float+ startTime[Tasks];
dvar float+ endTime[Tasks];
dvar boolean firstBefore[OperationPairs][Arms];
dvar boolean secondBefore[OperationPairs][Arms];
dvar boolean armUsed[Arms];
dvar boolean lastTask[Tasks][Arms];

maximize TotalProcessingProfit:
  sum(i in Parts) partDemand[i] * selected[i];

subject to {
  // A selected part has a contiguous chain of processing operations.
  forall(i in Parts)
    FirstTaskSelection:
      taskPresent[firstTask[i]] == selected[i];
  forall(q in RepeatPairs) {
    ConsecutivePartOperations:
      taskPresent[repeatNext[q]] <= taskPresent[repeatPrevious[q]];
    NextOperationStartsAfterPrevious:
      startTime[repeatNext[q]] >= endTime[repeatPrevious[q]]
        - bigM * (2 - taskPresent[repeatPrevious[q]] - taskPresent[repeatNext[q]]);
    NextOperationWithinGap:
      startTime[repeatNext[q]] <= endTime[repeatPrevious[q]] + maxGap
        + bigM * (2 - taskPresent[repeatPrevious[q]] - taskPresent[repeatNext[q]]);
  }

  // Each present operation uses exactly one arm and remains inside its part window.
  forall(o in Tasks) {
    OneArmPerOperation: sum(a in Arms) useArm[o][a] == taskPresent[o];
    OperationEnd:
      endTime[o] == startTime[o]
        + sum(a in Arms) processingTime[a] * useArm[o][a];
    ReleaseWindow:
      startTime[o] >= partWindowStart[taskPart[o]] - bigM * (1 - taskPresent[o]);
    CompletionWindow:
      endTime[o] <= partWindowEnd[taskPart[o]] + bigM * (1 - taskPresent[o]);
    StartHorizon: startTime[o] <= horizon;
  }

  // Selected parts receive enough processing, without unnecessary extra operations.
  forall(i in Parts) {
    PartProcessingMinimum:
      sum(o in Tasks: taskPart[o] == i) sum(a in Arms)
        processingTime[a] * useArm[o][a] >= partDemand[i] * selected[i];
    PartProcessingMaximum:
      sum(o in Tasks: taskPart[o] == i) sum(a in Arms)
        processingTime[a] * useArm[o][a] <= (partDemand[i] + 19) * selected[i];
  }

  // If two operations use the same arm, exactly one precedes the other.
  forall(q in OperationPairs, a in Arms) {
    FirstPrecedenceRequiresBoth:
      firstBefore[q][a] <= useArm[pairFirst[q]][a];
    FirstPrecedenceRequiresSecond:
      firstBefore[q][a] <= useArm[pairSecond[q]][a];
    SecondPrecedenceRequiresBoth:
      secondBefore[q][a] <= useArm[pairFirst[q]][a];
    SecondPrecedenceRequiresSecond:
      secondBefore[q][a] <= useArm[pairSecond[q]][a];
    OneArmOrder:
      firstBefore[q][a] + secondBefore[q][a]
        >= useArm[pairFirst[q]][a] + useArm[pairSecond[q]][a] - 1;
    AtMostOneArmOrder:
      firstBefore[q][a] + secondBefore[q][a] <= 1;
    FirstThenSecondSetup:
      startTime[pairSecond[q]] >= endTime[pairFirst[q]] + setupForward[q]
        - bigM * (1 - firstBefore[q][a]);
    SecondThenFirstSetup:
      startTime[pairFirst[q]] >= endTime[pairSecond[q]] + setupReverse[q]
        - bigM * (1 - secondBefore[q][a]);
    EarlierTaskCannotBeLast:
      lastTask[pairFirst[q]][a] <= 1 - firstBefore[q][a];
    LaterTaskCannotBeLast:
      lastTask[pairSecond[q]][a] <= 1 - secondBefore[q][a];
  }

  // Record the last task on each used arm and reserve its recovery time.
  forall(a in Arms, o in Tasks)
    ArmUsedIfAssigned:
      armUsed[a] >= useArm[o][a];
  forall(a in Arms) {
    ArmUsedOnlyIfAssigned:
      armUsed[a] <= sum(o in Tasks) useArm[o][a];
    ExactlyOneLastTask:
      sum(o in Tasks) lastTask[o][a] == armUsed[a];
  }
  forall(o in Tasks, a in Arms) {
    LastTaskMustUseArm: lastTask[o][a] <= useArm[o][a];
    FinalRecovery:
      endTime[o] + partRecovery[taskPart[o]]
      <= horizon + bigM * (1 - lastTask[o][a]);
  }

  // Mutually exclusive parts cannot both earn processing profit.
  forall(q in MutexPairs)
    MutualExclusion:
      selected[mutexFirst[q]] + selected[mutexSecond[q]] <= 1;
}
