/*
Basketball jersey assignment and max-min playing-time schedule.

Each player receives a distinct jersey number from 0 through jerseyMax.
Substitutions may occur at each quarter midpoint, so play is represented over
two equal-duration slots per quarter. One quarter is the time unit; each slot
therefore contributes one-half unit of playing time.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nPlayers = ...;
int jerseyMax = ...;
int nQuarters = ...;
int playersOnCourt = ...;

range Players = 1..nPlayers;
range JerseyNumbers = 0..jerseyMax;
range Slots = 1..2*nQuarters;

//-------------------------
// Decision variables
//-------------------------

// Assign a unique jersey number and indicate who plays in each half-quarter.
dvar boolean jerseyAssignment[Players][JerseyNumbers];
dvar boolean onCourt[Players][Slots];

// Minimum playing time achieved by any player.
dvar float+ minimumPlayingTime;

//-------------------------
// Objective: maximize the least playing time
//-------------------------

maximize MinimumPlayingTime:
  minimumPlayingTime;

//-------------------------
// Constraints
//-------------------------

subject to {
  // Every player receives exactly one jersey number.
  forall(p in Players)
    OneJerseyPerPlayer:
      sum(n in JerseyNumbers) jerseyAssignment[p][n] == 1;

  // A jersey number may be assigned to at most one player.
  forall(n in JerseyNumbers)
    UniqueJerseyNumber:
      sum(p in Players) jerseyAssignment[p][n] <= 1;

  // Exactly the required number of players are on court in every half-quarter.
  forall(s in Slots)
    CourtSize:
      sum(p in Players) onCourt[p][s] == playersOnCourt;

  // The minimum playing time cannot exceed any player's scheduled time.
  forall(p in Players)
    MinimumTimeBound:
      minimumPlayingTime <= 0.5 * sum(s in Slots) onCourt[p][s];
}
