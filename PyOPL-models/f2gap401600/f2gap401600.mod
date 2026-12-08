/*
Binary raw-material selection for chemical-indicator coverage.

Select each available material at most once, minimizing procurement cost.
Each indicator's signed efficacy contribution must meet its supplied
threshold. Negative material costs and negative efficacy values are retained.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nMaterials = ...;
int nIndicators = ...;

range Materials = 0..nMaterials-1;
range Indicators = 0..nIndicators-1;

float materialCost[Materials] = ...;
int efficacy[Materials][Indicators] = ...;
int requiredEfficacy[Indicators] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean selectMaterial[Materials];

//-------------------------
// Objective: minimize total procurement cost
//-------------------------

minimize TotalProcurementCost:
  sum(m in Materials) materialCost[m] * selectMaterial[m];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Meet the signed efficacy threshold for every chemical indicator.
  forall(i in Indicators)
    MeetIndicatorThreshold:
      sum(m in Materials) efficacy[m][i] * selectMaterial[m]
      >= requiredEfficacy[i];
}
