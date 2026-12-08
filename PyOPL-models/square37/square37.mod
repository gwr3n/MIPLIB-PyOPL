/* Minimum-count exact tiling of a square courtyard with square slabs. */
int courtyardSide = ...;
int nPlacements = ...;
range Coordinates = 0..courtyardSide-1;
range Placements = 1..nPlacements;
int placementX[Placements] = ...;
int placementY[Placements] = ...;
int placementSide[Placements] = ...;

dvar boolean placeSlab[Placements];

minimize NumberOfSlabs:
  sum(p in Placements) placeSlab[p];

subject to {
  // Every unit cell is covered by exactly one selected square slab.
  forall(x in Coordinates, y in Coordinates)
    ExactUnitCellCoverage:
      sum(p in Placements:
            x >= placementX[p] && x < placementX[p] + placementSide[p]
            && y >= placementY[p] && y < placementY[p] + placementSide[p])
        placeSlab[p] == 1;
}
