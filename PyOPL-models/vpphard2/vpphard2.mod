/* Vehicle relocation with exact unit, quota, target, balance, and window rules. */
int nLocations = ...;
int nWaves = ...;
int nUnits = ...;
int nOptions = ...;
int nPools = ...;
int nBalanceRules = ...;
int nWindows = ...;
int nOptionWindowTerms = ...;
range Locations = 0..nLocations-1;
range Waves = 0..nWaves-1;
range Units = 0..nUnits-1;
range Options = 1..nOptions;
range Pools = 1..nPools;
range BalanceRules = 1..nBalanceRules;
range Windows = 1..nWindows;
range OptionWindowTerms = 1..nOptionWindowTerms;
int unitStart[Units] = ...;
int requiredUnits[Locations] = ...;
int optionUnit[Options] = ...;
int optionDestination[Options] = ...;
int optionWave[Options] = ...;
int optionPool[Options] = ...;
int quotaSize[Pools] = ...;
int balanceLocation[BalanceRules] = ...;
int balanceWave[BalanceRules] = ...;
int windowBaseCapacity[Windows] = ...;
float windowOpenCost[Windows] = ...;
int optionWindowOption[OptionWindowTerms] = ...;
int optionWindow[OptionWindowTerms] = ...;
int optionWindowUseCount[OptionWindowTerms] = ...;

dvar boolean selectOption[Options];
dvar boolean openWindow[Windows];

minimize TotalWindowOpeningCost:
  sum(w in Windows) windowOpenCost[w] * openWindow[w];

subject to {
  // Every vehicle selects exactly one admissible relocation option.
  forall(u in Units)
    OneOptionPerUnit:
      sum(o in Options: optionUnit[o] == u) selectOption[o] == 1;

  // Satisfy exact resource-pool quotas and morning location targets.
  forall(p in Pools)
    ExactPoolQuota:
      sum(o in Options: optionPool[o] == p) selectOption[o] == quotaSize[p];
  forall(l in Locations)
    MorningTarget:
      sum(o in Options: optionDestination[o] == l) selectOption[o] == requiredUnits[l];

  // Exchange-only hubs balance arrivals and departures within each marked wave.
  forall(r in BalanceRules)
    ExchangeOnlyBalance:
      sum(o in Options: optionDestination[o] == balanceLocation[r]
                         && optionWave[o] == balanceWave[r]) selectOption[o]
      - sum(o in Options: unitStart[optionUnit[o]] == balanceLocation[r]
                         && optionWave[o] == balanceWave[r]) selectOption[o]
      == 0;

  // Selected options consume one unit for every associated operational step.
  // Opening a window adds exactly one unit to its baseline capacity.
  forall(w in Windows)
    OperationalWindowCapacity:
      sum(q in OptionWindowTerms: optionWindow[q] == w)
        optionWindowUseCount[q] * selectOption[optionWindowOption[q]]
      <= windowBaseCapacity[w] + openWindow[w];
}
