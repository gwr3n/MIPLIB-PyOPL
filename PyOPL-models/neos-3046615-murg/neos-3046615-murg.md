# neos-3046615-murg

You are a logistics director responsible for optimizing the service sequence for N distinct client locations. The operational efficiency is determined by the sequence-dependent travel times (or setup times) between locations, as detailed in the transition matrix in Table T1. Each client has specific service time requirements listed in Table T2: a strict 'Deadline' and a 'Minimum Earliest Arrival Time'. 

Your task is to model this as an optimization problem with the following logical specifications:
1. **Route Logic**: The model must determine the precise sequence of visits, ensuring exactly one arrival and one departure for every location.
2. **Time Tracking**: You must track the exact arrival time for each location. Crucially, this arrival time variable must have a strict lower limit corresponding to the 'Minimum Earliest Arrival Time' provided in the data.
3. **Delay Calculation**: You must calculate the 'Tardiness' for each location, defined as the positive duration by which the arrival time exceeds the Deadline.
4. **Time Continuity**: To mathematically enforce that the arrival time at a succeeding location correctly accumulates the travel time from the preceding location (especially for non-consecutive indices), the system utilizes a logical constraint mechanism involving a large constant parameter M.
5. **Objective**: The goal is to minimize the Net Total Cost. The cost function is composed of the sum of all Tardiness durations plus the sum of all Arrival Times, minus a fixed operational base credit K.

## Formulation notes

Per the clarified route structure, the model is a closed Hamiltonian cycle. One selected first location provides the time origin; its unique incoming return edge closes the cycle but is exempt from time continuity, since all setup times are positive. MTZ order variables eliminate subtours.
