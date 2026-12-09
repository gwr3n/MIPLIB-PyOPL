# Benchmark model generation statistics

This ledger records the benchmark model generation completed in this
conversation. Validation is compile-only with the Gurobi backend; no generated
model was solved.

## Summary

| Metric | Count |
| --- | ---: |
| Benchmark instances | 223 |
| Model/data pairs generated | 219 |
| Pairs compiled successfully with Gurobi | 219 |
| Models solved | 0 |
| Instances remaining | 4 |

Every listed instance has a matching `.mod` and `.dat` file under
`PyOPL-models/<instance>/`. Historical elapsed times and compile-attempt counts were
reconstructed from the session event log. The recent per-instance elapsed and
compile-attempt figures were recovered from that log.
Elapsed time is the interval from the first tool action accessing an
instance's benchmark/model files to its
first confirmed successful compile, rounded to the nearest second. Recompiles
count subsequent compiler invocations, including failed retries and backend
revalidation. Eleven early models were later recompiled together with Gurobi;
that shared batch took 4.86 seconds total, which cannot be apportioned reliably
per model. Compiler runtimes are shown in parentheses only where separately
recorded. No model was solved.

For `gen-ip016`, `gen-ip021`, and `gen-ip036`, elapsed times below are recovered
from the session event log. Their common compile command ran from 18:45:00.079
to 18:45:02.436 (2.36 seconds total for all three, including command startup);
the log does not expose per-model compiler runtimes. Each pair had one
successful Gurobi compile and no compiler retries. The initial script launch
failed before invoking the compiler and is not counted as a compile attempt.

`ex1010-pi` is compiled against a small illustrative data sample because its
referenced benchmark file `data/S1.csv` is absent. It remains outstanding as a
full benchmark instance, so it is included in the remaining-instance count.
`gmu-35-40` declares M=319, but its supplied revenue and volume tables contain
only units 0–199. Its current pair uses those 200 supplied rows and remains
outstanding until the metadata/data mismatch is resolved. `gmu-35-50` also
declares M=319 and references units through 318 in its conflict and ESG data,
but its revenue and capital tables contain only units 0–199. Its pair compiles
against a labeled 3-project illustrative sample and remains outstanding
pending the missing benchmark data.
`gen-ip002` has a compiled pair using a labeled illustrative sample because
its C4 file contains only equipment IDs and its C5 file is empty. Performance
coefficients and minimum targets are missing, so it remains outstanding as a
full benchmark instance. The sample uses 4 equipment types, 2 resource
constraints, and 2 performance metrics; its objective minimizes cost, following
the description's lead clause.
`gen-ip054` uses internally aligned supplied tables for 30 equipment types, 4
resource constraints, and 23 performance targets, but metadata declares N=28
and M2=20. It remains outstanding pending resolution of that mismatch.
`h50x2450` has a compiled pair, but its topology connects only nodes 1–50; nodes
51–80 have no incident edges. The model retains the stated all-node connection
requirement, so the full instance remains outstanding pending topology repair.
`mad` has a compiled pair, but its quality-score table supplies no minimum
thresholds. Its C4 triplets also omit all 10 indicator values for stock 6, which
were provisionally zero-filled; the pair remains incomplete pending data repair.
`gsvm2rl3` has a compiled pair, but its stated 1200W power cap has no supporting
power-consumption data; it remains outstanding as a full benchmark instance.
`neos-3610051-istra` remains pending: the drift rule was clarified, but no relation
was specified for its C4 stage-link pairs, so no model/data files were generated.
`neos-5192052-neckar` remains pending at the user's direction because three
conversion outputs and one production-line record are unaccounted for, and the
distribution-zone/contract-capacity mappings are not specified.
`neos-3610173-itata` has a compiled illustrative 3-node sample because all four
referenced benchmark data files are missing; it remains outstanding as a full
benchmark instance.
`neos-3754480-nidda` remains pending: the lower/upper fitting equations,
parameter domains, and global-constraint senses were not specified.
`p2m2p1m1p0n100` remains pending at the user's direction: item values and a
capacity limit are absent from the benchmark data.

## Per-instance log

