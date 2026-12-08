/* Employee-to-shift assignment minimizing aggregate soft-limit violations. */
int nEmployees = ...;
int nShifts = ...;
range Employees = 1..nEmployees;
range Shifts = 1..nShifts;
float workload[Shifts][Employees] = ...;
float laborCost[Shifts][Employees] = ...;
float maxWorkload[Shifts] = ...;
float maxLaborCost[Shifts] = ...;

dvar boolean assign[Shifts][Employees];
dvar float+ workloadOverage[Shifts];
dvar float+ costOverage[Shifts];

minimize TotalLimitViolation:
  sum(s in Shifts) (workloadOverage[s] + costOverage[s]);

subject to {
  // Assign every employee to exactly one shift.
  forall(e in Employees)
    AssignEmployeeOnce:
      sum(s in Shifts) assign[s][e] == 1;

  // Cover each shift with at least one employee.
  forall(s in Shifts)
    CoverEachShift:
      sum(e in Employees) assign[s][e] >= 1;

  // Soft workload and labor-cost limits; slacks measure only positive excess.
  forall(s in Shifts) {
    WorkloadLimit:
      sum(e in Employees) workload[s][e] * assign[s][e]
      <= maxWorkload[s] + workloadOverage[s];
    LaborCostLimit:
      sum(e in Employees) laborCost[s][e] * assign[s][e]
      <= maxLaborCost[s] + costOverage[s];
  }
}
