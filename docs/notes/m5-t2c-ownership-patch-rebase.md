# M5-T2c: ownership patches after the constants/JDK merge

Builder, 2026-10-10; starting head `75e3a6ac`, merged code at `e7e8bd61`.
The person's scoped instruction calls for the catalog patch check, rebasing
stale ownership patches, the three standalone review scripts, foreground
T0 and a commit. No gate, deep run or review request in this step.

## Patch changes

The initial strict `git apply --check` of every patch found only
`own-off-alias-args` and `own-alias-args-receiver-skipped` stale.
The full catalog check independently reported both stale before their edits.
Each was edited only after that run had processed it; the remaining entries
continue to read their unchanged patches. The repaired entries are checked
separately afterward, rather than repeating the other catalog entries.

* `own-off-alias-args` replaces the merged call
  `independence(params, summary, refs, row != null && row.arraycopy(), line)`
  with the existing planted comment. This is precisely the catalog's omission
  of section 5.1 rule 3(a)/(b), with rule 4's reads, writes and invalidation
  retained. The new hunk uses the frozen-argument loop as context, preserving
  its `STATIC_ARRAY_WRITE` and static-read `ALIAS_ARGS` refusals. Its changed
  lines equal the branch's reviewed version before `3432729b`; the obsolete
  source index header is removed.
* `own-alias-args-receiver-skipped` changes only its hunk coordinates/context
  to the same frozen-argument loop. Its four added lines and one removed line
  are byte-identical to the reviewed patch: only a lifted receiver is removed
  from a copy of the independence arguments. Static argument 0 and JDK
  arguments remain judged; every call effect still uses the original `refs`.

Both patches' changed-line SHA-256 values match the unchanged M4-F4 pins:

| Entry | SHA-256 of changed lines |
|---|---|
| `own-off-alias-args` | `f419b6013628e2be41eea4ededee5a532834db05c82746bd109807353e82265a` |
| `own-alias-args-receiver-skipped` | `f203972f01ed42154934f7653f146340ffa6f8490857bc58d33fad09e58ba034` |

The full check also exposed a semantic rebase needed by the otherwise
applicable `own-summary-drop-receiver-writes`: its `callee.hasReceiver()`
dereference crashes at `MethodAnalysis.call:591` for a JDK terminal, whose
`callee` is null. A standalone check with its already-built mutant on
`ecj/java/spec/JdkArraysFill.ir.json` reproduces that NullPointerException.
The patch now tests `callee != null && callee.hasReceiver()` before dropping
position 0. This preserves fixed JDK summaries and static argument 0 while
retaining precisely the catalog's missing receiver writes. Reads, the
frozen-root checks and binding invalidation are untouched. Its changed-line
pin and the exact added-line reading in M4-F4 need the reviewer; the sets
remain unchanged.

Every other patch is unchanged, including the borrowed/moved store and
return splits, their join behavior, frozen-root exclusions, scalar-store
and move/copy summary mutations, and the OwnChecker patches. Trusted sources,
catalog entries, fixtures, expected files and review sets are untouched.

## Validation

Raw outputs and shell timings are under ignored
`build/m5-t2c-patch-rebase-20261010/`. The container has no `/usr/bin/time`;
the first wrapper exited 127 before launching Java, so commands use Bash's
`time` keyword. Long commands run in the foreground and are waited to completion.

All 38 catalog patches are verified on the merged tree: 35 unchanged entries
pass in the full run, and the three repaired entries pass in the targeted run.
The initial full run remains failed (exit 1); it is not rewritten as a clean run.
No unchanged entry is repeated. Every patch passes strict `git apply --check`.

| Foreground command | Exit | Result | Wall s | User s | System s |
|---|---:|---|---:|---:|---:|
| `java mutation/RunCatalog.java --check-patches` | 1 | 35 pass, two stale, one mutant dump crash | 1439.838 | 1692.958 | 171.162 |
| Same, `--only own-off-alias-args,own-alias-args-receiver-skipped,own-summary-drop-receiver-writes --keep --scratch <temporary directory>` | 0 | all three apply/compile; changed 39/9/46 | 167.811 | 191.626 | 16.642 |
| `tests/fixtures/review/M3-T18/run.sh` | 1 | only the receiver-summary changed-line pin | 0.343 | 0.092 | 0.074 |
| `tests/fixtures/review/M4-F4/run.sh` | 1 | only the receiver-summary exact added-line reading; all behavioral probes pass | 14.726 | 11.572 | 0.841 |
| `tests/fixtures/review/M5-F3a/run.sh` | 0 | 21 patch readings, 22 variants, 185 table lines pass | 29.593 | 21.086 | 1.352 |

