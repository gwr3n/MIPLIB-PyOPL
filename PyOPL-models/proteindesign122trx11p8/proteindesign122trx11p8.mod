/* Minimum-energy molecular redesign with compatible local and pair states. */
int nSites = ...;
int nPairs = ...;
int nSiteOptions = ...;
int nPairOptions = ...;
range Sites = 1..nSites;
range Pairs = 1..nPairs;
range SiteOptions = 1..nSiteOptions;
range PairOptions = 1..nPairOptions;
int siteOfOption[SiteOptions] = ...;
float siteEnergy[SiteOptions] = ...;
int pairOfOption[PairOptions] = ...;
int leftSiteOption[PairOptions] = ...;
int rightSiteOption[PairOptions] = ...;
float pairEnergy[PairOptions] = ...;

dvar boolean chooseSiteOption[SiteOptions];
dvar boolean choosePairOption[PairOptions];

minimize TotalStabilityEnergy:
    sum(o in SiteOptions) siteEnergy[o] * chooseSiteOption[o]
  + sum(o in PairOptions) pairEnergy[o] * choosePairOption[o];

subject to {
  // Exactly one local signature is selected for each site.
  forall(s in Sites)
    ChooseOneSiteOption:
      sum(o in SiteOptions: siteOfOption[o] == s) chooseSiteOption[o] == 1;

  // Exactly one interaction record is selected for each pair.
  forall(p in Pairs)
    ChooseOnePairOption:
      sum(o in PairOptions: pairOfOption[o] == p) choosePairOption[o] == 1;

  // An interaction is selectable only when both endpoint signatures match.
  forall(o in PairOptions) {
    MatchLeftEndpoint:
      choosePairOption[o] <= chooseSiteOption[leftSiteOption[o]];
    MatchRightEndpoint:
      choosePairOption[o] <= chooseSiteOption[rightSiteOption[o]];
  }
}
