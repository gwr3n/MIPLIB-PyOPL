/* Channel power activation with regional capacity, conflict, and conditional limits. */
int nChannels = ...;
int nGroups = ...;
int nConflicts = ...;
int nRegulations = ...;
float bigM = ...;
float conditionalLimit = ...;
range Channels = 1..nChannels;
range Groups = 1..nGroups;
range Conflicts = 1..nConflicts;
range Regulations = 1..nRegulations;
float maxPower[Channels] = ...;
float groupLimit[Groups] = ...;
int groupMembership[Groups][Channels] = ...;
int conflictA[Conflicts] = ...;
int conflictB[Conflicts] = ...;
int masterChannel[Regulations] = ...;
int slaveMembership[Regulations][Channels] = ...;

dvar boolean active[Channels];
dvar float+ power[Channels];

maximize TotalNetworkPower:
  sum(c in Channels) power[c];

subject to {
  // Power can be positive only on an activated channel.
  forall(c in Channels)
    ActivationPowerLink:
      power[c] <= maxPower[c] * active[c];

  // Enforce each overlapping regional capacity group.
  forall(g in Groups)
    RegionalCapacity:
      sum(c in Channels) groupMembership[g][c] * power[c] <= groupLimit[g];

  // Conflicting channels cannot both be active.
  forall(q in Conflicts)
    InterferenceExclusion:
      active[conflictA[q]] + active[conflictB[q]] <= 1;

  // When a master is active, its own and its slave channels' power is limited.
  forall(r in Regulations)
    ConditionalMasterSlaveLimit:
      power[masterChannel[r]]
      + sum(c in Channels) slaveMembership[r][c] * power[c]
      <= conditionalLimit + bigM * (1 - active[masterChannel[r]]);
}
