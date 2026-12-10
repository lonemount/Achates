# M5-T1c / M5-T1b: shared affected-deep rerun after timeout triage

Builder-trusted, 2026-10-10, branch M5-T1c. **Original tier FAILED at affected
deep differential; acceptance decision pending for both tasks.** Make exits 2 after
6,112.5 s. M5-T1c remains in Tasks in progress. The new failure is 1,314
model timeouts in `review.Checks#sizeFromElem([II)I`, 657 for javac and 657
for ecj. These are red under PLAN D13; the later fresh-seed near-miss never
starts in that tier. The operator-authorized continuation below runs only
that skipped near-miss once and passes. **Every required task-scoped deep
step is green except the differential's known `sizeFromElem` row**, classified
by triage at `f263478d` as pre-existing fixture input outside `no_oom`, not
this branch's product defect. The known row remains red, never a pass.
M5-deeprow owns whether this acceptance stands; neither task is moved to Done.

## Scope and one foreground command

Launch HEAD: `a0264047ab66c3eac2c97dac03ca18bfe6f9b4e9`, triage's
classification of the previous shared run's four conformance timeouts as
host load. That historical run remains red. The operator explicitly
requested this one acceptance rerun with only the existing scale-generator
exclusion. **This is the affected deep of both M5-T1c and M5-T1b because
this branch contains M5-T1b whole** (`e54820ef9235f9e67206557880791c90fcd7e89b`,
imported at `8e4af097`; main imported at `76a4f174`). The fixed affected
base is `b9d9eabb`: 20 Gradle modules and 1,189 differential units.

```bash
set -o pipefail
TIMEFORMAT='command_wall_seconds=%3R'
{ time AFFECTED=1 AFFECTED_SINCE=b9d9eabb \
  ACHATES_CLI="$PWD/build/m5-t1c-shared-deep-rerun-20261010/task-cli" \
  make deep; } 2>&1 | tee build/m5-t1c-shared-deep-rerun-20261010/deep.log
```

One foreground command in one tool call, with the same executor session
awaited through completion. No detached process, separate wait shell,
manual termination, check retry or second acceptance invocation. The tier's
own gate queue works as implemented. No product source, fixture, verdict,
review file, promise, comparison, timeout, budget, wall limit, input count,
CPU share or probe quiet CPU was changed in this session.

The ACHATES_CLI wrapper is the previously documented wrapper copied
unchanged (SHA-256
`a58f55f7a829e721042c919d48514ff11a7e26a853a269561fbd0ad859abad78`).
It delegates every invocation except the exact 12-argument default launch
`diff --method all --profile quick --no-fixtures --generated 9999 --gen-seed
<nonnegative seed> --gen-chunk 25`, for which it prints NOT RUN and returns
0 to permit the subsequent required near-miss. That excluded launch was
never reached here and the exclusion did not fire. It is not a passing
step. No other step was excluded.

Launch metadata was captured at 2026-10-10 02:36:51.844 UTC. The operator's
resources stayed at four CPUs (`cpu.max = 400000 100000`), CPU weight 532
and 10,737,418,240 bytes memory. Launch load was 11.55 / 12.81 / 22.82;
the sampled one-minute load reached 56.64 overall and 44.72 during deep
differential. The exit load observation was 14.48 / 15.63 / 21.06. These
are observations, not a classification of the new failure. Deep has no
tier budget or wall limit. Tier CPU and judged CPU are 15,051.0 s, factor
1.00; measured command wall is 6,114.123 s. The full table below preserves
the actual probe readings.

Retained task acceptance is documented in
[m5-t1c-shared-deep.md](m5-t1c-shared-deep.md): emit's 114 tests pass and
standalone goldens are unchanged (1,690 IR, 1,690 manifests, 8,450 Lean
modules). Those commands were not repeated. The full gate prerequisite
within this invocation passes, including all 72 review rows (69 memoized,
three freshly run), full builds, generated-code build, determinism,
coverage, closure and 104 licenses. Goldens remain unchanged. Quick
differential passes 11,509 methods / 1,189 units / 2,368,665 rows with zero
mismatches/errors (11,509 memoized methods). Evidence passes all 10,927
methods and matches all 1,690 expected evidence results. No set fails its
cap and nothing is cancelled. There is no new standalone gate or review request
after the red deep step, as the operator instructed stopping on red.

## DeepTest: all selected modules judged by JUnit XML again

The `gradle deepTest` row passes in 1,274.0 s. The Gradle invocation CPU
row is 3.4 s; daemon/worker CPU is accounted separately in the raw table
(1,469.6 s). Structure reruns: eight fresh XML files, 61 passing tests,
1,269.880 s suite time. Other selected test-bearing modules retain their
16 XML files / 31 passing tests from the previous run; product source and
test selection are unchanged. Their suite seconds below are retained
measurements, not this invocation's wall time.

