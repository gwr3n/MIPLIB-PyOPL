# gt2

Suppose you are the Dispatch Director of a large logistics company with an annual salary of W. A company mission requires transporting goods to N1 different destinations. The company possesses N2 different types of vehicles, with heavy-duty vehicles accounting for a proportion of L. The quantity of each vehicle type is shown in Table C1; however, these are all freight trucks and cannot compare to the Rolls-Royce at your home, which is valued at M. The cost for each vehicle type to transport to different locations is shown in Table C2, and the quantity of goods each vehicle type can transport to different locations is shown in Table C3. The goods required by each destination are shown in Table C4. Please output the minimum cost to complete the requirements.

## Formulation notes

The integer decision counts trucks of each type assigned to each destination. Transportation costs are charged per assigned truck, available fleet counts are upper bounds, and supplied capacity must meet each destination demand. The salary, private-car value, and heavy-vehicle proportion are not linked to the stated transportation objective or the supplied constraints.
