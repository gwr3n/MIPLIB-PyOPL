# neos-3610040-iskar

## Formulation notes

Nonnegative pressures are bounded by C1 maxima; nonnegativity is the physical-pressure assumption because no lower limits are supplied. Compressor IDs in C2 map to binary activation variables and their boosts; segments with compressor ID 0 have no boost term. C4 continuity is enforced as pressure(next start) <= pressure(previous end). The fixed base cost is included as a constant.
