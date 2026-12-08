/* Capacitated fixed-charge warehouse-to-store transportation. */
int nWarehouses = ...;
int nStores = ...;
int nRoutes = ...;
range Warehouses = 0..nWarehouses-1;
range Stores = 0..nStores-1;
range Routes = 1..nRoutes;
float warehouseSupply[Warehouses] = ...;
float storeDemand[Stores] = ...;
int routeWarehouse[Routes] = ...;
int routeStore[Routes] = ...;
float variableCost[Routes] = ...;
float fixedCost[Routes] = ...;
float routeCapacity[Routes] = ...;

dvar boolean activateRoute[Routes];
dvar float+ shipment[Routes];

minimize TotalDistributionCost:
    sum(r in Routes) fixedCost[r] * activateRoute[r]
  + sum(r in Routes) variableCost[r] * shipment[r];

subject to {
  // A route ships only when activated and cannot exceed its physical capacity.
  forall(r in Routes)
    RouteCapacityLink:
      shipment[r] <= routeCapacity[r] * activateRoute[r];

  // Limit total outbound volume at each warehouse.
  forall(w in Warehouses)
    WarehouseSupply:
      sum(r in Routes: routeWarehouse[r] == w) shipment[r] <= warehouseSupply[w];

  // Satisfy every store's exact demand.
  forall(s in Stores)
    StoreDemand:
      sum(r in Routes: routeStore[r] == s) shipment[r] == storeDemand[s];
}