These are shell process timings, not a tier's cgroup/probe accounting. No review
set exceeds 60 CPU s even without a discount. Each review script ran alone,
sequentially after the catalog commands, with no `--deep`.

The fixed receiver-summary mutant's JdkArraysFill IR and manifest equal its
unpatched control byte for byte under javac, ECJ and kotlinc. The M4-F4 probes
confirm its receiver writes are still omitted exactly as before, alongside
all 54 ownership and 49 emitter rows. The M5-F3a set covers the unchanged
borrowed/moved return split and frozen-root boundaries.

Reviewer handoff: check only the receiver-summary guard against its catalog
entry, then update the M4-F4 changed-line pin and exact added-line reading.
M3-T18 reports `358d9f283ad8` vs the prior `fda8dc48fc97`; M4-F4's reading
still requires the old unguarded `callee.hasReceiver()` line. These failures
are left recorded; neither set nor its comparison is edited.

### check-before

```text
lift-drop-check-index                    applies, compiles, changed 571 (54 s)
lift-drop-check-index-store              applies, compiles, changed 446 (24 s)
own-off-alias-store-params-borrowed      applies, compiles, changed 17 (57 s)
own-off-alias-store-fresh-allocations    applies, compiles, changed 14 (31 s)
own-off-alias-args                       stale: patch failed: frontend/own/src/main/java/achates/own/MethodAnalysis.java:550; frontend/own/src/main/java/achates/own/MethodAnalysis.java: patch does not apply (0 s)
own-off-alias-args-write-read            applies, compiles, changed 33 (31 s)
own-off-alias-args-both-written          applies, compiles, changed 8 (29 s)
own-alias-args-index-vars-distinct       applies, compiles, changed 11 (39 s)
own-alias-args-receiver-skipped          stale: patch failed: frontend/own/src/main/java/achates/own/MethodAnalysis.java:564; frontend/own/src/main/java/achates/own/MethodAnalysis.java: patch does not apply (0 s)
own-alias-args-read-only-rejected        applies, compiles, changed 37 (29 s)
own-summary-drop-callee-writes           applies, compiles, changed 132 (29 s)
own-summary-drop-receiver-writes         `fixtures dump` fails with the mutant's CLI: at java.base/java.lang.Thread.run(Thread.java:1583) (4 s)
own-summary-scc-single-round             applies, compiles, changed 7 (26 s)
emit-tuple-drop-this                     applies, compiles, changed 96 (66 s)
emit-return-entry-this                   applies, compiles, changed 96 (27 s)
emit-call-no-writeback-this              applies, compiles, changed 51 (29 s)
emit-ctor-result-zero-object             applies, compiles, changed 336 (30 s)
ir-reader-long-const-wraps-32            applies, compiles, changed 126 (81 s)
ir-reader-switch-key-sign-dropped        applies, compiles, changed 23 (36 s)
ir-reader-field-final-from-nullable      applies, compiles, changed 34 (38 s)
ir-writer-switch-keys-text-order         applies, compiles, changed 20 (44 s)
ir-validator-nn1-adjacent-only           applies, compiles, changed 583 (32 s)
ir-validator-div1-kill-by-read           applies, compiles, changed 17 (61 s)
lift-no-freshness-store                  applies, compiles, changed 57 (40 s)
lift-iinc-immediate-unsigned             applies, compiles, changed 90 (47 s)
lift-icmp-operands-swapped               applies, compiles, changed 495 (35 s)
lift-iushr-as-ishr                       applies, compiles, changed 95 (48 s)
own-off-alias-return-params-borrowed     applies, compiles, changed 41 (33 s)
own-off-alias-return-fresh-moved         applies, compiles, changed 14 (57 s)
own-off-null-elements-return             applies, compiles, changed 19 (38 s)
own-off-null-elements-store              applies, compiles, changed 10 (58 s)
own-off-null-elements-maybe-null-use     applies, compiles, changed 50 (47 s)
own-off-ambiguous-path-merge             applies, compiles, changed 51 (30 s)
own-off-ambiguous-path-slot-write-stale  applies, compiles, changed 25 (35 s)
own-off-ambiguous-path-index-assign-stale applies, compiles, changed 19 (38 s)
own-summary-writes-store-readonly        applies, compiles, changed 371 (46 s)
own-summary-writes-last-param-readonly   applies, compiles, changed 60 (30 s)
own-summary-writes-move-readonly         applies, compiles, changed 79 (30 s)
```

