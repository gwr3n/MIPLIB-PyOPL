/* IMRT decomposition with contiguous row apertures and lexicographic priorities. */
int nRows = ...;
int nCols = ...;
int nLevels = ...;
int segmentBound = ...;
int lexWeight = ...;
range Rows = 1..nRows;
range Columns = 1..nCols;
range ColumnsAfterFirst = 2..nCols;
range Levels = 1..nLevels;
int requiredDose[Rows][Columns] = ...;

dvar int+ coverageCount[Levels][Rows][Columns];
dvar boolean cellExposed[Levels][Rows][Columns];
dvar boolean intervalStart[Levels][Rows][Columns];
dvar int+ intervalsInRow[Levels][Rows][Columns];
dvar int+ segmentCount[Levels];

minimize LexicographicTreatmentObjective:
    lexWeight * sum(b in Levels) b * segmentCount[b]
  + sum(b in Levels) segmentCount[b];

subject to {
  // Each coverage count is the number of level-b apertures exposing the cell.
  forall(b in Levels, r in Rows, c in Columns) {
    ExposureUpperLink: coverageCount[b][r][c] <= segmentBound * cellExposed[b][r][c];
    ExposureLowerLink: coverageCount[b][r][c] >= cellExposed[b][r][c];
  }

  // Combined exposure support in each row and intensity is a single interval.
  forall(b in Levels, r in Rows) {
    FirstCellIntervalStart: intervalStart[b][r][1] >= cellExposed[b][r][1];
    forall(c in ColumnsAfterFirst)
      IntervalStartOnRise:
        intervalStart[b][r][c] >= cellExposed[b][r][c] - cellExposed[b][r][c-1];
    AtMostOneCombinedInterval:
      sum(c in Columns) intervalStart[b][r][c] <= 1;
  }

  // Coverage multiplicities are decomposable into at most segmentCount row intervals.
  forall(b in Levels, r in Rows) {
    FirstMultiplicityInterval: intervalsInRow[b][r][1] >= coverageCount[b][r][1];
    forall(c in ColumnsAfterFirst)
      MultiplicityIntervalOnRise:
        intervalsInRow[b][r][c] >= coverageCount[b][r][c] - coverageCount[b][r][c-1];
    SegmentCountCoversRowIntervals:
      sum(c in Columns) intervalsInRow[b][r][c] <= segmentCount[b];
  }

  // Accumulated dose across intensity levels meets each cell requirement.
  forall(r in Rows, c in Columns)
    MeetRequiredDose:
      sum(b in Levels) b * coverageCount[b][r][c] >= requiredDose[r][c];

  // A finite bound makes the weighted objective lexicographic: time, then segment count.
  sum(b in Levels) segmentCount[b] <= segmentBound;
}