Audited all 24 XML reports after Gradle and again after command exit.
Hashes are identical between those two audits. Checked suite counters
against actual test cases, every failure/error/skipped element, expected
source method signatures (including Path parameters), parameterized
compiler invocations and dynamic cases, and any hidden failed execution
result. All 54 selected source test methods expand to the expected 92
actual cases; zero failures, errors, skips, missing or unexpected results.
The 13 modules without deep-tagged cases have an empty selection, not a
missing report. No Gradle ok row is being used to hide a skipped test.

| Module | XML fresh / retained | Tests | Fail / error / skip | Missing / unexpected | Suite seconds | Result |
|---|---:|---:|---:|---:|---:|---|
| `:frontend:adapter` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:affected` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:cli` | 0 / 3 | 7 | 0 / 0 / 0 | 0 / 0 | 1372.338 | PASS |
| `:frontend:conformance` | 0 / 1 | 5 | 0 / 0 / 0 | 0 / 0 | 107.480 | PASS |
| `:frontend:coverage` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:diff` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:emit` | 0 / 5 | 8 | 0 / 0 / 0 | 0 / 0 | 1298.849 | PASS |
| `:frontend:evidence` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:fixture` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:ir` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:jdkclosure` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:jvmrun` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:license` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:lift` | 0 / 2 | 4 | 0 / 0 / 0 | 0 / 0 | 274.370 | PASS |
| `:frontend:own` | 0 / 1 | 3 | 0 / 0 / 0 | 0 / 0 | 11.225 | PASS |
| `:frontend:scan` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:structure` | 8 / 0 | 61 | 0 / 0 / 0 | 0 / 0 | 1269.880 | PASS |
| `:frontend:value` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:frontend:verify` | 0 / 0 | 0 | 0 / 0 / 0 | 0 / 0 | 0.000 | EMPTY DEEP SELECTION |
| `:generator` | 0 / 4 | 4 | 0 / 0 / 0 | 0 / 0 | 288.224 | PASS |

## Deep conformance: the two red entries run fresh and pass

All 125 entries / 12,896,947 rows pass with zero mismatches and zero
timeouts, 123 memoized. `jdk_arraycopy_b` and `jdk_arrays_copyof_s` both
run fresh and pass. Deep conformance takes 710.1 s wall / 2,316.5 s CPU.
The full entry table follows. This establishes a green conformance step
in this rerun; it does not recolor the previous run's D13 failures.

