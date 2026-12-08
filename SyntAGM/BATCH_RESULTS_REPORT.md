# Generated Instance Solve Validation

Only instances marked generated and successfully compiled in [GENERATION_STATISTICS.md](../PyOPL-models/GENERATION_STATISTICS.md), with an `OPTIMAL` or `INFEASIBLE` status in `batch.json`, are listed. Infeasible results are checked against the benchmark metadata; failed or incomplete generation, interruptions, time limits, and missing batch results are omitted.

The elapsed time is copied from the generation ledger (time to first successful compile; parenthesized compiler runtimes are retained where recorded). Optimal objective values are compared with `../MIPLIB-NL/<instance>/instance.json` using relative and absolute tolerances of 1e-6. An `INFEASIBLE` result matches a benchmark reference marked `infeasible` or `impossible`; an infeasible solve against a finite benchmark optimum is reported as a feasibility mismatch. Instances whose ledger notes identify illustrative or incomplete data are shown as not comparable.

Pass@1 counts objective-value matches and benchmark-confirmed infeasibility matches over all listed instances; instances marked not comparable remain in the denominator.

## Summary

Indented rows beneath **Omitted total** break down that total; their counts sum to it.

| Metric | Value |
| --- | ---: |
| Listed instances | 177 |
| Pass@1 | 71.75% (127 / 177) |
| Average recompiles per listed instance | 0.14 |
| Objective matches | 118 |
| Objective mismatches | 33 |
| Infeasibility matches benchmark | 9 |
| Feasibility mismatches | 8 |
| Not comparable (incomplete/illustrative data) | 9 |
| Benchmark reference unavailable | 0 |
| Non-numeric benchmark reference | 0 |
| Omitted total | 42 |
| &nbsp;&nbsp;Failed generations | 0 |
| &nbsp;&nbsp;Interrupted solves | 4 |
| &nbsp;&nbsp;Timed-out solves | 37 |
| &nbsp;&nbsp;Missing batch results | 0 |
| &nbsp;&nbsp;Other non-optimal solves | 1 |

## Per-instance results

