# pk1

A venture capital firm is finalizing the composition of its flagship 'Equilibrium Fund,' designed to offer investors a perfectly balanced exposure across fifteen distinct market sectors. The firm has shortlisted a pool of candidate startups, each of which brings a unique multi-sector impact profile-contributing to growth in areas ranging from fintech and biotech to sustainable energy and AI. The fund's mandate is strict: it aims to hit a precise cumulative exposure target for every single sector simultaneously.

Unlike traditional funds that maximize total return, the Equilibrium Fund's primary directive is consistency. The investment committee must select a subset of startups such that the aggregated market presence in each of the fifteen sectors aligns as closely as possible with the fund's strategic benchmarks. The ultimate measure of success is the portfolio's stability, defined by minimizing the 'sector drift'-specifically, the largest deviation found in any single sector between the achieved exposure and the ideal target. This requires a sophisticated selection strategy that treats the portfolio as a cohesive ecosystem, where adding or removing a single startup ripples across all sector metrics, necessitating a holistic approach to minimize the most significant outlier in the entire diversification profile.

## Formulation notes

Each project is selected at most once. The nonnegative maximumDeviation bounds both positive and negative deviations for every dimension; minimizing it gives the stated minimax sector-drift objective.
