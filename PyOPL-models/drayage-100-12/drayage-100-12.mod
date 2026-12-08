/*
One-to-one order/chassis assignment with event-time rule constraints.

Every order receives exactly one chassis and every chassis is used once.
Unlisted order/chassis pairs use the supplied baseline assignment cost.
Pair-time records encode alternative-chassis timing shifts relative to an
order's primary (same-ID) chassis; aggregate records bound event times using
the selected chassis assignments within the supplied order group.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nOrders = ...;
int nChassis = ...;
int nTimes = ...;
float baselineAssignmentCost = ...;
float pairTimeLinkBigM = ...;

range Orders = 0..nOrders-1;
range Chassis = 0..nChassis-1;
range Times = 0..nTimes-1;

float timeLower[Times] = ...;
float timeUpper[Times] = ...;

tuple AssignmentCost {
  int orderId;
  int chassisId;
  float cost;
};
{AssignmentCost} AssignmentCosts = ...;

{int} AggregateOrders = ...;

tuple PairTimeLinkRule {
  float rhs;
  int orderId;
  int chassisAlternative;
  int timeFrom;
  int timeTo;
  float fixedChoiceCoefficient;
};
{PairTimeLinkRule} PairTimeLinkRules = ...;

tuple ChassisTimeRule {
  int chassisId;
  int timeId;
  float assignmentCoefficient;
};
{ChassisTimeRule} ChassisTimeRules = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean assignOrder[Orders][Chassis];
dvar float eventTime[Times];

//-------------------------
// Objective: minimize total order/chassis assignment cost
//-------------------------

minimize TotalAssignmentCost:
    baselineAssignmentCost
      * sum(o in Orders, c in Chassis) assignOrder[o][c]
  + sum(cost in AssignmentCosts)
      cost.cost * assignOrder[cost.orderId][cost.chassisId];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Every order receives one chassis.
  forall(o in Orders)
    AssignOneChassisPerOrder:
      sum(c in Chassis) assignOrder[o][c] == 1;

  // Every available chassis is used by one order.
  forall(c in Chassis)
    UseEachChassisOnce:
      sum(o in Orders) assignOrder[o][c] == 1;

  // Keep each event timestamp within its supplied interval.
  forall(t in Times)
    EventTimeLowerBound:
      eventTime[t] >= timeLower[t];
  forall(t in Times)
    EventTimeUpperBound:
      eventTime[t] <= timeUpper[t];

  // When an alternative chassis is selected, enforce its required time gap.
  // The primary-chassis term and big-M relaxation reproduce the supplied
  // right-hand side: fixedChoiceCoefficient - pairTimeLinkBigM.
  forall(rule in PairTimeLinkRules)
    AlternativeChassisTiming:
      eventTime[rule.timeTo] - eventTime[rule.timeFrom]
      + rule.fixedChoiceCoefficient
          * assignOrder[rule.orderId][rule.orderId]
      - pairTimeLinkBigM
          * assignOrder[rule.orderId][rule.chassisAlternative]
      >= rule.rhs;

  // Apply the supplied aggregate-rule template over the referenced order
  // subset: event time plus assignment coefficient times chassis usage >= 0.
  forall(rule in ChassisTimeRules)
    ChassisUsageEventTime:
      eventTime[rule.timeId]
      + rule.assignmentCoefficient
          * sum(o in AggregateOrders)
              assignOrder[o][rule.chassisId]
      >= 0;
}
