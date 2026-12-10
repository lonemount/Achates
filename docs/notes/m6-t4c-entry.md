# M6-T4c: round 2 F2, injections at method entry

Started at `c2bba63cb`, the committed round-2 rejection, on lane S1
(cpuset 12–15, Q4/1), 2026-10-22. F1 is read as repaired. Only F2's
entry case is changed; the reviewer's fixtures and prototype patches are
unchanged, and neither prototype was applied or used as product code.

## Texts inspected and reading of 2.5

[JVMS 21 2.6.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.6.1)
places static arguments in consecutive slots from zero, and places `this`
in slot zero before the instance arguments. A reference takes one slot;
a `long` takes two. Entry therefore supplies a slot's value just as a
later store does, even when its first instruction is a loop header.

The product representation is ir-spec L1's local per (slot, type), with
parameter slots starting with their arguments. L30's join and ownership
3.1 supply the ordinary injection from a class into each ancestor node
used as a type of that slot. This flow applies to entry as well as stores.
L7/L14's separate entry block supplies the placement: after the narrow
copies, outside every back edge, with no source line. No new refusal or
ownership rule is needed.

I read 2.5's creation order, sanitization and uniqueness procedure as
applying when these pairs are first assigned at entry. Its ordinary local
base refers to a bytecode store, whereas these pairs first need names at
entry. For that entry base I use the parameter's name, as L7's copy does,
the review's stated choice and the person's explicit instruction. Thus
`p0` supplies `p0_1`, `p0_2`, and `this` supplies `this_1`, `this_2`, subject
to ordinary uniqueness. A later bytecode store does not name a pair that
entry already created. This reading gives the entry flow, rather than the
review's alternative refusal route; no specification text is changed.

[ASM ClassWriter documentation](https://asm.ow2.io/javadoc/org/objectweb/asm/ClassWriter.html)
was inspected for the module test's class generation. `COMPUTE_MAXS`
computes stack/local maxima; `COMPUTE_FRAMES` also derives frames. The
branching test methods use version 49 and maxima only, leaving verification
to the JVM's inference, as in the review. The node classes use version 65
with `PermittedSubclasses`; their constructors are straight-line methods.
The public API documentation currently identifies itself as 9.11.1; the
repository remains pinned to and tested with ASM 9.10.1.

## Repair and module tests

`Translator.signature` records each ordinary class parameter's slot and
parameter index, including the receiver, while keeping JVM word counts.
After L7's copies, it uses F1's existing `referenceStoreTypes` enumeration
to create and assign each ancestor-node local of the slot, directly from
`load` of the parameter. The parameter's own type is skipped. Consequently
`runBlocks` already puts these statements in its separate entry block,
including when there is no narrow parameter. Stores, joins and cast rules
are unchanged.

`ClosedTreeEntryTest` adds six module cases: a parameter's slot and `this`,
each with a conditional store and a loop at offset zero; then both loop
forms with a `long` and a boolean before the class argument (or after
`this`). Each slot uses both an intermediate node and the root. It checks
both injections' types/names/source/absence of a line, copies before the
injections, entry-to-instruction flow, and back edges targeting the first
instruction rather than entry. Fixed inputs -3, 0, 1, 6 compare actual JVM
execution and the existing independent IR heap interpreter against the
specified result (24 comparisons on each side). Reinitializing on every
back edge gives a different result for positive inputs. The static mixed
signature also checks a debug parameter base (`value-name` becomes
`value_name`). No existing test or expectation was weakened.

## Scoped acceptance

Commands are sequential and foreground on S1. Shell timing for Gradle does
not include its persistent daemon, so these are wall timings, not a gate
CPU judgment. Complete output is retained in the adjacent `m6-t4c-entry/`
directory. The prescribed scoped acceptance is green:

| Command | Result | Wall s |
|---|---|---:|
| `./gradlew -q :frontend:structure:test --tests achates.structure.ClosedTreeEntryTest` | 6 cases pass | 3.152 |
| `./gradlew -q :frontend:lift:test :frontend:structure:test :frontend:own:test :frontend:emit:test` | 1,768 tests pass: 837 lift, 327 structure, 474 own, 130 emit; zero failures/errors/skips | 148.107 |
| `bash tests/fixtures/review/M6-T4c/run.sh .` | 8 ok, 0 failed; all 23 judged method/compiler pairs pass, 18 differential results read; six controls equal | 25.662 |
| `bin/achates fixtures build --out build/fixtures` | 2,118 built, 0 errors | 3.127 |
| `bin/achates fixtures golden --no-cache` | all 2,031 IR, 2,031 manifests, 10,450 Lean modules equal | 13.993 |
| `bin/achates mutate --check-planting --one-per-path --tier quick` | nine planting checks ok, exit 0 | 337.573 |
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (M4-S3 item 11, once before first commit) | pass, exit 0; no native-trace stop | 296.704 |
| `make t0` before repair commit | `total ok`, exit 0 | 32.330 |

No golden changed, so there is no new golden diff to justify. Historical
golden changes from the earlier implementation are retained in the earlier
requests. No fixture was changed, including the reviewer's set and tools.

R6 snapshot: `e97e62456045be18ed18ea3e7d14dd71457f3dfd0ff4230be9d9736d06a0b015`.
The two runtime definitions and the IR/Lean rewrites are caught. All five
Java patches apply, compile and change the dump; their `survived` label is
the planting result, not a kill-rate claim. The only source edit after R6
is a comment documenting that entry injections already have their locals.

No gate on S1. The gate on lane T, then round 3 (the last before the person
under PLAN 11.8); no activation, affected deep or Done claim.


The repair's standalone T0 table gives tier W31.3/180 s,
C60.4/f1.82 = judged33.1/240 CPU s, Q4/1. All 4,221 affected smoke
methods in 15 units pass (190,569 rows), zero mismatches, timeouts,
crashes or not-modeled results. No limit end or native-trace stop.
The ordinary pre-commit hook still decides the commit.

Complete scoped logs (gzip): [focused tests](m6-t4c-entry/unit.log.gz),
[four modules](m6-t4c-entry/modules.log.gz),
[reviewer set](m6-t4c-entry/review.log.gz),
[fixtures build](m6-t4c-entry/fixtures.log.gz),
[no-cache goldens](m6-t4c-entry/golden.log.gz),
[R6](m6-t4c-entry/r6.log.gz),
[root warm-up](m6-t4c-entry/item11.log.gz),
[T0](m6-t4c-entry/t0.log.gz).
[Module counts](m6-t4c-entry/module-counts.txt) and
[head/resources](m6-t4c-entry/preflight.txt) are retained separately.


Repair commit: `8a705c137619532b8de1a7e3022f87853f4e5ec1`.
Its ordinary hook T0 passes, exit 0: W24.1/180 s,
C44.0/f1.67 = judged26.2/240 CPU s, Q4/1, no native-trace stop.
[Complete repair commit/hook output](m6-t4c-entry/repair-commit.log.gz).
The round-3 request retains every earlier round and step and explains the
entry-pair naming reading above. No further STATUS or build-file edit is
made after the repair commit, so item 11 needs no second root command for
the request-only commit; its standalone T0 and ordinary hook still run.


The request-only standalone `make t0` passes, exit 0:
W11.6/180 s, C/f14.8/240 CPU s, f1.00, Q4/1; shell W12.612 s.
No changed file can change a differential result since the repair commit.
[Complete request T0 output](m6-t4c-entry/request-t0.log.gz).
