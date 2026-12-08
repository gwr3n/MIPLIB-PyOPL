/* Select unique media bundles and minimize unmet regional exposure. */
int nPackages = ...;
int nMarkets = ...;
float penaltyPerUnit = ...;
range Packages = 0..nPackages-1;
range Markets = 0..nMarkets-1;
float exposure[Packages][Markets] = ...;
float targetUnits[Markets] = ...;

dvar boolean buyPackage[Packages];
dvar int+ unmetExposure[Markets];

minimize TotalUnmetExposurePenalty:
  penaltyPerUnit * sum(m in Markets) unmetExposure[m];

subject to {
  // Deliver no more than each market target; unmetExposure records the exact shortfall.
  forall(m in Markets)
    ExposureTargetBalance:
      sum(p in Packages) exposure[p][m] * buyPackage[p] + unmetExposure[m]
      == targetUnits[m];
}
