/* Minimum-cardinality hangar cover with an investment-count interval. */
int nLocations = ...;
int nHangars = ...;
float minimumInvestment = ...;
float maximumInvestment = ...;
range Locations = 1..nLocations;
range Hangars = 1..nHangars;
int canCover[Locations][Hangars] = ...;

dvar boolean activeHangar[Hangars];

minimize TotalInvestment:
  sum(h in Hangars) activeHangar[h];

subject to {
  // Cover every surveillance location with at least one eligible hangar.
  forall(i in Locations)
    LocationCoverage:
      sum(h in Hangars: canCover[i][h] == 1) activeHangar[h] >= 1;

  // Respect the minimum and maximum total investment volume.
  sum(h in Hangars) activeHangar[h] >= minimumInvestment;
  sum(h in Hangars) activeHangar[h] <= maximumInvestment;
}
