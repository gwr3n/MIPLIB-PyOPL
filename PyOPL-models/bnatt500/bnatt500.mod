/*
Fixed-point search for a Boolean network.

Each node's next state is determined by the truth table for its three input
nodes. A stable configuration requires every current state to equal its
computed next state.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nNodes = ...;
range Nodes = 1..nNodes;
range Patterns = 0..7;

int inputJ[Nodes] = ...;
int inputK[Nodes] = ...;
int inputL[Nodes] = ...;

tuple UpdatePattern {
  int patternId;
  int expectedJ;
  int expectedK;
  int expectedL;
  int activates;
};
{UpdatePattern} UpdatePatterns[Nodes] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean state[Nodes];
dvar boolean patternMatch[Nodes][Patterns];

//-------------------------
// Objective: minimize the first node's active state
//-------------------------

minimize FirstNodeActivation:
  state[1];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Match each truth-table pattern to the three current input states.
  forall(i in Nodes, p in UpdatePatterns[i])
    PatternMatchesJ:
      patternMatch[i][p.patternId]
      <= 1 - p.expectedJ
         + (2 * p.expectedJ - 1) * state[inputJ[i]];
  forall(i in Nodes, p in UpdatePatterns[i])
    PatternMatchesK:
      patternMatch[i][p.patternId]
      <= 1 - p.expectedK
         + (2 * p.expectedK - 1) * state[inputK[i]];
  forall(i in Nodes, p in UpdatePatterns[i])
    PatternMatchesL:
      patternMatch[i][p.patternId]
      <= 1 - p.expectedL
         + (2 * p.expectedL - 1) * state[inputL[i]];
  forall(i in Nodes, p in UpdatePatterns[i])
    PatternConjunction:
      patternMatch[i][p.patternId]
      >= (1 - p.expectedJ
          + (2 * p.expectedJ - 1) * state[inputJ[i]])
         + (1 - p.expectedK
            + (2 * p.expectedK - 1) * state[inputK[i]])
         + (1 - p.expectedL
            + (2 * p.expectedL - 1) * state[inputL[i]])
         - 2;

  // Inactive truth-table rows cannot match; the matching active row defines
  // the node's next state.
  forall(i in Nodes, p in UpdatePatterns[i])
    InactivePattern:
      patternMatch[i][p.patternId] <= p.activates;
  forall(i in Nodes)
    StableState:
      state[i]
      == sum(p in UpdatePatterns[i]) patternMatch[i][p.patternId];
}
