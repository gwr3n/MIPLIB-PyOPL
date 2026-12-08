# pigeon-10

A cross-dock warehouse is preparing a single rectangular loading unit for a tight departure window. There are {N} candidate shipment boxes waiting at the gate. Each box carries a known business value, recorded in the data as `profit`: this is an additive benefit score (for example expected revenue, priority points, or avoided delay penalties) gained if and only if that box is successfully loaded. Boxes left behind contribute zero.

If a box is loaded, it must be placed fully inside the container and must not overlap any other loaded box. Placement is axis-aligned: a box is not tilted; its faces stay parallel to the container walls. Some boxes can be turned only in certain allowed axis-aligned ways (for example due to labeling, fragile contents, or stacking rules). The set of allowed orientation options for each box is listed explicitly in the data.

The decision is therefore a combined selection-and-placement plan: choose which boxes to load, pick one allowed orientation for each chosen box, and assign a 3D position so that all physical loading rules are satisfied in {A} perpendicular directions. The objective is to maximize the total loaded business value (the sum of `profit` over all loaded boxes).

## Formulation notes

Uses 10 boxes and 10 allowed orientations. Pairwise six-direction separation constraints prevent overlap, and containment constraints keep selected boxes inside the supplied container.
