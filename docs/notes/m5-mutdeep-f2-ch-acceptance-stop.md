# Ч acceptance on f4e17d71: N47 rerun red, C1-codecache

Acceptance stopped at step 3. Ч1–Ч6 alone are committed at
`f4e17d71e4a3f79622ca5af971c76fff697ab6dc`. Sources stayed on that commit
through the fresh ordered acceptance and the one allowed K(d) rerun;
the component source manifest verifies after restoration. No stopped
series or K store was resumed. Ю/Ш remain unchanged and Ψ4 untouched.

## Completed ordered steps

Step 1's forced I6 passes, 491 fast and 17 gate-tagged tests, no failures,
errors or skips. W273.388178/C278.030361 includes its install preparation;
standalone self-test passes W16.413332/C44.119489. Its successful message
is on stderr. The shared GradleReading accepts the XML/log. No fill occurs.

Step 1b starts a new T series. Base T passes with zero red opens;
every run has T-fill 0, nine worker roots, a complete end row and 67
verified copied traces. All plants are private and uncommitted. Z4 is
exact; removed/added/expected and wall seconds are:

| Run | Removed | Added | Expected | Wall s |
| --- | ---: | ---: | ---: | ---: |
| base | 0 | 0 | 0 | 275.088 |
| T1 | 0 | 1 | 1 | 276.946 |
| T2 | 0 | 4 | 4 | 291.115 |
| T3 | 0 | 1 | 1 | 277.618 |
| T4 | 0 | 0 | 0 | 276.633 |
| T5 | 0 | 0 | 0 | 279.660 |
| T6 | 0 | 0 | 0 | 277.326 |
| T7 | 0 | 2 | 2 | 275.968 |
| T8 | 0 | 1 | 1 | 272.962 |
| W1 | 0 | 0 | 0 | 275.197 |

All N0 S binding rows pass, S1/S2/S4–S10 (S3 has no run), including
S6(a), (a′), (b) with equal install files and the required marker states.
All planted runs use `--no-build-cache`. The S driver calls GradleReading
with each run's XML/log before its checks. These filtered runs measure
bindings and are not module test runs. Source restoration verifies.

Step 2 is traced: K(a) zero differences, 38 A/38 B jars,
W3.931434/C5.669498; K(b) zero differences W0.336560/C0.737665;
K(c) shape zero differences/stops W0.609772/C1.514829 and keep zero
differences, three methods each, W0.341069/C0.873959.

## First full K(d), then the single whole rerun

Both use new directories beneath `/var/tmp`, separate installs, trees
and stores. K0's first-step cases, all 24 live listings, date checks,
gate declaration and runner/model checks pass in each. Each whole
fixture preparation has 3,591 files, equal A/B, stores empty. K1, K2 and
K3 complete in both, including whole-store walks/layout and required
mutant reads. K3's upper store is empty and lower unchanged. All rows,
read counts and command exit/timings are in the native records.

| Completed phase | First wall / CPU s | Rerun wall / CPU s |
| --- | ---: | ---: |
| K0 | 4616.664448 / 2520.433407 | 3887.744581 / 2477.930746 |
| cold A | 8.242751 / 6.808208 | 14.850222 / 5.809041 |
| cold B | 2.748397 / 5.199771 | 2.627639 / 4.921655 |
| prepare A | 44.745693 / 120.831158 | 43.181920 / 122.260619 |
| prepare B | 41.704385 / 128.770292 | 39.777248 / 119.809793 |
| K1 | 798.928432 / 2584.921228 | 739.898927 / 2530.595697 |
| K2 | 356.529114 / 816.341353 | 292.180743 / 800.309621 |
| K3 | 905.672117 / 996.869703 | 877.965940 / 979.471217 |

First scratch: `/var/tmp/m5-f2-ch-K-full.hKMJF0yK`. K4 line 13's deep
conformance exits 1, W291.845/C770.521101: eight failing operations,
13 JVM timeouts, one model timeout, zero crashes. KRun correctly ends
inconclusive, exit 2. No code-cache fill was recorded in this run.
N47 permits one full new K(d), not a continuation of K4.

Rerun scratch: `/var/tmp/m5-f2-ch-K-rerun.2kavm7Vm`, `--rerun` from K0.
K1's smoke differential fills its cache but reports 4,353 passing methods
in 31 units, 197,544 rows, zero mismatches/timeouts/crashes. Its own
reading and K2's comparison pass. K1 quick/deep differential reports
776,261/18,386,544 rows respectively, all passing; both conformance
profiles pass 125 operations with zero timeouts/crashes.

Two natural filled lines are recorded on this rerun: K1 line 4 (A) and
K4 line 4 (B). Each removes stdout lines 1–6 and stderr lines 2–3;
raw streams remain intact. K1's fill has a passing own reading and K2
comparison; K4 cannot supply its required report. No completed K4 pass
or successful whole-run comparison is claimed.

K4 line 4's listed smoke differential exits 1, W21.191/C29.165960.
Its stdout is only the exact six-line block, size 49152Kb,
used/max_used 49150Kb, free 1Kb. Its stderr includes:

```text
Exception in thread "main" java.lang.VirtualMachineError: Out of space in CodeCache for adapters
    at achates.cli.DiffCommand.call(DiffCommand.java:229)
```

After the exact recognition, the stdout reading is empty. KRows refuses
it as `incomplete report`. KRun exits 1 and names both filled sides,
`RED: code cache filled`, and `Blockers: C1-codecache, second occurrence`.
This is Ч3 on N47's single rerun. There is no further retry. No rule,
comparison, listed flag, cache size, budget or input count changes.

Per the approved decision, triage measures that command's cold peak on
this branch and main. The Blockers entry puts C1-codecache-f1's order to
the person; its order is unchanged here. K5 and acceptance steps 4–7
(overlays/lines, G1/gate, route comparison, review request) are unrun.
The task remains in progress, not Done.

## Retained evidence

`m5-mutdeep-f2-domain-data/ch-acceptance/` holds step 1's logs/XML,
T's ten raw traces compressed losslessly, XML, logs, exact comparisons,
source/driver/plant digests, S's logs/reads/tasks/timings, step 2's native
records and all raw clocks/cgroup counters. Every decoded T digest
matches the raw file; each run's 67 copies was extracted into fresh
verification scratch and hashed. The verifier and checks are retained.
Plant sources and compiled plants are not committed.

The two native K records are
`m5-mutdeep-f2-domain-data/K-d-m5-f2-ch-K-full.hKMJF0yK/` and
`m5-mutdeep-f2-domain-data/K-d-m5-f2-ch-K-rerun.2kavm7Vm/`. They retain
masked K0 listings as compared with checked SHA256SUMS, full command
records, rows/hits, walks, setup outputs, raw/normalized streams,
fill records and stops. Files above 1 MiB are compressed losslessly;
`compressed-artifacts.tsv` names original path, byte count and SHA-256,
checked after decoding. K4's failing streams stay directly readable.
The original scratches/stores remain and are not reused.

Checkpoint foreground `make t0` passes before the record commit:
W11.3/C8.5/f1/Q4/S240; every step ok, ordinary memoized module result.
The whole printed table is in `docs/runs/M5.md`, raw output in
`ch-acceptance/final-t0.log`. This is not acceptance step 6: step 3
stopped. No gate or review request is claimed.
