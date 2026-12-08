/*
Binary financial-product selection for risk-exposure coverage.

Select each available product at most once, minimizing total holding cost.
Each exposure's signed coverage contribution must meet its supplied
threshold. Negative product costs and negative coverage values are retained.
The annual-income and yield statements have no corresponding constraint or
return data in the supplied tables.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nProducts = ...;
int nExposures = ...;

range Products = 0..nProducts-1;
range Exposures = 0..nExposures-1;

float holdingCost[Products] = ...;
int coverage[Products][Exposures] = ...;
int requiredCoverage[Exposures] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean selectProduct[Products];

//-------------------------
// Objective: minimize total holding cost
//-------------------------

minimize TotalHoldingCost:
  sum(p in Products) holdingCost[p] * selectProduct[p];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Meet the signed coverage threshold for every risk exposure.
  forall(e in Exposures)
    MeetExposureThreshold:
      sum(p in Products) coverage[p][e] * selectProduct[p]
      >= requiredCoverage[e];
}
