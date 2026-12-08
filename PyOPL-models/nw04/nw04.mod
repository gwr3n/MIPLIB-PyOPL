/* Minimum-cost crew pairing set partitioning with sparse incidence tuples. */
int nPairings = ...;
int nFlightLegs = ...;
range Pairings = 1..nPairings;
range FlightLegs = 1..nFlightLegs;
float pairingCost[Pairings] = ...;

tuple PairingLeg {
  int pairing;
  int leg;
}
{PairingLeg} covers = ...;

dvar boolean selectPairing[Pairings];

minimize TotalCrewCost:
  sum(p in Pairings) pairingCost[p] * selectPairing[p];

subject to {
  // Every flight leg is covered by exactly one selected pairing.
  forall(l in FlightLegs)
    CoverEachFlightExactlyOnce:
      sum(a in covers: a.leg == l) selectPairing[a.pairing] == 1;
}
