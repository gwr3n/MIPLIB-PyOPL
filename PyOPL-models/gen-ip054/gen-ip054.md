# gen-ip054

Assume you are the logistics director of a polar expedition. You need to transport N different types of modular equipment to a remote base. Each equipment type has a specific 'Scientific Value' (or Cost), as shown in Table C1. The transportation mission is subject to M1 types of resource constraints (such as weight, volume, etc.) and must meet M2 types of performance requirements (such as power generation, thermal protection, etc.). 

The resource consumption of each equipment type is listed in Table C2, and the maximum limit for each resource is listed in Table C3. The performance contribution of each equipment type to the required metrics is listed in Table C4, and the minimum required standard for each performance metric is listed in Table C5.

Please output the quantity of each equipment type to be transported to minimize the total cost (or maximize value) while satisfying all resource limits and meeting all performance standards.

## Formulation notes

The model minimizes cost, following the description's lead objective clause. All supplied tables align internally at 30 equipment types, 4 resource constraints, and 23 performance targets. These table counts differ from metadata N=28 and M2=20; the model uses the complete supplied table rows and columns. C2/C3 and C4/C5 columns are aligned in their listed order because the matrices have no per-column headers.
