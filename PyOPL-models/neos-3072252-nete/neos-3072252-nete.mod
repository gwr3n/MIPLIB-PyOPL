/* Minimum-generation schedule with a limited number of output changes. */
int nPeriods = ...;
int maxChanges = ...;
float maxPower = ...;
range Periods = 1..nPeriods;
range ChangePeriods = 2..nPeriods;
float minimumDemand[Periods] = ...;

dvar float+ generation[Periods];
dvar boolean changeOutput[ChangePeriods];

minimize TotalGeneration:
  sum(t in Periods) generation[t];

subject to {
  // Meet demand and stay within nameplate capacity in every period.
  forall(t in Periods) {
    MeetDemand: generation[t] >= minimumDemand[t];
    MaximumCapacity: generation[t] <= maxPower;
  }

  // If no change is selected, consecutive period outputs must be equal.
  forall(t in ChangePeriods) {
    RampUpLink:
      generation[t] - generation[t-1] <= maxPower * changeOutput[t];
    RampDownLink:
      generation[t-1] - generation[t] <= maxPower * changeOutput[t];
  }

  TotalChangeLimit:
    sum(t in ChangePeriods) changeOutput[t] <= maxChanges;
}