```text
conformance, profile deep
operation      result        rows  mismatch timeouts     jvm ms   model ms
aaload         pass        100170         0        0       3185       3290 (memoized)
aastore        pass        101363         0        0       3492       3454 (memoized)
arraylength    pass        100014         0        0       2229       1325 (memoized)
baload         pass        100190         0        0       2366       1762 (memoized)
bastore        pass        105052         0        0       4272       3420 (memoized)
caload         pass        100173         0        0       2359       1716 (memoized)
castore        pass        104594         0        0       2748       1848 (memoized)
getfield       pass        100044         0        0       2827       1044 (memoized)
getfieldB      pass           512         0        0        679         53 (memoized)
getfieldC      pass         89282         0        0       2868        901 (memoized)
getfieldS      pass         89273         0        0       3002       1518 (memoized)
getfieldZ      pass             4         0        0        362        142 (memoized)
i2b            pass        198325         0        0       2671       1959 (memoized)
i2c            pass        198325         0        0       3078       2136 (memoized)
i2l            pass        198317         0        0       3046       2732 (memoized)
i2s            pass        198325         0        0       2702       1856 (memoized)
iadd           pass        169714         0        0       4029       3524 (memoized)
iaload         pass        100173         0        0       2633       1221 (memoized)
iand           pass        169722         0        0       2737       3368 (memoized)
iastore        pass        103064         0        0       3436       2246 (memoized)
icmpeq         pass        169713         0        0       3444       2310 (memoized)
icmpge         pass        169713         0        0       3449       2221 (memoized)
icmpgt         pass        169713         0        0       3120       2246 (memoized)
icmple         pass        169713         0        0       2980       1897 (memoized)
icmplt         pass        169713         0        0       2712       2479 (memoized)
icmpne         pass        169713         0        0       2746       2581 (memoized)
idiv           pass        169699         0        0       2534       1827 (memoized)
iinc           pass        108724         0        0       1692       2278 (memoized)
imul           pass        169721         0        0       3342       1671 (memoized)
ineg           pass        198317         0        0       3130       1753 (memoized)
ior            pass        169722         0        0       2260       1868 (memoized)
irem           pass        169699         0        0       3980       3742 (memoized)
ishl           pass        121123         0        0       4106       1212 (memoized)
ishr           pass        121123         0        0       2814       2398 (memoized)
isnull         pass        100009         0        0       3124       2684 (memoized)
isub           pass        169722         0        0       3404       1637 (memoized)
iushr          pass        121123         0        0       2687       2302 (memoized)
ixor           pass        169722         0        0       2646       2635 (memoized)
jdk_arraycopy_b pass        107535         0        0      40005       1694
jdk_arraycopy_c pass        107535         0        0      85062       3904 (memoized)
jdk_arraycopy_i pass        107535         0        0      93585       3451 (memoized)
jdk_arraycopy_j pass        107535         0        0      94131       7654 (memoized)
jdk_arraycopy_s pass        107535         0        0      81326       2367 (memoized)
jdk_arraycopy_z pass        107535         0        0      94088       4243 (memoized)
jdk_arrays_copyof_b pass        100884         0        0      85012       3477 (memoized)
jdk_arrays_copyof_c pass        100884         0        0      78612       2015 (memoized)
jdk_arrays_copyof_i pass        100884         0        0      80497       3163 (memoized)
jdk_arrays_copyof_j pass        100884         0        0     100024       4127 (memoized)
jdk_arrays_copyof_s pass        100884         0        0      45665       1476
jdk_arrays_copyof_z pass         14420         0        0      10492        303 (memoized)
jdk_arrays_fill_b pass        104102         0        0      46893       1816 (memoized)
jdk_arrays_fill_c pass        100502         0        0      74025       4390 (memoized)
jdk_arrays_fill_i pass        100693         0        0      81701       2306 (memoized)
jdk_arrays_fill_j pass        100697         0        0      71806       5041 (memoized)
jdk_arrays_fill_s pass        100693         0        0      55967       1638 (memoized)
jdk_arrays_fill_z pass           278         0        0       1517        116 (memoized)
jdk_integer_bitcount pass        100319         0        0      29887        982 (memoized)
jdk_integer_nlz pass        100319         0        0      25763       1978 (memoized)
jdk_integer_ntz pass        100319         0        0      20809       1768 (memoized)
jdk_integer_rotl pass        106820         0        0      38582       3029 (memoized)
jdk_integer_rotr pass        106820         0        0      37674       1500 (memoized)
jdk_long_bitcount pass        100410         0        0      28752       1553 (memoized)
jdk_long_nlz   pass        100410         0        0      34703       1770 (memoized)
jdk_long_ntz   pass        100410         0        0      37803       3721 (memoized)
jdk_long_rotl  pass        112100         0        0      42866       2140 (memoized)
jdk_long_rotr  pass        112100         0        0      32272       1977 (memoized)
jdk_math_abs_i pass        100319         0        0      32179       1292 (memoized)
jdk_math_abs_j pass        100410         0        0      37165       2266 (memoized)
jdk_math_max_i pass        101394         0        0      36764       2209 (memoized)
jdk_math_max_j pass        101868         0        0      29935       1298 (memoized)
jdk_math_min_i pass        101394         0        0      45031       2603 (memoized)
jdk_math_min_j pass        101868         0        0      56603       2727 (memoized)
l2i            pass        198403         0        0       5284       2817 (memoized)
ladd           pass        170251         0        0       5233       2012 (memoized)
laload         pass        100173         0        0       3422       3904 (memoized)
land           pass        170258         0        0       3075       3085 (memoized)
lastore        pass        102893         0        0       3937       3316 (memoized)
lcmp           pass        171830         0        0       4782       2828 (memoized)
ldiv           pass        170235         0        0       2650       3610 (memoized)
lmul           pass        170257         0        0       2788       2533 (memoized)
lneg           pass        198331         0        0       6148       3951 (memoized)
lor            pass        170258         0        0       4762       4421 (memoized)
lrem           pass        170235         0        0       8656       4304 (memoized)
lshl           pass        121203         0        0       5582       2274 (memoized)
lshr           pass        121203         0        0       3764       3279 (memoized)
lsub           pass        170258         0        0       4104       3017 (memoized)
lushr          pass        121203         0        0       2223       1545 (memoized)
lxor           pass        170258         0        0       3839       2157 (memoized)
multianewarrayB pass           273         0        0        324        142 (memoized)
multianewarrayB3 pass          1332         0        0        661         83 (memoized)
multianewarrayC pass           273         0        0        690         46 (memoized)
multianewarrayC3 pass          1332         0        0       1200        417 (memoized)
multianewarrayI pass           273         0        0        563         69 (memoized)
multianewarrayI3 pass          1332         0        0        801        138 (memoized)
multianewarrayJ pass           273         0        0       1185         65 (memoized)
multianewarrayJ3 pass          1332         0        0        631        138 (memoized)
multianewarrayS pass           273         0        0        535         44 (memoized)
multianewarrayS3 pass          1332         0        0       1006         57 (memoized)
multianewarrayZ pass           273         0        0        554        109 (memoized)
multianewarrayZ3 pass          1332         0        0        583         80 (memoized)
newarrayB      pass           154         0        0        554         62 (memoized)
newarrayC      pass           154         0        0        682        142 (memoized)
newarrayI      pass           154         0        0        729         48 (memoized)
newarrayJ      pass           154         0        0        409        115 (memoized)
newarrayS      pass           154         0        0        550        109 (memoized)
newarrayZ      pass           154         0        0        401         54 (memoized)
notnull        pass        100009         0        0        862        852 (memoized)
ofBool         pass             2         0        0        211        112 (memoized)
ofByte         pass           256         0        0        496         61 (memoized)
ofChar         pass         65536         0        0       2935       1236 (memoized)
ofShort        pass         65536         0        0       2013       1228 (memoized)
putfield       pass        101320         0        0       3182       1550 (memoized)
putfieldB      pass        100780         0        0       2843       5091 (memoized)
putfieldC      pass        100780         0        0       3263       2897 (memoized)
putfieldS      pass        101080         0        0       2665       1491 (memoized)
putfieldZ      pass        100120         0        0       2059       1478 (memoized)
saload         pass        100173         0        0       1063        921 (memoized)
sastore        pass        104593         0        0       2146       1579 (memoized)
toBool         pass        198319         0        0       3549       2450 (memoized)
toByte         pass        198322         0        0       6382       2193 (memoized)
toChar         pass        198322         0        0       4090       2169 (memoized)
toShort        pass        198322         0        0       3930       2108 (memoized)
zaload         pass        100173         0        0       1638       1320 (memoized)
zastore        pass        103403         0        0       2359       1480 (memoized)
value-vectors  pass           185         0        0          0        135 (memoized)
125 operation(s) run, 0 failed
```

