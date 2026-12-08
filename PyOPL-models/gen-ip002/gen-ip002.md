# gen-ip002

Assume you are the logistics director of a polar expedition. You need to transport N different types of modular equipment to a remote base. Each equipment type has a specific 'Scientific Value' (or Cost), as shown in Table C1. The transportation mission is subject to M1 types of resource constraints (such as weight, volume, etc.) and must meet M2 types of performance requirements (such as power generation, thermal protection, etc.). 

The resource consumption of each equipment type is listed in Table C2, and the maximum limit for each resource is listed in Table C3. The performance contribution of each equipment type to the required metrics is listed in Table C4, and the minimum required standard for each performance metric is listed in Table C5.

Please output the quantity of each equipment type to be transported to minimize the total cost (or maximize value) while satisfying all resource limits and meeting all performance standards.

## Formulation notes

The model minimizes total cost, following the description's lead objective clause. The benchmark inputs are inconsistent: metadata states N=28, M1=4, M2=20; C1/C2 contain 40 equipment rows, C2 has 24 resource columns, C3 has 23 limits, C4 contains IDs only, and C5 is empty. The `.dat` therefore uses an explicitly illustrative 4-equipment, 2-resource, 2-performance sample and is not the full benchmark instance.
