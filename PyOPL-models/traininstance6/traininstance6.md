# traininstance6

A regional railway operator manages a single rail corridor with {num_stations} stations served by {num_trains} trains. The goal is to schedule the trains to minimize the weighted sum of arrival (or departure) times at specific key stations, subject to strict deadlines and safety headway constraints. Each train has a specific weight reflecting its priority. Certain trains must depart from or arrive at specific stations before a given deadline. Additionally, for safety reasons, a minimum headway of {headway_minutes} minutes must be maintained between any two consecutive trains at every station.

## Formulation notes

Uses the same clarified delay assumptions as traininstance2: one integer delay step per train, at most two delayed trains, common shift for that train's events, train-ID headway ordering, and no train_capacity constraint. Objective terms include both arrival and departure times according to objective_weights.csv.
