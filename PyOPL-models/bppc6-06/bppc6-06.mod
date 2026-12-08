/*
Restricted server assignment with a minimax power-phase objective.

Every virtual machine is assigned to exactly one compatible server. Each
phase limits the power consumption of its listed virtual-machine/server
assignments by the common maximum phase load, which the model minimizes.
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
dvar float+ maximumPhaseLoad;

//-------------------------
// Objective: minimize maximum phase load
//-------------------------

minimize MinimumPhaseCongestion:
  maximumPhaseLoad;

//-------------------------
// Constraints
//-------------------------

subject to {
  // Assign each virtual machine to exactly one compatible server.
  forall(i in Items)
    OneServerPerVM:
      sum(b in AllowedBins[i]) assignment[i][b.binId] == 1;
  forall(p in ForbiddenAssignments)
    IncompatibleServer:
      assignment[p.itemId][p.binId] == 0;

  // Bound the power total for every supplied phase.
  forall(k in Requirements)
    PhasePowerLoad:
      sum(p in RequirementMembers[k])
        itemWeight[p.itemId] * assignment[p.itemId][p.binId]
      <= maximumPhaseLoad;
}
