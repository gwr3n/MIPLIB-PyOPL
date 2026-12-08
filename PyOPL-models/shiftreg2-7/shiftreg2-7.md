# shiftreg2-7

A service organization is planning staffing for a single day that is divided into {N_time_slots} equal time slots (each slot is {time_granularity_minutes} minutes). There are {N_employees} employees available, identified as employee_id = 0..{N_employees_minus_1}.

The operation has {N_activities} service lines, identified by short activity codes: {activity_codes}. In each time slot, a scheduled employee can either be off duty, be on a short break, be on a meal break, or actively work on exactly one service line.

During the day, each service line is open only in certain time slots. When a service line is open in a given time slot, the business sets a target staffing level for that service line: how many employees should be actively working on that line in that slot.

If the schedule assigns fewer employees than the target for a service line in a given time slot, the shortfall is called understaffing. If the schedule assigns more employees than the target, the surplus is called overstaffing. Both are allowed but create a cost. The costs are time-dependent and service-line-dependent: every (time slot, service line) pair has its own understaffing and overstaffing penalty rates. A penalty rate is charged per person-slot of deviation (one person-slot means one missing or extra employee in one time slot for that service line).

**Crucially, the organization does not need to utilize all available employees.** Each employee can either be assigned a shift or remain completely unassigned for the day. If an employee is unassigned, they do not work in any time slot, do not follow the rulebook described below, and incur zero labor cost. If an employee is assigned a shift, their day is described as a sequence of statuses over time defined by a compact rulebook, and due to the minimum work requirement ({min_work_slots} slots), assigned employees will necessarily work at least that amount.

Which sequences are allowed for assigned employees is defined by a compact rulebook (a small graph of states and labeled transitions). The business meaning is that the rulebook encodes what can happen next in an employee's day: remaining off duty, starting to work on a service line, continuing the same service line work stretch, taking a short break, taking a longer meal break, and ending the shift and staying off duty afterwards.

In addition, the organization has shift policy rules expressed in time-slot units for assigned employees:
- A scheduled employee must be classified as either a short shift (at most {short_shift_max_work_slots} working slots) or a long shift (at least {long_shift_min_work_slots} working slots).
- A short shift must include exactly {short_break_slots_short_shift} time slot of short break.
- A long shift must include exactly {short_break_slots_long_shift} time slots of short break and must additionally include a meal break that lasts exactly {meal_break_slots_long_shift} consecutive time slots.

The goal is to choose which employees to assign and their daily status sequences to minimize the total daily operating cost, which includes labor cost for working time and the time- and service-line-specific penalties for understaffing and overstaffing.

## Formulation notes

Assigned employees follow one path through the supplied time-expanded rulebook from q0; unassigned employees use no transitions. Work limits, short/long shift classification, and exact breaks are enforced per assigned employee. The model tracks staffing separately for each open activity/time pair and includes the corresponding labor and deviation costs.
