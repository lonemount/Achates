# M5-plan: the evidence

Architect, 2026-10-09, branch `M5-plan` at `eaa76b15` (`main` after M4-S3). The evidence for decision "M5-plan" and for the designs of `plan/M5-tasks.md` ("Task 1: the design", "Task 2: the design", M5-T10). Every number here was read on this tree, in this container, with the pinned JDK.

## 1. The tree that was measured

- `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` (40.8 s), then `bin/achates fixtures build --out build/fixtures` (6.3 s, all from the compile memo): **1,664 built**, milestone M4 (before the switch), 2,692 class files (javac 1,011, ECJ 949, kotlinc 639, assembler 93). The tree holds the test writer's fixtures, the reviewers' sets and the public programs (`jpf-regression`).
- `bin/achates scan --classpath build/fixtures --all --report /tmp/m5plan/scan.md` (18.1 s, exit 2 on the two ECJ classes HotSpot rejects, as at M4-T9b): 1,664 units, 13,756 methods, 11,037 accepted, 2,719 rejected. Same counts as M4-T9b's record.

## 2. Task 1: every `<clinit>` against D2 and D3

Method: the class files whose constant pool holds `<clinit>` (`grep -l`), then `docs/notes/m5-plan/clinit.sh` over them, which reads `javap -v` (super class, interfaces) and `javap -c -p` (the code of `static {}`) and sorts each instruction into D3's grammar or outside it. Output: `docs/notes/m5-plan/clinit.tsv` (one line per class file: PASS or FAIL, the file, the super class, the interfaces, the instruction count, the allocations, the reasons, the calls). The script is a measurement, not a check (its header says what it simplifies).

**107 class files declare a `<clinit>`.**

| compiler | in D2 and D3 | outside: why |
|---|---:|---|
| javac | 3 | 9 `review/M2-T1c/NoInit` (side effects by design: calls of a marker, an enum, a record, a lambda, a throw); 2 object creations (`OwnMutableStaticStore`'s `Box`, `review/M4-T1c`'s `Cell`); 1 `assert` (`UnsupAssert`: `ldc` of a class, `Class.desiredAssertionStatus`) |
| ECJ | 3 | 2 object creations (the same two); 1 `assert` (`UnsupAssert`) |
| kotlinc | 0 | 86 `object` and companion initializers: 45 `new` + `<init>()V` (an `object`'s `INSTANCE`), 41 `new` + `aconst_null` + `<init>(DefaultConstructorMarker)V` (a companion) |
| assembler | — | none declares a `<clinit>` |

- The six in the form are `OwnStaticArrayWrite`, `OwnStaticArrayWriteLocal` and `OwnStaticArrayWriteNested` under javac and ECJ: straight-line tables of literals (`bipush`/`sipush` counts, `newarray`, `iastore`, `putstatic` of the class's own field).
- **No `<clinit>` on record has a backward branch, an allocation whose count is not the constant push before it, or an exception handler** (`grep -c 'backward-branch\|count-not-a-constant\|exception-handler' clinit.tsv` is 0). So D3's acyclic rule and its constant counts refuse nothing on record.
- What they refuse that a list would take: the catalog's planned `StaticClinitLoop` ("fills its own static final array with a loop and modeled arithmetic only") and `OwnClinitLoopModeled` ("a loop calling `Math.abs`"). Neither exists yet; their headers come from M5-T1a's text.
- What a list "the class's own companion, with a trivial constructor" would take: the 41 companion initializers. Every field they write on record is the companion object itself, which D2's types exclude anyway; no table sits in a companion on record (M5-F2a's `KtStaticCompanion` writes one).
- Why the design is not a list: each of the 101 refusals falls out of D3's grammar (a call, a `new`, an `ldc` of a class) without naming the case. The `assert` initializer, which reads JVM state (the assertion status, set by `-ea`), is refused by the same clause as the companion.

## 3. Task 2: the scan's platform callees against E1

Method: the `UNKNOWN_EXTERNAL:<callee>` ids in the scan report, counted by report line (`grep -o | sort | uniq -c`), and the `Methods` table filtered to E1's rows.

- 1,022 methods are refused with `UNKNOWN_EXTERNAL` (2,124 report lines with the near-miss lists).
- **E1's rows on record:** `Arrays.copyOf([II)[I` 6 lines, `Math.abs(I)I` 4, `Math.max(II)I` 3. No other row occurs.
- **No callee on record is an overload of a listed name with an unlisted descriptor** (no `Math.abs(D)`, no `Arrays.copyOf` of an object array, no `Arrays.fill` of any kind).
- The platform callees of `java.lang.Math`, `Integer`, `Long`, `System` and `java.util.Arrays` on record, all outside E1: `Math.sin(D)D` 36, `Math.cos(D)D` 36, `Math.pow(DD)D` 24, `Integer.valueOf(I)` 21, `Integer.<init>(I)` 12, `Integer.intValue()` 11, `Integer.hashCode(I)I` 5, `Math.round(D)J` 4, `Integer.floatValue()` 4, `Integer.equals(Object)` 4, `System.lineSeparator()` 3, `Integer.sum(II)I` 2, `System.setProperty` 1, `System.gc()` 1. Of these only `Integer.sum(II)I` and `Integer.hashCode(I)I` are pure functions of `int`s: a list "the pure methods of `Integer`" would take them, and E1 does not.
- The callees that lead the refusals stay refused by any design of M5: `PrintStream.println(String)` 728 lines (a `String`) and `AssertionError.<init>()` 227 (an `Error`, which no model throws: `plan/M5.md`, "Carried from M3-T9d").

The written fixtures whose parts call an E1 row (`Methods` table): `kotlin/spec/KtIntrinsicsCheckNotNull` (`copyOfCall`, `Arrays.copyOf`), `kotlin/spec/UnsupMethodRef` (`viaAbs$abs`, `Math.abs`); the reviewers' `review/M2-T1a/Calls2` (`viaJdk`, `cyc2`), `review/M2-T1e/IrreducibleCaller.asm` (`intCallee`), `review/M2-T2b/Nops` (`usesMaxOf`). Four witness drivers (`OwnIdentityEqDriver`, `OwnIdentityHashCodeDriver`, `UnsupClassLiteralDriver`, `UnsupTryCatchDriver`) also call one; a driver is no judged part.

## 4. The gate's reducer: the ranking on the record

Decision "M4-S2, continuation", item 5 asked M5-plan to rank two candidates by the step tables of the merge gates in `docs/notes/m4-s2-checkpoint.md` section 9.3, which only the host's logs hold. They did not reach M5-plan (the operator's entry under "Needs a human" stays open for M5-S2). The record holds a builder's gate of the same kind: `docs/notes/m4-t4b-post-approval.md`, M4-T4b after the merge of `main` at `322aa84d` (the emitter and bridge changed every package, and the merge brought M4-T16d's checker, so the CLI changed too). Its table, by CPU:

