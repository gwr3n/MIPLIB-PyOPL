/* Minimum-cost service levels with integer vehicle frequency decisions. */
int nServices = ...;
int nFrequencies = ...;
int nConstraints = ...;
int nServiceTerms = ...;
int nFrequencyTerms = ...;
range Services = 1..nServices;
range Frequencies = 1..nFrequencies;
range Constraints = 1..nConstraints;
range ServiceTerms = 1..nServiceTerms;
range FrequencyTerms = 1..nFrequencyTerms;
float serviceLower[Services] = ...;
float serviceUpper[Services] = ...;
float serviceCost[Services] = ...;
float frequencyLower[Frequencies] = ...;
float frequencyUpper[Frequencies] = ...;
float constraintRhs[Constraints] = ...;
int serviceConstraint[ServiceTerms] = ...;
int serviceVariable[ServiceTerms] = ...;
float serviceCoefficient[ServiceTerms] = ...;
int frequencyConstraint[FrequencyTerms] = ...;
int frequencyVariable[FrequencyTerms] = ...;
float frequencyCoefficient[FrequencyTerms] = ...;

dvar float+ serviceLevel[Services];
dvar int+ frequency[Frequencies];

minimize TotalServiceCost:
  sum(s in Services) serviceCost[s] * serviceLevel[s];

subject to {
  // Keep every decision within its supplied bounds.
  forall(s in Services) {
    ServiceLowerBound: serviceLevel[s] >= serviceLower[s];
    ServiceUpperBound: serviceLevel[s] <= serviceUpper[s];
  }
  forall(f in Frequencies) {
    FrequencyLowerBound: frequency[f] >= frequencyLower[f];
    FrequencyUpperBound: frequency[f] <= frequencyUpper[f];
  }

  // Satisfy every exact service requirement using sparse relationship terms.
  forall(c in Constraints)
    ExactServiceRequirement:
      sum(t in ServiceTerms: serviceConstraint[t] == c)
        serviceCoefficient[t] * serviceLevel[serviceVariable[t]]
      + sum(t in FrequencyTerms: frequencyConstraint[t] == c)
        frequencyCoefficient[t] * frequency[frequencyVariable[t]]
      == constraintRhs[c];
}
