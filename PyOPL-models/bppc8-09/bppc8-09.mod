/*
Restricted truck assignment with a minimax road-segment load objective.

Every shipment is assigned to exactly one compatible truck. Each road segment
limits the weight of its listed shipment/truck assignments by the common
maximum load, which the model minimizes. The supplied tables contain no
per-truck heavy-duty mapping or per-segment capacity values.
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
dvar float+ maximumRoadLoad;

//-------------------------
// Objective: minimize maximum road-segment load
//-------------------------

minimize MinimumRoadCongestion:
  maximumRoadLoad;

//-------------------------
// Constraints
//-------------------------

subject to {
  // Assign each shipment to exactly one compatible truck.
  forall(i in Items)
    OneTruckPerShipment:
      sum(b in AllowedBins[i]) assignment[i][b.binId] == 1;
  forall(p in ForbiddenAssignments)
    IncompatibleTruck:
      assignment[p.itemId][p.binId] == 0;

  // Bound the shipment weight on each supplied road-segment assignment set.
  forall(k in Requirements)
    RoadSegmentLoad:
      sum(p in RequirementMembers[k])
        itemWeight[p.itemId] * assignment[p.itemId][p.binId]
      <= maximumRoadLoad;
}
