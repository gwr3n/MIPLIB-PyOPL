/* Mixed-integer resource orchestration with shared upgrades and local generators. */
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
int systemMaxLevel[Systems] = ...;

dvar boolean activateTitan[Stations];
dvar int+ batches[Products];
dvar int+ systemLevel[Systems];
dvar int+ generatorPacks[Stations];

maximize NetOperationalYield:
    sum(s in Stations) labValue[s] * activateTitan[s]
  + sum(p in Products) unitValue[p] * batches[p]
  - sum(k in Systems) systemCost[k] * systemLevel[k]
  - generatorCost * sum(s in Stations) generatorPacks[s];

subject to {
  // Respect product saturation and available global upgrade levels.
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

  // Combined Titan and production load must fit available node capacity.
  forall(s in Stations)
    StationCapacity:
      labLoad[s] * activateTitan[s]
      + sum(p in Products) consumption[s][p] * batches[p]
      <= baseCapacity[s] + sum(k in Systems) systemLevel[k]
         + generatorCapacity * generatorPacks[s];
}
