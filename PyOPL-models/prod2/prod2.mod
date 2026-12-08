/* Select one asset per sector and maximize compliant scenarios. */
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
dvar boolean resilient[Tests];

maximize NumberOfResilientScenarios:
  sum(t in Tests) resilient[t];

subject to {
  // Choose exactly one candidate asset from every sector.
  forall(s in Subsystems)
    ChooseOneAsset:
      sum(o in Options: subsystemOfOption[o] == s) chooseOption[o] == 1;

  // Count a scenario as resilient only when its portfolio return meets target.
  forall(t in Tests)
    ScenarioThreshold:
      sum(o in Options) testCoefficient[t][o] * chooseOption[o]
      >= threshold[t] - testBigM[t] * (1 - resilient[t]);
}
