/* Stock selection minimizing total absolute deviation from index targets. */
int nStocks = ...;
int nIndustries = ...;
int nSectors = ...;
int nQualityMetrics = ...;
int nIndicators = ...;
range Stocks = 1..nStocks;
range Industries = 1..nIndustries;
range Sectors = 1..nSectors;
range QualityMetrics = 1..nQualityMetrics;
range Indicators = 1..nIndicators;
int industryOfStock[Stocks] = ...;
int sectorOfStock[Stocks] = ...;
float sectorLimit[Sectors] = ...;
float qualityScore[QualityMetrics][Stocks] = ...;
float sensitivity[Indicators][Stocks] = ...;
float indexTarget[Indicators] = ...;

dvar boolean selectStock[Stocks];
dvar float+ absoluteDeviation[Indicators];

minimize TotalAbsoluteDeviation:
  sum(k in Indicators) absoluteDeviation[k];

subject to {
  // Select exactly one stock from each industry.
  forall(i in Industries)
    SelectOnePerIndustry:
      sum(s in Stocks: industryOfStock[s] == i) selectStock[s] == 1;

  // Enforce each sector's portfolio limit.
  forall(c in Sectors)
    SectorStockLimit:
      sum(s in Stocks: sectorOfStock[s] == c) selectStock[s] <= sectorLimit[c];

  // Linearize the absolute deviation from each target index indicator.
  forall(k in Indicators) {
    DeviationPositive:
      absoluteDeviation[k] >= sum(s in Stocks) sensitivity[k][s] * selectStock[s] - indexTarget[k];
    DeviationNegative:
      absoluteDeviation[k] >= indexTarget[k] - sum(s in Stocks) sensitivity[k][s] * selectStock[s];
  }
}
