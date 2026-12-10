# M5-T1-f1 step 2a: G5's form by class, F1 repaired

Builder-trusted, 2026-10-11, branch `M5-T1-f1`, starting HEAD `bfcf43af`,
main `9720ae93`. Implements decision "M5-T1-f1, G5's form by class",
items 3, 4 and 7, and `plan/M5-tasks.md` step 2a. The operator replaces
the plan's two-core/lowest-priority/quiet-host requirements for this
session: four cores (`cpu.max=400000 100000`), each long command in the
foreground, one at a time, with no wait for host load. No budget, share,
limit, count, probe baseline or comparison changes.

## Specifications and APIs inspected

- [JVMS 21 4.2.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.2.2)
  excludes semicolons from unqualified method names. The format premise
  applies to every class-file version, rather than a list of target
  declarations or Object methods.
- [JVMS 21 5.3–5.4.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3)
  separates class creation, verification and preparation from method
  resolution. Verification can load other classes without verifying
  them. Preparation runs no initializer; loading/verification/preparation
  have no missing-method answer.
- [JVMS 21 5.4.3.3–5.4.3.4](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.3.3)
  searches the target hierarchy for a declaration and reports
  `NoSuchMethodError` when method lookup fails. This is why a lookup of
  `getClass` could give a declaration-dependent answer after linking.
