# M5-T2c: merge main before round 4

Builder-trusted, 2026-10-10. Starting branch head `31ba6089`; imported
main `7880c1b43b7bae2599022df49ae1d08adb172b66`, merge base `c6e77bce`.
The architect, builder and reviewer ports are `636f7c77`/`a2d94f04`,
`3432729b`, and `31ba6089`. The person's session instruction defers the
gate and deep while M5-T1d has the host. No round-4 request or Done line
is authorized at this stage; the task remains in progress.

## Three conflicts and their resolutions

1. `LeanEmitter.emitChecked`: keep main's conditional `ConstantEmitter.module`
   for nonempty constants and the existing empty module otherwise. Keep the
   branch's `funs(program, notEmitted, jdkImports)` and external template
   rendering. Constants and model imports are independent output obligations
   (ir-spec 2.7, 7.2; naming "Extracted constants" and the JDK table).
   The clean merges of `Heap` and `Translator` keep frozen roots as global
   constant references and the branch's model calls and single destination
   write-back.
2. `MethodAnalysis.call`: keep main's loop over frozen actual arguments,
   reporting `STATIC_ARRAY_WRITE` for every summary write and `ALIAS_ARGS`
   when the callee closure reads a reference-valued static. Then call the
   branch's `independence(params, summary, refs, row != null && row.arraycopy(),
   line)`. Ownership section 6's `statics` checks apply to all summaries,
   including section 5.2's fixed JDK summaries, before its equal-path
   arraycopy exception. That exception relaxes only 5.1's independence test
   for the exact external row; it cannot authorize writing any descendant
   of S(F), even for zero length or equal positions. Lifted wrappers keep
   ordinary independence. A JDK terminal has an empty static-read set:
   ir-spec 7.2 E3's entire admitted body closure forbids every field
   instruction. Lifted callee static-read sets still propagate through SCCs.
3. `OwnChecker.run`: build the base accepted entry with main's transitive
   `!staticReads.get(l.id()).isEmpty()` trigger, then keep the branch's
   external-closure list and its removal of JDK terminals from `callees`.
   Thus `extracted_constants` occurs exactly once when any direct or
   transitive lifted read needs it, including dead calls, alongside fixed
   JDK external dependencies. JDK terminals introduce no static-read or
   closed-world trigger (ownership 5.2 and section 6; section 8).

No rule, reason comparison or assumption vocabulary changes. No lifter
analysis is added: round 4's step-3-only E2(3) remains as step 4b2 leaves it.
The merge imports M5-T1b/T1c; M5-T1d's activation is still a later merge.

## Sources and module regressions

Read [JVMS SE 21 getstatic](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.getstatic):
the field reference supplies its name and descriptor; the resolved declaring
class/interface is initialized before its field value is fetched. This
supports retaining the exact constant triple and the anchored read rules,
without treating a static array as a fresh allocation.

Read [System.arraycopy's Java SE 21 API](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/System.html#arraycopy(java.lang.Object,int,java.lang.Object,int,int)):
same-array copies behave through a temporary source slice. This explains
the existing equal-path exception's saved source and sole destination
write-back, but grants no permission to write a frozen array. The project
text deliberately keeps writes even when an input makes them ineffective.

Two `StaticConstantsTest` regressions exercise the intersection: a frozen
row rejected at fill, zero-length equal-path arraycopy and a lifted fill
wrapper; accepted copyOf/frozen-source arraycopy and a wrapper whose
manifest retains both transitive constants and JDK closures. One
`ConstantsRunTest` builds and executes the combined Consts/JDK package:
copyOf a frozen row, fill only the fresh result, arraycopy from the frozen
row to that result, then read both. Expected scalar result is 20; the
original row remains 4,7. No verdict fixture or golden is edited. These
combined paths await independent fixtures when M5-T1d is available.

## Validation and handoff

Rule-5 foreground warming passed once: 487.114 s wall, exit 0, on the
unchanged merged sources (`warm.log`). The first foreground T0 reached
its fixed wall limit during smoke differential: W 181.2/180 s,
C/f 104.7/120 CPU s share, Q 2, f 1.00, host load 28.56, exit 2.
Every finished step passed, including all 1,785 IR/manifest pairs and
9,237 Lean modules. Smoke selected all 12,319 methods in 1,265 units;
its 113.5 s step used 63.2 CPU s before the limit ended it. No failure
or mismatch was reported before the cut. Under the busy-host T0 rule,
wait for lower 1-minute load and retry without changing source or limits.
The complete first table is in `t0-merge.log`.

Waited for the 1-minute load to fall from 30.37 to 5.86 (actual retry
launch 7.58). The unchanged retry finished every step successfully:
12,319/12,319 smoke methods, 612,697 rows, zero mismatches/errors,
11,420 memoized. It exceeded only its CPU share: W 139.5/180 s,
C/f 151.6/120 CPU s, Q 2, f 1.00, exit 2 (`t0-merge-retry.log`).
The diff's 112.0 s step used 131.9 CPU s. This is not an outside-task
failure; a passing T0 is still required after waiting for lower load.
No source, comparison, selected input or limit changed between runs.

Waited again until 1-minute load was 3.90 (actual launch 3.45). The third
foreground T0 passed: W 74.7/180 s, C/f 108.3/120 CPU s, Q 2, f 1.00,
exit 0. All 12,319 smoke methods / 612,697 rows pass, zero mismatch/error;
all results memoized from the successful checks of the preceding run.
This is the passing pre-merge T0 (`t0-merge-final.log`). The normal
pre-commit hook must pass as well; it is not bypassed.

Merge committed at `e7e8bd61`, with the normal hook's T0 passing:
W 86.5/180 s, C/f 111.2/120 CPU s, Q 2, f 1.00. Its smoke again passes
all 12,319 methods / 612,697 rows. The separate STATUS reconciliation is
`2e8905a3`: reading the diff against main and comparing the base's removed
lines found one nonblank line that main removed and zero restored by the
union driver. No stale line or waiting line needed deletion. The
`**Milestone:** M5` token and constants waiting entries remain correct.
Reconciliation T0 passes (W 17.9/180 s, C/f 10.8/120 CPU s, f 1.06);
its normal hook passes (W 23.1/180 s, C/f 11.8/120 CPU s, f 1.00), Q 2.
Manual resolutions/additions pass role-path and whitespace checks;
automatically imported files are the existing commits of their owners.

All four requested merged-tree acceptance commands passed, each launched
once as its own foreground command, sequentially, with no `--update`:

| Command | Result | Wall s | Client user s | Client system s |
|---|---|---:|---:|---:|
| `./gradlew :frontend:own:test :frontend:emit:test :frontend:lift:test --console=plain` | BUILD SUCCESSFUL; 415 own, 121 emit, 496 lift tests | 251.131 | 1.418 | 0.174 |
| `bin/achates fixtures lint` | 1,215 valid files, zero errors; 126 constants waiting parts | 6.830 | 1.557 | 0.207 |
| `bin/achates fixtures golden` | 1,785 IR and manifest pairs, 9,237 Lean modules, all equal | 20.490 | 10.315 | 1.145 |
| `bin/achates evidence --all` | 11,891/11,891 methods pass; 1,785 stored results equal | 335.797 | 151.884 | 25.771 |

The Gradle client timing excludes its daemon/test-worker CPU. The full
component command executed the three `gateTest` tasks as their `test`
dependencies; fast tests were up to date from the successful rule-5
build. Audited both `test` and `gateTest` XML directories: **1,032 tests,
zero failures, errors or skips**. `StaticConstantsTest` is 11/11, including
both new frozen/JDK cases; `ConstantsRunTest` is 3/3, including the new
compiled/run case. Evidence reads 9,748 differential results, zero pending
or failed methods, and no differing, stale or missing result file.

Captured SHA-256 values for all **14,592 tracked expected files** before
validation and checked them after all four commands: **zero changed,
added or removed**. The merged index already had exactly the starting
branch's expected blobs, and `git diff e7e8bd61^1 -- tests/fixtures/expected`
is empty afterward. The T2c review document is unchanged from `31ba6089`.
Main is still `7880c1b4` at the final audit. No finding, golden rewrite,
fixture edit or activation change arose from this merge.

Raw command outputs and timings are retained under ignored
`build/m5-t2c-merge-main-20261010/`. The later builder step must run
`java mutation/RunCatalog.java --check-patches` against this merged tree,
repairing any patch through its owning role before the deferred gate/deep.
After `ops/finish M5-T1d`, merge main again and run the task's one affected
deep, whose gate portion is that tree's gate, before the round-4 request.
The full task stays in progress. This session runs no gate or deep tier
and requests no review. Triage owns `docs/runs/M5.md` and may transcribe
the acceptance table from this note; that path is outside this role.

## First T0 table (busy-host wall limit)

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.7        -        -
gradle test (excluding deep, gate)           ok                  2.4    171.1      0.8
install the achates command                  ok                  0.6    167.6      0.5
achates fixtures lint                        ok                  1.2    166.9      0.9
achates fixtures build (--affected)          ok                  5.7    165.6      4.3
achates fixtures list                        ok                  1.5    159.8      1.3
golden IR and Lean of the fixtures (--affected) ok                 44.7    158.3     23.9
lake build AchatesExec                       ok                  0.2    173.3      0.0
achates diff --affected --profile smoke      OVER LIMIT        113.5    113.4     63.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.1  took   2.7  cpu   1.8  factor 1.00
total FAILED, wall-clock limit wall=181.2 limit=180 C=104.7 f=1.00 judged=104.7 Q=200000/100000 S=120.0 tier=t0 host-load=28.56
```

