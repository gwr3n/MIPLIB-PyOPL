/* Minimum set partitioning over the supplied integer universe. */
int nSets = ...;
int nIntegers = ...;
range Sets = 1..nSets;
range Integers = 1..nIntegers;
int incidence[Sets][Integers] = ...;

dvar boolean selectSet[Sets];

minimize MinimumNumberOfSets:
  sum(s in Sets) selectSet[s];

subject to {
  // Every integer is covered by exactly one selected set.
  forall(i in Integers)
    CoverEachIntegerExactlyOnce:
      sum(s in Sets) incidence[s][i] * selectSet[s] == 1;
}