### check-fixed

```text
own-off-alias-args                       applies, compiles, changed 39 (91 s)
own-alias-args-receiver-skipped          applies, compiles, changed 9 (36 s)
own-summary-drop-receiver-writes         applies, compiles, changed 46 (31 s)
```

### M3-T18

```text
== 1. the patches against their entries, by text
FAIL own-summary-drop-receiver-writes: the changed lines differ from the reviewed ones (358d9f283ad8 vs fda8dc48fc97): the reviewer checks it against the entry again
patches: 38 java-patch entries, 38 patches parsed, 1 failure(s)
FAIL tools/patches.py
M3-T18 review set: 1 FAIL
```

### M4-F4

```text
== 1. the 13 patches against their entries, by text
FAIL own-summary-drop-receiver-writes: the added lines lack, in order, 'if (report && shape != null && !(callee.hasReceiver() && w.param() == 0)) {'
patches4: 13 readings, 1 failure(s)
FAIL tools/patches4.py
== 2. the probes through the product and through each planted checker and emitter
ok   control                                  checked and emitted (0.6 s)
ok   own-off-alias-args                       checked and emitted (1.3 s)
ok   own-off-alias-args-write-read            checked and emitted (0.7 s)
ok   own-off-alias-args-both-written          checked and emitted (0.6 s)
ok   own-alias-args-index-vars-distinct       checked and emitted (0.6 s)
ok   own-alias-args-receiver-skipped          checked and emitted (0.8 s)
ok   own-alias-args-read-only-rejected        checked and emitted (0.7 s)
ok   own-summary-drop-callee-writes           checked and emitted (0.5 s)
ok   own-summary-drop-receiver-writes         checked and emitted (0.7 s)
ok   own-summary-scc-single-round             checked and emitted (0.6 s)
ok   emit-tuple-drop-this                     checked and emitted (0.6 s)
ok   emit-return-entry-this                   checked and emitted (0.9 s)
ok   emit-call-no-writeback-this              checked and emitted (0.7 s)
ok   emit-ctor-result-zero-object             checked and emitted (0.8 s)
plant4: 14 variants, 0 failure(s)
ok   own probes: 54 rows, as expected/own.tsv
ok   emit probes: 49 rows, as expected/emit.tsv
probes4: 0 failure(s)
M4-F4 review set: 1 FAIL
```

### M5-F3a

