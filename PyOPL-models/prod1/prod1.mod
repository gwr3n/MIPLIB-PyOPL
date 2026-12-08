/* Select exactly one alternative per subsystem; maximize compliant KPI tests. */
int nOptions = ...;
int nSubsystems = ...;
int nTests = ...;
range Options = 1..nOptions;
range Subsystems = 1..nSubsystems;
range Tests = 1..nTests;
int subsystemOfOption[Options] = ...;
float testCoefficient[Tests][Options] = ...;
float threshold[Tests] = ...;
float testBigM[Tests] = ...;

dvar boolean chooseOption[Options];
dvar boolean compliant[Tests];

maximize NumberOfCompliantTests:
  sum(t in Tests) compliant[t];

subject to {
  // Choose precisely one design alternative for every subsystem.
  forall(s in Subsystems)
    ChooseOneOption:
      sum(o in Options: subsystemOfOption[o] == s) chooseOption[o] == 1;

  // A test may be counted compliant only if its weighted score meets threshold.
  forall(t in Tests)
    KPIThreshold:
      sum(o in Options) testCoefficient[t][o] * chooseOption[o]
      >= threshold[t] - testBigM[t] * (1 - compliant[t]);
}
