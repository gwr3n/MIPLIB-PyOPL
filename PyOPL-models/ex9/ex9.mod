/*
Wafer-module array reconstruction with rotatable, non-flippable modules.

Place each module at most once and each chassis slot at most once. Exhaust
ports marked 0 must face the corresponding outside border; adjacent placed
modules must have equal touching bus IDs. Empty slots are allowed, and the
objective maximizes the number of modules integrated. The process-node and
power statements introduce no additional cap or objective term in the
supplied problem.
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
// Objective: maximize the number of integrated modules
//-------------------------

maximize IntegratedModuleCount:
  sum(p in Pieces, o in Orientations, r in Rows, c in Columns)
    place[p][o][r][c];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Each module is used at most once; each chassis slot contains at most one.
  forall(p in Pieces)
    UseModuleAtMostOnce:
      sum(o in Orientations, r in Rows, c in Columns)
        place[p][o][r][c] <= 1;

  forall(r in Rows, c in Columns)
    LinkPlacementAndOccupancy:
      sum(p in Pieces, o in Orientations)
        place[p][o][r][c] == occupied[r][c];

  // A zero-marked exhaust port must face the matching outside border.
  forall(p in Pieces, o in Orientations, c in Columns:
         topEdge[p][o] != 0)
    TopBorderRequiresExhaust:
      place[p][o][1][c] == 0;
  forall(p in Pieces, o in Orientations, r in InteriorRows, c in Columns:
         topEdge[p][o] == 0)
    NoTopExhaustInside:
      place[p][o][r][c] == 0;

  forall(p in Pieces, o in Orientations, c in Columns:
         bottomEdge[p][o] != 0)
    BottomBorderRequiresExhaust:
      place[p][o][n][c] == 0;
  forall(p in Pieces, o in Orientations, r in BeforeLastRows, c in Columns:
         bottomEdge[p][o] == 0)
    NoBottomExhaustInside:
      place[p][o][r][c] == 0;

  forall(p in Pieces, o in Orientations, r in Rows:
         leftEdge[p][o] != 0)
    LeftBorderRequiresExhaust:
      place[p][o][r][1] == 0;
  forall(p in Pieces, o in Orientations, r in Rows, c in InteriorColumns:
         leftEdge[p][o] == 0)
    NoLeftExhaustInside:
      place[p][o][r][c] == 0;

  forall(p in Pieces, o in Orientations, r in Rows:
         rightEdge[p][o] != 0)
    RightBorderRequiresExhaust:
      place[p][o][r][n] == 0;
  forall(p in Pieces, o in Orientations, r in Rows, c in BeforeLastColumns:
         rightEdge[p][o] == 0)
    NoRightExhaustInside:
      place[p][o][r][c] == 0;

  // If both neighboring slots are occupied, their touching bus IDs must match.
  forall(r in Rows, c in BeforeLastColumns)
    HorizontalBusMatchUpper:
      sum(p in Pieces, o in Orientations)
        rightEdge[p][o] * place[p][o][r][c]
      - sum(p in Pieces, o in Orientations)
        leftEdge[p][o] * place[p][o][r][c+1]
      <= maxEdge * (2 - occupied[r][c] - occupied[r][c+1]);
  forall(r in Rows, c in BeforeLastColumns)
    HorizontalBusMatchLower:
      sum(p in Pieces, o in Orientations)
        rightEdge[p][o] * place[p][o][r][c]
      - sum(p in Pieces, o in Orientations)
        leftEdge[p][o] * place[p][o][r][c+1]
      >= -maxEdge * (2 - occupied[r][c] - occupied[r][c+1]);

  forall(r in BeforeLastRows, c in Columns)
    VerticalBusMatchUpper:
      sum(p in Pieces, o in Orientations)
        bottomEdge[p][o] * place[p][o][r][c]
      - sum(p in Pieces, o in Orientations)
        topEdge[p][o] * place[p][o][r+1][c]
      <= maxEdge * (2 - occupied[r][c] - occupied[r+1][c]);
  forall(r in BeforeLastRows, c in Columns)
    VerticalBusMatchLower:
      sum(p in Pieces, o in Orientations)
        bottomEdge[p][o] * place[p][o][r][c]
      - sum(p in Pieces, o in Orientations)
        topEdge[p][o] * place[p][o][r+1][c]
      >= -maxEdge * (2 - occupied[r][c] - occupied[r+1][c]);
}
