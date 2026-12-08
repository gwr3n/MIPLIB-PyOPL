/* Minimum-cardinality set partitioning over the integer universe. */
int nSets = ...;
int nIntegers = ...;
range Sets = 1..nSets;
range Integers = 1..nIntegers;

tuple Incidence {
  int setId;
  int integerId;
}
{Incidence} covers = ...;

dvar boolean selectSet[Sets];

minimize MinimumNumberOfSets:
  sum(s in Sets) selectSet[s];

subject to {
  // Cover each integer exactly once.
  forall(i in Integers)
    CoverEachIntegerExactlyOnce:
      sum(a in covers: a.integerId == i) selectSet[a.setId] == 1;
}
