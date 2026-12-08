# neos-3072252-nete

Assume you are the operations manager of a thermal power plant. You need to create a generation schedule for the upcoming T time periods. For each time period, there is a specific minimum electricity demand that must be met, as detailed in Table D1. To reduce fuel waste, your objective is to minimize the total power generation over all periods while satisfying these demands. However, due to mechanical constraints and operational stability requirements, you are allowed to change the power output level (ramp up or down) at most K times throughout the entire schedule. In periods where no adjustment is made, the output must remain constant. Additionally, the generator is limited by a maximum power capacity of M.

## Formulation notes

A binary change indicator relaxes both directional equality links; when it is zero, adjacent output levels are equal. The sum of indicators over periods 2..T is limited by K.
