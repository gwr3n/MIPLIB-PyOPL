/* Two-tier capacitated facility location with integer commodity flows. */
int nPlants = ...;
int nCenters = ...;
int nCustomers = ...;
int centersToOpen = ...;
float flowBound = ...;
range Plants = 1..nPlants;
range Centers = 1..nCenters;
range Customers = 1..nCustomers;
float plantCapacity[Plants] = ...;
float fixedCenterCost[Centers] = ...;
float plantCenterCost[Plants][Centers] = ...;
float centerCustomerCost[Centers][Customers] = ...;
float customerDemand[Customers] = ...;

dvar boolean openCenter[Centers];
dvar int+ plantToCenter[Plants][Centers];
dvar int+ centerToCustomer[Centers][Customers];

minimize TotalSupplyChainCost:
    sum(c in Centers) fixedCenterCost[c] * openCenter[c]
  + sum(p in Plants) sum(c in Centers) plantCenterCost[p][c] * plantToCenter[p][c]
  + sum(c in Centers) sum(d in Customers) centerCustomerCost[c][d] * centerToCustomer[c][d];

subject to {
  // Open exactly the required number of distribution centers.
  sum(c in Centers) openCenter[c] == centersToOpen;

  // Respect production capacity at each upstream plant.
  forall(p in Plants)
    PlantProductionCapacity:
      sum(c in Centers) plantToCenter[p][c] <= plantCapacity[p];

  // Maintain flow conservation through each distribution center.
  forall(c in Centers)
    CenterFlowBalance:
      sum(p in Plants) plantToCenter[p][c]
      == sum(d in Customers) centerToCustomer[c][d];

  // Meet each customer's minimum demand.
  forall(d in Customers)
    CustomerDemand:
      sum(c in Centers) centerToCustomer[c][d] >= customerDemand[d];

  // Closed centers cannot receive or dispatch goods.
  forall(p in Plants, c in Centers)
    InboundCenterLink:
      plantToCenter[p][c] <= flowBound * openCenter[c];
  forall(c in Centers, d in Customers)
    OutboundCenterLink:
      centerToCustomer[c][d] <= flowBound * openCenter[c];
}
