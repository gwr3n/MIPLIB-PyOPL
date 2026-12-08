/*
Binary employee selection for task-contribution requirements.

Select each employee at most once, minimizing salary while meeting the
minimum signed contribution threshold for every task. Negative salaries and
negative task contributions are retained. The instance supplies no
employee-specific ages or age eligibility rules.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nEmployees = ...;
int nTasks = ...;

range Employees = 0..nEmployees-1;
range Tasks = 0..nTasks-1;

float salary[Employees] = ...;
float contribution[Employees][Tasks] = ...;
float requiredContribution[Tasks] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean selectEmployee[Employees];

//-------------------------
// Objective: minimize total salary cost
//-------------------------

minimize TotalSalary:
  sum(e in Employees) salary[e] * selectEmployee[e];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Meet the signed contribution threshold for every task.
  forall(t in Tasks)
    CompleteTaskThreshold:
      sum(e in Employees)
        contribution[e][t] * selectEmployee[e]
      >= requiredContribution[t];
}
