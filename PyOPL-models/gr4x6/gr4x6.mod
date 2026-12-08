/*
Fixed-charge transportation planning.

Open routes at fixed cost and ship continuous quantities at per-unit cost.
All factory supply must be shipped and all customer demand must be met.
The prompt gives no route-to-DM mapping and describes W as market value,
not as a budget limit, so neither is imposed as a model constraint.
*/

//-------------------------
// Dimensions and input data
//-------------------------

int nFactories = ...;
int nCustomers = ...;

range Factories = 0..nFactories-1;
range Customers = 0..nCustomers-1;

float fixedCost[Factories][Customers] = ...;
float shippingCost[Factories][Customers] = ...;
float supply[Factories] = ...;
float demand[Customers] = ...;

//-------------------------
// Decision variables
//-------------------------

dvar boolean routeOpen[Factories][Customers];
dvar float+ shipment[Factories][Customers];

//-------------------------
// Objective: minimize fixed and variable transportation costs
//-------------------------

minimize TotalTransportationCost:
  sum(factory in Factories)
    sum(customer in Customers)
      (fixedCost[factory][customer] * routeOpen[factory][customer]
       + shippingCost[factory][customer] * shipment[factory][customer]);

//-------------------------
// Constraints
//-------------------------

subject to {
  // Ship all goods produced by each factory.
  forall(factory in Factories)
    FactorySupply:
      sum(customer in Customers)
        shipment[factory][customer] == supply[factory];

  // Meet the full demand of each customer.
  forall(customer in Customers)
    CustomerDemand:
      sum(factory in Factories)
        shipment[factory][customer] == demand[customer];

  // A closed route cannot carry goods; factory supply is a valid route bound.
  forall(factory in Factories)
    forall(customer in Customers)
      RouteActivation:
        shipment[factory][customer]
        <= supply[factory] * routeOpen[factory][customer];
}