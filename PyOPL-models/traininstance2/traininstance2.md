# traininstance2

A regional railway operator manages a single rail corridor with {num_stations} stations served by {num_trains} trains. The goal is to schedule the trains to minimize the weighted sum of arrival times at specific key stations, subject to strict deadlines and safety headway constraints. Each train has a specific weight reflecting its priority or passenger load. Certain trains must depart from or arrive at specific stations before a given deadline. Additionally, for safety reasons, a minimum headway of {headway_minutes} minutes must be maintained between any two consecutive trains at every station (both for arrival and departure).

## Formulation notes

Uses one integer delay-step variable per train, with at most two delayed trains and a maximum of five 5-minute steps. The user-approved interpretation adds the same train delay to every listed event, keeps train-ID order for headways, and does not constrain the unexplained train_capacity parameter. Only timetable events present in the supplied table are modeled; train 5 has events only at stations 1–2.
