/* Maximum binary-string family avoiding one-toggle and one-swap neighbors. */
int nWords = ...;
int nConflictPairs = ...;
range Words = 0..nWords-1;
range ConflictPairs = 1..nConflictPairs;
int conflictLeft[ConflictPairs] = ...;
int conflictRight[ConflictPairs] = ...;

dvar boolean selectWord[Words];

maximize NumberOfSelectedStrains:
  sum(w in Words) selectWord[w];

subject to {
  // Exclude pairs differing by one toggle or one swap of unequal bits.
  forall(p in ConflictPairs)
    NoSingleEventPair:
      selectWord[conflictLeft[p]] + selectWord[conflictRight[p]] <= 1;
}
