/*
Stasis-chamber assignment for artifacts with overlapping timeline memberships.

Each artifact may be assigned to at most one chamber or remain in the Entropy
Buffer. For each timeline, all artifacts assigned to chambers must use that
same chamber; other artifacts from the timeline may remain in the buffer.
The source provides no total energy-budget limit, so no energy cap is imposed.
*/

//-------------------------
// Dimensions and membership data
//-------------------------

int nArtifacts = ...;
int nTimelines = ...;
int nChambers = ...;
int chamberCapacity = ...;

range Artifacts = 0..nArtifacts-1;
range Timelines = 0..nTimelines-1;
range Chambers = 1..nChambers;

tuple TimelineMembership {
  int timelineId;
  int artifactId;
};
{TimelineMembership} TimelineMemberships = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean secureArtifact[Artifacts][Chambers];
dvar boolean timelineChamber[Timelines][Chambers];

//-------------------------
// Objective: maximize artifacts secured in chambers
//-------------------------

maximize MaximumSecuredArtifacts:
  sum(a in Artifacts, c in Chambers) secureArtifact[a][c];

//-------------------------
// Constraints
//-------------------------

subject to {
  // An artifact is assigned to at most one chamber.
  forall(a in Artifacts)
    AtMostOneChamberPerArtifact:
      sum(c in Chambers) secureArtifact[a][c] <= 1;

  // Respect each chamber's holding capacity.
  forall(c in Chambers)
    ChamberCapacityLimit:
      sum(a in Artifacts) secureArtifact[a][c] <= chamberCapacity;

  // Each timeline may designate at most one chamber.
  forall(t in Timelines)
    OneChamberPerTimeline:
      sum(c in Chambers) timelineChamber[t][c] <= 1;

  // An artifact may use only the chamber designated by each timeline it has.
  forall(m in TimelineMemberships, c in Chambers)
    TimelineChamberConsistency:
      secureArtifact[m.artifactId][c] <= timelineChamber[m.timelineId][c];
}
