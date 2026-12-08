# sing44

A service operator must meet an exact coverage requirement across {T} indexed time slots. In each slot, the operator can assemble coverage from three sources.

First, there are pre-qualified adjustable segments. Each segment is associated with exactly one slot. If a segment is activated, it must deliver a coverage amount within a specified lower and upper threshold for that segment; if it is not activated, it delivers nothing. Delivered coverage from adjustable segments is charged per unit.

Second, there are discrete actions. Triggering an action incurs a fixed charge and produces predetermined coverage contributions in one or more slots according to a predefined contribution pattern.

Third, there are emergency fallback options. Each fallback option is tied to one slot. Purchasing an amount from an option increases coverage in that slot by the same amount and is charged at that option's unit price. A slot may have multiple fallback options with different unit prices.

In addition to the coverage requirement, the operator must comply with a large set of internal policy rules. These rules are expressed as signed balance identities over a collection of binary decision nodes (some nodes correspond to activating a segment, some correspond to triggering an action, and others are internal auxiliary states). Only selections that satisfy all such identities are allowed.

The goal is to minimize total cost while exactly matching every slot's coverage requirement and satisfying all policy rules.

## Formulation notes

Uses 15995 adjustable segments, 9865 discrete actions, 189 fallback options (21 with explicit bounds), 43524 binary policy nodes, and 22587 signed identities. Segment/action switches are linked to their corresponding node decisions. Auxiliary-node prices are included in the objective as clarified for the same problem family. Each slot is matched exactly by segment delivery, action contributions, and fallback amounts.
