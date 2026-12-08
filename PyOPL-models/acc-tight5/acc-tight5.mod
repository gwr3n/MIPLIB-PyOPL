/*
Binary option selection with exact-choice groups, implications, and caps.

Select one option from each choice group. Selecting the source of an implication
requires selecting its destination. Each capped group bounds the number of its
member options selected according to its supplied LE, GE, or EQ sense.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nOptions = ...;
int nChoiceGroups = ...;
int nImplications = ...;
int nCapGroups = ...;

range Options = 1..nOptions;
range ChoiceGroups = 1..nChoiceGroups;
range Implications = 1..nImplications;
range CapGroups = 1..nCapGroups;

// Objective penalty for selecting each option.
float objectivePenalty[Options] = ...;

// Cap sense codes: 1 = LE, 2 = GE, 3 = EQ.
int capSense[CapGroups] = ...;
float capRhs[CapGroups] = ...;

// Sparse membership and implication relations.
tuple ChoiceMembership {
  int groupId;
  int optionId;
};
{ChoiceMembership} ChoiceMembers = ...;

tuple ImplicationEdge {
  int fromOptionId;
  int toOptionId;
};
{ImplicationEdge} ImplicationEdges = ...;

tuple CapMembership {
  int capGroupId;
  int optionId;
};
{CapMembership} CapMembers = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean selectOption[Options];

//-------------------------
// Objective: minimize selection penalties
//-------------------------

minimize TotalPenalty:
  sum(o in Options) objectivePenalty[o] * selectOption[o];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Select exactly one option in every decision slot.
  forall(g in ChoiceGroups)
    ExactlyOneChoice:
      sum(member in ChoiceMembers: member.groupId == g)
        selectOption[member.optionId] == 1;

  // Selecting a prerequisite option requires its linked option.
  forall(edge in ImplicationEdges)
    Implication:
      selectOption[edge.fromOptionId] <= selectOption[edge.toOptionId];

  // Apply every upper, lower, and equality cap.
  forall(g in CapGroups: capSense[g] == 1)
    CapUpper:
      sum(member in CapMembers: member.capGroupId == g)
        selectOption[member.optionId] <= capRhs[g];
  forall(g in CapGroups: capSense[g] == 2)
    CapLower:
      sum(member in CapMembers: member.capGroupId == g)
        selectOption[member.optionId] >= capRhs[g];
  forall(g in CapGroups: capSense[g] == 3)
    CapEquality:
      sum(member in CapMembers: member.capGroupId == g)
        selectOption[member.optionId] == capRhs[g];
}