| step | wall s | CPU s |
|---|---:|---:|
| 9 review sets that finished (M1-T6, M3-D2spike, M3-R2, M3-T13a, M3-T16b, M3-T3b, M3-T4a, M4-T2b, M4-T4a) | 86.6 to 203.8 each | 20.9 to 46.0 each; 319.4 in all |
| 5 review sets cut at the budget (M2-T3b, M3-T6, M2-T1d, M3-T12, M3-T3c) | 0.0 to 119.4 each | 0.0 to 29.0 each; 58.2 in all |
| 35 review sets | not started | — |
| `diff --profile quick, fixtures + generated` (nothing memoized) | 377.0 | 121.9 |
| `determinism check` | 252.6 | 86.3 |
| `build of generated code` | 69.1 | 22.3 |
| total | 603.4 (over budget) | — |

- **The review sets take most of the CPU.** The 49 sets of that gate come to about 1,700 CPU s if the 35 that did not start cost what the nine that finished did (35.5 CPU s on average), against 230 CPU s for the differential, the determinism check and the build together. A change of the CLI reruns every set that holds the CLI's build, and in M5 nearly every merge changes a module of the CLI's install.
- **The import closure** (decision "M4-T10d", item 7) cuts only a runtime change to a module that some packages do not import. In M5 that is M5-T2b alone. Building it means that the emitter imports exactly the modules a package uses: every Lean golden changes and every package rebuilds once, which is what M5-T2b costs anyway. It saves nothing in M5.
- **So the first candidate is a review set keyed on the modules it drives** (decision "M3-S2", item 6), M5-T10. It is a key, so it is a guard (rule 1): its design goes before code, and it builds on M5-T7c's keys, which rewrite `main`'s.
- What the operator's tables would add: the same split on merge gates (where the memo store is warmer). M5-S2 checks the ranking against them if they come.

## 5. The written fixtures whose constructs task 1's text reads (rule 3(c))

From the scan's `Methods` table, the units with a part refused with `UNSUPPORTED_INSN:getstatic` (142 units, most of them public programs that read `System.out`, which D1 leaves as they are):
- the test writer's Java files: `java/ownership/OwnMutableStaticCounter`, `OwnStaticArrayWrite`, `OwnStaticArrayWriteLocal`, `OwnStaticArrayWriteNested`; `java/spec/UnsupAssert`. `OwnMutableStaticStore` reads the rule too (its method's `putstatic`);
- the test writer's Kotlin files: those of the Java list, and `kotlin/spec/` `CallCha`, `CallFinalMethod`, `CallInstance`, `CallInterfaceSingle`, `CallLeaf`, `CallNarrowArgs`, `CallPrivate`, `CtorChain`, `ImmutableValue`, `NamesOverloadClass`, `ObjNewGet`, `StaticNestedClass`, `UnsupAssert`, `UnsupInterfaceMulti`; `kotlin/ownership/` `OwnDispatchFinalMethod`, `OwnDispatchInterfaceOne`, `OwnDispatchLeaf`, `OwnFieldAllPaths`, `OwnKtValNonNull`, `OwnTypeImmutableNested`, `OwnTypeImmutableValue`, `OwnTypeLeafField`, `OwnTypeLeafValue`, `OwnTypeNonFinal`; `kotlin/pitfall/` `PitObjDefensiveCopy`, `PitObjEqualsLike`; `kotlin/tricky/` `ObjectBuilderStyle`, `ObjectMethodCalls`. Many of these hits are `gen` hooks of a companion; whether a judged part moves is for the owner to read from the text;
- the reviewers' sets: `review/M2-T1c/NoInit`, `review/M3-T3a/{Closure,MoveChain,Summary}`, `review/M4/KAccepts`, `review/M4-T1c/{FieldRules,Statics}`;
- the public programs (`jpf-regression`): their reads are of `System.out` and other platform fields, which D1 leaves as `UNSUPPORTED_INSN:getstatic`, so their goldens should not move. M5-T1d's dry run checks it.

