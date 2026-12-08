# neos-5140963-mincio

Assume you are a delivery route planner for a courier service. You are responsible for planning the route for a single delivery vehicle that starts from a depot and must service N customer locations (including the depot itself as the start/end point). The cost (or distance) to travel between any two specific locations is provided in Table D. The goal is to determine the sequence of visits. The solution must satisfy three main conditions: 1) The vehicle must leave every location exactly once; 2) The vehicle must arrive at every location exactly once; 3) The route must form a single continuous loop, preventing any isolated sub-loops (subtours) where the vehicle cycles between a subset of locations without connecting to the rest. Specifically, auxiliary variables are used to enforce a strict visiting order to eliminate these sub-loops. Please output the minimum total travel cost to visit all locations and return to the start.

## Formulation notes

The model treats all N locations, including location 1, as nodes in one closed tour. Degree equalities enforce one arrival and departure per location; MTZ ordering constraints rule out disconnected subtours. The diagonal's large costs are retained in data, while explicit no-self-visit constraints prohibit them.
