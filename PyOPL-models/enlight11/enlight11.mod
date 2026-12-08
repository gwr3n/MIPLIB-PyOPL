/*
EnLight toggle puzzle.

Each selected move toggles the center cell and its orthogonal neighbors.
For every cell, its initial ON state plus the number of selected moves
affecting it must be even, leaving the cell OFF. Minimize the number of
selected moves.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nCells = ...;
int nMoves = ...;

range Cells = 1..nCells;
range Moves = 1..nMoves;

int initialState[Cells] = ...;
int affects[Moves][Cells] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean selectMove[Moves];
dvar int+ togglePairs[Cells];

//-------------------------
// Objective: minimize the number of moves
//-------------------------

minimize TotalMoves:
  sum(m in Moves) selectMove[m];

//-------------------------
// Constraints
//-------------------------

subject to {
  // An OFF final state requires an even number of total toggles per cell.
  forall(c in Cells)
    EvenToggleParity:
      initialState[c]
        + sum(m in Moves) affects[m][c] * selectMove[m]
      == 2 * togglePairs[c];
}
