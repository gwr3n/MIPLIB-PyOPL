/* Multi-mode generation commitment with policy-based operating logic. */
int nUnits = ...;
int nModes = ...;
int nPeriods = ...;
int nStages = ...;
int nStageVariables = ...;
int nRules = ...;
int nUnavailableWindows = ...;
int nOnlineTerms = ...;
int nStartTerms = ...;
int nStopTerms = ...;
int nStopStageTerms = ...;
int nStartStageTerms = ...;
int nStartupCostTerms = ...;
int nUnservedTerms = ...;
float unservedPenalty = ...;
range Units = 1..nUnits;
range Modes = 1..nModes;
range Periods = 1..nPeriods;
range Stages = 1..nStages;
range StageVariables = 1..nStageVariables;
range Rules = 1..nRules;
range UnavailableWindows = 1..nUnavailableWindows;
range OnlineTerms = 1..nOnlineTerms;
range StartTerms = 1..nStartTerms;
range StopTerms = 1..nStopTerms;
range StopStageTerms = 1..nStopStageTerms;
range StartStageTerms = 1..nStartStageTerms;
range StartupCostTerms = 1..nStartupCostTerms;
range UnservedTerms = 1..nUnservedTerms;
int modeUnit[Modes] = ...;
float modeMinimum[Modes] = ...;
float modeMaximum[Modes] = ...;
float modeMarginalCost[Modes] = ...;
float modeFixedCost[Modes] = ...;
int unavailableMode[UnavailableWindows] = ...;
int unavailabilityStart[UnavailableWindows] = ...;
int unavailabilityEnd[UnavailableWindows] = ...;
float ruleRhs[Rules] = ...;
int ruleTime[Rules] = ...;
int ruleSense[Rules] = ...;
float ruleGenCoefficient[Rules] = ...;
int ruleHasOnlineCapacity[Rules] = ...;
int onlineRule[OnlineTerms] = ...;
int onlineUnit[OnlineTerms] = ...;
int onlineTime[OnlineTerms] = ...;
float onlineCoefficient[OnlineTerms] = ...;
int startRule[StartTerms] = ...;
int startUnit[StartTerms] = ...;
int startTime[StartTerms] = ...;
float startCoefficient[StartTerms] = ...;
int stopRule[StopTerms] = ...;
int stopUnit[StopTerms] = ...;
int stopTime[StopTerms] = ...;
float stopCoefficient[StopTerms] = ...;
int stopStageRule[StopStageTerms] = ...;
int stopStageIndex[StopStageTerms] = ...;
float stopStageCoefficient[StopStageTerms] = ...;
int startStageRule[StartStageTerms] = ...;
int startStageIndex[StartStageTerms] = ...;
float startStageCoefficient[StartStageTerms] = ...;
int startupCostRule[StartupCostTerms] = ...;
int startupCostUnit[StartupCostTerms] = ...;
int startupCostTime[StartupCostTerms] = ...;
float startupCostCoefficient[StartupCostTerms] = ...;
int unservedRule[UnservedTerms] = ...;
int unservedTime[UnservedTerms] = ...;
float unservedCoefficient[UnservedTerms] = ...;
float startEventCost[Units][Periods] = ...;
float stopEventCost[Units][Periods] = ...;

dvar boolean online[Units][Periods];
dvar boolean modeOn[Modes][Periods];
dvar boolean start[Units][Periods];
dvar boolean stop[Units][Periods];
dvar boolean stopStage[StageVariables];
dvar boolean startStage[StageVariables];
dvar float+ generation[Modes][Periods];
dvar float+ startupCost[Units][Periods];
dvar float+ unserved[Periods];

minimize TotalOperatingCost:
    sum(m in Modes, t in Periods)
      (modeMarginalCost[m] * generation[m][t] + modeFixedCost[m] * modeOn[m][t])
  + sum(u in Units, t in Periods) startupCost[u][t]
  + sum(u in Units, t in Periods) startEventCost[u][t] * start[u][t]
  + sum(u in Units, t in Periods) stopEventCost[u][t] * stop[u][t]
  + unservedPenalty * sum(t in Periods) unserved[t];

