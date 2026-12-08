# markshare1

A national consumer brand plans a multi-region campaign across {M} regional markets. The brand can purchase {B} pre-negotiated media bundles. If a bundle is purchased, it delivers a fixed number of standardized exposure units in every region (the delivered units per bundle and region are given in the data). Exposures add up linearly across selected bundles, and each bundle can be purchased at most once. Each region has a target of exposures to reach during the campaign (targets range from {target_min} to {target_max}, total {target_total}). Because of contractual limits and over-saturation concerns, the brand is not allowed to exceed any regional target. If a region falls short of its target, the shortfall is recorded as an unmet-demand variable and incurs a penalty of {penalty_per_unit} per unit. Bundles have no direct purchase cost in this instance, so the decision is to select which bundles to buy to minimize total unmet exposure across all regions.

## Formulation notes

Bundle decisions are binary, so each bundle is purchased at most once. The balance equation keeps exposure at or below target and makes unmetExposure the exact shortfall. Bundles have no direct purchase cost in the supplied problem.
