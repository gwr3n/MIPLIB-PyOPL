# sing326

A service operator must meet an exact coverage requirement across {T} indexed time slots. In each slot, the operator can assemble coverage from three sources.

First, there are pre-qualified adjustable segments. Each segment is associated with exactly one slot. If a segment is activated, it must deliver a coverage amount within a specified lower and upper threshold for that segment; if it is not activated, it delivers nothing. Delivered coverage from adjustable segments is charged per unit.

Second, there are discrete actions. Triggering an action incurs a fixed charge and produces predetermined coverage contributions in one or more slots according to a predefined contribution pattern.

Finally, any remaining shortfall in a slot can be compensated using an extremely expensive fallback source with unit price {fallback_unit_price}.

In addition to the coverage requirement, the operator must comply with a large set of internal policy rules. These rules are expressed as signed balance identities over a collection of binary decision nodes (some nodes correspond to activating a segment, some correspond to triggering an action, and others are internal auxiliary states). Only selections that satisfy all such identities are allowed.

The goal is to minimize total cost while exactly matching every slot's coverage requirement and satisfying all policy rules.

## Formulation notes

Uses 14978 adjustable segments, 8833 discrete actions, 40010 binary policy nodes, 20657 signed identities, and 24811 sparse action-to-slot contributions. Segment and action node values are linked directly to their respective decisions; auxiliary node prices are included in the objective as requested. Exact slot coverage is provided by segment delivery, action contributions, and nonnegative fallback.
