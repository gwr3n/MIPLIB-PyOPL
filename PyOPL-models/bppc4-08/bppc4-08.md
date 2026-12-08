This is a bin packing problem with the goal of minimizing the standard weight 
h
. There are a total of 
I
 items, each with a corresponding weight, and the mapping between items and their weights is stored in the table "weight". These items need to be packed into several bins numbered from 0 to 
N
, with each item allowed to be placed in exactly one bin. Each item can only be put into one of the specified bins, and this constraint is stored in the table "B1". The matching between items and bins must also satisfy 
M
 requirements, all following the same structure: given a set of (item, bin) pairs, if any of these pairs matches the actual item-bin assignment, the corresponding item's weight is counted. The total weight counted in each requirement must not exceed 
h
, and this constraint is stored in the table "B2".
