/*
Multi-period forestry harvest scheduling.

Choose harvest/reserve status independently for each supplied unit-period.
Maximize revenue while respecting mutually exclusive activity groups,
period-to-period volume limits for batch indices 2 through T-1, and
nonnegative net impact for each ecological metric.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nUnits = ...;
int nPeriods = ...;
int nConflictGroups = ...;
int nEcologyMetrics = ...;
float minVolumeRatio = ...;
float maxVolumeRatio = ...;

range Units = 0..nUnits-1;
range Periods = 0..nPeriods-1;
range SmoothingBatches = 2..nPeriods-1;
range ConflictGroups = 1..nConflictGroups;
range EcologyMetrics = 1..nEcologyMetrics;

float revenue[Units][Periods] = ...;
float harvestVolume[Units][Periods] = ...;

tuple HarvestActivity {
  int unit;
  int period;
};
{HarvestActivity} ConflictActivities[ConflictGroups] = ...;

tuple EcologyImpact {
  float impact;
  int unit;
  int period;
};
{EcologyImpact} EcologyImpacts[EcologyMetrics] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean harvest[Units][Periods];

//-------------------------
// Objective: maximize total harvest revenue
//-------------------------

maximize TotalHarvestRevenue:
  sum(u in Units, t in Periods) revenue[u][t] * harvest[u][t];

//-------------------------
// Constraints
//-------------------------

subject to {
  // At most one listed activity in each operational conflict group.
  forall(g in ConflictGroups)
    MutuallyExclusiveActivities:
      sum(activity in ConflictActivities[g])
        harvest[activity.unit][activity.period] <= 1;

  // Smooth total harvest volume over the specified intermediate batches.
  forall(t in SmoothingBatches)
    HarvestVolumeLowerTransition:
      sum(u in Units) harvestVolume[u][t] * harvest[u][t]
      >= minVolumeRatio
          * sum(u in Units) harvestVolume[u][t-1] * harvest[u][t-1];
  forall(t in SmoothingBatches)
    HarvestVolumeUpperTransition:
      sum(u in Units) harvestVolume[u][t] * harvest[u][t]
      <= maxVolumeRatio
          * sum(u in Units) harvestVolume[u][t-1] * harvest[u][t-1];

  // Each ecological metric must have nonnegative net impact.
  forall(k in EcologyMetrics)
    EcologicalLossGainBalance:
      sum(effect in EcologyImpacts[k])
        effect.impact * harvest[effect.unit][effect.period] >= 0;
}