Inspection of `frontend/conformance/.../Harness.java:184-200` shows that
`Rows.of`, the input-line list and its hash are built before the memo
lookup. Cached results can therefore still spend substantial CPU building
rows. This source observation explains work before cache hits; it does
not diagnose any timed call and no implementation was changed.

## New red step: affected deep differential

Deep differential finishes in 3,827.6 s wall / 10,330.2 s CPU. Its
11,509 methods in 1,189 units report 11,507 pass, two fail, zero not modeled,
zero errors; 48,816,407 rows, 1,314 mismatches and zero memoized methods.
Both failed methods are `review.Checks#sizeFromElem([II)I`. Each has 5,060
rows, 657 model timeouts, zero JVM timeouts and zero crashes. Failed unit
rows (columns are methods, passing methods, rows, mismatches, timeouts,
JVM ms, model ms, unit):

```text
14             13   61760       657      657      6944     11571  javac/review/M3-T4b/Checks
14             13   61760       657      657      6234     11018  ecj/review/M3-T4b/Checks
```

The default report displays the first five mismatches per compiler. These
are all ten displayed inputs/outcomes, verbatim; the 657 count per compiler
includes additional rows not printed by the default report:

```text
fail            5060       657      657       506      9875  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks)
fail            5060       657      657       565      9603  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks)
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks) row 1144 mismatch: {"v":"achates-value/0.1","args":[[2049,-1073741825,1234731977,65536,482019314],2]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks) row 1833 mismatch: {"v":"achates-value/0.1","args":[[-9,1349222315],1]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks) row 3505 mismatch: {"v":"achates-value/0.1","args":[[1941361994,2059493090,-33,-67108863,8,-402286574,-989590356,2097835805,1,-1341119352,675676561,32767,1981260081,16,-2147483647,-65535,1556180967],16]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks) row 4407 mismatch: {"v":"achates-value/0.1","args":[[-5,1931644785,823319205,1385049521,-1132574067],2]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks) row 4408 mismatch: {"v":"achates-value/0.1","args":[[-263402777,2097153,-1093889833,-1152180058,-1418384055],-128]}
    jvm:   {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks): 657 mismatch(es) in all
  review.Checks#sizeFromElem([II)I (javac/review/M3-T4b/Checks): 0 JVM timeout(s), 657 model timeout(s), 0 crash(es): a timeout is never a pass (D13)
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks) row 1144 mismatch: {"v":"achates-value/0.1","args":[[2049,-1073741825,1234731977,65536,482019314],2]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks) row 1833 mismatch: {"v":"achates-value/0.1","args":[[-9,1349222315],1]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks) row 3505 mismatch: {"v":"achates-value/0.1","args":[[1941361994,2059493090,-33,-67108863,8,-402286574,-989590356,2097835805,1,-1341119352,675676561,32767,1981260081,16,-2147483647,-65535,1556180967],16]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks) row 4407 mismatch: {"v":"achates-value/0.1","args":[[-5,1931644785,823319205,1385049521,-1132574067],2]}
    jvm:   {"v":"achates-value/0.1","fail":"out-of-memory"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks) row 4408 mismatch: {"v":"achates-value/0.1","args":[[-263402777,2097153,-1093889833,-1152180058,-1418384055],-128]}
    jvm:   {"v":"achates-value/0.1","throw":"java.lang.ArrayIndexOutOfBoundsException"}
    model: {"v":"achates-value/0.1","timeout":true}
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks): 657 mismatch(es) in all
  review.Checks#sizeFromElem([II)I (ecj/review/M3-T4b/Checks): 0 JVM timeout(s), 657 model timeout(s), 0 crash(es): a timeout is never a pass (D13)
11509 method(s) in 1189 unit(s): 11507 pass, 2 fail, 0 not modeled, 0 error(s); 48816407 row(s), 1314 mismatch(es); 0 memoized
```