## Second T0 table (all steps pass, over CPU share)

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.7        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.6    171.5      0.4
achates fixtures lint                        ok                  1.0    170.9      0.8
achates fixtures build (--affected)          ok                  6.1    169.9      4.0
achates fixtures list                        ok                  1.7    163.7      1.2
golden IR and Lean of the fixtures (--affected) ok                  8.8    161.9      4.8
lake build AchatesExec                       ok                  0.2    174.9      0.0
achates diff --affected --profile smoke      ok                112.0    153.0    131.9
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      8.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   2.3  cpu   1.8  factor 1.00
  at    139.5  took   1.8  cpu   1.8  factor 1.00
total FAILED, over budget wall=139.5 budget=60 limit=180.0 C=151.6 f=1.00 judged=151.6 Q=200000/100000 S=120.0 (wall over the budget)
```

## Passing pre-merge T0 table

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.9        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.2    174.4      0.3
achates fixtures lint                        ok                  0.5    174.1      0.8
achates fixtures build (--affected)          ok                  2.3    173.5      3.7
achates fixtures list                        ok                  0.9    171.2      1.1
golden IR and Lean of the fixtures (--affected) ok                  4.5    170.2      4.6
lake build AchatesExec                       ok                  0.1    176.6      0.0
achates diff --affected --profile smoke      ok                 59.9    165.6     90.6
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      6.8
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.2  cpu   1.7  factor 1.00
total ok wall=74.7 budget=60 limit=180.0 C=108.3 f=1.00 judged=108.3 Q=200000/100000 S=120.0 (wall over the budget)
```

