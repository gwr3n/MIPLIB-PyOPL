/* Maximum code with pairwise longest-common-subsequence below threshold. */
int nWords = ...;
int nConflictPairs = ...;
range Words = 0..nWords-1;
range ConflictPairs = 1..nConflictPairs;
int conflictLeft[ConflictPairs] = ...;
int conflictRight[ConflictPairs] = ...;

dvar boolean selectWord[Words];

maximize NumberOfSelectedArtifacts:
  sum(w in Words) selectWord[w];

subject to {
  // Forbid every pair sharing a subsequence of the threshold length.
  forall(p in ConflictPairs)
    NoUnsafePair:
      selectWord[conflictLeft[p]] + selectWord[conflictRight[p]] <= 1;
}