## 6. The switch's gate

The switch (M5-S1) is in this branch: the token, the M5 task list, the waiting lines, `[M5]` in `plan/coverage.toml`. Checked before the gate:
- `bin/achates fixtures lint`: 1,077 files valid, 0 errors, milestone M5; one note per waiting line whose file does not exist yet (117 lines, no file written).
- `bin/achates coverage`: `coverage M5: ok`, 725 of `[M4]`'s and earlier requirements met, 4 of `[M5]`'s pending (`rule:statics@accept` and `CLINIT_SIDE_EFFECT`, javac and ECJ).

The gate's table follows.

One `make gate`, foreground (moved to the background at the tool's 10-minute cap, waited for), on `44fd3c22`, 2026-10-09; host 1-minute load 1.06 before the run and 7.87 at its end, from other containers. Log `build/gate-m5-plan.log` (git-ignored). **FAILED only over budget, 603.2/600 s, exit 2.** Every step that finished is ok; no set over its CPU cap. Cut at the budget: the determinism check, `review fixtures: M2-T3b`, the build of generated code, `review fixtures: M3-D2spike` and `M3-T3c`. No row: the golden comparison, `make check-roles`, `diff --profile quick`, `evidence --all`, near-miss quick and the other review sets. Not rerun (decision "M2-over-budget").

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.8        -        -
install the achates command                  ok                  3.0    592.8      1.4
achates fixtures lint                        ok                 10.7    575.0      3.3
achates fixtures build                       ok                 42.0    564.0     13.7
achates fixtures list                        ok                 15.0    521.9      4.1
no forbidden keyword in AchatesExec          ok                  0.2    506.6      0.0
mutation runner self-test                    ok                 22.3    506.2      7.5
make check-promise                           ok                  0.1    483.8      0.0
lake build AchatesExec AchatesProof conformance ok                123.8    598.1    150.2
determinism check (extract, lean twice, cmp) OVER BUDGET       135.9    135.8     28.0
review fixtures: M2-T3b                      OVER BUDGET       203.9    203.7     64.2
build of generated code                      OVER BUDGET       334.9    334.8     82.1
review fixtures: M3-D2spike                  OVER BUDGET        27.6     27.5      5.5
gradle build                                 ok                116.6    575.0      3.2
review fixtures: M0-T5                       ok                130.6    334.6     49.3     1.03     47.6 1299/191421ms
review fixtures: M3-T12                      ok                306.3    334.4     51.6     1.03     49.8 3053/469254ms
review fixtures: M3-T3c                      OVER BUDGET         0.0      0.0      0.0
review fixtures: M4-T3a                      ok                149.9    334.7     54.7     1.03     52.8 1492/223330ms
conformance --profile quick                  ok                 48.0    184.2     22.0
coverage rule (achates coverage)             ok                 20.0    506.8      4.6
licenses of the public fixtures (achates licenses check) ok                 32.1    506.7      6.7
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    265.2  took  15.6  cpu   6.7  factor 3.42
  at    300.9  took  12.3  cpu   5.3  factor 2.68
  at    333.2  took   4.3  cpu   2.0  factor 1.03
  at    357.6  took  18.0  cpu   7.0  factor 3.54
  at    395.5  took  14.9  cpu   6.5  factor 3.30
  at    430.4  took  15.0  cpu   6.0  factor 3.03
  at    465.5  took   9.0  cpu   2.9  factor 1.45
  at    494.4  took  20.5  cpu   5.6  factor 2.83
  at    535.0  took  20.9  cpu   6.9  factor 3.48
  at    576.0  took  21.6  cpu   6.5  factor 3.32
total                                        FAILED, over budget    603.2    600.0
```

The three sets that read the milestone (`M1-T2`, which declares `status milestone`, and `M1-S1` and `M2-T6a`, whose tools read it) had no row, so each ran once alone on the same tree, in the foreground, at a 1-minute load of 4.5 to 7.9: `M1-T2` all ok (9.3 s wall, 16.0 CPU s), `M1-S1` all ok, 5,643 checks, 0 failed (22.3 s, 26.1 CPU s), `M2-T6a` all ok (22.4 s, 33.7 CPU s). `make check-roles` ok alone. So the switch breaks no set that reads the token.
