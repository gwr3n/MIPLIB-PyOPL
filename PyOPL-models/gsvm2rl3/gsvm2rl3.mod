/* Sparse linear classifier with automated and manual-audit routing. */
int nSamples = ...;
int nFeatures = ...;
range Samples = 1..nSamples;
range Features = 1..nFeatures;
int label[Samples] = ...;
float expression[Samples][Features] = ...;
float classWeight[Samples] = ...;
float margin = ...;
float costRatio = ...;

dvar float coefficient[Features];
dvar float intercept;
dvar float+ absoluteCoefficient[Features];
dvar float+ hingeLoss[Samples];
dvar boolean automated[Samples];

minimize TotalOperationalBurden:
    sum(j in Features) absoluteCoefficient[j]
  + sum(i in Samples) classWeight[i] * hingeLoss[i]
  + costRatio * sum(i in Samples) classWeight[i] * (1 - automated[i]);

subject to {
  // Linearize the L1 norm for sensor sparsity.
  forall(j in Features) {
    AbsoluteCoefficientPositive: absoluteCoefficient[j] >= coefficient[j];
    AbsoluteCoefficientNegative: absoluteCoefficient[j] >= -coefficient[j];
  }

  // Only automated samples must satisfy the unit-margin hinge requirement.
  forall(i in Samples)
    AutomatedMargin:
      automated[i] => hingeLoss[i] >= margin
        - label[i] * (sum(j in Features) expression[i][j] * coefficient[j] + intercept);
}
