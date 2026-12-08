/* Capacitated fixed-charge warehouse-to-store transportation model. */
int nWarehouses = ...;
int nStores = ...;
int nRoutes = ...;
range Warehouses = 1..nWarehouses;
range Stores = 1..nStores;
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

minimize TotalLogisticsCost:
    sum(r in Routes) fixedCost[r] * activateRoute[r]
  + sum(r in Routes) variableCost[r] * shipment[r];

subject to {
  // Link shipments to activated routes and enforce route-specific capacities.
  forall(r in Routes)
    RouteActivationCapacity:
      shipment[r] <= routeCapacity[r] * activateRoute[r];

  // Limit outbound shipments by each warehouse's available supply.
  forall(w in Warehouses)
    WarehouseSupply:
      sum(r in Routes: routeWarehouse[r] == w) shipment[r] <= warehouseSupply[w];

  // Meet each municipal demand exactly.
  forall(s in Stores)
    StoreDemand:
      sum(r in Routes: routeStore[r] == s) shipment[r] == storeDemand[s];
}
