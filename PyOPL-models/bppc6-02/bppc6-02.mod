/*
Restricted apron assignment with a minimax area-passenger objective.

Every flight is assigned to exactly one apron allowed by the aircraft
compatibility table. Each area limits the passenger total of its listed
flight-apron assignments by the common bottleneck value, which the model
minimizes.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nItems = ...;
int nBins = ...;
int nRequirements = ...;

range Items = 1..nItems;
range Bins = 1..nBins;
range Requirements = 1..nRequirements;

float itemWeight[Items] = ...;

tuple BinMember {
  int binId;
};
tuple AssignmentPair {
  int itemId;
  int binId;
};

{BinMember} AllowedBins[Items] = ...;
{AssignmentPair} ForbiddenAssignments = ...;
{AssignmentPair} RequirementMembers[Requirements] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean assignment[Items][Bins];
dvar float+ maximumAreaFlow;

//-------------------------
// Objective: minimize maximum area passenger flow
//-------------------------

minimize MinimumAreaCongestion:
  maximumAreaFlow;

//-------------------------
// Constraints
//-------------------------

subject to {
  // Assign each flight to exactly one compatible apron.
  forall(i in Items)
    OneApronPerFlight:
      sum(b in AllowedBins[i]) assignment[i][b.binId] == 1;
  forall(p in ForbiddenAssignments)
    IncompatibleApron:
      assignment[p.itemId][p.binId] == 0;

  // Bound passenger totals through each area-specific assignment set.
  forall(k in Requirements)
    AreaPassengerFlow:
      sum(p in RequirementMembers[k])
        itemWeight[p.itemId] * assignment[p.itemId][p.binId]
      <= maximumAreaFlow;
}
