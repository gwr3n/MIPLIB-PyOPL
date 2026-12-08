/* Sparse linear credit classifier with weighted misclassification slacks. */
int nCustomers = ...;
int nFeatures = ...;
int nFeatureTerms = ...;
int nWeights = ...;
range Customers = 1..nCustomers;
range Features = 1..nFeatures;
range FeatureTerms = 1..nFeatureTerms;
range Weights = 1..nWeights;
int customerLabel[Customers] = ...;
float penaltyCost[Customers] = ...;
int termCustomer[FeatureTerms] = ...;
int termFeature[FeatureTerms] = ...;
float normalizationCoefficient[Weights] = ...;
float normalizationRhs = ...;
int interceptIndex = ...;
float classificationMargin = ...;

dvar float weight[Weights];
dvar float+ classificationError[Customers];

minimize TotalMisclassificationPenalty:
  sum(c in Customers) penaltyCost[c] * classificationError[c];

subject to {
  // Apply the supplied global normalization across feature weights and threshold.
  sum(w in Weights) normalizationCoefficient[w] * weight[w] == normalizationRhs;

  // Bad-customer and good-customer signed-margin rules.
  forall(c in Customers: customerLabel[c] == -1)
    BadCustomerClassification:
      sum(q in FeatureTerms: termCustomer[q] == c) weight[termFeature[q]]
      - weight[interceptIndex] - classificationError[c] <= -classificationMargin;
  forall(c in Customers: customerLabel[c] == 1)
    GoodCustomerClassification:
      sum(q in FeatureTerms: termCustomer[q] == c) weight[termFeature[q]]
      - weight[interceptIndex] + classificationError[c] >= classificationMargin;
}
