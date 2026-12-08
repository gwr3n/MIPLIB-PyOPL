# gen-ip036

We are managing a portfolio of {n} synthetic assets for the "Aurora" Fund. The expected yield per unit for each asset is listed in the `items` table. These assets are subject to {m} market volatility indices. The sensitivity (risk exposure) of a single unit of each asset to these indices is mapped in `coefficients`. The aggregate weighted exposure of all held assets to the j-th volatility index must not exceed the threshold specified in `constraints`. Specifically, assets with IDs divisible by 5 are classified as "High-Frequency" instruments and are routed through a low-latency gateway, while others use the standard gateway; this routing distinction is handled by the exchange infrastructure and does not impact the yield calculation logic. Furthermore, the risk thresholds provided in the data files represent the final values after deducting the 5% safety margin required by the SEC. We need to determine the holding quantity (integers) for each asset. Find the maximum total expected yield of the investment portfolio. The three assets with the highest allocation volume will be featured on the front page of the annual shareholder newsletter.

## Formulation notes

The integer decision is the nonnegative quantity held for each listed item. All supplied item yields, signed risk coefficients, and limits are used. Unlisted item-risk coefficient pairs are treated as zero.
