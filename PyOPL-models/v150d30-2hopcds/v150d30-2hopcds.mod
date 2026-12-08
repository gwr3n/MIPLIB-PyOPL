/* Minimum-cardinality set cover; each element must appear at least once. */
int nElements = ...;
int nSets = ...;
int nIncidences = ...;
range Elements = 1..nElements;
range Sets = 1..nSets;
range Incidences = 1..nIncidences;
int incidenceElement[Incidences] = ...;
int incidenceSet[Incidences] = ...;

dvar boolean selectSet[Sets];

minimize NumberOfSelectedSets:
  sum(s in Sets) selectSet[s];

subject to {
  // Standard set-cover requirement: every element receives at least one selected set.
  forall(i in Elements)
    ElementCovered:
      sum(q in Incidences: incidenceElement[q] == i)
        selectSet[incidenceSet[q]] >= 1;
}