**Owner: triage** for classification under PLAN §9.6 / D13 and
`docs/testing.md` §2, then **builder (untrusted differential input and
model-batch harness)** for a runner/input fix if classification establishes
one. **Reviewer / M3-T4b** owns any subsequent fixture or bounds change;
this builder did not alter the fixture. There is no shrunk pin or isolated
rerun in this session. A completed-value trusted-runtime defect has not
been established; hand it to the trusted builder only if later evidence
identifies one.

Read-only inspection of `tests/fixtures/review/M3-T4b/Checks.java` shows
`sizeFromElem` allocates `new int[a[i]]` and has no method-specific bound.
The header bounds `newsize` and `newsizeTwo` only. The first four displayed
inputs request very large positive lengths through `a[i]`; their JVM
outcomes are `fail: out-of-memory`. The fifth has index -128 and a JVM
`ArrayIndexOutOfBoundsException` against a model timeout. It cannot be
dismissed merely because other displayed rows violate `no_oom`. The log
alone does not establish the timeout's cause or a valid fix.

The inspected rules are `docs/promise/assumptions.md` §4 `no_oom`, §5
(the runner's fail equals nothing and is a mismatch to investigate), §6
(a fixture bound is not an assumption), and `docs/testing.md` §2
(timeouts/crashes/fail never pass, fixed per-call limits and process
memory caps). These rules require retaining the red result. They do not
authorize raising memory, loosening comparisons, dropping these rows or
retrying a timed call. No promise or vocabulary change was made.

## Later steps, records and unchanged reviews

The fresh-seed 50-program near-miss never starts after the red differential.
The excluded 9,999-program scale generator also never starts. Standard
scope rows remain `skipped (AFFECTED)`, `skipped (M5)`, `skipped (M7)` and
`skipped (M8)` as printed below; these are not JUnit skips and are not new
exclusions. Required acceptance is incomplete, so neither M5-T1c nor
M5-T1b is claimed Done. No DEEP-GREEN banner is justified.

All 99 files under `docs/reviews` retain their launch hashes. In particular,
M5-T1b remains `3205dbdcc278fa58e1ce8bae4fd8550b188dd8573168d041f5f0e5e00a446a27`
and M5-T1c remains
`2843a4003ad8b6618e312c26b151c104e8f3a2421eff38560b65d83384710ac6`.
Their existing approvals stand; no review file was edited.

Raw log and observer artifacts are under ignored
`build/m5-t1c-shared-deep-rerun-20261010/`: `deep.log`, `launch.json`,
`load-progress.jsonl`, `diff-deep.txt`, `conformance-deep.txt`,
`xml-audit.json`, before/after XML hashes and source selections. The full
final tier table and XML audit are preserved here because builder-trusted
may write `docs/notes/**` but may not write `docs/runs/**`.
**Triage should copy this run table and audit to `docs/runs/M5.md`.**
STATUS contains the failure and owners. Stop after the required commit
check and records; do not rerun acceptance.

## Complete raw deep table

```text
tier deep: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.1        -        -
install the achates command                  ok                  0.4     none      0.6
achates fixtures lint                        ok                  0.8     none      1.8
achates fixtures build                       ok                  2.9     none      7.6
achates fixtures list                        ok                  1.3     none      3.1
no forbidden keyword in AchatesExec          ok                  0.0     none      0.0
mutation runner self-test                    ok                  3.7     none      4.9
make check-promise                           ok                  0.0     none      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1     none      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 10.5     none      9.8
JDK model closure (35 roots)                 ok                  1.9     none      1.3
make check-roles                             ok                  3.2     none      1.3
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok (memoized)       0.0        -        -
review fixtures: M0-T5                       ok (memoized)       0.0        -        -
review fixtures: M0-T6                       ok (memoized)       0.0        -        -
review fixtures: M1-S1                       ok (memoized)       0.0        -        -
review fixtures: M1-S2                       ok (memoized)       0.0        -        -
review fixtures: M1-T1a                      ok (memoized)       0.0        -        -
review fixtures: M1-T1d                      ok (memoized)       0.0        -        -
review fixtures: M1-T2                       ok (memoized)       0.0        -        -
review fixtures: M1-T3                       ok (memoized)       0.0        -        -
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok (memoized)       0.0        -        -
review fixtures: M2-T1a                      ok (memoized)       0.0        -        -
review fixtures: M2-T1c                      ok (memoized)       0.0        -        -
review fixtures: M2-T1d                      ok (memoized)       0.0        -        -
review fixtures: M2-T1e                      ok (memoized)       0.0        -        -
review fixtures: M2-T2a                      ok (memoized)       0.0        -        -
review fixtures: M2-T2b                      ok (memoized)       0.0        -        -
review fixtures: M2-T3a                      ok (memoized)       0.0        -        -
review fixtures: M2-T3b                      ok (memoized)       0.0        -        -
review fixtures: M2-T6a                      ok (memoized)       0.0        -        -
review fixtures: M3-D2spike                  ok (memoized)       0.0        -        -
review fixtures: M3-R2                       ok (memoized)       0.0        -        -
review fixtures: M3-S1                       ok (memoized)       0.0        -        -
review fixtures: M3-T11                      ok (memoized)       0.0        -        -
review fixtures: M3-T12                      ok (memoized)       0.0        -        -
review fixtures: M3-T13a                     ok (memoized)       0.0        -        -
review fixtures: M3-T16b                     ok (memoized)       0.0        -        -
review fixtures: M3-T18                      ok (memoized)       0.0        -        -
review fixtures: M3-T1a                      ok (memoized)       0.0        -        -
review fixtures: M3-T1c                      ok                 50.2     none     27.7     1.00     27.7         0/0ms
review fixtures: M3-T3a                      ok (memoized)       0.0        -        -
review fixtures: M3-T3b                      ok                 59.5     none     39.3     1.00     39.3         0/0ms
review fixtures: M3-T3c                      ok (memoized)       0.0        -        -
review fixtures: M3-T4a                      ok (memoized)       0.0        -        -
review fixtures: M3-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-F2                       ok (memoized)       0.0        -        -
review fixtures: M4-F4                       ok (memoized)       0.0        -        -
review fixtures: M4                          ok (memoized)       0.0        -        -
review fixtures: M4-T15a                     ok (memoized)       0.0        -        -
review fixtures: M4-T15b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16b                     ok (memoized)       0.0        -        -
review fixtures: M4-T16c                     ok (memoized)       0.0        -        -
review fixtures: M4-T16d                     ok (memoized)       0.0        -        -
review fixtures: M4-T1a                      ok (memoized)       0.0        -        -
review fixtures: M4-T1c                      ok (memoized)       0.0        -        -
review fixtures: M4-T1d                      ok (memoized)       0.0        -        -
review fixtures: M4-T1e                      ok (memoized)       0.0        -        -
review fixtures: M4-T2a                      ok (memoized)       0.0        -        -
review fixtures: M4-T2b                      ok (memoized)       0.0        -        -
review fixtures: M4-T3a                      ok                 49.8     none     25.7     1.00     25.7         0/0ms
review fixtures: M4-T3b                      ok (memoized)       0.0        -        -
review fixtures: M4-T4a                      ok (memoized)       0.0        -        -
review fixtures: M4-T4b                      ok (memoized)       0.0        -        -
review fixtures: M4-T6                       ok (memoized)       0.0        -        -
review fixtures: M4-T8e                      ok (memoized)       0.0        -        -
review fixtures: M5-cpubudget                ok (memoized)       0.0        -        -
review fixtures: M5-diffmemo                 ok (memoized)       0.0        -        -
review fixtures: M5-F3a                      ok (memoized)       0.0        -        -
review fixtures: M5-F4                       ok (memoized)       0.0        -        -
review fixtures: M5-t0warm                   ok (memoized)       0.0        -        -
review fixtures: M5-T10a                     ok (memoized)       0.0        -        -
review fixtures: M5-T1a                      ok (memoized)       0.0        -        -
review fixtures: M5-T1b                      ok (memoized)       0.0        -        -
review fixtures: M5-T1c                      ok (memoized)       0.0        -        -
review fixtures: M5-T1-f2                    ok (memoized)       0.0        -        -
review fixtures: M5-T2a                      ok (memoized)       0.0        -        -
review fixtures: M5-T2b                      ok (memoized)       0.0        -        -
review fixtures: M5-T2d                      ok (memoized)       0.0        -        -
review fixtures: M5-T7b                      ok (memoized)       0.0        -        -
build of generated code                      ok                 66.9     none     94.5
conformance --profile quick                  ok                  7.4     none      9.2
determinism check (extract, lean twice, cmp) ok                160.9     none    228.3
near-miss quick (11 programs, all compilers) ok                  2.1     none      1.8
diff --profile quick, fixtures + generated   ok                110.9     none    147.7
evidence --all                               ok                 41.3     none    113.5
coverage rule (achates coverage)             ok                  3.7     none      4.5
licenses of the public fixtures (achates licenses check) ok                  5.2     none      5.3
review fixtures: M1-T4b                      ok (memoized)       0.0        -        -
review fixtures: M3-T2                       ok (memoized)       0.0        -        -
gradle deepTest (affected since b9d9eabb)    ok               1274.0     none      3.4
conformance --profile deep --affected        ok                710.1     none   2316.5
diff --profile deep --affected               FAILED (1)       3827.6     none  10330.2
review fixtures, left-out paths and --deep   skipped (AFFECTED)        -        -        -
mutation analysis                            skipped (M5)          -        -        -
real-world corpora                           skipped (M7)          -        -        -
proof regression (make proofs)               skipped (M8)          -        -        -
gradle daemons                               accounting            -        -   1469.6
the gate's own shell                         accounting            -        -    202.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at     69.4  took   3.0  cpu   1.8  factor 1.00
  at     92.4  took   4.2  cpu   1.8  factor 1.00
  at    116.7  took   4.0  cpu   1.9  factor 1.00
  at    140.8  took   3.7  cpu   1.7  factor 1.00
  at    164.5  took   9.1  cpu   2.0  factor 1.05
  at    193.7  took   8.2  cpu   1.9  factor 1.04
  at    222.0  took   3.2  cpu   1.9  factor 1.00
  at    245.3  took   2.1  cpu   1.8  factor 1.00
  at    267.5  took   2.9  cpu   1.8  factor 1.00
total FAILED wall=6112.5 budget=0 limit=0.0 C=15051.0 f=1.00 judged=15051.0 Q=4/1 S=0.0
make: *** [Makefile:23: deep] Error 1
command_wall_seconds=6114.123
```

## Continuation: classified known row and the skipped near-miss (2026-10-10)

The operator's continuation starts at `f263478d09dbb58d0d1666c02755cf8ef16846ef`,
triage's classification of the differential above. Triage's evidence is in
`docs/runs/M5.md`, "`sizeFromElem` classification". The 657 failing rows per
compiler were already recorded at M4-T1a (`c02270d0`) and on its scratch main
(`docs/notes/M4-T1a-gate.md` §5), and are a known deep-profile row in
`plan/C1.md`, "Carried from M4-S3". Classification: fixture input outside
the verified domain (`no_oom`, A9), pre-existing, not a product defect and
not this branch's; no pin. The JVM's OOM versus the model's panic/timeout
remains a failure, never agreement. Triage also retains the unresolved
batch/restart observation for index-exception row 4408, which answers
correctly alone; the untrusted runner follow-up follows the architect's
decision. This continuation changes no outcome of the original tier.

**Only the previously unstarted fresh-seed near-miss runs, once, in the
foreground.** The command is exactly `scripts/gate.sh:1147` (also 1161),
with its UTC epoch-seconds seed rule, count, output path and default profile:

```bash
bin/achates near-miss --seed "$(date -u +%s)" --count 50 --out build/near-miss-deep
```

No `--profile` flag belongs to this step. The inspected
`frontend/cli/.../NearMissCommand.java` uses the `m4` near-miss generator,
both source languages, javac/ECJ/kotlinc, accepted controls and exact-code
rejections. It only extracts/checks; it runs no Lean differential. All six
compiler/mode variants run fresh. No command, count, comparison, timeout,
memory, CPU share, probe, budget or wall limit was changed. No other gate or
deep-tier step was repeated, and the existing 9,999-program scale-generator
exclusion remains NOT RUN. The same foreground executor was awaited through
exit; there was no detached process, manual termination or retry.

The sole launch and its measured output were captured as follows:

```bash
set -o pipefail
mkdir -p build/m5-t1c-near-miss-20261010
TIMEFORMAT='command_wall_seconds=%3R command_user_seconds=%3U command_system_seconds=%3S'
{ date -u '+started_utc=%Y-%m-%dT%H:%M:%SZ'; cat /proc/loadavg;
  time bin/achates near-miss --seed "$(date -u +%s)" --count 50 --out build/near-miss-deep;
  near_miss_rc=$?; date -u '+finished_utc=%Y-%m-%dT%H:%M:%SZ'; cat /proc/loadavg;
  printf 'near_miss_exit=%s\n' "$near_miss_rc"; exit "$near_miss_rc";
} 2>&1 | tee build/m5-t1c-near-miss-20261010/near-miss.log
```

```text
started_utc=2026-10-10T04:37:46Z
45.04 35.40 26.06 54/1914 266
near-miss: seed 1791607066, 50 programs, all compilers; extract/check only
near-miss javac valid: 915 accepted, 0 intended rejections
near-miss javac mutated: 865 accepted, 50 intended rejections
near-miss ecj valid: 915 accepted, 0 intended rejections
near-miss ecj mutated: 865 accepted, 50 intended rejections
near-miss kotlinc valid: 915 accepted, 0 intended rejections
near-miss kotlinc mutated: 865 accepted, 50 intended rejections
near-miss: seed 1791607066, 50 programs, 150 exact-code rejections, 5340 accepted controls/support methods, 0 memoized compiler variants; 0 failures
command_wall_seconds=186.924 command_user_seconds=164.741 command_system_seconds=4.619
finished_utc=2026-10-10T04:40:53Z
36.30 35.81 27.96 24/1875 6206
near_miss_exit=0
```

The command passes (exit 0), **186.924 s wall / 169.360 s child-process CPU**.
These are standalone step measurements; they are not added to the original
tier's wall/CPU total and have no new probe factor or tier-budget judgment.
The log and generated sources remain under ignored `build/`. Resources
retain `cpu.max = 400000 100000` (four CPUs); launch/end host loads are above.

| Required task-scoped deep step | Result | Wall s | Evidence |
|---|---|---:|---|
| Full gate prerequisite | PASS | included in 6112.5 tier total | Original table above; all 72 review rows pass |
| Selected modules' deepTest | PASS | 1274.0 | 92 passing tests, 24 audited XML reports, zero failures/errors/skips/missing/unexpected |
| Affected deep conformance | PASS | 710.1 | All 125 entries / 12,896,947 rows; zero mismatches/timeouts |
| Affected deep differential | **FAIL: known row** | 3827.6 | 11,507 pass / two compiler instances of `sizeFromElem` fail; 1,314 model timeouts; triage `f263478d` |
| Fresh-seed near-miss, once by hand | **PASS** | 186.924 | Seed 1791607066; 150 exact-code rejections, 5,340 accepted controls/support methods, zero failures |
| 9,999-program scale generator | NOT RUN (existing task exclusion) | — | Not reached in the original tier; not run in this continuation |

**Acceptance: every required deep step green except the differential's known
row, with triage's classification.** The tier's raw failure and comparisons
stand. **Decision pending: architect, M5-deeprow**, whether acceptance of
M5-T1c/M5-T1b stands with that row. M5-T1c stays under Tasks in progress;
no new review request replaces the existing approval, and no waiting line is
changed.

The exact `docs/runs/M5.md` append (the rerun table, XML audit and this
continuation together) is prepared in
`docs/notes/m5-t1c-runs-record.patch`. The builder-trusted path check does
not allow `docs/runs/**` (`agents/paths.toml`, `[builder-trusted]`;
`scripts/hooks/pre-commit` / `scripts/check-role-paths.sh --staged`). It
therefore requires a triage commit; no role or hook is overridden. The
patch is checked with `git apply --check` and is ready for that handoff.

## Original rerun record commit check

The required foreground `make t0` passes before committing, exit 0:
14.9 s wall, 12.0 s judged CPU / 240 s share, factor 1.00. The changes
are STATUS and this note only. The normal pre-commit hook will also run T0;
no hook is bypassed.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.2        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.5    171.8      0.4
achates fixtures lint                        ok                  0.9    171.2      0.9
achates fixtures build (--affected)          ok                  1.1    170.3      1.0
achates fixtures list                        ok                  1.6    169.2      1.2
golden IR and Lean of the fixtures (--affected) ok                  1.2    167.4      1.1
lake build AchatesExec                       ok                  0.1    174.2      0.0
achates diff --affected --profile smoke      ok                  0.7    166.2      0.7
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.7  cpu   1.7  factor 1.00
total ok wall=14.9 budget=60 limit=180.0 C=12.0 f=1.00 judged=12.0 Q=4/1 S=240.0
```

## Continuation commit check

The required foreground `make t0` passes, exit 0: **58.9 s tier wall**,
12.3 s measured CPU, factor 1.07, **11.4 s judged CPU / 240 s share**.
The enclosing command wall is 67.804 s. The normal pre-commit hook still
runs its own T0; no hook is bypassed. The record changes are STATUS, this
note and the prepared runs-file patch, with the role handoff recorded.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  8.2        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  3.4    153.8      0.4
achates fixtures lint                        ok                  2.4    150.4      1.0
achates fixtures build (--affected)          ok                  7.4    147.9      1.1
achates fixtures list                        ok                  3.3    140.4      1.3
golden IR and Lean of the fixtures (--affected) ok                  5.1    137.0      1.1
lake build AchatesExec                       ok                  1.1    162.4      0.1
achates diff --affected --profile smoke      ok                  5.7    129.6      0.7
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   7.7  cpu   2.0  factor 1.07
total ok wall=58.9 budget=60 limit=180.0 C=12.3 f=1.07 judged=11.4 Q=4/1 S=240.0
command_wall_seconds=67.804
```
