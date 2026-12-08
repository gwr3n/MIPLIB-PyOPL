/* Integer multi-stage throughput scheduling with setup and time capacities. */
int nMachines = ...;
int nStages = ...;
float globalOutputLimit = ...;
range Machines = 1..nMachines;
range Stages = 1..nStages;
float machineTimeLimit[Machines] = ...;
float minimumStageOutput[Stages] = ...;
float maximumStageOutput[Stages] = ...;
float fixedSetupTime[Machines][Stages] = ...;
float unitProcessingTime[Machines][Stages] = ...;
float maxQuantity[Machines][Stages] = ...;

dvar int+ quantity[Machines][Stages];
dvar boolean activateTask[Machines][Stages];

maximize TotalProcessedOutput:
  sum(m in Machines) sum(s in Stages) quantity[m][s];

subject to {
  // A task's quantity is zero unless activated and cannot exceed its listed cap.
  forall(m in Machines, s in Stages)
    TaskQuantityLink:
      quantity[m][s] <= maxQuantity[m][s] * activateTask[m][s];

  // Machine time includes fixed setup when a task is active plus unit processing.
  forall(m in Machines)
    MachineTimeCapacity:
      sum(s in Stages)
        (fixedSetupTime[m][s] * activateTask[m][s]
         + unitProcessingTime[m][s] * quantity[m][s])
      <= machineTimeLimit[m];

  // Respect minimum and maximum output for each stage.
  forall(s in Stages) {
    StageOutputLowerBound:
      sum(m in Machines) quantity[m][s] >= minimumStageOutput[s];
    StageOutputUpperBound:
      sum(m in Machines) quantity[m][s] <= maximumStageOutput[s];
  }

  // Total output is limited by the system-wide downlink cap.
  sum(m in Machines) sum(s in Stages) quantity[m][s] <= globalOutputLimit;
}
