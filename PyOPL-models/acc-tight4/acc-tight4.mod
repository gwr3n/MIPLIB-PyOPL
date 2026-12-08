/*
Multi-period channel schedule with headline, support, and directed promotions.

For each period/channel pair, choose exactly one action: headline, support, or
send one allowed promotion. Every directed promotion pair must meet its required
count. Promotion destinations must be support hosts in the same period, and a
channel may receive at most one promotion per period. Cadence rows apply their
specified B, AB, or Csum count to the listed arithmetic period window.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nPeriods = ...;
int nChannels = ...;
int nCadenceRules = ...;
int nParityRules = ...;

range Periods = 1..nPeriods;
range Channels = 1..nChannels;
range CadenceRules = 1..nCadenceRules;
range ParityRules = 1..nParityRules;

// Period IDs subject to even-period parity quotas.
{int} EvenPeriods = ...;

// Required headline count per channel and support-host count per period.
int headlineQuota[Channels] = ...;
int supportQuota[Periods] = ...;

// Required number of promotions from sender i to target j; zero means disallowed.
int requiredPromotions[Channels][Channels] = ...;

// Penalty for placing a headline on each period/channel pair.
float headlinePenalty[Periods][Channels] = ...;

// Cadence target codes: 1 = B, 2 = AB, 3 = Csum.
// Cadence sense codes: 1 = LE, 2 = GE.
int cadenceTarget[CadenceRules] = ...;
int cadenceSense[CadenceRules] = ...;
int cadenceChannel[CadenceRules] = ...;
int cadenceStart[CadenceRules] = ...;
int cadenceStep[CadenceRules] = ...;
int cadenceLength[CadenceRules] = ...;
float cadenceRhs[CadenceRules] = ...;

// Parity action codes: 1 = headline, 2 = support host.
int parityAction[ParityRules] = ...;
int parityChannel[ParityRules] = ...;
int parityRequired[ParityRules] = ...;

// Sparse expansion of each rule's arithmetic period window.
tuple CadenceWindowPeriod {
  int ruleId;
  int periodId;
};
{CadenceWindowPeriod} CadenceWindowPeriods = ...;

// Period pairs linking headline and reciprocal-promotion decisions.
tuple TimeLinkPair {
  int sourcePeriod;
  int destinationPeriod;
};
{TimeLinkPair} TimeLinkPairs = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean headline[Periods][Channels];
dvar boolean support[Periods][Channels];
dvar boolean promote[Periods][Channels][Channels];

//-------------------------
// Objective: minimize discouraged headline placements
//-------------------------

minimize HeadlinePenalty:
  sum(t in Periods, c in Channels)
    headlinePenalty[t][c] * headline[t][c];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Exactly one headline placement in each period.
  forall(t in Periods)
    OneHeadlinePerPeriod:
      sum(c in Channels) headline[t][c] == 1;

  // Meet each channel's total headline quota.
  forall(c in Channels)
    HeadlineQuota:
      sum(t in Periods) headline[t][c] == headlineQuota[c];

  // Meet the support-host quota in each period.
  forall(t in Periods)
    SupportQuota:
      sum(c in Channels) support[t][c] == supportQuota[t];

  // Each channel-period has exactly one action, including one outgoing
  // promotion to a different channel when promotion is selected.
  forall(t in Periods, c in Channels)
    ExactlyOneAction:
      headline[t][c] + support[t][c]
      + sum(j in Channels: j != c) promote[t][c][j] == 1;

  // A promotion is allowed only for a directed pair with positive requirement.
  forall(t in Periods, i in Channels, j in Channels:
           requiredPromotions[i][j] == 0)
    DisallowUnlistedPromotion:
      promote[t][i][j] == 0;

  // Meet the required total count for every directed pair.
  forall(i in Channels, j in Channels)
    RequiredPromotionCount:
      sum(t in Periods) promote[t][i][j] == requiredPromotions[i][j];

  // A promotion may arrive only at a support host, with at most one arrival.
  forall(t in Periods, i in Channels, j in Channels)
    PromotionRequiresSupport:
      promote[t][i][j] <= support[t][j];
  forall(t in Periods, j in Channels)
    IncomingPromotionLimit:
      sum(i in Channels) promote[t][i][j] <= 1;

  // B cadence: count support-host periods in each specified window.
  forall(r in CadenceRules:
           cadenceTarget[r] == 1 && cadenceSense[r] == 1)
    SupportCadenceUpper:
      sum(w in CadenceWindowPeriods: w.ruleId == r)
        support[w.periodId][cadenceChannel[r]]
      <= cadenceRhs[r];
  forall(r in CadenceRules:
           cadenceTarget[r] == 1 && cadenceSense[r] == 2)
    SupportCadenceLower:
      sum(w in CadenceWindowPeriods: w.ruleId == r)
        support[w.periodId][cadenceChannel[r]]
      >= cadenceRhs[r];

  // AB cadence: count periods when the channel is headline or support host.
  forall(r in CadenceRules:
           cadenceTarget[r] == 2 && cadenceSense[r] == 1)
    HeadlineOrSupportCadenceUpper:
      sum(w in CadenceWindowPeriods: w.ruleId == r)
        (headline[w.periodId][cadenceChannel[r]]
         + support[w.periodId][cadenceChannel[r]])
      <= cadenceRhs[r];
  forall(r in CadenceRules:
           cadenceTarget[r] == 2 && cadenceSense[r] == 2)
    HeadlineOrSupportCadenceLower:
      sum(w in CadenceWindowPeriods: w.ruleId == r)
        (headline[w.periodId][cadenceChannel[r]]
         + support[w.periodId][cadenceChannel[r]])
      >= cadenceRhs[r];

  // Csum cadence: count periods when the channel sends an outgoing promotion.
  forall(r in CadenceRules:
           cadenceTarget[r] == 3 && cadenceSense[r] == 1)
    PromotionCadenceUpper:
      sum(w in CadenceWindowPeriods, j in Channels: w.ruleId == r)
        promote[w.periodId][cadenceChannel[r]][j]
      <= cadenceRhs[r];
  forall(r in CadenceRules:
           cadenceTarget[r] == 3 && cadenceSense[r] == 2)
    PromotionCadenceLower:
      sum(w in CadenceWindowPeriods, j in Channels: w.ruleId == r)
        promote[w.periodId][cadenceChannel[r]][j]
      >= cadenceRhs[r];

  // Meet the required even-period count for each channel/action family.
  forall(r in ParityRules: parityAction[r] == 1)
    EvenPeriodHeadlineQuota:
      sum(t in EvenPeriods) headline[t][parityChannel[r]]
      == parityRequired[r];
  forall(r in ParityRules: parityAction[r] == 2)
    EvenPeriodSupportQuota:
      sum(t in EvenPeriods) support[t][parityChannel[r]]
      == parityRequired[r];

  // Coordinate headline and reciprocal-promotion decisions across paired periods.
  forall(pair in TimeLinkPairs, c in Channels)
    HeadlineTimeLink:
      headline[pair.sourcePeriod][c]
      <= headline[pair.destinationPeriod][c];
  forall(pair in TimeLinkPairs, i in Channels, j in Channels)
    ReciprocalPromotionTimeLink:
      promote[pair.sourcePeriod][i][j]
      <= promote[pair.destinationPeriod][j][i];
}
