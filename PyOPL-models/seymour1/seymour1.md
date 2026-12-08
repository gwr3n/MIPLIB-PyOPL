# seymour1

This is a set cover problem: we have N sets, and the goal is to select the minimum number of sets such that each integer i from 1 to I is covered exactly once. The sets available for selection are stored in two collections, S1 and S2, which correspond to the tables S1 and S2 in the data folder. These tables list the integers covered by each set. Each set in S1 can be selected either 0 or 1 times. Each set in S2 can be selected consecutively, with the selection count being a real number between 0 and 1 (inclusive). Whenever a set is selected a non-integer number of times, the integers it contains are also considered covered that corresponding non-integer number of times. 

## Formulation notes

The CSV tables contain 451 binary S1 sets and 921 continuous S2 sets. Their 33549 nonzero incidences are stored sparsely; each of the 4,944 elements is covered exactly once, and the objective minimizes the sum of selection amounts.
