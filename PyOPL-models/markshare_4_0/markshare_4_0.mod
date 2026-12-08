/* Binary assortment selection minimizing unmet market targets. */
int nProducts = ...;
int nMarkets = ...;
range Products = 1..nProducts;
range Markets = 1..nMarkets;
float contribution[Products][Markets] = ...;
float targetLevel[Markets] = ...;

dvar boolean selectProduct[Products];
dvar float+ shortfall[Markets];

minimize TotalTargetShortfall:
  sum(m in Markets) shortfall[m];

subject to {
  // Record only under-target performance; excess contribution is allowed.
  forall(m in Markets)
    MeetOrShortfallTarget:
      sum(p in Products) contribution[p][m] * selectProduct[p] + shortfall[m]
      >= targetLevel[m];
}
