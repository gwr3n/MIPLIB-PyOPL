/* IMRT field decomposition using row intervals and a two-tier objective. */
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
  // Each exposure count represents the number of intensity-b segments covering a cell.
  forall(b in Levels, r in Rows, c in Columns) {
    ExposureCountUpperLink:
      coverageCount[b][r][c] <= segmentBound * cellExposed[b][r][c];
    ExposureCountLowerLink:
      coverageCount[b][r][c] >= cellExposed[b][r][c];
  }

  // The union of exposed cells in each row and level is one contiguous interval.
  forall(b in Levels, r in Rows) {
    FirstColumnStartsInterval:
      intervalStart[b][r][1] >= cellExposed[b][r][1];
    forall(c in ColumnsAfterFirst)
      NewContiguousInterval:
        intervalStart[b][r][c]
        >= cellExposed[b][r][c] - cellExposed[b][r][c-1];
    AtMostOneExposedInterval:
      sum(c in Columns) intervalStart[b][r][c] <= 1;
  }

  // A row's coverage multiplicity decomposes into intervals across at most S segments.
  forall(b in Levels, r in Rows) {
    FirstCoverageInterval:
      intervalsInRow[b][r][1] >= coverageCount[b][r][1];
    forall(c in ColumnsAfterFirst)
      RisingCoverageInterval:
        intervalsInRow[b][r][c]
        >= coverageCount[b][r][c] - coverageCount[b][r][c-1];
    RowSegmentCountBound:
      sum(c in Columns) intervalsInRow[b][r][c] <= segmentCount[b];
  }

  // Sum all intensity-level segment doses to meet every prescribed cell dose.
  forall(r in Rows, c in Columns)
    MeetRequiredDose:
      sum(b in Levels) b * coverageCount[b][r][c] >= requiredDose[r][c];

  // Bound aggregate segment count; lexWeight then enforces time priority strictly.
  sum(b in Levels) segmentCount[b] <= segmentBound;
}
