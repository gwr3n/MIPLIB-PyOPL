/* Pressure planning with compressor activation and continuity constraints. */
int nNodes = ...;
int nSegments = ...;
int nCompressors = ...;
int nContinuity = ...;
float fixedBaseCost = ...;
range Nodes = 1..nNodes;
range Segments = 1..nSegments;
range Compressors = 1..nCompressors;
range ContinuityRows = 1..nContinuity;
float maximumPressure[Nodes] = ...;
float compressorCost[Compressors] = ...;
int edgeUpstream[Segments] = ...;
int edgeDownstream[Segments] = ...;
float baselineDrop[Segments] = ...;
float boostGain[Segments][Compressors] = ...;
int continuityPrevEnd[ContinuityRows] = ...;
int continuityNextStart[ContinuityRows] = ...;

dvar float+ pressure[Nodes];
dvar boolean activateCompressor[Compressors];

minimize TotalOperationalCost:
  fixedBaseCost + sum(c in Compressors) compressorCost[c] * activateCompressor[c];

subject to {
  // Keep every node pressure nonnegative and within its supplied maximum.
  forall(n in Nodes)
    NodePressureLimit:
      pressure[n] <= maximumPressure[n];

  // Apply the segment's baseline drop and any linked compressor boost.
  forall(e in Segments)
    SegmentPressureDrop:
      pressure[edgeDownstream[e]] - pressure[edgeUpstream[e]]
      - sum(c in Compressors) boostGain[e][c] * activateCompressor[c]
      <= baselineDrop[e];

  // Enforce pressure continuity between pipeline sections.
  forall(r in ContinuityRows)
    PipelineContinuity:
      pressure[continuityNextStart[r]] <= pressure[continuityPrevEnd[r]];
}
