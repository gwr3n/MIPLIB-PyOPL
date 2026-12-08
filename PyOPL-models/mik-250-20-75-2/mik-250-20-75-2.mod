/* Mixed-integer resource orchestration with continuous global upgrades. */
int nStations = ...;
int nProducts = ...;
int nSystems = ...;
int generatorCapacity = ...;
int maxGenerators = ...;
float generatorCost = ...;
range Stations = 1..nStations;
range Products = 1..nProducts;
range Systems = 1..nSystems;
float labValue[Stations] = ...;
float labLoad[Stations] = ...;
float baseCapacity[Stations] = ...;
float unitValue[Products] = ...;
int maxBatches[Products] = ...;
float consumption[Stations][Products] = ...;
float systemCost[Systems] = ...;
float systemMaxLevel[Systems] = ...;

dvar boolean activateLab[Stations];
dvar int+ batches[Products];
dvar float+ systemLevel[Systems];
dvar int+ generatorPacks[Stations];

maximize NetOperationalYield:
    sum(s in Stations) labValue[s] * activateLab[s]
  + sum(p in Products) unitValue[p] * batches[p]
  - sum(k in Systems) systemCost[k] * systemLevel[k]
  - generatorCost * sum(s in Stations) generatorPacks[s];

subject to {
  // Respect product saturation and global upgrade ceilings.
  forall(p in Products)
    ProductBatchLimit:
      batches[p] <= maxBatches[p];
  forall(k in Systems)
    GlobalSystemLimit:
      systemLevel[k] <= systemMaxLevel[k];

  // Local expansion packs are limited at each station.
  forall(s in Stations)
    LocalGeneratorLimit:
      generatorPacks[s] <= maxGenerators;

  // Combined lab and production load must fit node capacity.
  forall(s in Stations)
    StationCapacity:
      labLoad[s] * activateLab[s]
      + sum(p in Products) consumption[s][p] * batches[p]
      <= baseCapacity[s] + sum(k in Systems) systemLevel[k]
         + generatorCapacity * generatorPacks[s];
}
