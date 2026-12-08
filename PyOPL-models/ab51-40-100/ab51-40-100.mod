/*
Package-enabled opportunity selection with scarce inventory.

Each package belongs to one client, and each client may sign at most one
package. An opportunity can be activated only when its package is signed.
Every activated opportunity consumes each inventory unit listed for it;
resource capacities bound the total number of activated opportunities using
each inventory unit.
*/

//-------------------------
// Sets and input parameters
//-------------------------

int nClients = ...;
int nPackages = ...;
int nOpportunities = ...;
int nResources = ...;

range Clients = 0..nClients-1;
range Packages = 0..nPackages-1;
range Opportunities = 0..nOpportunities-1;
range Resources = 0..nResources-1;

// Client owning each package and package unlocking each opportunity.
int packageClient[Packages] = ...;
int opportunityPackage[Opportunities] = ...;

// Profit from activating each opportunity.
float opportunityProfit[Opportunities] = ...;

// Maximum number of activated opportunities that may use each resource.
int resourceCapacity[Resources] = ...;

// Sparse incidence set: each pair means the opportunity consumes that resource.
tuple OptionResource {
  int opportunityId;
  int resourceId;
};
{OptionResource} OptionResources = ...;

//-------------------------
// Decision variables
//-------------------------

// Sign a commercial package and activate an opportunity, respectively.
dvar boolean signPackage[Packages];
dvar boolean activateOpportunity[Opportunities];

//-------------------------
// Objective: maximize campaign profit
//-------------------------

maximize TotalProfit:
  sum(o in Opportunities)
    opportunityProfit[o] * activateOpportunity[o];

//-------------------------
// Constraints
//-------------------------

subject to {
  // A client may sign at most one of its candidate packages.
  forall(c in Clients)
    SinglePackagePerClient:
      sum(p in Packages: packageClient[p] == c) signPackage[p] <= 1;

  // An opportunity may be activated only if its package is signed.
  forall(o in Opportunities)
    PackageEnablesOpportunity:
      activateOpportunity[o] <= signPackage[opportunityPackage[o]];

  // Enforce each inventory unit's capacity over all opportunities using it.
  forall(r in Resources)
    InventoryCapacity:
      sum(link in OptionResources: link.resourceId == r)
        activateOpportunity[link.opportunityId] <= resourceCapacity[r];
}
