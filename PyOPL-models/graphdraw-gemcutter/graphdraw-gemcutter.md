# graphdraw-gemcutter

A team maintains a grid-based architecture diagram with {N} entities and {E} relationships between some entity pairs. Each entity must be placed at an integer (row, column) location within its own allowed window. The layout should remain readable: no two entities may overlap, directly related entities should stay close to reduce visual clutter, and the diagram should not drift too far from a given anchor position for each entity.

For every unordered pair of entities, the layout must choose exactly one of four non-overlap options: separate them on the row axis (with one order), separate them on the row axis (with the opposite order), separate them on the column axis (with one order), or separate them on the column axis (with the opposite order). Each option has its own required minimum separation, provided in the data. To avoid contradictory “before/after” decisions along the same axis, these choices must be globally consistent across all triples of entities on each axis.

For each relationship edge, the model measures row and column separations with auxiliary nonnegative distance values linked to the endpoint coordinates by linear inequalities. The objective minimizes {edge_weight} times the total edge separation plus {center_weight} times the total deviation from anchors. The instance also enforces a required minimum total anchor deviation of {center_sum_lb}.

All CSV files live in the `data/` folder next to this JSON. Use numeric IDs for joins; labels are for readability only.

## Formulation notes

Pairwise row/column orientation binaries encode exactly one separation option; window-derived big-M values relax only unselected options. Triple-cycle constraints enforce global axis-order consistency. Edge-distance variables use the supplied axis-specific inequalities, upper bounds, and Manhattan lower bounds. The listed edge weights all equal the metadata edge_weight.
