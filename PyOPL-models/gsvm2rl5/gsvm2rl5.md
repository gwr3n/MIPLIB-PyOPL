# gsvm2rl5

This is a robust classification modeling problem in medical diagnosis. Given gene expression data for {n_samples} patients with {n_features} features, we aim to train a robust linear classifier (weights u, intercept b). To handle data noise, the model effectively chooses whether to treat each sample as 'normal' or 'outlier'. For normal samples, the model enforces classification margins, and any violation incurs a Hinge Loss penalty. For outliers, the model discards the classification constraint (ignoring the error) but incurs a fixed penalty cost instead. The objective is to minimize the total sum of: 1. Regularization term (L1 norm of u, for feature selection); 2. Weighted Hinge Loss for normal samples; 3. Fixed penalties for outliers. Parameters: The fixed penalty cost is 2 times the unit Hinge Loss weight of that sample. Weights are class-balanced: {C_global}/{n_pos} for positive and {C_global}/{n_neg} for negative samples.

## Formulation notes

Uses a conventional unit hinge margin, class weights C_global/n_pos or C_global/n_neg, and an indicator implication so flagged outliers incur no hinge penalty.
