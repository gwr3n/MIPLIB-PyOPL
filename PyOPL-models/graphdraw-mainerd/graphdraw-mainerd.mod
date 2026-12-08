/* Grid layout with pairwise separation, axis-order consistency, and edge distances. */
int nEntities = ...;
int nEdges = ...;
int nPairs = ...;
range Entities = 0..nEntities-1;
range Edges = 0..nEdges-1;
range Pairs = 0..nPairs-1;

float rowMin[Entities] = ...;
float rowMax[Entities] = ...;
float colMin[Entities] = ...;
float colMax[Entities] = ...;
float anchorRow[Entities] = ...;
float anchorCol[Entities] = ...;
int edgeU[Edges] = ...;
int edgeV[Edges] = ...;
float edgeWeight[Edges] = ...;
float manhattanLB[Edges] = ...;
int pairI[Pairs] = ...;
int pairJ[Pairs] = ...;
float rowGapIJ[Pairs] = ...;
float rowGapJI[Pairs] = ...;
float colGapIJ[Pairs] = ...;
float colGapJI[Pairs] = ...;
float rowMij[Pairs] = ...;
float rowMji[Pairs] = ...;
float colMij[Pairs] = ...;
float colMji[Pairs] = ...;
float rhsRowVMU[Edges] = ...;
float rhsRowUMV[Edges] = ...;
float minRowAxisDistance[Edges] = ...;
float rowDistanceUB[Edges] = ...;
float rhsColVMU[Edges] = ...;
float rhsColUMV[Edges] = ...;
float minColAxisDistance[Edges] = ...;
float colDistanceUB[Edges] = ...;
float centerWeight = ...;
float centerSumLB = ...;

dvar int rowPosition[Entities];
dvar int colPosition[Entities];
dvar boolean rowBefore[Entities][Entities];
dvar boolean colBefore[Entities][Entities];
dvar float+ rowDeviation[Entities];
dvar float+ colDeviation[Entities];
dvar float+ edgeRowDistance[Edges];
dvar float+ edgeColDistance[Edges];

minimize LayoutCost:
  sum(e in Edges) edgeWeight[e] * (edgeRowDistance[e] + edgeColDistance[e])
  + centerWeight * sum(i in Entities) (rowDeviation[i] + colDeviation[i]);

subject to {
  // Keep each entity inside its supplied placement window and measure anchor drift.
  forall(i in Entities) {
    RowWindowLower: rowPosition[i] >= rowMin[i];
    RowWindowUpper: rowPosition[i] <= rowMax[i];
    ColWindowLower: colPosition[i] >= colMin[i];
    ColWindowUpper: colPosition[i] <= colMax[i];
    RowDeviationPositive: rowDeviation[i] >= rowPosition[i] - anchorRow[i];
    RowDeviationNegative: rowDeviation[i] >= anchorRow[i] - rowPosition[i];
    ColDeviationPositive: colDeviation[i] >= colPosition[i] - anchorCol[i];
    ColDeviationNegative: colDeviation[i] >= anchorCol[i] - colPosition[i];
    NoRowSelfOrder: rowBefore[i][i] == 0;
    NoColSelfOrder: colBefore[i][i] == 0;
  }

  // Choose exactly one non-overlap axis and direction for every unordered pair.
  forall(p in Pairs) {
    ChooseOnePairOrientation:
      rowBefore[pairI[p]][pairJ[p]] + rowBefore[pairJ[p]][pairI[p]]
      + colBefore[pairI[p]][pairJ[p]] + colBefore[pairJ[p]][pairI[p]] == 1;
    RowGapIBeforeJ:
      rowPosition[pairJ[p]] - rowPosition[pairI[p]]
      + rowMij[p] * (1 - rowBefore[pairI[p]][pairJ[p]]) >= rowGapIJ[p];
    RowGapJBeforeI:
      rowPosition[pairI[p]] - rowPosition[pairJ[p]]
      + rowMji[p] * (1 - rowBefore[pairJ[p]][pairI[p]]) >= rowGapJI[p];
    ColGapIBeforeJ:
      colPosition[pairJ[p]] - colPosition[pairI[p]]
      + colMij[p] * (1 - colBefore[pairI[p]][pairJ[p]]) >= colGapIJ[p];
    ColGapJBeforeI:
      colPosition[pairI[p]] - colPosition[pairJ[p]]
      + colMji[p] * (1 - colBefore[pairJ[p]][pairI[p]]) >= colGapJI[p];
  }

  // Prevent directed before/after cycles on either layout axis.
  forall(a in Entities, b in Entities, c in Entities) {
    RowCycleForward:
      rowBefore[a][b] + rowBefore[b][c] + rowBefore[c][a] <= 2;
    RowCycleReverse:
      rowBefore[a][c] + rowBefore[c][b] + rowBefore[b][a] <= 2;
    ColCycleForward:
      colBefore[a][b] + colBefore[b][c] + colBefore[c][a] <= 2;
    ColCycleReverse:
      colBefore[a][c] + colBefore[c][b] + colBefore[b][a] <= 2;
  }

  // Link edge distances to endpoint positions and the selected separation axis.
  forall(e in Edges) {
    RowDistanceLowerVMU:
      edgeRowDistance[e] + (rowPosition[edgeV[e]] - rowPosition[edgeU[e]]) >= rhsRowVMU[e];
    RowDistanceLowerUMV:
      edgeRowDistance[e] + (rowPosition[edgeU[e]] - rowPosition[edgeV[e]]) >= rhsRowUMV[e];
    ColDistanceLowerVMU:
      edgeColDistance[e] + (colPosition[edgeV[e]] - colPosition[edgeU[e]]) >= rhsColVMU[e];
    ColDistanceLowerUMV:
      edgeColDistance[e] + (colPosition[edgeU[e]] - colPosition[edgeV[e]]) >= rhsColUMV[e];
    EdgeManhattanLowerBound:
      edgeRowDistance[e] + edgeColDistance[e] >= manhattanLB[e];
    RowAxisSelectedDistance:
      edgeRowDistance[e] + minRowAxisDistance[e]
        * (colBefore[edgeU[e]][edgeV[e]] + colBefore[edgeV[e]][edgeU[e]])
        >= minRowAxisDistance[e];
    ColAxisSelectedDistance:
      edgeColDistance[e] + minColAxisDistance[e]
        * (rowBefore[edgeU[e]][edgeV[e]] + rowBefore[edgeV[e]][edgeU[e]])
        >= minColAxisDistance[e];
    RowDistanceUpperBound: edgeRowDistance[e] <= rowDistanceUB[e];
    ColDistanceUpperBound: edgeColDistance[e] <= colDistanceUB[e];
  }

  // Enforce the specified minimum total deviation from all anchors.
  TotalAnchorDeviationLowerBound:
    sum(i in Entities) (rowDeviation[i] + colDeviation[i]) >= centerSumLB;
}
