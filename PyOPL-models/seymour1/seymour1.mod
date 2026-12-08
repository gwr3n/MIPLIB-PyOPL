/* Exact set cover with binary S1 choices and fractional S2 choices. */
int nElements = ...;
int nSets = ...;
int nBinarySets = ...;
int nIncidences = ...;
range Elements = 1..nElements;
range Sets = 1..nSets;
range BinarySets = 1..nBinarySets;
range FractionalSets = nBinarySets+1..nSets;
range Incidences = 1..nIncidences;
int incidenceElement[Incidences] = ...;
int incidenceSet[Incidences] = ...;

dvar float+ selection[Sets];
dvar boolean binarySelection[Sets];

minimize NumberOfSelectedSets:
  sum(s in Sets) selection[s];

subject to {
  // Each element is covered exactly once, including fractional coverage.
  forall(i in Elements)
    ExactElementCoverage:
      sum(q in Incidences: incidenceElement[q] == i)
        selection[incidenceSet[q]] == 1;

  // S1 sets are binary; S2 sets are continuous and bounded between zero and one.
  forall(s in BinarySets)
    BinarySetSelection:
      selection[s] == binarySelection[s];
  forall(s in FractionalSets)
    FractionalSetSelection:
      binarySelection[s] == 0;
  forall(s in Sets)
    SetSelectionUpperBound:
      selection[s] <= 1;
}
