/*
Unweighted set-cover model.

Choose the fewest available sets so each item is covered at least once.
The benchmark identifies this as set cover; therefore coverage is modeled
as >= 1 rather than requiring exact partitioning.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nItems = ...;
int nSets = ...;

range Items = 1..nItems;
range Sets = 1..nSets;

int covers[Sets][Items] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean selectSet[Sets];

//-------------------------
// Objective: minimize the number of selected sets
//-------------------------

minimize NumberOfSelectedSets:
  sum(s in Sets) selectSet[s];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Every item must be covered by at least one selected set.
  forall(i in Items)
    CoverEveryItem:
      sum(s in Sets) covers[s][i] * selectSet[s] >= 1;
}
