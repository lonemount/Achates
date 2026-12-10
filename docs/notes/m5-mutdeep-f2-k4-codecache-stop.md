# M5-mutdeep-f2: K4's VM diagnostic on the report channel

Builder, 2026-10-15, on `7c8e1832`. The fresh ordered acceptance stops in
step 3, K(d), at K4 line 4. No product or test source changes after the
separately validated Ю and Ш components and the external T5 setup repair.

## What completed

Ю1–Ю4/Ю6 and (ю1)–(ю12), (ю14) are committed at `4f2e5253`; fresh forced
I6 passes (487 fast/17 gate), and the standalone self-test passes. Ш1–Ш4
are committed separately at `778160e2`; forced I6 passes (490 fast/17
gate), and the standalone self-test passes. Both source-digest manifests
still verify against the final source tree. The failed initial Ю driver
development measurement and all earlier stopped records remain records.

The external T5 fixture-header repair was committed alone at `7c8e1832`.
The series stopped on its invalid token is never resumed. A new series
starts at base T in `/var/tmp/m5-f2-yusha-fixed.VU23lmWZ`, on `7c8e1832`:

| row | printed T wall s | T exit | Z4 removed / added / expected |
|---|---:|---:|---|
| base | 276.271 | 0 | zero red |
| T1 | 275.688 | 1 | 0 / 1 / 1 |
| T2 | 277.465 | 1 | 0 / 4 / 4, by its printed git pid |
| T3 | 278.047 | 1 | 0 / 1 / 1 |
| T4 | 276.843 | 0 | 0 / 0 / 0 |
| T5 | 277.450 | 0 | 0 / 0 / 0 |
| T6 | 276.704 | 0 | 0 / 0 / 0 |
| T7 | 276.359 | 1 | 0 / 2 / 2 |
| T8 | 276.129 | 1 | 0 / 1 / 1 |
| W1 | 273.467 | 0 | 0 / 0 / 0 |

Every forced Gradle command exits 0. Every trace ends and its 67 copies
verify. Each run starts from a new empty store at the series' one path;
each temporary source is restored. Plant sources are not committed.
Base T's JVM code-cache warning remains in its raw Gradle log; that
Gradle command and T complete successfully. It was not a parsed CLI
suite report and no filter was applied to it.

Every N0 binding row passes: S1, S2, S4–S10 (S3 has no run by its table).
Every planted run has --no-build-cache. S6 starts with the marker present;
(a) executes both tests, then (a′), (b) and restoration reuse them, with
installDist's files equal and the marker absent. S7's ordered build and
restoration/jar-digest checks pass. The filtered commands measure the
bindings; they are not reported as CLI module-test runs.

Step 2's K(a), K(b), shape and keep checks run under their native traces,
each with zero red and exit 0: 38 jars on each side, zero key differences;
zero changed-path differences; zero shape differences/stops; M's three
methods equal.

Full K(d) starts from K0 in new scratch
`/var/tmp/m5-f2-yusha-K-full.y78yBF22`. K0's cases, F (56 kinds/12 fixtures),
all 24 route/tree/date listings, both-tree/date comparisons and eight-word
gate declaration check pass. Λ_W has 15 word lists; Λ_R has 58 rows,
14 non-mutant word lists and nine A word lists. All listing digests
verify where the script retained them. Both cold Lean builds pass.
Ш1's preparations give the same 3,591 files and keep no store entry.
K1 passes coverage (765 of 765 met) and all its lines, including the deep
differential's 4,353 methods/18,386,544 rows with zero mismatches. K2's
whole-store comparison passes; K3's upper is empty and its lower unchanged,
with its required reads shown. The native hit counts and per-command
times are kept verbatim, rather than reconstructed.

| completed step | wall s | container CPU s |
|---|---:|---:|
| K0 | 2932.055342 | 2519.079286 |
| cold A | 3.105284 | 6.102476 |
| cold B | 2.845198 | 5.014407 |
| prepare A | 68.662242 | 132.427484 |
| prepare B | 38.170408 | 122.686480 |
| K1 | 774.267967 | 2563.265581 |
| K2 | 326.230891 | 799.442498 |
| K3 | 879.810894 | 978.196781 |

K(d)'s whole stopped invocation is W5124.767419/C7410.070345, exit 2.
Host load at its start: `0.75 1.09 1.08`; at its end: `5.21 2.46 2.62`.
No other suite ran beside it. These are measurements, not raised budgets.

## The first refused report

K4 lines 0–3 complete. Line 4 is B's listed smoke differential over F and
the listed generated programs, using a fresh S-B. As KSteps reads the
listing, its JAVA_OPTS are exactly:

```text
-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData
```

Its command exits 0, W82.467/C262.628700. Its stdout begins:

```text
[8.785s][warning][codecache] CodeCache is full. Compiler has been disabled.
[8.785s][warning][codecache] Try increasing the code cache size using -XX:ReservedCodeCacheSize=
CodeCache: size=49152Kb used=49151Kb max_used=49151Kb free=0Kb
```

The VM also writes its warning to stderr. The normal report follows,
ending with 4,353 passing methods in 31 units, 197,544 rows, zero
mismatches, timeouts or crashes. A's K1 smoke report starts with the
normal `diff, profile smoke` header and has no such diagnostic.

KRows refuses the first unknown report line. Native K(d)'s stderr is:

```text
STOP: K(d): java.io.IOException: unexpected report line: [8.785s][warning][codecache] CodeCache is full. Compiler has been disabled.
```

This stops before K4's comparison. The passing command summary is a raw
record, not a K4 pass. No limit or budget ended the line. It is not G1:
there is no concurrent Gradle build or missing class/unreadable jar here.

## Why this goes to the architect

The task requires a listed line that does not run as its form says to
stop. Its report reader is closed. The twenty-first note records code
cache exhaustion in a cold whole-fixture build under the short JVM,
and leaves the gate's own such build outside f2. It does not prescribe
handling for a VM diagnostic prepended to this differential's structured
report. I cannot turn the latter into a passing read by stripping the
warning, changing the listed JVM flags, enlarging a cache, adding a
parser exception, accepting only the trailing summary or rerunning it.

The needed disposition is the class of a listed command's VM diagnostic
on its report channel, and the permitted handling for K(d) and any
matching listed lines/readers. No such handling is built here.

K5, the overlay passes and mutation acceptance lines, G1/make gate,
the route comparison and step 7's review request have not run. This K(d)
is not resumed. After an answer, continuation follows its prescribed
fresh acceptance. Ψ4 remains untouched. The task is not Done.

## Retained evidence

`m5-mutdeep-f2-domain-data/yusha-acceptance/` keeps the fresh T/S series,
all comparisons, task lines, raw clocks/cgroup readings, model/Gradle
logs, XML, source/driver/plant digests, and step 2's native records.
Each compressed T trace was checked against its raw digest. Each copy
archive was extracted in fresh scratch and every copy's digest checked.
No plant source is committed. The verification scratch is retained.

`m5-mutdeep-f2-domain-data/K-d-m5-f2-yusha-K-full.y78yBF22/` is K(d)'s
native record, including K0's listings and SHA256SUMS, fixture-preparation
files/walks, K1–K4 outputs and rows, hit counts, command times and the
stop. Large outputs are compressed losslessly; compressed-artifacts.tsv
names each original path, byte count and SHA-256 checked after decoding.
The K4 smoke stdout/stderr remain directly readable. The original K
scratch and stores remain; no stopped store or run is reused.
