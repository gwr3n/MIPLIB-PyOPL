/* CHP unit commitment with policy-generated constraints and USD reporting. */
int nUnits = ...;
int nPeriods = ...;
int nStages = ...;
int nStageVariables = ...;
int nRules = ...;
int nCostSegments = ...;
int nOnlineTerms = ...;
int nStartTerms = ...;
int nStopTerms = ...;
int nStopStageTerms = ...;
int nStartStageTerms = ...;
int nStartupCostTerms = ...;
int nUnservedTerms = ...;
float currencyConversionRate = ...;
float unservedPenalty = ...;
range Units = 1..nUnits;
range Periods = 1..nPeriods;
range Stages = 1..nStages;
range StageVariables = 1..nStageVariables;
range Rules = 1..nRules;
range CostSegments = 1..nCostSegments;
range OnlineTerms = 1..nOnlineTerms;
range StartTerms = 1..nStartTerms;
range StopTerms = 1..nStopTerms;
range StopStageTerms = 1..nStopStageTerms;
range StartStageTerms = 1..nStartStageTerms;
range StartupCostTerms = 1..nStartupCostTerms;
range UnservedTerms = 1..nUnservedTerms;
float minOutput[Units] = ...;
float maxOutput[Units] = ...;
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
int costUnit[CostSegments] = ...;
int costTime[CostSegments] = ...;
float costSlope[CostSegments] = ...;
float costIntercept[CostSegments] = ...;
float startEventCost[Units][Periods] = ...;
float stopEventCost[Units][Periods] = ...;

dvar boolean online[Units][Periods];
dvar boolean start[Units][Periods];
dvar boolean stop[Units][Periods];
dvar boolean stopStage[StageVariables];
dvar boolean startStage[StageVariables];
dvar float+ generation[Units][Periods];
dvar float+ startupCost[Units][Periods];
dvar float+ unserved[Periods];
dvar float+ operatingCost[Units][Periods];

minimize TotalCostUSD:
  currencyConversionRate * (
      sum(u in Units, t in Periods) operatingCost[u][t]
    + sum(u in Units, t in Periods) startupCost[u][t]
    + sum(u in Units, t in Periods) startEventCost[u][t] * start[u][t]
    + sum(u in Units, t in Periods) stopEventCost[u][t] * stop[u][t]
    + unservedPenalty * sum(t in Periods) unserved[t]
  );

subject to {
  // Unit output is zero while offline and otherwise stays within its mode limits.
  forall(u in Units, t in Periods) {
    GenerationMaximum: generation[u][t] <= maxOutput[u] * online[u][t];
    GenerationMinimum: generation[u][t] >= minOutput[u] * online[u][t];
  }

  // Each operating-cost segment supplies an epigraph inequality.
  forall(q in CostSegments)
    PiecewiseOperatingCost:
      operatingCost[costUnit[q]][costTime[q]]
      >= costSlope[q] * generation[costUnit[q]][costTime[q]]
        + costIntercept[q] * online[costUnit[q]][costTime[q]];

  // Apply all rule-table terms and implicit generation/capacity terms.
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
      + ruleGenCoefficient[r] * sum(u in Units) generation[u][ruleTime[r]]
      + ruleHasOnlineCapacity[r] * sum(u in Units) maxOutput[u] * online[u][ruleTime[r]]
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
      + ruleGenCoefficient[r] * sum(u in Units) generation[u][ruleTime[r]]
      + ruleHasOnlineCapacity[r] * sum(u in Units) maxOutput[u] * online[u][ruleTime[r]]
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
      + ruleGenCoefficient[r] * sum(u in Units) generation[u][ruleTime[r]]
      + ruleHasOnlineCapacity[r] * sum(u in Units) maxOutput[u] * online[u][ruleTime[r]]
      >= ruleRhs[r];
}