```text
== 1. the 21 patches against their entries, by text
ok   ir-reader-long-const-wraps-32: the reader's `const`: a J value read through (int) of the long, its signed decimal spelled; I as before
ok   ir-reader-switch-key-sign-dropped: the reader's case keys: a leading '-' dropped before the 32-bit conversion (unsigned: -2147483648 keeps its bits, note N2)
ok   ir-reader-field-final-from-nullable: the reader's field record: `final` taken from `nullable`; name, type, nullable, unsigned and the class kind as before
ok   ir-writer-switch-keys-text-order: the writer: the keys of a case as sorted strings, the cases by that first string; bodies with their case
ok   ir-validator-nn1-adjacent-only: the guard: for V-NN-1 only the statement just before; V-DIV-1, V-IDX-1, V-NEW-1 search as before
ok   ir-validator-div1-kill-by-read: the guard: for V-DIV-1 a statement's local reads join its writes; the other rules as before
ok   lift-no-freshness-store: L3 off for istore/lstore (store) and iinc (increment): the materialization of pending readers deleted; astore's kept (storeReference)
ok   lift-iinc-immediate-unsigned: L6: the immediate of a three-byte iinc masked to 0..255; a six-byte wide iinc as before
ok   lift-icmp-operands-swapped: L16: the operands exchanged for if_icmplt..if_icmple (opcodes 161-164); if_icmpeq/ne and the one-operand forms as before
ok   lift-iushr-as-ishr: the operation table: IUSHR and LUSHR mapped to ishr and lshr; the other shifts as before
ok   own-off-alias-return-params-borrowed: ALIAS_RETURN only for a binding that may have been moved (a flag of the binding, or at joins, set where a move rewrites a path)
ok   own-off-alias-return-fresh-moved: ALIAS_RETURN not for a binding definitely moved (a flag, and at joins, set where a move rewrites every path of it)
ok   own-off-null-elements-return: NULL_ELEMENTS off at a return: `const null`, a Null local, and (code "" at the use) a maybe-null local; other uses as before
ok   own-off-null-elements-store: NULL_ELEMENTS off for a row store of `const null` or a Null local; the field store's NULLABLE_FIELD as before
ok   own-off-null-elements-maybe-null-use: a use whose code is NULL_ELEMENTS takes a nullable, non-stale binding of one path as that Ref; NULLABLE_FIELD uses as before
ok   own-off-ambiguous-path-merge: a use of a non-stale binding with two or more paths takes the first path (nullable kept); stale bindings as before
ok   own-off-ambiguous-path-slot-write-stale: event 2 off: a call's write, the copy (killCovered) and the move end no covered path; W and the move's rebinding as before
ok   own-off-ambiguous-path-index-assign-stale: event 1 off: an assignment ends no path whose index mentions the local
ok   own-summary-writes-store-readonly: a scalar store into an element or a field: read(slot) for write(slot) unless the root is frozen (STATIC_ARRAY_WRITE kept); the move and the copy as before
ok   own-summary-writes-last-param-readonly: the manifest's writes (and returns.updated, the same list) lose their last name when they have two; the summary as before
ok   own-summary-writes-move-readonly: the copy and the move: no write(q) unless the slot's root is frozen (STATIC_ARRAY_WRITE kept) and no covered path ended; the move's rebinding and the scalar stores as before
patches5: 21 patches read, 0 failure(s)
== 2. the probes through the product and through each planted reader, writer, validator, lifter and checker
ok   control                                      planted and run (1.4 s)
ok   ir-reader-long-const-wraps-32                planted and run (1.1 s)
ok   ir-reader-switch-key-sign-dropped            planted and run (1.0 s)
ok   ir-reader-field-final-from-nullable          planted and run (0.9 s)
ok   ir-writer-switch-keys-text-order             planted and run (1.1 s)
ok   ir-validator-nn1-adjacent-only               planted and run (1.1 s)
ok   ir-validator-div1-kill-by-read               planted and run (1.6 s)
ok   lift-no-freshness-store                      planted and run (1.2 s)
ok   lift-iinc-immediate-unsigned                 planted and run (1.2 s)
ok   lift-icmp-operands-swapped                   planted and run (1.6 s)
ok   lift-iushr-as-ishr                           planted and run (1.4 s)
ok   own-off-alias-return-params-borrowed         planted and run (1.0 s)
ok   own-off-alias-return-fresh-moved             planted and run (1.0 s)
ok   own-off-null-elements-return                 planted and run (1.0 s)
ok   own-off-null-elements-store                  planted and run (1.3 s)
ok   own-off-null-elements-maybe-null-use         planted and run (1.3 s)
ok   own-off-ambiguous-path-merge                 planted and run (1.0 s)
ok   own-off-ambiguous-path-slot-write-stale      planted and run (1.1 s)
ok   own-off-ambiguous-path-index-assign-stale    planted and run (1.3 s)
ok   own-summary-writes-store-readonly            planted and run (1.3 s)
ok   own-summary-writes-last-param-readonly       planted and run (1.1 s)
ok   own-summary-writes-move-readonly             planted and run (0.9 s)
plant5: 22 variants, 0 failure(s)
ok   the probes' table: 185 lines, as expected/plant.tsv
M5-F3a review set: all ok
```

## Foreground T0

`make t0` passes, exit 0: W 19.4/180 s, C/f 19.3/120 CPU s, Q 2,
f 1.00. Every step is ok; no product input is affected by these patch/doc
changes. No budget, count, CPU share, probe or wall limit changes.

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.6        -        -
gradle test (excluding deep, gate)           ok                  7.0    173.4      0.9
install the achates command                  ok                  0.3    165.7      0.4
achates fixtures lint                        ok                  0.6    165.3      0.8
achates fixtures build (--affected)          ok                  0.8    164.7      1.0
achates fixtures list                        ok                  0.9    163.8      1.2
golden IR and Lean of the fixtures (--affected) ok                  0.7    162.8      1.0
lake build AchatesExec                       ok                  0.1    175.2      0.0
achates diff --affected --profile smoke      ok                  0.8    162.0      1.0
gradle daemons                               accounting            -        -      6.0
the gate's own shell                         accounting            -        -      6.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at      0.0  took   1.5  cpu   1.7  factor 1.00
total ok wall=19.4 budget=60 limit=180.0 C=19.3 f=1.00 judged=19.3 Q=200000/100000 S=120.0
```
