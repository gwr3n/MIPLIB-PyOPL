/* Minimize worst absolute target deviation across all dimensions. */
int nItems = ...;
int nDimensions = ...;
range Items = 1..nItems;
range Dimensions = 1..nDimensions;
float target[Dimensions] = ...;
float contribution[Dimensions][Items] = ...;

dvar boolean selectItem[Items];
dvar float+ maximumDeviation;

minimize MinimumWorstSectorDrift:
  maximumDeviation;

subject to {
  // Bound both sides of each dimension's deviation by the common maximum.
  forall(d in Dimensions) {
    DeviationAboveTarget:
      sum(i in Items) contribution[d][i] * selectItem[i] - target[d]
      <= maximumDeviation;
    DeviationBelowTarget:
      target[d] - sum(i in Items) contribution[d][i] * selectItem[i]
      <= maximumDeviation;
  }
}
