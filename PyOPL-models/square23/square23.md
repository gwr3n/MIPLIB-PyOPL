# square23

An archaeological restoration project requires repaving the Great Courtyard of an ancient palace. Historical records indicate the courtyard measures exactly {courtyard_side} by {courtyard_side} royal cubits. The restoration must use square marble slabs, as was traditional.

Ancient craftsmen were known to use slabs of any whole-cubit size that could fit entirely within the courtyard walls. The slabs varied from small 1×1 cubit pieces to much larger pieces, limited only by the courtyard's dimensions - no slab could extend beyond the walls.

The restoration guidelines specify:
- Complete floor coverage is mandatory - every point must have exactly one slab above it
- Slabs must not overlap
- All slab edges must be parallel to the courtyard walls
- No cutting of slabs is permitted - only whole-cubit dimensions allowed

The project budget is calculated per slab placed, regardless of size, due to the equal labor required for positioning and leveling each piece. The restoration committee wishes to minimize the total project budget.

The contractor has provided an initial sampling of available slab types for inspection. Note that the quarry can supply any valid size upon request - the sample merely demonstrates quality options.

## Formulation notes

Enumerates all 4324 integer-coordinate placements for square sizes 1 through 23. Unit-cell exact-cover constraints prevent both gaps and overlap. The objective minimizes the count of selected slabs; the provided sample is not treated as an exhaustive size list, and uniform per-slab labor cost does not change the minimizing solution.
