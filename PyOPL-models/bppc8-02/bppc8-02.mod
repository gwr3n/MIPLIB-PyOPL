/*
Restricted machine assignment with a minimax exhaust-heat objective.

Every work order is assigned to exactly one compatible machine. Each exhaust
main limits the heat contribution of its listed work-order/machine assignments
by the common maximum load, which the model minimizes. The supplied tables do
not associate processing durations with assignments, so the narrative's
operating-days parameter is not applied to heat loads.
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
dvar float+ maximumHeatLoad;

//-------------------------
// Objective: minimize maximum exhaust-main heat load
//-------------------------

minimize MinimumHeatCongestion:
  maximumHeatLoad;

//-------------------------
// Constraints
//-------------------------

subject to {
  // Assign each work order to exactly one compatible machine.
  forall(i in Items)
    OneMachinePerOrder:
      sum(b in AllowedBins[i]) assignment[i][b.binId] == 1;
  forall(p in ForbiddenAssignments)
    IncompatibleMachine:
      assignment[p.itemId][p.binId] == 0;

  // Bound the heat load for each supplied exhaust-main assignment set.
  forall(k in Requirements)
    ExhaustMainHeat:
      sum(p in RequirementMembers[k])
        itemWeight[p.itemId] * assignment[p.itemId][p.binId]
      <= maximumHeatLoad;
}
