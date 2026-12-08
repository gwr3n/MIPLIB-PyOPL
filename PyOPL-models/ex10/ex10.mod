/*
Square jigsaw reconstruction with rotatable pieces.

Place each piece at most once and each board cell at most once. Boundary
edges marked 0 must face the corresponding outside border; adjacent placed
pieces must have equal touching edge marks. Empty cells are allowed, and the
objective maximizes the number of pieces placed.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int n = ...;
int maxEdge = ...;

range Pieces = 0..n*n-1;
range Orientations = 0..3;
range Rows = 1..n;
range Columns = 1..n;
range InteriorRows = 2..n;
range BeforeLastRows = 1..n-1;
range InteriorColumns = 2..n;
range BeforeLastColumns = 1..n-1;

int topEdge[Pieces][Orientations] = ...;
int rightEdge[Pieces][Orientations] = ...;
int bottomEdge[Pieces][Orientations] = ...;
int leftEdge[Pieces][Orientations] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean place[Pieces][Orientations][Rows][Columns];
dvar boolean occupied[Rows][Columns];

//-------------------------
// Objective: maximize the number of placed pieces
//-------------------------

maximize PlacedPieceCount:
  sum(p in Pieces, o in Orientations, r in Rows, c in Columns)
    place[p][o][r][c];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Each piece is used at most once; each board cell contains at most one piece.
  forall(p in Pieces)
    UsePieceAtMostOnce:
      sum(o in Orientations, r in Rows, c in Columns)
        place[p][o][r][c] <= 1;

  forall(r in Rows, c in Columns)
    LinkPlacementAndOccupancy:
      sum(p in Pieces, o in Orientations)
        place[p][o][r][c] == occupied[r][c];

  // A zero-marked edge must face the matching outer border, and every
  // outward-facing edge must be a boundary edge.
  forall(p in Pieces, o in Orientations, c in Columns:
         topEdge[p][o] != 0)
    TopBorderRequiresZero:
      place[p][o][1][c] == 0;
  forall(p in Pieces, o in Orientations, r in InteriorRows, c in Columns:
         topEdge[p][o] == 0)
    NoTopBoundaryEdgeInside:
      place[p][o][r][c] == 0;

  forall(p in Pieces, o in Orientations, c in Columns:
         bottomEdge[p][o] != 0)
    BottomBorderRequiresZero:
      place[p][o][n][c] == 0;
  forall(p in Pieces, o in Orientations, r in BeforeLastRows, c in Columns:
         bottomEdge[p][o] == 0)
    NoBottomBoundaryEdgeInside:
      place[p][o][r][c] == 0;

  forall(p in Pieces, o in Orientations, r in Rows:
         leftEdge[p][o] != 0)
    LeftBorderRequiresZero:
      place[p][o][r][1] == 0;
  forall(p in Pieces, o in Orientations, r in Rows, c in InteriorColumns:
         leftEdge[p][o] == 0)
    NoLeftBoundaryEdgeInside:
      place[p][o][r][c] == 0;

  forall(p in Pieces, o in Orientations, r in Rows:
         rightEdge[p][o] != 0)
    RightBorderRequiresZero:
      place[p][o][r][n] == 0;
  forall(p in Pieces, o in Orientations, r in Rows, c in BeforeLastColumns:
         rightEdge[p][o] == 0)
    NoRightBoundaryEdgeInside:
      place[p][o][r][c] == 0;

  // If both neighboring cells are occupied, their touching marks must match.
  // maxEdge relaxes each inequality when either cell is empty.
  forall(r in Rows, c in BeforeLastColumns)
    HorizontalEdgeMatchUpper:
      sum(p in Pieces, o in Orientations)
        rightEdge[p][o] * place[p][o][r][c]
      - sum(p in Pieces, o in Orientations)
        leftEdge[p][o] * place[p][o][r][c+1]
      <= maxEdge * (2 - occupied[r][c] - occupied[r][c+1]);
  forall(r in Rows, c in BeforeLastColumns)
    HorizontalEdgeMatchLower:
      sum(p in Pieces, o in Orientations)
        rightEdge[p][o] * place[p][o][r][c]
      - sum(p in Pieces, o in Orientations)
        leftEdge[p][o] * place[p][o][r][c+1]
      >= -maxEdge * (2 - occupied[r][c] - occupied[r][c+1]);

  forall(r in BeforeLastRows, c in Columns)
    VerticalEdgeMatchUpper:
      sum(p in Pieces, o in Orientations)
        bottomEdge[p][o] * place[p][o][r][c]
      - sum(p in Pieces, o in Orientations)
        topEdge[p][o] * place[p][o][r+1][c]
      <= maxEdge * (2 - occupied[r][c] - occupied[r+1][c]);
  forall(r in BeforeLastRows, c in Columns)
    VerticalEdgeMatchLower:
      sum(p in Pieces, o in Orientations)
        bottomEdge[p][o] * place[p][o][r][c]
      - sum(p in Pieces, o in Orientations)
        topEdge[p][o] * place[p][o][r+1][c]
      >= -maxEdge * (2 - occupied[r][c] - occupied[r+1][c]);
}
