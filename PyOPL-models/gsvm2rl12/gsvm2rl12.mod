/* Class-weighted sparse linear classifier with review flags. */
int nSamples = ...;
int nFeatures = ...;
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
dvar boolean deviant[Samples];

minimize TotalStructuralRisk:
    sum(j in Features) absoluteCoefficient[j]
  + sum(i in Samples) classWeight[i] * hingeLoss[i]
  + costRatio * sum(i in Samples) classWeight[i] * deviant[i];

subject to {
  // Linearize the L1 norm for sparse feature selection.
  forall(j in Features) {
    AbsoluteCoefficientPositive: absoluteCoefficient[j] >= coefficient[j];
    AbsoluteCoefficientNegative: absoluteCoefficient[j] >= -coefficient[j];
  }

  // M relaxes flagged margins; violation beyond M remains in hinge loss.
  forall(i in Samples)
    HingeLossLowerBound:
      hingeLoss[i] >= margin
        - label[i] * (sum(j in Features) expression[i][j] * coefficient[j] + intercept)
        - capacityM * deviant[i];
}
