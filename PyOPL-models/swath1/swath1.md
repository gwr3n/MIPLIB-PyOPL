# swath1

A radar surveillance center must assemble an operational surveillance plan for an airborne sensor platform. The plan is formed by assigning an activity level to each of {N_ACTIONS} candidate actions (identified by `action_id`). An action can represent, for example, dedicating effort to a specific track segment, committing to a particular operating pattern, or allocating a share of attention.

The goal is to minimize an overall mission cost, computed as a weighted sum of all action activity levels. The weights are provided in `data/objective_terms.csv`.

Activity levels use three business interpretations:
- Quantity-style effort for `action_id` in [{QUANTITY_ACTION_START}, {QUANTITY_ACTION_END}] (nonnegative, no preset upper bound).
- Share-style allocation for `action_id` in [{SHARE_ACTION_START}, {SHARE_ACTION_END}] (between 0 and 1).
- Commitment-style choices for `action_id` in [{COMMITMENT_ACTION_START}, {COMMITMENT_ACTION_END}] (0 or 1).

Some actions are not available in this instance and must remain inactive (their activity level is fixed to 0). Unavailable actions are defined by two patterns:
- A disabled tail range: `action_id` in [{DISABLED_TAIL_START_ACTION_ID}, {DISABLED_TAIL_END_ACTION_ID}].
- A family of disabled 4-action blocks tied to continuity indexing, described in the checkpoint indexing rules below.

The plan must follow several families of operational policies:

1) Coverage packages. There are {N_COVERAGE_PACKAGES} packages, each requiring exactly one coverage option to be chosen. The admissible options are listed in `data/coverage_package_options.csv`.

2) Configuration packages. There are {N_CONFIGURATION_PACKAGES} packages, each requiring exactly one configuration option to be chosen. The admissible options are listed in `data/configuration_package_options.csv`. This table follows a regular lane/segment/offset pattern (also described in `parameters`) and can be regenerated, but the CSV is kept as a fallback.

3) Route continuity checkpoints. There are {N_PATH_CHECKPOINTS} checkpoints. For each checkpoint, the total activity assigned to the entering side must equal the total activity assigned to the leaving side.

Checkpoint indexing uses a repeating lane/offset structure:
- `checkpoint_id` runs from 1 to {N_PATH_CHECKPOINTS}.
- `checkpoint_index = checkpoint_id - 1`.
- `lane_index = checkpoint_index // {CHECKPOINTS_PER_LANE}`.
- `offset_in_lane = checkpoint_index % {CHECKPOINTS_PER_LANE}`.

For each checkpoint, the leaving-side action IDs are generated as follows:
- Define `leave_window_start = {CHECKPOINT_LEAVE_WINDOW_FIRST_ACTION_ID} + checkpoint_index * {CHECKPOINT_LEAVE_WINDOW_STEP}`.
- Define the raw leave window as the consecutive range `[leave_window_start, leave_window_start + {CHECKPOINT_LEAVE_WINDOW_LENGTH} - 1]`.
- Remove exactly one disabled block of {DISABLED_BLOCK_SIZE} consecutive actions starting at `leave_window_start + lane_index * {DISABLED_BLOCK_SHIFT_PER_LANE}`.

For each checkpoint, the entering-side action IDs are generated as follows:
- Include one checkpoint-specific action: `{CHECKPOINT_SINGLETON_FIRST_ACTION_ID} + checkpoint_index`.
- Include a long arithmetic progression of length {CHECKPOINT_ENTER_AP_LENGTH} with step {CHECKPOINT_ENTER_AP_STEP}, starting at `{CHECKPOINT_ENTER_AP_FIRST_ACTION_ID} + checkpoint_index`.
- For `lane_index >= 1`, remove a 4-term slice of that arithmetic progression (the slice associated with the current lane) and replace it with 4 arithmetic-progression terms starting at `{CHECKPOINT_ENTER_REPLACEMENT_BASE_ACTION_ID} + 4 * (lane_index - 1) + offset_in_lane`, using step {CHECKPOINT_ENTER_REPLACEMENT_STEP}.

The disabled 4-action blocks mentioned above are exactly the blocks removed from the leaving-side windows, plus the disabled tail range.

4) Time-window budgets. There are {N_TIME_WINDOW_RULES} policies built from reusable time blocks. Each policy chooses a plus time block and a minus time block (two different blocks), and also includes a policy-specific companion set of coarse-weight terms.

Time blocks are generated as:
- `time_block_id` runs from 1 to {N_TIME_BLOCKS}.
- Block actions are the consecutive range starting at `{TIME_BLOCK_FIRST_ACTION_ID} + (time_block_id - 1) * {TIME_BLOCK_STEP}`, of length {TIME_BLOCK_SIZE}.

Time-window policies are generated as all ordered pairs `(plus_time_block_id, minus_time_block_id)` with `plus_time_block_id != minus_time_block_id`.

For each ordered pair, the coarse-weight companion set is generated as:
- Define `coarse_base = {TIME_WINDOW_COARSE_BASE_ACTION_ID} + (minus_time_block_id - 1) * {TIME_BLOCK_SIZE} + (plus_time_block_id - 1) * {TIME_WINDOW_COARSE_PLUS_STRIDE}`.
- For `coarse_block_index` from 0 to {TIME_WINDOW_COARSE_BLOCK_COUNT} - 1, include the consecutive block of length {TIME_WINDOW_COARSE_BLOCK_SIZE} starting at `coarse_base + coarse_block_index * {TIME_WINDOW_COARSE_BLOCK_STRIDE}`.

Each time-window policy enforces a weighted budget: the weighted combination of (coarse companion set, plus block, minus block) must not exceed {TIME_WINDOW_RHS}, using weights {COARSE_WEIGHT} and {UNIT_WEIGHT}.

## Formulation notes

Each package's listed activity levels sum to one, per clarification; action domains follow their declared quantity/share/commitment ranges, so package lists that include commitment actions retain those binary domains. The model includes the generated 80 entering/leaving continuity checks and 380 ordered time-window budgets, plus 401 disabled actions.
