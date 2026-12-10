# M6-T4c: round 1 F1, injections at local stores

Started at `9ae98303c` (the committed round-1 rejection), 2026-10-22,
lane S1, cores 12–15. The review and all earlier steps remain in
`docs/reviews/M6-T4c.md`. The reviewer's fixtures and prototype are unchanged;
the repair is derived from the texts below, without applying the prototype.

## Specifications inspected

[JVMS 21 §2.6.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-2.html#jvms-2.6.1)
defines a frame's locals as an indexed array. A reference occupies one slot;
its runtime value is not split by the verifier's class types.
[§6.5 astore](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.astore)
replaces that slot with the popped reference, and
[aload](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.aload)
pushes the reference currently in that slot.
[checkcast](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.checkcast)
leaves a successful cast's operand on the stack. In particular, casting a
new variant to its ancestor changes neither its object nor its tag.

The product texts supply the representation: ir-spec L1's local per
(slot, type), L3's preservation of pending reads before a local assignment,
6.1's L30 join at the nearest common node, and ownership 3.1's ordinary
injection when a value flows to a node above it. L36's upcast retains the
variant type. L36/KS3.3 and section 7/7.3 require a later cast to lose its
proof after an overwrite, including in a method with another refused row.

## Repair

`Translator.referenceStoreTypes` enumerates the stored type first, then
the other slot types that are nodes above it in its closed tree, in the
existing slot-reference descriptor order. The constructor uses that same
enumeration for `firstStore`, so a node representation can be named from
the earliest variant store, even when a load textually precedes a loop's
back-edge store.

`storeReference` retains its original store and then assigns each such
node local from the freshly stored local. Each additional assignment first
materializes pending reads of its target by L3. These are ordinary IR copy
assignments; the existing emitter injects from their types, and the existing
must-analysis transfers the current value's facts rather than retaining a
proof about an old value. The diagnostic projection uses the same stores.
The helper propagates `LiftFailure` normally through the constructor's
checked failure path.

## Module regressions

`frontend/structure`'s `ClosedTreeSlotsTest` compiles its own Java and Kotlin
sources with the fixture compilers. It lifts and structures through the
actual document validator and uses the existing independent heap interpreter
to compare results with reflected JVM calls. Fixed inputs are -3, 0, 1, 5, 6;
no sample count or budget changes.

- javac and ECJ: if/else stores, an initialized local overwritten on one arm,
  a variant back edge, a joined back edge whose initial entry is a variant,
  a stale-read shape, and both the unproved and mixed-row casts.
- kotlinc: the same initialized/loop/stale/cast shapes. The Java if/else
  shape has no Kotlin twin here: its preliminary null store remains L22's
  refusal, as the review explains.
- All three: a slot used at both an intermediate node and the root, and a
  node-to-ancestor store. Java and ECJ also keep a pending node reference
  across a variant assignment in a call argument, checking L3 by its result.

There are 22 lifted shape/compiler pairs and 110 JVM/interpreter comparisons,
plus six exact refusal checks. Kotlin's mixed-row source permits a later null
assignment so kotlinc retains the `aload` and null test: a non-null `Any`
source folded that test, so it did not exercise the intended independent row.
No existing test or reason expectation was weakened.

## Scoped acceptance

All commands run sequentially in the foreground on S1 (cpuset 12–15,
cpu.max 400000/100000, memory.max 7 GiB). These are scoped acceptance lines,
not a gate or cap record. Wall times below are seconds; shell user/sys times
for Gradle exclude the persistent daemon, so no tier CPU judgment is inferred
from them.

| Command | Result | Wall s |
|---|---|---:|
| `./gradlew -q :frontend:structure:test --tests achates.structure.ClosedTreeSlotsTest` | 3 compiler cases pass | 6.528 |
| `./gradlew -q :frontend:lift:test :frontend:structure:test :frontend:own:test :frontend:emit:test` | 1,762 tests, zero failures/errors/skips (837 lift, 321 structure, 474 own, 130 emit) | 142.314 |
| `bash tests/fixtures/review/M6-T4c/run.sh .` | 7 ok, 0 failed; 19 judged method/compiler pairs pass, 14 differential results read; six controls equal | 19.772 |
| `bin/achates fixtures build --out build/fixtures` | 2,118 built, 0 errors | 2.484 |
| `bin/achates fixtures golden` | 2,031 IR, 2,031 manifests and 10,450 Lean modules all equal | 13.902 |
| `bin/achates mutate --check-planting --one-per-path --tier quick` | all nine planting checks ok, exit 0 | 309.261 |
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (item 11) | pass, exit 0; no native-trace stop | 295.115 |
| `make t0` before the repair commit | `total ok`, exit 0, tier W30.8/180 s, C/f60.5/240 CPU s, f1.00, Q4/1 | 31.773 |
| `make t0` before the request-only commit | `total ok`, exit 0, tier W11.6/180 s, C14.7/f1.72 = judged8.5/240 CPU s, Q4/1 | 12.632 |

The reviewer set ran alone without `--plant` or `--update`. No fixture was
edited. No golden changed, so this repair has no additional golden diff to
justify; round 1's six historical changes and their derivations remain in
the original request and implementation note.

R6's snapshot is `7d99b83d8d06f6bc54a9b3dc0d2a0c71b57bfafda0f5222899f11577732664a4`.
Its two runtime definitions, one IR rewrite and one Lean rewrite are caught;
its five Java patches apply, compile and change the dump. `status=survived`
on those five is the planting check's result, not a kill-rate claim. The full
table is retained in the log.

Repair commit: `633f2297d953142ab1709332f233479590f13e98`.
Its ordinary hook T0 passes: W24.4/180 s, C/f44.5/240 CPU s, f1.00, Q4/1,
exit 0. [Hook output](m6-t4c-slot-stores/commit.log.gz).

Item 11 ran once before the first commit. T0's affected smoke reads 4,221
method results in 15 units, 190,569 rows: all pass, zero mismatches, timeouts,
crashes or not-modeled results. No native-trace stop.

Raw scoped logs (gzip): [focused tests](m6-t4c-slot-stores/unit.log.gz),
[four modules](m6-t4c-slot-stores/modules.log.gz),
[unchanged reviewer set](m6-t4c-slot-stores/review.log.gz),
[fixture build](m6-t4c-slot-stores/fixtures.log.gz),
[goldens](m6-t4c-slot-stores/golden.log.gz),
[R6](m6-t4c-slot-stores/r6.log.gz),
[item 11](m6-t4c-slot-stores/item11.log.gz),
[repair T0](m6-t4c-slot-stores/t0.log.gz),
[request T0](m6-t4c-slot-stores/request-t0.log.gz).

No gate on S1. The gate on lane T, then round 2; activation and affected deep
remain later planned steps.
