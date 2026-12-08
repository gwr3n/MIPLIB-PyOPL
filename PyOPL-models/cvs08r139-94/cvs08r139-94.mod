/*
Chamber assignment for artifacts with overlapping collection memberships.

Each artifact may be assigned to at most one Type-Z chamber or remain in
standard storage. For each collection, any artifacts assigned to Type-Z
chambers must all use the same chamber; the collection may still be split
between that chamber and standard storage.
*/

//-------------------------
// Dimensions and membership data
//-------------------------

int nArtifacts = ...;
int nCollections = ...;
int nChambers = ...;
int chamberCapacity = ...;

range Artifacts = 0..nArtifacts-1;
range Collections = 0..nCollections-1;
range Chambers = 1..nChambers;

tuple CollectionMembership {
  int collectionId;
  int artifactId;
};
{CollectionMembership} Memberships = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean assignArtifact[Artifacts][Chambers];
dvar boolean collectionChamber[Collections][Chambers];

//-------------------------
// Objective: maximize artifacts placed in Type-Z chambers
//-------------------------

maximize MaximumChamberAssignments:
  sum(a in Artifacts, c in Chambers) assignArtifact[a][c];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Each artifact is stored in at most one chamber; unassigned items remain
  // in the Standard Storage Depot.
  forall(a in Artifacts)
    AtMostOneChamberPerArtifact:
      sum(c in Chambers) assignArtifact[a][c] <= 1;

  // Respect the physical capacity of each Type-Z chamber.
  forall(c in Chambers)
    ChamberCapacityLimit:
      sum(a in Artifacts) assignArtifact[a][c] <= chamberCapacity;

  // A collection may use no more than one Type-Z chamber.
  forall(t in Collections)
    OneChamberPerCollection:
      sum(c in Chambers) collectionChamber[t][c] <= 1;

  // If an artifact is assigned to a chamber, every collection it belongs to
  // must use that same chamber for its Type-Z assignments.
  forall(m in Memberships, c in Chambers)
    MembershipChamberConsistency:
      assignArtifact[m.artifactId][c] <= collectionChamber[m.collectionId][c];
}
