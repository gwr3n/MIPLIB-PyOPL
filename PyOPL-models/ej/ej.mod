/*
Integer load matching for a single generator type.

Choose a positive integer number of generators and nonnegative integer
counts of the two load classes so that supplied and consumed power match
exactly. Minimize the generator count. The phase-lead and reactive-power
factor statements have no associated decision variables or constraints in
the supplied instance, so they do not alter this active-power balance model.
*/

//-------------------------
// Input data
//-------------------------

int generatorPower = ...;
int betaLoadPower = ...;
int gammaLoadPower = ...;

//-------------------------
// Decision variables
//-------------------------

dvar int+ generatorCount;
dvar int+ betaUnitCount;
dvar int+ gammaUnitCount;

//-------------------------
// Objective: minimize the number of generators
//-------------------------

minimize GeneratorCount:
  generatorCount;

//-------------------------
// Constraints
//-------------------------

subject to {
  // At least one generator must be active.
  PositiveGeneratorCount:
    generatorCount >= 1;

  // Static load equilibrium requires exact equality of active power.
  StaticLoadEquilibrium:
    generatorPower * generatorCount
      == betaLoadPower * betaUnitCount
       + gammaLoadPower * gammaUnitCount;
}
