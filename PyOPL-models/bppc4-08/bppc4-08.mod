/*
Restricted assignment with a minimax bin-weight objective.

Every item is assigned to exactly one permitted bin. Each supplied requirement
limits the total weight of its listed item-bin assignments by the common
standard weight h, which the model minimizes.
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
dvar float+ standardWeight;

//-------------------------
// Objective: minimize standard weight h
//-------------------------

minimize MinimumStandardWeight:
  standardWeight;

//-------------------------
// Constraints
//-------------------------

subject to {
  // Assign each item to exactly one permitted bin.
  forall(i in Items)
    OneBinPerItem:
      sum(b in AllowedBins[i]) assignment[i][b.binId] == 1;
  forall(p in ForbiddenAssignments)
    DisallowedAssignment:
      assignment[p.itemId][p.binId] == 0;

  // Enforce each supplied weighted item-bin requirement.
  forall(k in Requirements)
    RequirementWeight:
      sum(p in RequirementMembers[k])
        itemWeight[p.itemId] * assignment[p.itemId][p.binId]
      <= standardWeight;
}
