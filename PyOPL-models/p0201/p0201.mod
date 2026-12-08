/* Alternating-cluster state transitions with inventory-backed cumulative demand. */
int nShifts = ...;
int nStates = ...;
int nProducts = ...;
int nCheckpoints = ...;
int maxInitialInventory = ...;
int demandAmount = ...;
range Shifts = 1..nShifts;
range States = 0..nStates-1;
range Products = 1..nProducts;
range Checkpoints = 1..nCheckpoints;
float transitionCost[Shifts][States][States] = ...;
float initialInventoryCost[Products] = ...;
int productionRate[Products] = ...;

dvar boolean chooseTransition[Shifts][States][States];
dvar int+ initialInventory[Products];

minimize TotalOperatingCost:
    sum(t in Shifts) sum(i in States) sum(o in States)
      transitionCost[t][i][o] * chooseTransition[t][i][o]
  + sum(p in Products) initialInventoryCost[p] * initialInventory[p];

subject to {
  // Choose exactly one entry/exit state transition in every interval.
  forall(t in Shifts)
    OneTransitionPerShift:
      sum(i in States) sum(o in States) chooseTransition[t][i][o] == 1;

  // The exit state persists until that same cluster's next activation (t+2).
  forall(t in Shifts, s in States: t <= nShifts-2)
    SameClusterStateContinuity:
      sum(i in States) chooseTransition[t][i][s]
      == sum(o in States) chooseTransition[t+2][s][o];

  // Initial reserve is integer and capped for each asset class.
  forall(p in Products)
    InitialInventoryLimit:
      initialInventory[p] <= maxInitialInventory;

  // At each even-period checkpoint, cumulative production plus reserve meets demand.
  forall(p in Products, c in Checkpoints)
    CumulativeAssetRequirement:
      initialInventory[p]
      + productionRate[p]
        * sum(t in Shifts: t <= 2*c) sum(i in States)
            chooseTransition[t][i][p-1]
      >= demandAmount * c;
}