- [Java 21 Lookup.findStatic](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/invoke/MethodHandles.Lookup.html#findStatic(java.lang.Class,java.lang.String,java.lang.invoke.MethodType))
  reports a missing method as `NoSuchMethodException`; invoking a returned
  handle initializes its class. This repair obtains no handle and invokes
  none. The immediate causes and HotSpot's link-before-lookup order are
  pinned-JVM measurements, recorded in `m5-t1-f1-g5form.md`, not universal
  guarantees inferred from that API documentation.

The architect's measurement at `bfcf43af` agrees with the JVM on all 34
targets, asks the same loader names as the old form, and runs no initializer.
Its pinned-image census finds no forbidden name in 27,777 classes and
346,164 fields/methods. This session relies on that recorded measurement;
it does not enlarge or repeat the census.

## Implementation and module coverage

`JvmVerifier.LINK_NAME` is the single constant `achates;link`. Each link
loads without initialization in its existing fresh loader/thread, then
calls `findStatic(c, LINK_NAME, methodType(void.class))` through the existing
private/image lookup selection. The exception pair
`NoSuchMethodException`/`NoSuchMethodError` is linked; the pair
`IllegalAccessException`/`LinkageError` is not linked. A normal return,
another reflective answer or another error is the tool's. The load's
answers, G6's earlier byte-only choice and the loader/work/memo rules stay
as specified. VM failures in causes or suppressed exceptions override
either answer; the identity seen set terminates throwable cycles.

G0's fourth check generates one valid class except for a public static
method with the forbidden name and asks a fresh platform-parent loader
to define it. Only `ClassFormatError` without a VM failure passes. A
definition reports that G5 could resolve a member; every other end gives
a measurement problem. `Self` retains this with its other checks before
normal linking and D4 read the shared result. The fourth check's outcome
reader and actual measurement are directly exercised in module tests.

`VerifierFormTest` reproduces the eleven reviewer target byte shapes
(`ClassWriter(0)`, version 61, flags, code and maxs); it adds `AllStatic`
with all eleven Object methods static plus the field and scalar entry
needed for L12/L31/L32. Each target is checked independently through a
plain JVM loader, Link(T), and the lifter's individual entries without
closure. Ten sound targets link and lift: the seven F1 shapes, Plain,
OwnPi and AllStatic. OwnBad and OwnPiBad fail verification: their new,
getfield and putfield keep the exact `UNSUPPORTED_INSN` details, and
their scalar entry stops the tool with its id and the immediate verifier
failure. The plain JVM executes scalar entries and each sound class's
allocation/field reads/writes; the interface has only its scalar entry.

Further module checks read unexpected exception causes and returns,
VM failures at the top/deep in causes/in suppressed exceptions and cycles,
the fourth check's pass/definition/other-error answers, and image targets
`IllegalStateException` (including L31) and unexported `sun.security.util.Debug`.
Existing G5 verifier/interface/load-bound probes now demand the exact
`IllegalAccessException` wrapper instead of any reflective exception.
L12's two paragraphs are the plan's prescribed words.

## Acceptance

All production and test edits preceded acceptance; subsequent edits are
records and the review request. No fixture, verdict, golden, manifest,
evidence file, review set, mutation catalog/patch or promise text changes
in step 2a (`git diff bfcf43af -- tests/fixtures mutation/catalog.toml` is
empty). Raw scoped logs, times and the XML audit are beside this note;
the full gate output remains `build/m5-t1-f1-step2a/gate.log`.

| Foreground command | Result | Wall s | Shell/waited-child user + sys CPU s |
| --- | --- | ---: | ---: |
| `./gradlew :frontend:lift:test :frontend:ir:test --console=plain` | PASS: 720 tests, zero failure/error/skip | 119.750 | 1.897 |
| `bin/achates fixtures golden` | PASS: 1,884 IR/manifests and 9,732 Lean modules equal | 62.789 | 76.911 |
| `bin/achates evidence --all` | PASS: 12,239/12,239; 1,884 stored results equal | 73.819 | 136.264 |
| `bash tests/fixtures/review/M5-T1-f1/run.sh` | PASS: 181 ok, 0 failed | 47.560 | 47.544 |
| `bash scripts/deep-verdict.sh :frontend:lift` (once) | PASS: 4/4 selected tests, one complete worker file; zero failure/error/skip | 209.562 | 3.959 |

Module XMLs: 539 lift fast tests, 18 lift gate tests and 163 IR tests.
Deep selection: four methods from RandomBranchTest and RandomProgramTest;
two XMLs, one worker record with plan end, judge exit 0. Whole-cgroup CPU
between the deep command's before/after snapshots is 221.385 s. Shell
timings exclude detached Gradle daemon CPU; the gate's own table decides
its budget. The first module launch attempted `/usr/bin/time`, absent
in this image, and exited 127 before Gradle ran; all actual commands use
Bash's timing builtin.

T0's first run completed every step but exceeded the CPU share: W 169.1 s,
C/f 264.3/240 CPU s, Q 4, f 1.00, exit 2. This does not count as T0.
On the unchanged immediate retry, T0 passed: W 33.4 s, C/f 42.6/240 CPU s,
Q 4, f 1.00, exit 0. Both tables are preserved. After recording the gate blocker, final
pre-commit T0 also passes: W 23.0 s, C/f 40.1/240 CPU s, Q 4, f 1.00,
exit 0. Its table is retained too. The operator explicitly
requires no wait for the host load in this session. Normal hook stays
enabled. No second affected deep: step 1b's accepted affected deep stands
under the decision's item 7 and the task's single-deep rule.

## The gate

**FAILED, exit 2: a real stale comparison in review/M4-T1c. Not acceptance;
no rerun.** W 1626.5 s, budget 600 s, wall limit 1800 s; C/f 2897.6 s,
f 1.00. The gate table reports Q 2/1, S 1200 CPU s, despite its printed
quota source and this session's cpuset/quota both exposing four cores.
Those values are preserved exactly in `gate-table.txt`, rather than
replacing the table's share with a calculated one. This discrepancy
does not decide acceptance: the non-budget failure rules it out under
either share. No step ends at the wall limit and no recorded review
exceeds its CPU cap (maximum judged review CPU 57.7 s, M3-R2).

There are 75 recorded check rows: 74 ok and one failed; 57 recorded
review rows, 56 ok and M4-T1c failed. The failure stops the remaining
batch; this is not an all-steps-ok gate. The M5-T1-f1 row is green:
181/181 checks, W 57.9 s, judged CPU 46.4 s. Quick differential:
14,157/14,157 methods, 2,797,659 rows, zero mismatch/error, all memoized.
Evidence: 12,239/12,239, 1,884 stored results equal. Quick conformance:
125 operations, zero failed. Generated-code build and determinism pass.
Host load is 13.87/16.93/15.75 at launch and 9.02/11.76/16.37 at exit;
all probe readings are retained in the table. Shell timing: W 1629.937 s,
user + sys 2712.883 s. The tier's own CPU/table is authoritative.

**The failure, handed to the reviewer.** `review/M4-T1c`'s `load4` generator
(`tools/Review1c.java`, comment at 969 and declaration at 995) makes
`review.Gc` with a public static `getClass()Ljava/lang/Class;`. The comment
and README explicitly describe the JVM linking/running the class and the
old `findVirtual` lookup refusing it. Its
`expected/assembler/Load4.ir.json` pins `review.Load4#popGc()I` as
`UNSUPPORTED_INSN:new@0`. The gate's JVM probe returns 1, the new form
links Gc, and the actual IR has a lifted allocation and return. That is
F1's own-class static shape, which the decision and L31 now lift.
Exactly one document comparison fails; 126 other checks pass. The
reviewer must derive the pin and its explanatory comments from the new
text. No builder edit to the set, no comparison relaxed, no further
validation or repair attempted after this gate. The failing set's output
is `m4-t1c.log` beside this note.

Step 2a remains in progress; the earlier Done entry is marked as the
historical step-1b acceptance only. The repaired trusted diff is requested
for round 2 with this blocker stated in the request. Next: the reviewer
addresses the stale pin, and the operator routes resumed acceptance.

## The record for docs/runs/M5.md

### M5-T1-f1 — step 2a, F1 repaired; stopped at M4-T1c's stale pin

2026-10-11, builder-trusted, branch M5-T1-f1 starting at bfcf43af, main
9720ae93. Decision "M5-T1-f1, G5's form by class", items 3, 4 and 7.
Forbidden-name static lookup, its two immediate exception pairs, G0's
fourth check, L12's prescribed words and 15 module test cases added.
Four assigned cores; commands foreground, one at a time; no wait for
host load under the operator's override. No count, cap, budget, limit,
probe, fixture, promise, golden or stored result change.

| Command | Result | Wall s | Shell user + sys CPU s |
| --- | --- | ---: | ---: |
| lift/IR module acceptance | PASS: 720 tests, zero failure/error/skip | 119.750 | 1.897 |
| full fixture golden comparison | PASS: 1,884 IR/manifests and 9,732 Lean modules equal | 62.789 | 76.911 |
| evidence --all | PASS: 12,239/12,239; 1,884 stored results equal | 73.819 | 136.264 |
| review/M5-T1-f1 alone | PASS: 181/181, seven F1 shapes lifted and two invalid controls not linked | 47.560 | 47.544 |
| lift deep verdict, once | PASS: 4 selected tests, two XMLs, one complete worker record; zero failure/error/skip | 209.562 | 3.959 |
| make gate, once | FAILED at review/M4-T1c, exit 2; no rerun | 1629.937 | 2712.883 |

Deep whole-cgroup CPU: 221.385 s; shell CPU excludes detached Gradle
daemon CPU. Initial T0: all steps ok but over CPU share, W 169.1 s,
C/f 264.3/240 CPU s, Q 4, f 1.00, exit 2, not acceptance. Unchanged T0
retry: PASS, W 33.4 s, C/f 42.6/240 CPU s, Q 4, f 1.00, exit 0.
Final pre-commit T0 after recording the blocker: PASS, W 23.0 s,
C/f 40.1/240 CPU s, Q 4, f 1.00, exit 0.
The normal hook remains enabled.

Gate table: W 1626.5/1800 s, C/f 2897.6 s, reported Q 2/1 and S 1200 s,
f 1.00 (cgroup quota/cpuset expose four cores; table retained verbatim).
75 recorded check rows, 74 ok and one failed; 57 recorded review rows,
56 ok and M4-T1c failed. No wall-limit termination or review cap failure.
Required M5-T1-f1 row green: 181 checks, 46.4 judged CPU s. Quick
differential 14,157/14,157 / 2,797,659 rows, zero mismatches/errors;
evidence 12,239/12,239 and 1,884 stored results equal; quick conformance
125 operations, zero failures. This is **not** a budget-only gate and
cannot count as acceptance.

The failed `Load4#popGc()I` pin expects the old lookup to refuse a class
the JVM links, with a static getClass declaration. The new G5/L31 form
lifts its allocation; the set's JVM probe returns 1. One stale comparison,
126 other checks pass; handed to the reviewer, set untouched. Task remains
in progress. No second affected deep, gate retry or overall Done claim.
Record/table/raw scoped output: docs/notes/m5-t1-f1-step2a.md and its
sibling directory; full gate output: build/m5-t1-f1-step2a/gate.log.
Triage step 2c appends this after applying step 1b's existing patch;
docs/runs/** is outside builder-trusted's paths.