subject to {
  // A unit is online exactly when one of its available modes is selected.
  forall(u in Units, t in Periods)
    OneOperatingMode:
      sum(m in Modes: modeUnit[m] == u) modeOn[m][t] == online[u][t];
  forall(m in Modes, t in Periods) {
    ModeOutputMaximum: generation[m][t] <= modeMaximum[m] * modeOn[m][t];
    ModeOutputMinimum: generation[m][t] >= modeMinimum[m] * modeOn[m][t];
  }

  // Suppress profiles during the specified unavailable windows.
  forall(q in UnavailableWindows, t in Periods: t >= unavailabilityStart[q] && t <= unavailabilityEnd[q])
    ModeUnavailable: modeOn[unavailableMode[q]][t] == 0;

  // Apply every explicit policy-term row plus implicit aggregate generation/reserve terms.
  forall(r in Rules: ruleSense[r] == 0)
    PolicyRuleLE:
      sum(q in OnlineTerms: onlineRule[q] == r)
        onlineCoefficient[q] * online[onlineUnit[q]][onlineTime[q]]
      + sum(q in StartTerms: startRule[q] == r)
        startCoefficient[q] * start[startUnit[q]][startTime[q]]
      + sum(q in StopTerms: stopRule[q] == r)
        stopCoefficient[q] * stop[stopUnit[q]][stopTime[q]]
      + sum(q in StopStageTerms: stopStageRule[q] == r)
        stopStageCoefficient[q] * stopStage[stopStageIndex[q]]
      + sum(q in StartStageTerms: startStageRule[q] == r)
        startStageCoefficient[q] * startStage[startStageIndex[q]]
      + sum(q in StartupCostTerms: startupCostRule[q] == r)
        startupCostCoefficient[q] * startupCost[startupCostUnit[q]][startupCostTime[q]]
      + sum(q in UnservedTerms: unservedRule[q] == r)
        unservedCoefficient[q] * unserved[unservedTime[q]]
      + ruleGenCoefficient[r] * sum(m in Modes) generation[m][ruleTime[r]]
      + ruleHasOnlineCapacity[r] * sum(m in Modes) modeMaximum[m] * modeOn[m][ruleTime[r]]
      <= ruleRhs[r];
  forall(r in Rules: ruleSense[r] == 1)
    PolicyRuleEQ:
      sum(q in OnlineTerms: onlineRule[q] == r)
        onlineCoefficient[q] * online[onlineUnit[q]][onlineTime[q]]
      + sum(q in StartTerms: startRule[q] == r)
        startCoefficient[q] * start[startUnit[q]][startTime[q]]
      + sum(q in StopTerms: stopRule[q] == r)
        stopCoefficient[q] * stop[stopUnit[q]][stopTime[q]]
      + sum(q in StopStageTerms: stopStageRule[q] == r)
        stopStageCoefficient[q] * stopStage[stopStageIndex[q]]
      + sum(q in StartStageTerms: startStageRule[q] == r)
        startStageCoefficient[q] * startStage[startStageIndex[q]]
      + sum(q in StartupCostTerms: startupCostRule[q] == r)
        startupCostCoefficient[q] * startupCost[startupCostUnit[q]][startupCostTime[q]]
      + sum(q in UnservedTerms: unservedRule[q] == r)
        unservedCoefficient[q] * unserved[unservedTime[q]]
      + ruleGenCoefficient[r] * sum(m in Modes) generation[m][ruleTime[r]]
      + ruleHasOnlineCapacity[r] * sum(m in Modes) modeMaximum[m] * modeOn[m][ruleTime[r]]
      == ruleRhs[r];
  forall(r in Rules: ruleSense[r] == 2)
    PolicyRuleGE:
      sum(q in OnlineTerms: onlineRule[q] == r)
        onlineCoefficient[q] * online[onlineUnit[q]][onlineTime[q]]
      + sum(q in StartTerms: startRule[q] == r)
        startCoefficient[q] * start[startUnit[q]][startTime[q]]
      + sum(q in StopTerms: stopRule[q] == r)
        stopCoefficient[q] * stop[stopUnit[q]][stopTime[q]]
      + sum(q in StopStageTerms: stopStageRule[q] == r)
        stopStageCoefficient[q] * stopStage[stopStageIndex[q]]
      + sum(q in StartStageTerms: startStageRule[q] == r)
        startStageCoefficient[q] * startStage[startStageIndex[q]]
      + sum(q in StartupCostTerms: startupCostRule[q] == r)
        startupCostCoefficient[q] * startupCost[startupCostUnit[q]][startupCostTime[q]]
      + sum(q in UnservedTerms: unservedRule[q] == r)
        unservedCoefficient[q] * unserved[unservedTime[q]]
      + ruleGenCoefficient[r] * sum(m in Modes) generation[m][ruleTime[r]]
      + ruleHasOnlineCapacity[r] * sum(m in Modes) modeMaximum[m] * modeOn[m][ruleTime[r]]
      >= ruleRhs[r];
}