## Final record check

The foreground T0 before the acceptance-record commit passes: W 21.3/180 s,
C/f 11.9/120 CPU s, Q 2, f 1.00, exit 0. No source or fixture changed
after the accepted merge; the affected goldens/differential correctly
select nothing. The normal commit hook remains enabled.
## Final main merge after M5-T1d (builder-trusted, 2026-10-10)

This continuation starts at `b7cb1274` and imports main `0eab4e85`,
including M5-T1d's activation and M5-mutdeep-f1. The architect and reviewer
ports are `26c3e223` and `b7cb1274`; all product code merges cleanly.
The gate on `423c870d` remains counted and is not repeated. The final
affected deep's gate portion is this merged tree's gate.

The union preview restored 66 constants waiting entries. A separate
STATUS-only commit, `30bb6bda`, removes them. The next preview restored
the 60 JDK waiting entries instead. Separate STATUS port `401380c4`
keeps the combined main/branch records without either activation's
waiting entries. The final merged STATUS, after excluding those restored
JDK entries, is byte-identical to that separate port; its diff against
the first parent is empty. No unrelated main record is discarded.
`git diff main -- STATUS.md` was read and retained in the ignored run
directory. Both activations have zero waiting entries in the final tree.

The final rule-5 foreground fast build passes: 2.226 s wall, exit 0.
The preceding preview's fast build also completed successfully; no
command was detached. Foreground pre-merge T0 passes: W 60.4/180 s,
C/f 82.0/240 CPU s share, Q 4, f 1.00, exit 0. Every step passes,
including 2,726 smoke methods selected by the main import. The two
STATUS commits and their normal hooks also passed T0; no hook bypass.

Before acceptance, all 15,264 merged expected files match the exact
combined tree: retain the starting branch's files except the 1,008
approved main updates (672 additions, 336 modifications). All 1,072
branch additions since the merge base and all 672 main additions remain
byte-identical. No expected file is regenerated or rewritten. The
component tests, full lint/golden/evidence comparisons and the one
foreground affected deep follow on this committed merge. Their final
table and XML audit will be in `docs/notes/m5-t2c-final-deep.md`, with
an apply-ready run-log patch for triage.
