# Review set M5-T10b — the reducer's worlds and keys (R1 to R8)

The task: `plan/M5-tasks.md` on branch `M5-T7d`, section M5-T10b (R1 to R8, the reviewer's step), and decision "M5-T7d and M5-T10,
the second redesign". The builder's work is `26a518a0` (M5-T10b1: R7 and the measurement) and `dc378866` (M5-T10b2: R1 to R6 in
`scripts/review-reads.sh`, `scripts/review-loaded.sh`, `scripts/review-loaded-run.sh`, `scripts/ReviewInstall.java`, `scripts/gate.sh`).
The verdict is `docs/reviews/M5-T10b.md`.

`run.sh [<repo root>]` runs every check below and fails on any failure. It reads `scripts/` and `bin/achates` of the root and
plants everything else in a scratch repository of its own (`tools/plant.sh`): a three-jar install built from the reviewer's sources,
a planted set, its own memo store (`ACHATES_CACHE` in the scratch). About 40 CPU s alone (29.5 for checks 1 to 4 at host load 36 to
63; check 5 about 15), 70 to 400 s of wall (about forty short JVMs, and check 5's limit of 40 s waited for).
Needs bash 5, git, java, javac and jar (the pinned JDK 21). `reads`: `scripts` and `bin/achates`, which each planted repository copies, and `cli`
(since the port to main: under `--prove-reads` a set without it gets `scripts/declared-cli.sh` as `bin/achates`, which refuses the
planted install's commands).

## The property

R4/R6: a `cli loaded` set's pass is a pass of one cut world, and `make deep` compares that world's output with the whole install's
("the pass is a pass of the cut world, which differs from the whole install only by absent entries. R6 compares the two in deep").
A set that takes another path when an entry is absent passes in its cut and "differs in deep" — but only if deep runs the cut whose
pass the gate keeps.

## F1 — `tools/r6.sh`: R6 compares the newest hint's cut, not the kept one, under deep's and `--prove-reads`' settings

`reads_loaded_match_hint` finds the kept cut by recomputing each stored hint's key and looking for a pass under it. The key holds
`JAVA_OPTS` (`reads_key`, "JAVA_OPTS: …") and `MEMO_VERSIONS`. `scripts/gate.sh gate` exports short_jvm's
`-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`; `scripts/gate.sh deep` does not; `scripts/gate.sh --prove-reads` sets
neither `MEMO_VERSIONS` nor short_jvm. So under deep and under the proof no gate pass matches, and `reads_loaded_compare` falls back to
the newest hint.

The planted set declares `cli loaded` and `path mode`. With mode `optional` it prints whether `achates/cli/Extra.class` is a resource
(it loads nothing, so its trace holds `Main` alone, and its cut lacks `Extra`: "absent"; the whole install says "present"). With mode
`force` it loads `Extra` by name.

| step | conditions | result on `dc378866` |
|---|---|---|
| gate 1, mode optional | gate's JAVA_OPTS and versions | whole, then the cut of {Main}: both pass; hint {Main} |
| gate 2, mode force | same | the cut of {Main} fails, whole passes and adds `Extra`; hints {Main}, {Main, Extra} (newest) |
| gate 3, mode optional | same | `cut memoized`: gate 1's pass of the cut of {Main}, whose world prints "absent" |
| (a) R6 | same (the builder's self-test case) | FINDING (ok) |
| (c) `gate.sh --prove-reads R6` | gate's JAVA_OPTS, no MEMO_VERSIONS | **exit 0**, three "present" runs: the cut of {Main, Extra} |
| (b) R6 as `make deep` runs it | deep's JAVA_OPTS: the GATE_FRESH gate part, then the comparison | **exit 0**, two "present" runs |

Each of (a), (b), (c) must report the difference. What would hold: R6 compares every cut that has a pass the gate can keep (or the
key of a kept cut does not depend on the caller's JVM flags), so deep and the proof judge the world whose pass stands.

## F2 — `tools/utf8.sh`: a passing run whose class-loading log is not UTF-8 fails the set

R3: "Each passing run stores its trace with its pass"; R5: "A failure is the set's failure". `ReviewInstall.collect` reads every
`classes-<pid>.log` with `Files.readAllLines`, strict UTF-8. The JVM writes a loaded class's name there in the class file's encoding,
modified UTF-8: a lone surrogate is `ED A0 80`, NUL `C0 80`, neither UTF-8. `collect` throws `MalformedInputException`,
`reads_loaded_once` returns 1 after a run that passed, and the gate fails the set. Found on a real set: review/M4-T1c (its check 3
loads "a lone surrogate and a control character in the names") passed its whole run as `cli loaded` (126 ok, exit 0), then failed.

The planted set declares `cli loaded` and runs `bin/achates surrogate`, which defines `achates.cli.S<U+D800>` (a class file the
JVM accepts) and prints "defined 14". The control (the set on its own) passes; `reads_loaded_gate` must pass and record the pass. On
`dc378866` it exits 1 (`MalformedInputException: Input length = 3`). What would hold: read the logs as bytes (ISO-8859-1, say) or with
a decoder that replaces; the lines that matter, a project jar's classes from the install's path, are ASCII.

Round 2 (builder `abedece6`): F1 and F2 pass. F2's repair reads the logs as bytes and decodes the name as modified UTF-8. The
check now also needs the stored trace to hold `achates/cli/Main.class` and no mark (an empty trace would cut Main away and mark the set).

## F3 — `tools/source.sh` (round 2): a passing run whose log holds a `source: file:` that is not a file URI fails the set

The same property as F2. On `abedece6`, `ReviewInstall.collect` matches `.*\[class,load\] (.*) source: (file:.*)` (a greedy name
group) and calls `Path.of(URI.create(source))` on every match, before it asks whether the jar is the install's. Two lines that a
passing JVM writes make `URI.create` throw `IllegalArgumentException`, which nothing catches: `reads_install trace` fails, and
`reads_loaded_once` returns 1 after a run that passed.

| planted set (`cli loaded`) | the JVM's line | the source group |
|---|---|---|
| SPACENAME: `bin/achates spacename` defines `achates.cli.T source: file:x` (`Lookup.defineClass`; JVMS 4.2.1 allows spaces and `:`) | `[class,load] achates.cli.T source: file:x source: __JVM_LookupDefineClass__` | `file:x source: __JVM_LookupDefineClass__` |
| SPACEURL: `bin/achates spaceurl <tmp>` loads `q.Q` through a `URLClassLoader` on `new File(<tmp>, "a b").toURL()` | `[class,load] q.Q source: file:<tmp>/a b/` | the same, with a space |

Each set passes on its own (the control). As the gate runs it the first time (whole, then the cut of its trace), it must pass, store
a trace that holds `Main`, and leave no mark. On `abedece6` both exit 1 (`Illegal character in opaque part`, `Illegal character in
path`). Power, on scratch copies of `scripts/`: a `collect` that skips a source it cannot parse passes all three checks; one that
drops the whole trace on such a line fails F3 on the trace condition (marked: the first cut failed). What would hold: a line whose
source is not a file path cannot be a class of the install's jars, which the application loader logs as well-formed `file:` URIs.
Skip it, or keep its jar whole if its bytes name one. A passing run is never reported failed, and its trace never loses an
install class.

## F3 by class — round 3: `tools/source.sh` (CODESOURCE) and `tools/collect.sh` (check 4)

The builder's repair (`72536400`) gives each logged source to `ReviewInstall.sourcePath`, which returns a path or a skip. Round 3 asks
whether *any* line a JVM can log makes `collect` throw, and whether a skipped line takes anything else with it.

- **CODESOURCE** (in `tools/source.sh`): `bin/achates codesource <url>...` defines `q.C<i>` through `Main$Loader`, a `ClassLoader`, with
  a `CodeSource` at each hand-made URL. HotSpot logs the location as given (`ClassLoader.defineClassSourceLocation`; probed on the pinned
  JDK). The 13 URLs are `file:/tmp/#frag`, `file:/tmp/?q`, `file:/tmp/%zz`, `file:/tmp/%00`, `file://host/x.jar`, `file:/` (no file
  name), `file:`, `file:x`, `file:/tmp/é.jar`, `file:///tmp/é.jar`, `file:/tmp/a<LF>b`, `file:/tmp/[x]` and `file:/tmp/a b/`. The set
  passes as the gate runs it the first time (whole, then the cut). Both stored traces, the whole run's and the cut's, are exactly
  `Main` and `Main$Loader`: each unusable record is skipped, and nothing else with it.
- **Check 4** (`tools/collect.sh`, driver `tools/Collect.java`, compiled with the root's `scripts/ReviewInstall.java`): `collect`
  on planted logs. Each log holds valid records V1 and V2 around the line under test, and V3 in a second log. V2 is an install class
  named `achates.cli.T source: file:x`, so the greedy name group must still take it whole. Three groups. *exact*: 28 source forms
  that name no install jar; the trace must be exactly V1 to V3. *grows*: 20 lines that spell the install's jar path with an unusable
  name or source (too long, not modified UTF-8, injected records, fragment, query, authority, `%`, `%00`, a byte `E9`); the trace
  keeps V1 to V3 and may add only rows of a project jar. *fuzz*: 3000 seeded lines of random tokens (the delimiters, escapes, `#`,
  `?`, CR, NUL, high bytes, modified UTF-8 sequences, the install's path and names); same condition. Any `Throwable` that leaves
  `collect` is a failure.

Power (scratch copies under `build/rv10b3/`, this review's): round 2's `abedece6` and round 1's `dc378866` fail check 4 (IAE escapes;
`dc378866` also loses V2). Three plants on top of `72536400` also fail. *urionly* contains only `URI.create`, so `Path.of` throws on a
fragment, a query, an authority, opaque URIs, `%00` and raw non-ASCII. *noroot* drops the root check: `file:/` raises an NPE. *dropfile*
drops a log's records at an unusable line and loses V1 and V2. *urionly* and *noroot* also fail CODESOURCE end to end, while round 2's
SPACENAME and SPACEURL pass on them.

## F4 — `tools/limit.sh` (check 5, the port to main): the table at an abnormal end loses a `cli loaded` set's row and its total line

The merge of `main` (`0f305126`) brought M5-cpubudget-f1's supervisor: at a wall-clock limit, or when bash ends with no verdict, the
supervisor (`scripts/GateSupervisor.java`, `Table.render`) prints the tier's table itself, and a step that ended while bash was on a
later step (a START record and a `.result`, no row) gets its row from those records. A step with a cap is judged against it:
`number(began.get(5))`, `Long.parseLong`. This branch queues every `cli loaded` set with `BG_CPU_CAP_MS=runs` (each of its run.sh
invocations is judged inside the set; `bg_end` reads `runs` as no cap), and `bg_begin` records that word in the START record. So
`render` throws `NumberFormatException: For input string: "runs"` at the first such row: the table stops there, with no total line,
and the control directory is left behind. tier_gate starts the plain sets at `review_begin plain` and reports them at `review_end
plain gradle`, after the differential and evidence, so at a busy host's limit the loaded sets that already ended are such rows. The
property is M5-cpubudget-f1's (approved): every abnormal end prints the table, a row for each finished step and its total line.

- **Check 5** (`tools/limit.sh`, tier `tools/tier5.sh`): a planted repository with LOADED (`cli loaded`) and PLAIN (`cli`, an
  ordinary set: the control), each printing the install's `version`. The root's `GateSupervisor.java`, with its `--supervisor-test`
  limit raised from 2 to 40 s (that line only), supervises a tier bash that runs the planted `scripts/gate.sh`'s own run_tier,
  `review_begin plain`, `q_run` and `bg_wait` (LOADED goes through `review-loaded-run.sh`, whole then cut). Three ends: `normal`
  (`review_end plain`: the control of the two others), `limit` (bash sleeps) and `noverdict` (bash reads an unset variable). Each
  must print no exception, one `ok` row for each set and the total line (`ok`, `FAILED, wall-clock limit`, `FAILED, no verdict`).
  A run whose bash did not reach its end state before the limit shows nothing and is repeated, at most three times.
  Since the review of the repair (`d631ef03`), each row's columns too: one record of a step, which bash's `bg_end` (the normal end)
  and the supervisor (the two others) read alike. LOADED has no cap of its own, so its row is `ok`, seconds, limit and cpu, with no
  factor, judged or throttled column, at every end; PLAIN keeps the review cap's three columns at every end.

Power (scratch roots under `build/rv10bp/`, this review's): on `0f305126` (and the port, `normal` passes) `limit` and `noverdict`
fail with the exception after PLAIN's row. Two repairs pass all three: the supervisor judging a cap only when it is a number, or
`bg_begin` recording no cap in the START record for `runs`.

Power of the column checks (scratch roots under `build/rv10bf/`, the repair's review): the builder's repair `d631ef03` passes all
three ends, and so does the supervisor-side repair. The port's scripts (`da128351`) fail `limit` and `noverdict` with the exception.
A plant that gives `runs` the review cap (60000) fails all three ends on LOADED's columns. A plant that drops every cap fails all
three on PLAIN's columns. Before, check 5 asked only for a row beginning with `ok`, and both plants passed it.

## The measurement with complete traces — `tools/t3cut.py` (not in `run.sh`)

`t3cut.py --modules <modules> <install before> <install after> <hint>...` computes R2's cut of each hint on two installs (the
content-addressed store `/cache/achates/gate/install/<key>` holds every merge's) and says whether it moves. Used in the verdict on the
hints this review's runs stored (every JVM of a moved set traced), against M5-T3's merge (`f00e72e2…` → `b08a01de…`). It is not in
`run.sh`: the store is not part of the repository. Power: a hint that loads `achates/conformance/Harness.class` moves there, one that
loads `achates/cli/Main.class` alone stays.

## What else was tried (no finding)

Recorded in the verdict, with the commands: R7's lazy registration against main's eager one (92 invocations, identical stdout, stderr
and exit codes); R1's world against its key (links, ignored files, `.lake`, modes, the install's copy); the per-hint key cost on the
real install (925 inventory rows, 0.1 CPU s a key).