| Instance | Recompiles | Time to first successful compile | Batch status | Batch objective | Benchmark optimal value | Comparison |
| --- | ---: | --- | --- | ---: | ---: | --- |
| `30n20b8` | 2 | 4m 59s | OPTIMAL | 302 | 302 | Match |
| `50v-10` | 1 | 44s | OPTIMAL | 3311.18 | 3311.18 | Match |
| `ab51-40-100` | 1 | 1m 42s | OPTIMAL | 10420305975 | 10887846283.417498 | Mismatch |
| `ab67-40-100` | 1 | 2m 11s | OPTIMAL | 11186253442 | 11552655490.987167 | Mismatch |
| `ab69-40-100` | 1 | 2m 26s | OPTIMAL | 11186281442 | 11558979156.970055 | Mismatch |
| `ab71-20-100` | 1 | 1m 29s | OPTIMAL | 10420305975 | 10887769664.974140 | Mismatch |
| `ab72-40-100` | 1 | 1m 43s | OPTIMAL | 11186620442 | 11608837352.473440 | Mismatch |
| `acc-tight2` | 3 | 2m 15s | OPTIMAL | 0 | 0.0 | Match |
| `acc-tight4` | 1 | 1m 45s | OPTIMAL | 0 | 0.0 | Match |
| `acc-tight5` | 1 | 2m 24s | OPTIMAL | 0 | 0.0 | Match |
| `air03` | 1 | 2m 08s | OPTIMAL | 340160 | 340160 | Match |
| `air04` | 1 | 7m 30s | OPTIMAL | 56137 | 56137 | Match |
| `air05` | 0 | 6s | OPTIMAL | 26374 | 26374 | Match |
| `app1-1` | 0 | 1m 01s | OPTIMAL | 3 | 3 | Match |
| `assign1-5-8` | 0 | 34s | OPTIMAL | 211 | 211.0 | Match |
| `bab1` | 0 | 1m 52s | OPTIMAL | -221188.23525 | -218764.88525 | Mismatch |
| `bab2` | 3 | 3m 14s | OPTIMAL | -357544.320909 | -357544.3115 | Match |
| `bab5` | 0 | 1m 14s | OPTIMAL | -106411.8401 | -106411.8401 | Match |
| `bab6` | 0 | 1m 33s | OPTIMAL | -2257734.09197 | -284248.2307 | Mismatch |
| `b-ball` | 0 | 18s | OPTIMAL | 1.5 | 1.5 | Match |
| `beasleyC1` | 0 | 28s | OPTIMAL | 85 | 85 | Match |
| `beasleyC2` | 0 | 17s | OPTIMAL | 144 | 144 | Match |
| `beasleyC3` | 0 | 16s | OPTIMAL | 752.72 | 753.975 | Mismatch |
| `bienst1` | 0 | 1m 57s | OPTIMAL | 46.75 | 46.75 | Match |
| `bienst2` | 0 | 23s | OPTIMAL | 54.6 | 54.6 | Match |
| `bnatt400` | 0 | 36s | INFEASIBLE | N/A | 1 | Mismatch (solver infeasible; benchmark has finite optimum) |
| `bnatt500` | 0 | 19s | INFEASIBLE | N/A | infeasible | Infeasibility match |
| `bppc4-08` | 0 | 37s | OPTIMAL | 53 | 53 | Match |
| `bppc6-02` | 0 | 29s | OPTIMAL | 12 | 116 | Mismatch |
| `bppc6-06` | 0 | 17s | OPTIMAL | 96 | 208 | Mismatch |
| `bppc8-02` | 0 | 25s | OPTIMAL | 152 | 507 | Mismatch |
| `bppc8-09` | 0 | 25s | OPTIMAL | 87 | 472 | Mismatch |
| `chromaticindex32-8` | 0 | 17s | OPTIMAL | 4 | 4 | Match |
| `chromaticindex128-5` | 0 | 18s | OPTIMAL | 4 | 4 | Match |
| `chromaticindex256-8` | 0 | 16s | OPTIMAL | 4 | 4 | Match |
| `chromaticindex512-7` | 0 | 17s | OPTIMAL | 4 | 4 | Match |
| `chromaticindex1024-7` | 0 | 42s | OPTIMAL | 4 | 4 | Match |
| `comp07-2idx` | 0 | 2m 26s | OPTIMAL | 6 | 6 | Match |
| `comp08-2idx` | 0 | 37s (0.24s) | OPTIMAL | 37 | 37 | Match |
| `csched007` | 0 | 49s | OPTIMAL | 445 | 351 | Mismatch |
| `csched008` | 0 | 19s | OPTIMAL | 178 | 173 | Mismatch |
| `csched010` | 0 | 13s | OPTIMAL | 589 | 408 | Mismatch |
| `cvs08r139-94` | 0 | 31s | OPTIMAL | 116 | 116 | Match |
| `cvs16r106-72` | 0 | 12s | OPTIMAL | 81 | 81 | Match |
| `cvs16r89-60` | 0 | 13s | OPTIMAL | 65 | 65 | Match |
| `decomp1` | 0 | 1m 07s | OPTIMAL | 120 | 120 | Match |
| `decomp2` | 0 | 14s | OPTIMAL | 160 | 160 | Match |
| `drayage-100-12` | 1 | 1m 33s | OPTIMAL | 94941.5891075 | 94941.5891075 | Match |
| `drayage-100-23` | 0 | 41s | OPTIMAL | 103333.874073 | 103333.87407 | Match |
| `drayage-25-23` | 0 | 19s | OPTIMAL | 101282.647018 | 101282.647018 | Match |
| `drayage-25-27` | 0 | 15s | OPTIMAL | 102183.505325 | 102183.505325 | Match |
| `drayage-25-32` | 0 | 14s | OPTIMAL | 91395.8492661 | 91395.84915 | Match |
| `eil33-2` | 0 | 44s | OPTIMAL | 934.007916 | 934.007916 | Match |
| `eilA101-2` | 0 | 39s | OPTIMAL | 880.920108 | 880.920108 | Match |
| `eilC76-2` | 0 | 14s | OPTIMAL | 762.514782 | 762.514782 | Match |
| `ej` | 0 | 11s | OPTIMAL | 25508 | 25508 | Match |
| `enlight11` | 0 | 20s | INFEASIBLE | N/A | infeasible | Infeasibility match |
| `enlight4` | 0 | 10s | INFEASIBLE | N/A | infeasible | Infeasibility match |
| `enlight8` | 0 | 10s | OPTIMAL | 27 | 27 | Match |
| `enlight9` | 0 | 9s | INFEASIBLE | N/A | infeasible | Infeasibility match |
| `enlight_hard` | 0 | 10s | OPTIMAL | 37 | 37 | Match |
| `ex1010-pi` | 0 | 39s | OPTIMAL | 2 | 233 | Not comparable (incomplete/illustrative data) |
| `exp-1-500-5-5` | 0 | 43s | OPTIMAL | 65887 | 65887 | Match |
| `f2gap201600` | 0 | 21s | OPTIMAL | 76453 | 76453 | Match |
| `f2gap401600` | 0 | 15s | OPTIMAL | 82307 | 82307 | Match |
| `f2gap40400` | 0 | 24s | OPTIMAL | 20772 | 20772 | Match |
| `f2gap801600` | 0 | 16s | OPTIMAL | 86679 | 86679 | Match |
| `fast0507` | 0 | 22s | OPTIMAL | 174 | 174 | Match |
| `flugpl` | 0 | 79s | OPTIMAL | 1024800 | 1201500.0 | Mismatch |
| `flugplinf` | 0 | 73s | OPTIMAL | 1067100 | impossible | Mismatch (benchmark says infeasible) |
| `g200x740` | 0 | 23s | OPTIMAL | 44316 | 44316 | Match |
| `gen-ip002` | 0 | 25s (0.002s) | OPTIMAL | 19 | -4783.733392 | Not comparable (incomplete/illustrative data) |
| `gen-ip021` | 0 | 3m 45s | OPTIMAL | 2361.45419519 | 2361.45419519 | Match |
| `gen-ip036` | 0 | 3m 40s | OPTIMAL | 4606.67960984 | 4606.67961 | Match |
| `gen-ip054` | 0 | 36s (0.006s) | OPTIMAL | 6840.96564179 | 6840.96564179 | Not comparable (incomplete/illustrative data) |
| `glass-sc` | 0 | 26s (5.486s) | INFEASIBLE | N/A | 23 | Mismatch (solver infeasible; benchmark has finite optimum) |
| `gmu-35-40` | 0 | 76s | OPTIMAL | 2406555.6758 | 2406733.3688 | Not comparable (incomplete/illustrative data) |
| `gmu-35-50` | 1 | 1m 24s (0.004s) | OPTIMAL | 128 | 2607958.33 | Not comparable (incomplete/illustrative data) |
| `gr4x6` | 3 | 38s (0.003s) | OPTIMAL | 202.35 | 202.35 | Match |
| `graphdraw-gemcutter` | 0 | 1m 30s (0.014s) | OPTIMAL | 7118.5 | 7118.5 | Match |
| `gsvm2rl3` | 0 | 50s (0.026s) | OPTIMAL | 0.336527533962 | 0.336527533962 | Not comparable (incomplete/illustrative data) |
| `gt2` | 0 | 35s (0.006s) | OPTIMAL | 21166 | 21166 | Match |
| `h50x2450` | 0 | 1m 50s (0.026s) | INFEASIBLE | N/A | 32906.880834 | Not comparable (incomplete/illustrative data) |
| `h80x6320d` | 0 | 26s (0.062s) | OPTIMAL | 7018.970451 | 6382.099048246 | Mismatch |
| `iis-glass-cov` | 0 | 22s (6.095s) | INFEASIBLE | N/A | 21 | Mismatch (solver infeasible; benchmark has finite optimum) |
| `iis-hc-cov` | 0 | 34s (19.298s) | INFEASIBLE | N/A | 17 | Mismatch (solver infeasible; benchmark has finite optimum) |
| `irp` | 0 | 31s (3.331s) | OPTIMAL | 12159.492836 | 12159.49283539698 | Match |
| `k16x240b` | 0 | 34s (0.006s) | OPTIMAL | 11393 | 11393 | Match |
| `leo1` | 0 | 30s (3.853s) | OPTIMAL | 404227536.16 | 404227536.16 | Match |
| `leo2` | 0 | 23s (6.551s) | OPTIMAL | 404077441.12 | 404077441.12 | Match |
| `mad` | 0 | 29m 21s (0.019s) | OPTIMAL | 0.0268 | 0.0268 | Not comparable (incomplete/illustrative data) |
| `markshare1` | 0 | 18s (0.003s) | OPTIMAL | 1 | 1 | Match |
| `markshare_4_0` | 0 | 19s (0.002s) | OPTIMAL | 0 | 1.0 | Mismatch |
| `mas74` | 0 | 30s (0.009s) | OPTIMAL | 11801.185729 | 11801.18572 | Match |
| `mas76` | 0 | 23s (0.008s) | OPTIMAL | 40005.054142 | 40005.05398999999 | Match |
| `mc7` | 0 | 18s (0.019s) | OPTIMAL | 3417 | 3417 | Match |
| `mc8` | 0 | 14s (0.019s) | OPTIMAL | 1566 | 1566 | Match |
| `mik-250-20-75-1` | 0 | 27s (0.049s) | OPTIMAL | 49716 | 49716 | Match |
| `mik-250-20-75-2` | 0 | 22s (0.033s) | OPTIMAL | 50768 | 50768 | Match |
| `mik-250-20-75-3` | 0 | 18s (0.032s) | OPTIMAL | 52242 | 52242 | Match |
| `mik-250-20-75-4` | 0 | 26s (0.032s) | OPTIMAL | 52301 | 52301 | Match |
| `mik-250-20-75-5` | 0 | 16s (0.048s) | OPTIMAL | 51532 | 51532 | Match |
| `neos-1425699` | 0 | 35s (0.004s) | OPTIMAL | 3179698977 | 3179698977 | Match |
| `neos-1430701` | 0 | 34s (0.212s) | OPTIMAL | 77 | 77 | Match |
| `neos-2624317-amur` | 0 | 1m 18s (0.705s) | OPTIMAL | 3.5223968 | 3.5223968 | Match |
| `neos-2626858-aoos` | 0 | 29s (0.712s) | INFEASIBLE | N/A | infeasible | Infeasibility match |
| `neos-2652786-brda` | 0 | 38s (0.715s) | OPTIMAL | 4.7924996 | 4.7925 | Match |
| `neos-2656603-coxs` | 0 | 25s (0.697s) | INFEASIBLE | N/A | infeasible | Infeasibility match |
| `neos-3072252-nete` | 0 | 46s (0.003s) | OPTIMAL | 11807698 | 11807698 | Match |
| `neos-3118745-obra` | 0 | 53s (0.018s) | OPTIMAL | 255 | 255 | Match |
| `neos-3610040-iskar` | 0 | 48s (0.130s) | OPTIMAL | 37 | 37 | Match |
| `neos-3610173-itata` | 0 | 32s (0.002s) | OPTIMAL | 80 | 148 | Not comparable (incomplete/illustrative data) |
| `neos-3611447-jijia` | 0 | 28s (0.140s) | OPTIMAL | 106 | 106 | Match |
| `neos-3611689-kaihu` | 0 | 37s (0.129s) | OPTIMAL | 119 | 119 | Match |
| `neos-4333596-skien` | 0 | 3m 46s (2.663s) | OPTIMAL | -14627280 | -14610731.01 | Mismatch |
| `neos-5140963-mincio` | 0 | 24s (0.003s) | OPTIMAL | 14393 | 14393 | Match |
| `neos-631517` | 0 | 28s (0.621s) | OPTIMAL | 11490666.6666 | 11490666.665 | Match |
| `neos-911970` | 0 | 18s (0.009s) | OPTIMAL | 54.76 | 54.76 | Match |
| `neos17` | 0 | 32s (0.021s) | OPTIMAL | 0.000548786666667 | 0.0 | Mismatch |
| `noswot` | 0 | 22s (0.003s) | OPTIMAL | 41 | 41.0 | Match |
| `opm2-z8-s0` | 0 | 22s (0.844s) | OPTIMAL | 15775 | 15775 | Match |
| `p0201` | 1 | 2m 49s (0.004s) | OPTIMAL | 7615 | 7615 | Match |
| `p200x1188c` | 0 | 21s (0.014s) | OPTIMAL | 15078 | 15078 | Match |
| `p500x2988` | 0 | 19s (0.045s) | OPTIMAL | 71836 | 71836 | Match |
| `p500x2988c` | 0 | 18s (0.044s) | OPTIMAL | 15215 | 15215 | Match |
| `p500x2988d` | 0 | 18s (0.044s) | OPTIMAL | 6 | 6 | Match |
| `pg` | 0 | 90s (0.060s) | OPTIMAL | 272466.514286 | 8674.342607117023 | Mismatch |
| `pigeon-08` | 0 | 28s (0.006s) | OPTIMAL | 7000 | 7000 | Match |
| `pigeon-10` | 0 | 15s (0.006s) | OPTIMAL | 9000 | 9000 | Match |
| `pigeon-13` | 0 | 15s (0.006s) | OPTIMAL | 12000 | 12000 | Match |
| `pigeon-16` | 0 | 15s (0.007s) | OPTIMAL | 15000 | 15000 | Match |
| `pigeon-20` | 0 | 15s (0.007s) | OPTIMAL | 19000 | 19000 | Match |
| `pk1` | 0 | 18s (0.005s) | OPTIMAL | 11 | 11.0 | Match |
| `r50x360` | 0 | 20s (0.007s) | OPTIMAL | 1653 | 1653 | Match |
| `radiationm18-12-05` | 0 | 2m 01s (0.005s) | OPTIMAL | 70489 | 17574 | Mismatch |
| `radiationm40-10-02` | 0 | 19s (0.010s) | OPTIMAL | 240171 | 155393 | Mismatch |
| `rail507` | 0 | 30s (3.468s) | OPTIMAL | 174 | 174 | Match |
| `ramos3` | 0 | 26s (0.376s) | INFEASIBLE | N/A | 186 | Mismatch (solver infeasible; benchmark has finite optimum) |
| `ran12x21` | 0 | 21s (0.007s) | OPTIMAL | 3664 | 3664 | Match |
| `ran13x13` | 0 | 23s (0.006s) | OPTIMAL | 3252 | 3252 | Match |
| `rmatr100-p10` | 0 | 30s (0.090s) | OPTIMAL | 423 | 423 | Match |
| `rmatr100-p5` | 0 | 15s (0.089s) | OPTIMAL | 976 | 976 | Match |
| `sct2` | 0 | 263s (0.166s) | OPTIMAL | -215.5823416 | -230.9891623 | Mismatch |
| `seymour1` | 0 | 25s (0.249s) | INFEASIBLE | N/A | 410.76370139 | Mismatch (solver infeasible; benchmark has finite optimum) |
| `shiftreg1-4` | 0 | 42s (0.014s) | OPTIMAL | 132.669694 | 132.66969396 | Match |
| `shiftreg2-7` | 0 | 29s (0.062s) | OPTIMAL | 230.624139405 | 230.326187744737 | Mismatch |
| `sp150x300d` | 0 | 22s (0.004s) | OPTIMAL | 69 | 69 | Match |
| `square23` | 0 | 17s (0.052s) | OPTIMAL | 1 | 13.0 | Mismatch |
| `square31` | 0 | 9s (0.137s) | OPTIMAL | 1 | 15.0 | Mismatch |
| `square37` | 0 | 9s (0.186s) | OPTIMAL | 1 | 15.0 | Mismatch |
| `square41` | 0 | 10s (0.242s) | OPTIMAL | 1 | 15.0 | Mismatch |
| `square47` | 0 | 9s (0.390s) | OPTIMAL | 1 | 16.0 | Mismatch |
| `stein15inf` | 0 | 37s (0.004s) | INFEASIBLE | N/A | infeasible | Infeasibility match |
| `stein45inf` | 0 | 22s (0.074s) | INFEASIBLE | N/A | infeasible | Infeasibility match |
| `stein9inf` | 0 | 11s (0.002s) | INFEASIBLE | N/A | infeasible | Infeasibility match |
| `supportcase21i` | 0 | 15s (1.032s) | OPTIMAL | 20 | 20 | Match |
| `supportcase26` | 0 | 248s (0.006s) | OPTIMAL | 1745.12418235 | 1745.123813 | Match |
| `supportcase33` | 0 | 109s (0.096s) | OPTIMAL | 345 | 345 | Match |
| `swath1` | 0 | 84s (0.252s) | OPTIMAL | 379.07129575 | 379.07129575 | Match |
| `swath2` | 0 | 19s (0.255s) | OPTIMAL | 385.19969295 | 385.1996929499999 | Match |
| `swath3` | 0 | 18s (0.279s) | OPTIMAL | 397.76134365 | 397.76134365 | Match |
| `tanglegram4` | 0 | 20s (0.746s) | OPTIMAL | 10696 | 10696 | Match |
| `tanglegram6` | 0 | 12s (0.141s) | OPTIMAL | 1224 | 1224 | Match |
| `timtab1` | 0 | 75s (0.016s) | OPTIMAL | 764772 | 764772.0 | Match |
| `traininstance2` | 0 | 118s (0.006s) | OPTIMAL | 71820 | 71820 | Match |
| `traininstance6` | 0 | 23s (0.006s) | INFEASIBLE | N/A | 28290 | Mismatch (solver infeasible; benchmark has finite optimum) |
| `uccase12` | 0 | 97s (4.514s) | OPTIMAL | 11507.9369906 | 11507.4050616 | Mismatch |
| `uccase8` | 0 | 39s (2.381s) | OPTIMAL | 10444.5336531 | 11167.74532 | Mismatch |
| `uccase9` | 0 | 46s (4.214s) | OPTIMAL | 11016.6518865 | 10993.131409 | Mismatch |
| `vpphard` | 0 | 58s (3.660s) | OPTIMAL | 5 | 5 | Match |
| `wachplan` | 0 | 25s (0.005s) | OPTIMAL | 8 | 8 | Match |
| `prod1` | 0 | 45s (0.023s) | OPTIMAL | 56 | 56 | Match |
| `prod2` | 0 | 19s (0.060s) | OPTIMAL | 62 | 62 | Match |
| `proteindesign121hz512p9` | 0 | 37s (2.232s) | OPTIMAL | 1473 | 1473 | Match |
| `proteindesign121pgb11p9` | 0 | 27s (1.851s) | OPTIMAL | 1209 | 1209 | Match |
| `proteindesign122trx11p8` | 0 | 24s (1.813s) | OPTIMAL | 1747 | 1747 | Match |
| `nw04` | 0 | 48s (7.917s) | OPTIMAL | 16862 | 16862.0 | Match |
