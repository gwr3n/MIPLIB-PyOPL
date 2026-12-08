/*
Airline crew-pairing set-partitioning model.

Select feasible, pre-generated crew pairings at minimum total cost. Every flight
must be assigned to exactly one selected pairing; pairing legality and the
constituent flight sequences are already encoded in the candidate data.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nFlights = ...;
int nPairings = ...;

range Flights = 1..nFlights;
range Pairings = 1..nPairings;

// Operating cost for each candidate pairing.
float pairingCost[Pairings] = ...;

// Sparse incidence relation between pairings and their constituent flights.
tuple PairingFlight {
  int pairingId;
  int flightId;
};
{PairingFlight} PairingFlights = ...;

//-------------------------
// Decision variables
//-------------------------

// Select a pairing for the final crew roster.
dvar boolean selectPairing[Pairings];

//-------------------------
// Objective: minimize total operating cost
//-------------------------

minimize TotalPairingCost:
  sum(p in Pairings) pairingCost[p] * selectPairing[p];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Assign every flight to exactly one selected pairing.
  forall(f in Flights)
    ExactFlightCoverage:
      sum(link in PairingFlights: link.flightId == f)
        selectPairing[link.pairingId] == 1;
}
