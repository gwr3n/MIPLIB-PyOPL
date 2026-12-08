/* Sparse linear classifier with weighted hinge loss and review flags. */
int nSamples = ...;
int nFeatures = ...;
int maxManualReviews = ...;
range Samples = 1..nSamples;
range Features = 1..nFeatures;
int label[Samples] = ...;
float expression[Samples][Features] = ...;
float classWeight[Samples] = ...;
float margin = ...;
float capacityM = ...;
float costRatio = ...;

dvar float coefficient[Features];
dvar float intercept;
dvar float+ absoluteCoefficient[Features];
dvar float+ hingeLoss[Samples];
dvar boolean manualReview[Samples];

minimize TotalStructuralRisk:
    sum(j in Features) absoluteCoefficient[j]
  + sum(i in Samples) classWeight[i] * hingeLoss[i]
  + costRatio * sum(i in Samples) classWeight[i] * manualReview[i];

subject to {
  // Linearize the L1 norm used to encourage feature sparsity.
  forall(j in Features) {
    AbsoluteCoefficientPositive: absoluteCoefficient[j] >= coefficient[j];
    AbsoluteCoefficientNegative: absoluteCoefficient[j] >= -coefficient[j];
  }

  // A review flag relaxes the unit-margin hinge by M; any excess remains penalized.
  forall(i in Samples)
    HingeLossLowerBound:
      hingeLoss[i] >= margin
        - label[i] * (sum(j in Features) expression[i][j] * coefficient[j] + intercept)
        - capacityM * manualReview[i];

  // Respect the weekly manual-review throughput.
  ManualReviewCapacity:
    sum(i in Samples) manualReview[i] <= maxManualReviews;
}
