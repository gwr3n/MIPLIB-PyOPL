/*
Secure-lab assignment for researchers with overlapping project memberships.

Each researcher may be assigned to at most one secure lab or remain in the
Public Hall. For each project group, all researchers assigned to secure labs
must use the same lab; the remaining group members may stay in the hall.
*/

//-------------------------
// Dimensions and membership data
//-------------------------

int nResearchers = ...;
int nGroups = ...;
int nLabs = ...;
int labCapacity = ...;

range Researchers = 0..nResearchers-1;
range Groups = 0..nGroups-1;
range Labs = 1..nLabs;

tuple GroupMembership {
  int groupId;
  int researcherId;
};
{GroupMembership} GroupMemberships = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean assignResearcher[Researchers][Labs];
dvar boolean groupLab[Groups][Labs];

//-------------------------
// Objective: maximize secure-lab assignments
//-------------------------

maximize MaximumSecureAssignments:
  sum(r in Researchers, l in Labs) assignResearcher[r][l];

//-------------------------
// Constraints
//-------------------------

subject to {
  // A researcher may occupy at most one secure lab.
  forall(r in Researchers)
    AtMostOneLabPerResearcher:
      sum(l in Labs) assignResearcher[r][l] <= 1;

  // Respect each secure lab's capacity.
  forall(l in Labs)
    LabCapacityLimit:
      sum(r in Researchers) assignResearcher[r][l] <= labCapacity;

  // Each project group may designate at most one secure lab.
  forall(g in Groups)
    OneLabPerGroup:
      sum(l in Labs) groupLab[g][l] <= 1;

  // Researchers from a group can use only its designated secure lab.
  forall(m in GroupMemberships, l in Labs)
    GroupLabConsistency:
      assignResearcher[m.researcherId][l] <= groupLab[m.groupId][l];
}
