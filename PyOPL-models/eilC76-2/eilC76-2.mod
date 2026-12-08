/*
Route selection as a set-partitioning model.

Each candidate route has a transportation cost and reaches a specified set
of customers. Select routes so every customer is reached exactly once, at
minimum total route cost. Shipment weight and revenue are not included:
the instance specifies no capacity restriction, and every customer is served
exactly once, so revenue is fixed and does not affect the minimum-cost plan.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nRoutes = ...;
int nCustomers = ...;

range Routes = 1..nRoutes;
range Customers = 1..nCustomers;

float routeCost[Routes] = ...;

tuple RouteReference {
  int routeId;
};
{RouteReference} RoutesByCustomer[Customers] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean selectRoute[Routes];

//-------------------------
// Objective: minimize total transportation cost
//-------------------------

minimize TotalTransportationCost:
  sum(r in Routes) routeCost[r] * selectRoute[r];

//-------------------------
// Constraints
//-------------------------

subject to {
  // Every customer receives a delivery from exactly one selected route.
  forall(c in Customers)
    DeliverEachCustomerOnce:
      sum(route in RoutesByCustomer[c])
        selectRoute[route.routeId] == 1;
}