| Instance | Model/data pair | Gurobi compile | Recompiles | Elapsed to first successful compile (compiler runtime) | Solved | Notes |
| --- | --- | --- | --- | --- | --- | --- |
| `30n20b8` | Yes | Passed | 2 | 4m 59s | No | |
| `50v-10` | Yes | Passed | 1 | 44s | No | |
| `ab51-40-100` | Yes | Passed | 1 | 1m 42s | No | |
| `ab67-40-100` | Yes | Passed | 1 | 2m 11s | No | |
| `ab69-40-100` | Yes | Passed | 1 | 2m 26s | No | |
| `ab71-20-100` | Yes | Passed | 1 | 1m 29s | No | |
| `ab72-40-100` | Yes | Passed | 1 | 1m 43s | No | |
| `acc-tight2` | Yes | Passed | 3 | 2m 15s | No | |
| `acc-tight4` | Yes | Passed | 1 | 1m 45s | No | |
| `acc-tight5` | Yes | Passed | 1 | 2m 24s | No | |
| `air03` | Yes | Passed | 1 | 2m 08s | No | |
| `air04` | Yes | Passed | 1 | 7m 30s | No | |
| `air05` | Yes | Passed | 0 | 6s | No | |
| `app1-1` | Yes | Passed | 0 | 1m 01s | No | |
| `assign1-5-8` | Yes | Passed | 0 | 34s | No | |
| `bab1` | Yes | Passed | 0 | 1m 52s | No | |
| `bab2` | Yes | Passed | 3 | 3m 14s | No | Corrected directed-flow signs to origin `+1`, destination `-1`; mix-share denominator uses all vehicle-side decisions. Singleton package candidate groups cannot be opened under the exactly-two-boundaries rule. |
| `bab5` | Yes | Passed | 0 | 1m 14s | No | Directed-flow convention is origin `+1`, destination `-1`; selecting a parent requires at least one listed child. |
| `bab6` | Yes | Passed | 0 | 1m 33s | No | Directed-flow convention is origin `+1`, destination `-1`; mix denominator matches the window-member activity set. A selected parent requires at least one listed child. |
| `b-ball` | Yes | Passed | 0 | 18s | No | |
| `beasleyC1` | Yes | Passed | 0 | 28s | No | |
| `beasleyC2` | Yes | Passed | 0 | 17s | No | |
| `beasleyC3` | Yes | Passed | 0 | 16s | No | |
| `bienst1` | Yes | Passed | 0 | 1m 57s | No | Origin net inflow derived as the negative sum of other sites' net inflows. Assumption: degree requirements sum activation amounts, so fractional activations count fractionally; no separate lane-use indicator is supplied. |
| `bienst2` | Yes | Passed | 0 | 23s | No | Origin net inflow derived as the negative sum of other sites' net inflows. Assumption: degree requirements sum activation amounts, so fractional activations count fractionally; no separate lane-use indicator is supplied. |
| `bnatt400` | Yes | Passed | 0 | 36s | No | Boolean states encoded with truth-table pattern-match binaries. |
| `bnatt500` | Yes | Passed | 0 | 19s | No | Boolean states encoded with truth-table pattern-match binaries. Feasibility was not checked because the model was not solved. |
| `bppc4-08` | Yes | Passed | 0 | 37s | No | |
| `bppc6-02` | Yes | Passed | 0 | 29s | No | Metadata reports M=289; the supplied B2 data contains 288 rows, all of which are modeled. |
| `bppc6-06` | Yes | Passed | 0 | 17s | No | Metadata reports M=253; the supplied B2 data contains 252 rows, all of which are modeled. |
| `bppc8-02` | Yes | Passed | 0 | 25s | No | Metadata reports M=39; supplied B2 data contains 38 rows, all of which are modeled. T is omitted because no durations connect days to heat load. |
| `bppc8-09` | Yes | Passed | 0 | 25s | No | Metadata reports M=49; supplied B2 data contains 48 rows, all of which are modeled. P and L are omitted because no heavy-duty-truck mapping or per-segment capacity data is supplied. |
| `chromaticindex32-8` | Yes | Passed | 0 | 17s | No | Graph generated from instance topology: 384 nodes, 575 links; maximum degree 3, with 4 colors available. |
| `chromaticindex128-5` | Yes | Passed | 0 | 18s | No | Graph generated from instance topology: 1,536 nodes, 2,303 links; maximum degree 3, with 4 colors available. |
| `chromaticindex256-8` | Yes | Passed | 0 | 16s | No | Graph generated from instance topology: 3,072 nodes, 4,607 links; maximum degree 3, with 4 colors available. |
| `chromaticindex512-7` | Yes | Passed | 0 | 17s | No | Graph generated from instance topology: 6,144 nodes, 9,215 links; maximum degree 3, with 4 colors available. |
| `chromaticindex1024-7` | Yes | Passed | 0 | 42s | No | Graph generated from instance topology: 12,288 nodes, 18,431 links; maximum degree 3, with 4 colors available. |
| `comp07-2idx` | Yes | Passed | 0 | 2m 26s | No | 131 courses, 434 required meetings, 380 conflicts, 667 blackouts, 19 rooms, 637 capacity-penalty records, and 77 curricula. |
| `comp08-2idx` | Yes | Passed | 0 | 37s (0.24s) | No | 86 courses, 324 required meetings, 159 conflicts, 478 blackouts, 18 rooms, 445 capacity-penalty records, and 61 curricula. |
| `comp12-2idx` | Yes | Passed | 0 | 26s (0.12s) | No | 88 courses, 218 required meetings, 519 conflicts, 1,368 blackouts, 11 rooms, 175 capacity-penalty records, and 146 curricula. |
| `comp21-2idx` | Yes | Passed | 0 | 24s (0.18s) | No | 94 courses, 327 required meetings, 302 conflicts, 463 blackouts, 18 rooms, 330 capacity-penalty records, and 78 curricula. |
| `cost266-UUE` | Yes | Passed | 0 | 9m 30s | No | Used all 666 supplied demands; metadata lists 1,296. |
| `csched007` | Yes | Passed | 0 | 49s | No | 50 tasks; fixed-duration resource capacity enforced through tick 200. |
| `csched008` | Yes | Passed | 0 | 19s | No | 50 tasks; makespan objective; latest possible occupied tick is 190 within the supplied horizon. |
| `csched010` | Yes | Passed | 0 | 13s | No | 50 tasks; positive delay after target; latest possible occupied tick is 198. |
| `cvs08r139-94` | Yes | Passed | 0 | 31s | No | 287 collection memberships; same-chamber consistency enforced per collection. Storage costs and digital-catalog flags do not affect the maximum-count objective. |
| `cvs16r106-72` | Yes | Passed | 0 | 12s | No | 220 group memberships; same-lab consistency enforced per group. |
| `cvs16r128-89` | Yes | Passed | 0 | 15s | No | 283 timeline memberships; one chamber per timeline. No total energy-budget limit is supplied, so none is imposed. |
| `cvs16r70-62` | Yes | Passed | 0 | 11s | No | 200 cluster memberships; same-module consistency enforced per cluster. Ring travel and water efficiency do not constrain the maximum-count objective. |
| `cvs16r89-60` | Yes | Passed | 0 | 13s | No | 187 service/thread memberships; same-TPU consistency per service. Prime-TPU latency and power use do not constrain the supplied maximum-count objective. |
| `decomp1` | Yes | Passed | 0 | 1m 07s | No | Assumed each listed service is deployed once. 589 policy requirements; 170 services have no listed policies. The 450kW cap lacks per-service power data and is not modeled. |
| `decomp2` | Yes | Passed | 0 | 14s | No | Assumed each listed service is deployed once. 589 policy requirements; 170 services have no listed policies. Standardized slots and hardware classes require no additional allocation constraint. |
| `drayage-100-12` | Yes | Passed | 1 | 1m 33s | No | Corrected the aggregate-rule sign to match the explicit template in the sibling instance metadata. 4,160 pair-time rules and 65 aggregate rules over 40 orders; omitted 65 metadata-identified redundant rules. |
| `drayage-100-23` | Yes | Passed | 0 | 41s | No | 4,160 pair-time rules and 65 aggregate rules over the 40-order subset; omitted 65 metadata-identified redundant rules. |
| `drayage-25-23` | Yes | Passed | 0 | 19s | No | 4,160 pair-time rules and 65 aggregate rules over the 40-order subset; omitted 65 metadata-identified redundant rules. |
| `drayage-25-27` | Yes | Passed | 0 | 15s | No | 4,160 pair-time rules and 65 aggregate rules over the 40-order subset; omitted 65 metadata-identified redundant rules. |
| `drayage-25-32` | Yes | Passed | 0 | 14s | No | 4,160 pair-time rules and 65 aggregate rules over the 40-order subset; omitted 65 metadata-identified redundant rules. |
| `eil33-2` | Yes | Passed | 0 | 44s | No | Set-partitioning model; 4,516 routes and 44,243 route-customer incidences. Weight and fixed per-customer revenue do not affect the minimum-cost objective. |
| `eilA101-2` | Yes | Passed | 0 | 39s | No | Sparse set-partitioning model; 65,832 routes and 959,373 route-customer incidences. Weight and fixed per-customer revenue do not affect the minimum-cost objective. |
| `eilC76-2` | Yes | Passed | 0 | 14s | No | Sparse set-partitioning model; 28,599 routes and 314,837 route-customer incidences. Weight and fixed per-customer revenue do not affect the minimum-cost objective. |
| `ej` | Yes | Passed | 0 | 11s | No | Minimize positive integer generator count subject to exact integer power balance. Phase-lead and reactive-power-factor statements are not connected to model variables or additional supplied data. |
| `enlight11` | Yes | Passed | 0 | 20s | No | Enforces even-toggle parity for each of 121 cells over 561 move-cell incidences. Benchmark metadata labels the instance infeasible; not solver-verified (compile-only). |
| `enlight4` | Yes | Passed | 0 | 10s | No | Enforces even-toggle parity for each of 16 cells over 64 move-cell incidences. Benchmark metadata labels the instance infeasible; not solver-verified (compile-only). |
| `enlight8` | Yes | Passed | 0 | 10s | No | Enforces even-toggle parity for each of 64 cells over 288 move-cell incidences. |
| `enlight9` | Yes | Passed | 0 | 9s | No | Enforces even-toggle parity for each of 81 cells over 369 move-cell incidences. Benchmark metadata labels the instance infeasible; not solver-verified (compile-only). |
| `enlight_hard` | Yes | Passed | 0 | 10s | No | Enforces even-toggle parity for each of 100 cells over 460 move-cell incidences. |
| `ex10` | Yes | Passed | 0 | 54s | No | Rotatable 10×10 jigsaw; boundary-zero orientation and conditional adjacent-edge matching, with empty cells allowed by the maximize-placed-pieces objective. Metadata reports 100 placed; not solver-verified. |
| `ex1010-pi` | Yes | Passed | 0 | 39s | No | Standard set cover (at least one cover). `data/S1.csv` is absent; the `.dat` contains a labeled 5-set/4-item illustrative sample, not the 25,200-set/1,468-item benchmark instance. |
| `ex9` | Yes | Passed | 0 | 27s | No | Rotatable 9×9 wafer-module array; 81 modules, thermal-zero boundary placement, and conditional matching of adjacent bus IDs. Power statements add no supplied limit or objective term; metadata reports 81, not solver-verified. |
| `exp-1-500-5-5` | Yes | Passed | 0 | 43s | No | 5 products over 50 periods; single-product furnace, capacity/setup, inventory/backlog balance, and zero ending accounts. Assumed zero initial inventory/backlog and continuous quantities; no sustainability-credit limit is supplied. |
| `f2gap201600` | Yes | Passed | 0 | 21s | No | 1,600 binary product options and 20 signed coverage-threshold constraints. Interpreted set selection as at most once and each exposure threshold as a minimum; retained negative costs and coverage. |
| `f2gap401600` | Yes | Passed | 0 | 15s | No | 1,600 binary raw-material options and 40 signed efficacy-threshold constraints. Interpreted each available material as selectable at most once; retained negative costs and efficacy. |
| `f2gap40400` | Yes | Passed | 0 | 24s | No | 400 binary employee options and 40 signed task-contribution constraints. Interpreted each candidate employee as selectable at most once; age statements lack employee-specific data/rules. |
| `f2gap801600` | Yes | Passed | 0 | 16s | No | 1,600 binary employee options and 80 signed task-contribution constraints; retained negative salaries and contributions. |
| `fast0507` | Yes | Passed | 0 | 22s | No | Sparse set cover with 63,009 packages, 507 tasks, and 409,349 package-task incidences; easy/hard costs are 1/2. Current-quarter direct cost only; metadata objective not solver-verified. |
| `flugpl` | Yes | Passed | 0 | 79s | No | 6 periods; retained fleet capped at 90% of prior fleet, replenishment modeled as new aircraft, and standard cost charged per active aircraft-period. Assumed integer fleet counts; overtime limits are zero in all periods. |
| `flugplinf` | Yes | Passed | 0 | 73s | No | Pilot attrition modeled as floor(90% of regular plus student pilots), with surviving students promoted after training. Strict budget is encoded as cost ≤ 1,199,999 (integer costs); metadata says impossible, not solver-verified. |
| `g200x740` | Yes | Passed | 0 | 23s | No | 200-node, 740-corridor fixed-charge flow with 1,500-unit link caps and balanced net demand. Retrograde signaling and future upgrade ranking do not affect immediate cost. |
| `gen-ip002` | Yes | Passed | 0 | 25s (0.002s) | No | Compiled with an illustrative 4-equipment, 2-resource, 2-performance sample due to incomplete/mismatched benchmark tables; remains incomplete as a full benchmark instance. |
| `gen-ip016` | Yes | Passed | 0 | 3m 45s | No | Integer asset quantities maximize supplied expected yield subject to 24 signed exposure upper bounds; 28 assets and 672 supplied coefficients. |
| `gen-ip021` | Yes | Passed | 0 | 3m 45s | No | Integer material-layer quantities minimize acquisition cost while meeting 28 attenuation targets; 35 materials and 945 supplied interactions. Quarantine timing and sinking-fund statements are not modeled. |
| `gen-ip036` | Yes | Passed | 0 | 3m 40s | No | Integer asset quantities maximize supplied expected yield subject to 46 signed exposure upper bounds; 29 assets and 1,303 supplied coefficients. Missing coefficient pairs are zero. |
| `gen-ip054` | Yes | Passed | 0 | 36s (0.006s) | No | Minimize cost using the internally aligned tables (30 equipment, 4 resources, 23 performance targets); metadata declares N=28, M2=20, so the instance remains incomplete pending reconciliation. |
| `glass-sc` | Yes | Passed | 0 | 26s (5.486s) | No | Set partitioning: choose among 214 candidate sets so all 6,119 integers are covered exactly once; 63,918 set-element incidences. |
| `gmu-35-40` | Yes | Passed | 0 | 76s | No | Available tables cover 200 units and 6 periods, despite metadata M=319. 403 conflict groups and 8 ecological metrics are modeled; smoothing follows the stated batch indices 2..T−1. Incomplete pending resolution of the unit-count mismatch. |
| `gmu-35-50` | Yes | Passed | 1 | 1m 24s (0.004s) | No | Metadata declares M=319 and C1/C3 reference units through 318, but C2/R contain only units 0–199. Compiled with a labeled 3-project illustrative sample; incomplete pending missing benchmark data. |
| `gr4x6` | Yes | Passed | 3 | 38s (0.003s) | No | 4 factories and 6 customers; fixed route-opening and per-unit shipping costs, exact supply/demand balances, and route-open links. Total supply and demand are both 115. W is described as market value, not a budget cap; the N-DM requirement has no route mapping, so neither is modeled. |
| `graph20-20-1rand` | Yes | Passed | 0 | 1m 53s (0.004s) | No | Maximizes edge-disjoint nonempty cuts on the connected 20-node, 37-trail graph; each active cut is one distinct barrier partition. |
| `graph20-80-1rand` | Yes | Passed | 0 | 1m 07s (0.004s) | No | Maximizes edge-disjoint nonempty cuts on the connected 20-node, 99-corridor graph; each active cut is one distinct barrier partition. |
| `graph40-20-1rand` | Yes | Passed | 0 | 14s (0.005s) | No | Maximizes edge-disjoint nonempty cuts on the connected 40-node, 151-conduit graph; each active cut is one distinct barrier partition. |
| `graph40-40-1rand` | Yes | Passed | 0 | 12s (0.006s) | No | Maximizes edge-disjoint nonempty cuts on the connected 40-node, 275-cable graph; each active cut is one distinct protocol partition. |
| `graph40-80-1rand` | Yes | Passed | 0 | 13s (0.007s) | No | Maximizes edge-disjoint nonempty cuts on the connected 40-node, 431-pipe graph; each active cut is one distinct firewall partition. |
| `graphdraw-gemcutter` | Yes | Passed | 0 | 1m 30s (0.014s) | No | Grid layout with 8 entities, 11 weighted edges, and 28 pairwise orientation choices; applies axis transitivity and anchor-deviation lower bound. |
| `graphdraw-grafo2` | Yes | Passed | 0 | 29s (0.110s) | No | Grid layout with 67 entities, 73 edges, and 2,211 pairwise orientation choices; applies transitivity and edge-distance bounds. |
| `graphdraw-mainerd` | Yes | Passed | 0 | 21s (0.040s) | No | Grid layout with 31 entities, 33 edges, and 465 pairwise orientation choices; applies transitivity and edge-distance bounds. |
| `graphdraw-opmanager` | Yes | Passed | 0 | 19s (0.077s) | No | Grid layout with 48 entities, 54 edges, and 1,128 pairwise orientation choices; applies transitivity and edge-distance bounds. |
| `gsvm2rl11` | Yes | Passed | 0 | 50s (1.687s) | No | 500-sample, 500-feature class-weighted hinge model with M-relaxed manual review, 50-review cap, and 250,000 expression entries. |
| `gsvm2rl12` | Yes | Passed | 0 | 26s (1.663s) | No | 500-sample, 500-feature class-weighted hinge model with M-relaxed deviant flags and 250,000 expression entries. |
| `gsvm2rl3` | Yes | Passed | 0 | 50s (0.026s) | No | 60-sample, 60-feature class-weighted hinge model; manual cases bypass margin via indicator implication. The 1200W cap lacks power data, so the instance remains incomplete. |
| `gsvm2rl5` | Yes | Passed | 0 | 20s (0.083s) | No | 100-sample, 100-feature class-weighted hinge model; flagged outliers bypass the margin via indicator implication. |
| `gsvm2rl9` | Yes | Passed | 0 | 21s (0.239s) | No | 200-sample, 200-feature class-weighted hinge model with M-relaxed exception flags and residual hinge penalties. |
| `gt2` | Yes | Passed | 0 | 35s (0.006s) | No | Minimum-cost integer truck assignment for 17 vehicle types and 12 destinations, respecting fleet availability and location-specific capacity requirements. |
| `h50x2450` | Yes | Passed | 0 | 1m 50s (0.026s) | No | Rooted network design for 80 nodes; source topology connects only nodes 1–50, leaving 51–80 isolated. Model retains the all-node connectivity requirement; full instance pending data repair. |
| `h80x6320d` | Yes | Passed | 0 | 26s (0.062s) | No | Rooted water-pipeline arborescence for 80 connected nodes, with bidirectional flow, fixed construction cost, and variable flow cost. |
| `iis-glass-cov` | Yes | Passed | 0 | 22s (6.095s) | No | Set partitioning over 214 candidate sets and 5,375 integers; 56,133 set-element incidences, with exact-one coverage. |
| `iis-hc-cov` | Yes | Passed | 0 | 34s (19.298s) | No | Set partitioning over 297 candidate sets and 9,727 integers; 142,971 set-element incidences, with exact-one coverage. |
| `irp` | Yes | Passed | 0 | 31s (3.331s) | No | Minimum-cost set partitioning over 20,315 candidate schedules and 39 requirements; 98,254 route-requirement incidences. |
| `k16x240b` | Yes | Passed | 0 | 34s (0.006s) | No | Fixed-charge bidirectional flow over 16 nodes and 120 vectors, with direction-specific fees and a 1,000-unit capacity per active direction. |
| `leo1` | Yes | Passed | 0 | 30s (3.853s) | No | Minimum-cost binary action selection with limits over 437 groups and exact target lower bounds for 155 targets; 117,757 sparse incidences. |
| `leo2` | Yes | Passed | 0 | 23s (6.551s) | No | Minimum-cost binary action selection with limits over 437 groups and exact target lower bounds for 155 targets; 197,760 sparse incidences. |
| `mad` | Yes | Passed | 0 | 29m 21s (0.019s) | No | Portfolio MAD with 20 industry choices and 10 sector caps; quality thresholds are omitted and stock 6 sensitivity entries are zero-filled, so the full instance remains incomplete. |
| `markshare1` | Yes | Passed | 0 | 18s (0.003s) | No | Selects from 50 unique bundles to minimize shortfall across 6 markets without exceeding targets. |
| `markshare_4_0` | Yes | Passed | 0 | 19s (0.002s) | No | Binary selection of 30 products minimizes under-target exposure shortfall over four markets; over-target exposure is allowed. |
| `markshare_5_0` | Yes | Passed | 0 | 26s (0.003s) | No | Binary acceptance of 40 relief packages maximizes total fulfilled exposure under strict target capacities; package costs are excluded. |
| `mas74` | Yes | Passed | 0 | 30s (0.009s) | No | Selects up to 20 of 150 unique cutting plans; continuous emergency-pack quantity supplies any residual demand across 12 item types. |
| `mas76` | Yes | Passed | 0 | 23s (0.008s) | No | Selects up to 15 of 150 unique cutting plans; continuous emergency-pack quantity supplies any residual demand across 11 item types. |
| `mc7` | Yes | Passed | 0 | 18s (0.019s) | No | Fixed-charge bidirectional flow for 400 reactors and 760 pipeline vectors, with direction-specific costs and 169-unit capacity. |
| `mc8` | Yes | Passed | 0 | 14s (0.019s) | No | Fixed-charge bidirectional water flow for 400 nodes and 760 pipelines, with direction-specific costs and 187-unit capacity. |
| `mik-250-20-75-1` | Yes | Passed | 0 | 27s (0.049s) | No | Mixed-integer capacity planning for 75 stations, 100 products, and 20 global upgrades; includes Titan activation and local generator limits. |
| `mik-250-20-75-2` | Yes | Passed | 0 | 22s (0.033s) | No | Capacity orchestration for 75 stations, 100 products, and 20 continuous global upgrades; includes Titan activation and local generator limits. |
| `mik-250-20-75-3` | Yes | Passed | 0 | 18s (0.032s) | No | Maximizes operational yield across 75 stations, 100 products, and 20 continuous global upgrades; local generator limits enforced. |
| `mik-250-20-75-4` | Yes | Passed | 0 | 26s (0.032s) | No | Maximizes operational margin over 75 stations and 100 products, with 20 continuous global upgrades and local cooling-unit limits. |
| `mik-250-20-75-5` | Yes | Passed | 0 | 16s (0.048s) | No | Maximizes operational surplus across 75 stations, 100 products, and 20 continuous global upgrades; local generator limits enforced. |
| `neos-1425699` | Yes | Passed | 0 | 35s (0.004s) | No | Minimum-cost two-tier supply chain with 2 plants, exactly 4 of 5 centers, and integer flows to 14 customers. |
| `neos-1430701` | Yes | Passed | 0 | 34s (0.212s) | No | Maximizes power across 156 channels with 200 regional groups, 162 interference conflicts, and 150 conditional master regulations. |
| `neos-2624317-amur` | Yes | Passed | 0 | 1m 18s (0.705s) | No | 15-period integer production model with four periodic constraint families and 282 structural rows (226 equalities, 56 upper bounds). |
| `neos-2626858-aoos` | Yes | Passed | 0 | 29s (0.712s) | No | 15-period integer production model with four periodic constraint families and 282 structural rows; metadata labels it infeasible, not solver-verified. |
| `neos-2652786-brda` | Yes | Passed | 0 | 38s (0.715s) | No | 15-period integer production model with four periodic constraint families and 282 structural rows (226 equalities, 56 upper bounds). |
| `neos-2656603-coxs` | Yes | Passed | 0 | 25s (0.697s) | No | 15-period integer production model with four periodic constraint families and 282 structural rows (226 equalities, 56 upper bounds). |
| `neos-2657525-crna` | Yes | Passed | 0 | 23s (0.697s) | No | 15-period integer production model with four periodic constraint families and 282 structural rows (226 equalities, 56 upper bounds). |
| `neos-3046601-motu` | Yes | Passed | 0 | 44s (0.004s) | No | Single-robot Hamiltonian path across 17 welding points, with start-time windows, sequence-dependent setup times, and tardiness. |
| `neos-3046615-murg` | Yes | Passed | 0 | 58m 22s (0.004s) | No | Closed 16-location cycle with the return-to-start edge exempt from time continuity, per clarification. |
| `neos-3072252-nete` | Yes | Passed | 0 | 46s (0.003s) | No | 144-period generation schedule minimizes total output subject to demand, capacity, and at most 10 changes. |
| `neos-3118745-obra` | Yes | Passed | 0 | 53s (0.018s) | No | Binary task-subcontractor assignment with global subcontractor capacities, zone limits, and minimum unrealized-profit objective. |
| `neos-3610040-iskar` | Yes | Passed | 0 | 48s (0.130s) | No | Pressure and compressor optimization for 344 nodes, 324 segments, and 85 compressors; assumes nonnegative pressure absent lower bounds. |
| `neos-3610173-itata` | Yes | Passed | 0 | 32s (0.002s) | No | Compiled with an illustrative 3-node, 2-pump, 3-segment sample; referenced benchmark data files are absent, so the full instance remains incomplete. |
| `neos-3611447-jijia` | Yes | Passed | 0 | 28s (0.140s) | No | Pressure/compressor model for 385 nodes and 364 segments; assumes nonnegative pressure because only upper bounds are supplied. |
| `neos-3611689-kaihu` | Yes | Passed | 0 | 37s (0.129s) | No | Battery-state scheduling for 332 nodes, 312 segments, and 88 chargers, with stage continuity and direction-specific energy-change boosts. |
| `neos-4333596-skien` | Yes | Passed | 0 | 3m 46s (2.663s) | No | Network model with 545 continuous flows, 460 facility binaries, conservation/link constraints, 428 aggregate capacity rows, and 5 demand equalities. |
| `neos-5140963-mincio` | Yes | Passed | 0 | 24s (0.003s) | No | Minimum-cost closed tour through 14 locations with degree constraints and MTZ subtour elimination. |
| `neos-631517` | Yes | Passed | 0 | 28s (0.621s) | No | Exactly-one mode selection for 167 tasks; applies scaled global slack penalties across 18 global and 166 local resources. |
| `neos-911970` | Yes | Passed | 0 | 18s (0.009s) | No | Assigns 35 employees to 24 shifts, staffing each shift and minimizing workload and labor-cost excess slacks. |
| `neos17` | Yes | Passed | 0 | 32s (0.021s) | No | Sparse linear credit scoring for 485 customers and 25 features; minimizes weighted classification-error slacks under sum-of-weights normalization. |
| `noswot` | Yes | Passed | 0 | 22s (0.003s) | No | Maximizes integer throughput on 5 machines and 5 stages with setup-time machine caps, stage bounds, and global output limit. Handover timing lacks data. |
| `opm2-z10-s4` | Yes | Passed | 0 | 16s (2.096s) | No | Selects among 6,250 projects with 8 resource limits and 160,625 dependency pairs; NPV is maximized. |
| `opm2-z12-s8` | Yes | Passed | 0 | 21s (4.148s) | No | Selects among 10,800 projects with 8 resource limits and 319,500 dependency pairs; NPV is maximized. |
| `opm2-z8-s0` | Yes | Passed | 0 | 22s (0.844s) | No | Selects among 3,200 projects with 8 resource limits and 63,600 dependency pairs; NPV is maximized. |
| `p0201` | Yes | Passed | 1 | 2m 49s (0.004s) | No | 20-shift, 3-state schedule; production uses exit mode per clarification, with cumulative targets assumed to rise by 5 units per even-period checkpoint. |
| `p200x1188c` | Yes | Passed | 0 | 21s (0.014s) | No | Minimum-CAPEX directed flow network for 200 nodes and 1,188 links, balanced across 6 sources and a single sink. |
| `p500x2988` | Yes | Passed | 0 | 19s (0.045s) | No | Fixed-charge directed flow network for 500 nodes and 2,986 corridors, with 80 supply nodes and 40 demand nodes. |
| `p500x2988c` | Yes | Passed | 0 | 18s (0.044s) | No | Fixed-charge directed flow network for 500 nodes and 2,928 corridors, with 1 supply node and 6 demand nodes. |
| `p500x2988d` | Yes | Passed | 0 | 18s (0.044s) | No | Fixed-charge directed flow network for 500 nodes and 2,928 corridors; all node values are balanced around one supply source and six sinks. |
| `pg` | Yes | Passed | 0 | 90s (0.060s) | No | Net-yield facility portfolio with 100 binary projects, 2,500 fractional allocations, and project realized-amount variables per clarification. |
| `pigeon-08` | Yes | Passed | 0 | 28s (0.006s) | No | Maximum-value 3D box packing with 8 items, 8 allowed orientations, and pairwise non-overlap disjunctions. |
| `pigeon-10` | Yes | Passed | 0 | 15s (0.006s) | No | Maximum-value 3D box packing with 10 items, allowed orientations, and pairwise non-overlap disjunctions. |
| `pigeon-13` | Yes | Passed | 0 | 15s (0.006s) | No | Maximum-value 3D box packing with 13 items, allowed orientations, and pairwise non-overlap disjunctions. |
| `pigeon-16` | Yes | Passed | 0 | 15s (0.007s) | No | Maximum-value 3D box packing with 16 items, allowed orientations, and pairwise non-overlap disjunctions. |
| `pigeon-20` | Yes | Passed | 0 | 15s (0.007s) | No | Maximum-value 3D box packing with 20 items, allowed orientations, and pairwise non-overlap disjunctions. |
| `pk1` | Yes | Passed | 0 | 18s (0.005s) | No | Minimax absolute deviation from 731 across 15 dimensions, selecting among 55 binary project options. |
| `r50x360` | Yes | Passed | 0 | 20s (0.007s) | No | Fixed-charge bidirectional flow for 50 nodes and 180 corridors, with 100-unit directional limits. |
| `radiationm18-12-05` | Yes | Passed | 0 | 2m 01s (0.005s) | No | 18×18 IMRT model with 12 intensity levels; assumes minimum-dose coverage and uses row interval constraints with treatment-time-first lexicographic weighting. |
| `radiationm40-10-02` | Yes | Passed | 0 | 19s (0.010s) | No | 40×40 IMRT model with 10 intensity levels; uses contiguous row coverage and treatment-time-first lexicographic weighting. |
| `rail507` | Yes | Passed | 0 | 30s (3.468s) | No | Minimum-cost set cover for 507 tasks using 63,009 packages, 409,349 incidences, and a hard-package quota. |
| `ramos3` | Yes | Passed | 0 | 26s (0.376s) | No | Sparse exact set partitioning over 2,187 sets and integers, with 32,805 incidences. |
| `ran12x21` | Yes | Passed | 0 | 21s (0.007s) | No | Minimum-cost capacitated transportation over 12 warehouses, 21 stores, and 252 routes. |
| `ran13x13` | Yes | Passed | 0 | 23s (0.006s) | No | Minimum-cost capacitated transportation over 13 warehouses, 13 stores, and 169 routes. |
| `rmatr100-p10` | Yes | Passed | 0 | 30s (0.090s) | No | Opens exactly 10 facilities and assigns 100 sites to the first open facility in each priority chain. |
| `rmatr100-p5` | Yes | Passed | 0 | 15s (0.089s) | No | Opens exactly 5 facilities and assigns 100 sites to the first open facility in each priority chain. |
| `rmatr200-p10` | Yes | Passed | 0 | 9s (0.288s) | No | Opens exactly 10 recovery anchors and assigns 200 zones to the first active anchor in each priority chain. |
| `rmatr200-p20` | Yes | Passed | 0 | 10s (0.292s) | No | Activates exactly 20 cluster heads and assigns 200 sources to the first active head in each priority chain. |
| `rmatr200-p5` | Yes | Passed | 0 | 9s (0.292s) | No | Selects exactly 5 caching nodes and assigns 200 traffic zones to the first active node in each hierarchy chain. |
| `sct2` | Yes | Passed | 0 | 263s (0.166s) | No | Workload allocation and station capacities with two checkpoint families, priority relief, and staffing; uses the user-approved interpretation of a shared minimum across both family-specific indicator arrays and separate weighted checkpoint sums. Crew units are nonnegative integers. |
| `sct31` | Yes | Passed | 0 | 32s (0.517s) | No | PCB assembly allocation with 552 operations, 10 workstations, five variants, checkpoint rules, priority tokens, and 31 discrete-choice policy checks; uses the same approved objective interpretation as `sct2`. |
| `sct32` | Yes | Passed | 0 | 20s (0.897s) | No | PCB assembly allocation with 552 operations, seven variants, 27 checkpoints, priority relief, and 67 discrete-choice policy checks; uses the same approved objective interpretation as `sct2`. |
| `seymour1` | Yes | Passed | 0 | 25s (0.249s) | No | Exact set cover over 4,944 elements with 451 binary sets and 921 fractional sets; 33,549 sparse incidence entries. |
| `shiftreg1-4` | Yes | Passed | 0 | 42s (0.014s) | No | Employee scheduling for 12 employees across 96 slots using the time-layered rulebook, work/break constraints, and time-dependent labor and staffing deviation costs. |
| `shiftreg2-7` | Yes | Passed | 0 | 29s (0.062s) | No | Employee scheduling for 12 employees and two service lines; uses time-layered state paths, shift/break rules, activity-specific staffing deviations, and employee/activity labor costs. |
| `shiftreg5-1` | Yes | Passed | 0 | 15s (0.195s) | No | Employee scheduling for 24 employees and five service lines using the time-layered rulebook, shift/break rules, and activity-specific labor and staffing deviation costs. |
| `sing326` | Yes | Passed | 0 | 60s (2.620s) | No | Exact coverage across 168 slots with adjustable segments, discrete actions, fallback, and 20,657 signed policy identities; auxiliary-node prices are included per clarification. |
| `sing44` | Yes | Passed | 0 | 30s (2.737s) | No | Exact coverage across 168 slots using adjustable segments, discrete actions, 189 fallback options (21 with explicit bounds), and 22,587 signed policy identities; auxiliary-node prices are included. |
| `sorrell3` | Yes | Passed | 0 | 24s (1.212s) | No | Maximum-cardinality binary code over all 1,024 10-bit strings, with pairwise LCS constrained below 8 using 169,162 conflict pairs. |
| `sorrell4` | Yes | Passed | 0 | 15s (3.700s) | No | Maximum-cardinality binary code over all 2,048 11-bit strings, with pairwise LCS constrained below 9 using 504,451 conflict pairs. |
| `sorrell7` | Yes | Passed | 0 | 25s (0.271s) | No | Maximum-cardinality 11-bit family forbidding one-bit toggles and unequal-bit transpositions; 39,424 conflicts. No storage budget cap was provided, per clarification. |
| `sp150x300d` | Yes | Passed | 0 | 22s (0.004s) | No | Minimizes the number of active directed routes for balanced flow across 150 locations and 300 routes, linking flow with total positive demand as the useful-flow bound. |
| `square23` | Yes | Passed | 0 | 17s (0.052s) | No | Minimum-count exact square tiling of a 23×23 courtyard; enumerates all 4,324 legal integer placements, not just the sample slab sizes. |
| `square31` | Yes | Passed | 0 | 9s (0.137s) | No | Minimum-count exact square tiling of a 31×31 courtyard; enumerates all 10,416 legal integer placements, not just the sample slab sizes. |
| `square37` | Yes | Passed | 0 | 9s (0.186s) | No | Minimum-count exact square tiling of a 37×37 courtyard; enumerates all 17,575 legal integer placements, not just the sample slab sizes. |
| `square41` | Yes | Passed | 0 | 10s (0.242s) | No | Minimum-count exact square tiling of a 41×41 courtyard; enumerates all 23,821 legal integer placements, not just the sample slab sizes. |
| `square47` | Yes | Passed | 0 | 9s (0.390s) | No | Minimum-count exact square tiling of a 47×47 courtyard; enumerates all 35,720 legal integer placements, not just the sample slab sizes. |
| `stein15inf` | Yes | Passed | 0 | 37s (0.004s) | No | Set cover for 35 locations with 15 listed hangars and a 7–8 investment range; follows metadata and coverage data despite the abstract's conflicting 9-hangar wording. |
| `stein45inf` | Yes | Passed | 0 | 22s (0.074s) | No | Set cover for 330 locations with 45 listed hangars and a 22–25 investment range; follows metadata and coverage data despite the abstract's conflicting 9-hangar wording. |
| `stein9inf` | Yes | Passed | 0 | 11s (0.002s) | No | Set cover for 12 locations using 9 binary hangars, with investment count constrained between 4 and 4.5. |
| `supportcase21i` | Yes | Passed | 0 | 15s (1.032s) | No | Minimum-cost selection from 24 support cases, meeting 7,534 coverage thresholds across 95,283 sparse relationships. |
| `supportcase26` | Yes | Passed | 0 | 248s (0.006s) | No | Minimizes sum of 40 start times with arrivals, within-group ordering/gaps, and cross-group start separations; processing durations omitted per clarification. |
| `supportcase33` | Yes | Passed | 0 | 109s (0.096s) | No | Two-arm part scheduling for 45 parts, with up to 100 operations, arm-specific durations, sequence setups, repeated-part gaps, mutexes, and final recovery. |
| `swath1` | Yes | Passed | 0 | 84s (0.252s) | No | 6,804-action radar activity model with 80 route checkpoints and 380 time-window budgets; package activity levels sum to one per clarification while individual domains follow action ranges. |
| `swath2` | Yes | Passed | 0 | 19s (0.255s) | No | 6,804-action radar activity model with 80 route checkpoints and 380 time-window budgets; package activity levels sum to one and individual domains follow action ranges. |
| `swath3` | Yes | Passed | 0 | 18s (0.279s) | No | 6,804-action radar activity model with 80 route checkpoints and 380 time-window budgets; package activity levels sum to one and individual domains follow action ranges. |
| `tanglegram4` | Yes | Passed | 0 | 20s (0.746s) | No | Minimizes weighted parity conflicts across 846 binary entity orientations and 55,202 evidence records using linearized XOR indicators. |
| `tanglegram6` | Yes | Passed | 0 | 12s (0.141s) | No | Minimizes weighted parity conflicts across 326 binary entity orientations and 8,856 evidence records using linearized XOR indicators. |
| `thor50dday` | Yes | Passed | 0 | 21s (0.308s) | No | Minimum-length Steiner network connecting 50 core centers across 231 cities and 26,565 candidate links. |
| `timtab1` | Yes | Passed | 0 | 75s (0.016s) | No | Minimizes service cost across 226 continuous service levels and 171 integer frequency variables, satisfying 171 equality constraints. |
| `traininstance2` | Yes | Passed | 0 | 118s (0.006s) | No | Five-train timetable with 5-minute delay steps, ID-ordered headways, deadlines, and 21 supplied events; train 5 is represented only at stations 1–2. |
| `traininstance6` | Yes | Passed | 0 | 23s (0.006s) | No | Four-train timetable with 15-minute delay steps, ID-ordered headways, deadlines, and weighted arrival/departure objective terms. |
| `uccase10` | Yes | Passed | 0 | 2m 40s (9.109s) | No | 100-unit, 168-period CHP commitment model with 85,618 policy constraints, piecewise operating costs, startup/event costs, reserve, and unserved-energy penalty; converts costs to USD. |
| `uccase12` | Yes | Passed | 0 | 97s (4.514s) | No | 54-unit, 168-period DER commitment model with 48,585 policy constraints, generation, piecewise costs, event costs, reserve, ramp logic, and unserved-energy penalty. |
| `uccase7` | Yes | Passed | 0 | 1m 44s (4.417s) | No | 21-unit, 43-mode generation commitment model with 26,468 policy rules; models one mode per online unit per clarification and includes activation costs and reserve. |
| `uccase8` | Yes | Passed | 0 | 39s (2.381s) | No | 26-unit, 57-mode commitment model with 26,157 policy rules; applies 1,000× generation scaling in kW demand balance and one mode per online unit. |
| `uccase9` | Yes | Passed | 0 | 46s (4.214s) | No | 29-unit, 48-mode cogeneration model with 24,815 policy rules, mode-specific fuel costs, reserve, event surcharges, and unserved penalty. |
| `v150d30-2hopcds` | Yes | Passed | 0 | 39s (0.751s) | No | Minimum set cover over 7,822 elements and 150 binary sets with 103,991 sparse incidences; uses at-least-once coverage per clarification. |
| `vpphard` | Yes | Passed | 0 | 58s (3.660s) | No | Vehicle relocation with 160 units, 5,036 options, 32 exact quota pools, 493 exchange rules, and 46,435 capacity windows; excludes audit-only feeds. |
| `vpphard2` | Yes | Passed | 0 | 26s (6.082s) | No | Vehicle relocation with 296 units, 3,399 options, 37 exact quota pools, 1,221 exchange rules, and 196,600 capacity windows; excludes audit-only feeds. |
| `wachplan` | Yes | Passed | 0 | 25s (0.005s) | No | Cyclic 8-engineer roster over 28 phases with equal workload, rolling-window limits, and all 28 pairwise co-service requirements. |
| `prod1` | Yes | Passed | 0 | 45s (0.023s) | No | Selects exactly one of 7 alternatives per subsystem and maximizes the number of 100 KPI thresholds met. |
| `prod2` | Yes | Passed | 0 | 19s (0.060s) | No | Selects exactly one asset per 10 sectors and maximizes compliance across 100 economic scenarios. |
| `proteindesign121hz512p9` | Yes | Passed | 0 | 37s (2.232s) | No | Selects one local state per 12 sites and one of 158,466 compatible interaction records across 66 pairs; minimizes referenced energy terms. |
| `proteindesign121pgb11p9` | Yes | Passed | 0 | 27s (1.851s) | No | Selects one local state per 11 sites and one of 132,055 compatible interaction records across 55 pairs; minimizes referenced energy terms. |
| `proteindesign122trx11p8` | Yes | Passed | 0 | 24s (1.813s) | No | Selects one local state per 11 sites and one of 126,720 compatible interaction records across 55 pairs; minimizes referenced energy terms. |
| `nw04` | Yes | Passed | 0 | 48s (7.917s) | No | Crew set partitioning with 87,482 pairings, 36 flight legs, and 636,666 sparse incidences. |
