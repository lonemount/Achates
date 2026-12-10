# M5-mutdeep-f2: Ψ attempt and unchanged-assertion stop

Builder, 2026-10-14, resumed `cd57ab38` / the checkpoint at `b7479e50`.
Stopped before the required Ψ component commit. No Ψ implementation is
claimed, and no P37 rerun, forced I6 measurement, T series, self-test,
acceptance, gate or review request followed this stop. Earlier P27 passes,
Λ_R listings/A selection, 24 K0 listings and item 14's series stand.

The fifteenth note requires the entry walk's final `stat` object retained
in `Pending`, every returned-descriptor reading agreeing with it, and
otherwise the call's entry path with type `unknown` or `unnamed`. The
attempt retained that object in `Walk` (which `Pending` holds), checked
the descriptor stat, link stat and resolved walk object, kept the
entry-path fallback, gated the directory check on identity, and added
separate `unknown` / `T-unknown` counters. It changed no existing assertion,
judge rule, table, trace version, declaration, hashed byte or helper domain.

`m5-mutdeep-f2-domain-data/psi/attempt.patch.gz` retains the **unfinished, unvalidated**
attempt and its named cases, for inspection. The code changes were fully
reverted when the stop was established; this session's resulting change
is the blocker record alone. The required T0 and hook therefore check the
actual record-only tree, with no temporary source swap for either check.

## The failed checkpoint

Foreground `make t0`, container `ACHATES_CACHE` unchanged:
`t0-component.log`, W124.7 / C194.5 / f1.00 / Q4 / S240.0. Gradle fails
with six failed fast tests; Lake passes. This is a T0 checkpoint, **not a
reported CLI module test measurement** (I6 was not reached). Both test XML
files are retained compressed. Five failures are existing assertions:

| case | existing assertion / required prior row | attempted Ψ row |
|---|---|---|
| Π `(p2)`, ended thread's held stat reopened | `P-row open 0 9 /proc/self/fd/7 /proc/9709/task/9745/stat regular-file` | type `unknown` |
| Y `(y10)`, namespace | real path begins `/proc/<row pid>/...`, the returned descriptor's literal | `/proc/10948/ns/net`, type `unnamed`; row pid 10967 |
| Y `(y11)`, memfd reopen | real path begins `/proc/<entry tid>/fd/...` | `/proc/11005/fd/7`, type `unnamed`; row pid 11023 |
| Y `(y12)`, deleted file reopen | real path begins `/proc/<row pid>/...` | `/proc/11059/fd/7`, type `unnamed`; row pid 11077 |
| Y `(y13)`, `O_TMPFILE` | returned descriptor's literal beneath `/proc/<row pid>/...` | the entry directory `/tmp/junit-3957329207880349056/y13`, type `unnamed` |

The existing source locations on the resumed head are
`MutationNativeTraceTest.java`:376 (`(p2)`'s expected type) and :337, :339
(`(y10)`–`(y13)`'s literal-path checks); the attempted test file added lines,
so its stack traces name :411, :372 and :374 instead. Source line numbers
are locators, not an identity rule.

The earlier text is explicit: the eighth note's member table has
`(y10)` → `/proc/<pid>/fd/<result>`, and `(y11)`–`(y13)` → the literal;
the twelfth note's Π1 walks a held procfs entry's kernel name even after
reap, keeps its path and uses the descriptor object's own type, not the
walk's `absent`. Ψ2 instead requires the entry-walk path on a walk typed
`unnamed`; Ψ1's all-read identity test encounters no final object when
the ended thread's procfs name is walked. The fifteenth note also says
earlier rules and assertions are unchanged. These five failures are not
permission to weaken those assertions or omit the new identity check.

The sixth failure is a **builder error in the new ψ4 case**, independent of
that conflict: its first table admitted `scratch` but not `directories`,
then incorrectly expected an `O_PATH` row (kind `directories`) to pass.
The original Φ1/Φ2 rule is correct. That new assertion needs the table's
existing membership condition; no existing assertion needs changing for
this builder error. It is retained in the tentative patch, not active
code or a passing case claim.

A follow-up retention of a failed walk's existing stat object was written
while this checkpoint ran; it was not revalidated, and is also only in the
tentative patch. No test retry or source change followed the five-case
stop. No successful final Ψ verification is claimed.

## Named case development (not acceptance)

Direct Java 21 compiles use an explicit absolute class path, source path
and output beneath a new `/var/tmp/m5-f2-psi.*` directory. No Python or
achates command was run. The new module cases name their ProcessBuilder
working directory and keep their explicit absolute compiler settings.
Case kinds, third note item 6: ψ1–ψ3 are module stand-ins under the built
tracer; ψ4 is a module judge-row stand-in, using only declared inputs and
private files. ψ2 starts nothing under an outer tracer, by `TracerPid`.
The ψ1 test is written to delegate under T, but its under-T run was not
reached. No new T series was started.

The ψ1/ψ2 stand-in's observer uses `readlink` to identify the marker at
the returned number, then closes it or `dup2`s its own other file / pipe.
The opener makes the approved 200 opens. Initial case-development
attempts failed when HotSpot's JIT opened `release` / `libjimage.so` at
the expected lowest free number. These failed records are retained,
never called tracer failures. The final stand-in uses a readiness
handshake and `-Xint`, before releasing that number; no delay, retry,
extra open count or relaxed descriptor assertion. Its direct records:

| record | marker `open` rows | result |
|---|---:|---|
| `gone-int.trace.gz` | 200 | regular-file or unknown, at the marker |
| `file-int.trace.gz` | 200 | regular-file or unnamed, never the other file |
| `pipe-int.trace.gz` | 200 | regular-file or unnamed, never endpoint |
| `stable.trace.gz` | six selected opens | created file, reopened pipe, own stat, directory, ptmx, no-follow link: their former paths/types |

All four direct traces have end rows and exit 0. The new race tests and
ψ3 also pass inside the failed T0, as recorded in its XML. A direct
TraceKinds development command printed `unknown 130`, but its temporary
table omitted `class-files` and reported two class-load rows red; that
command is retained in `gone-kinds.log`, not a passing check or a new
table. No classifier was changed for it.

## Disposition needed

The architect must reconcile Ψ1/Ψ2 with Π1's held procfs entry and the
eighth note's existing literal-path assertions, including `O_TMPFILE`,
while specifying what the builder may change under “no other ...
assertion changed.” There is no named fallback. Resume at that answer,
then Ψ1–Ψ3 / ψ1–ψ4 in their own commit, forced I6 and the standalone
self-test, P37 from its start in new scratch, items 15–19 and ordered
acceptance. No helper work for Ψ4 was attempted.

Final blocker-record foreground T0 PASS W7.1/C8.0/f1.00/Q4/S240.0,
all steps ok; Gradle's step memoized from the restored code tree's prior
pass. Full log/table in `m5-mutdeep-f2-domain-data/psi/t0-record.log` and
`docs/runs/M5.md`. This is no validation of the reverted attempt. The
ordinary pre-commit hook runs next, with no source or environment swap.
