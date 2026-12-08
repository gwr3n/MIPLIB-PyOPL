/*
Pilot staffing with one-month student training, attrition, and overtime.

Students contribute task capacity during their training month and surviving
pilots (regular and student) become the next month's regular workforce after
10% attrition. The attrition count is rounded down to keep pilot counts
integer. The total-workforce bounds include regular and student pilots.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nMonths = ...;
int initialRegularPilots = ...;
int regularTaskCapacity = ...;
int regularMonthlySalary = ...;
float attritionRate = ...;
int studentTaskCapacity = ...;
int studentMonthlySalary = ...;
int maxStudentsPerMonth = ...;
int maxTotalPilots = ...;
int minTotalPilots = ...;
int maxOvertimePerRegularPilot = ...;
int overtimeCostPerTask = ...;
int costLimit = ...;

range Months = 1..nMonths;
range MonthsAfterFirst = 2..nMonths;

int regularTaskDemand[Months] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar int+ regularPilots[Months];
dvar int+ studentPilots[Months];
dvar int+ overtimeTasks[Months];
dvar int+ totalCost;

//-------------------------
// Objective: minimize total cost under the strict budget threshold
//-------------------------

minimize MinimumCost:
  totalCost;

//-------------------------
// Constraints
//-------------------------

subject to {
  // The initial workforce consists of the supplied regular pilots only.
  InitialRegularWorkforce:
    regularPilots[1] == initialRegularPilots;

  // After one training month, surviving trainees join the regular workforce.
  // These bounds encode floor((1 - attritionRate) * prior total pilots).
  forall(t in MonthsAfterFirst)
    RegularWorkforceAfterAttritionUpper:
      regularPilots[t]
      <= (1 - attritionRate)
          * (regularPilots[t-1] + studentPilots[t-1]);
  forall(t in MonthsAfterFirst)
    RegularWorkforceAfterAttritionLower:
      regularPilots[t]
      >= (1 - attritionRate)
          * (regularPilots[t-1] + studentPilots[t-1])
         - (1 - attritionRate);

  // Bound monthly recruitment and total employed pilots.
  forall(t in Months)
    StudentRecruitmentLimit:
      studentPilots[t] <= maxStudentsPerMonth;
  forall(t in Months)
    TotalWorkforceLowerBound:
      regularPilots[t] + studentPilots[t] >= minTotalPilots;
  forall(t in Months)
    TotalWorkforceUpperBound:
      regularPilots[t] + studentPilots[t] <= maxTotalPilots;

  // Overtime is capped per regular pilot; regular and student work both
  // contribute to completing the month's required task volume.
  forall(t in Months)
    OvertimeLimit:
      overtimeTasks[t]
      <= maxOvertimePerRegularPilot * regularPilots[t];
  forall(t in Months)
    MeetMonthlyTaskDemand:
      regularTaskCapacity * regularPilots[t]
      + studentTaskCapacity * studentPilots[t]
      + overtimeTasks[t] >= regularTaskDemand[t];

  // All costs and decision quantities are integer, so strict < costLimit
  // is represented exactly by <= costLimit - 1.
  TotalCostDefinition:
    totalCost
    == sum(t in Months)
         (regularMonthlySalary * regularPilots[t]
          + studentMonthlySalary * studentPilots[t]
          + overtimeCostPerTask * overtimeTasks[t]);
  StrictCostLimit:
    totalCost <= costLimit - 1;
}
