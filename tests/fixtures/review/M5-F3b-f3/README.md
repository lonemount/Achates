# Review fixtures: M5-F3b-f3 (a failure of a trusted component says by its type whether the component decided it)

The diff under review: `main...M5-F3b-f3` at `dcca7ecb` (builder-trusted's step 1 and step 1c, builder's step 1b), the record
`docs/reviews/M5-F3b-f3.md`. The plan is read with `git show M5-F3b-f2:plan/M5-tasks.md` (M5-F3b-f3, step 2, and "Amended: the
value sites"); the decisions are "M5-F3b-f3" (item 2: the rule and the crash form) and "M5-F3b-f3, the value sites"; the census
is `M5-F3b-f2:docs/notes/m5-f3b-f3.md`, sections 2 and 6. Round 2 (plan, M5-F3b-f3, "Round 1's repair", step 2r; decision
"M5-F3b-f3, round 1's F1"; the note's section 7) reads the repair at `b8fbd5c8`: L13 by where the throwable is thrown, `OnlyD`
without overrides, L11 through the new loader.

**The property.** At every catch of class K (L1 to L21, S1 to S3, O1, O2, E1, E2) a failure that a test of the component, a type
only such tests throw, or an answer of the JVM's or the JDK's API that a text names decided keeps `internal() == false` (and its
object, where the catch passes it on); anything else the catch receives gives the crash form: `internal() == true`, the same
message, the throwable as its cause. At the value sites a throwable never becomes the old value: V1's walk gives the crash form
where it is caught, V2's flow gives the crash form where it is caught too (since M5-T2-f1's J6 the flow is a row of step 3, asked after the analysis of a method that steps 1 and 2 let through; until J6 it kept its throwable with the method until L12 had linked the class),
V3 never answers "no pin" and never an `IOException`. Nothing else moves: in particular L38.4, as the branch words it, makes the
JVM's or the JDK's answer that defining, linking, initializing or reading D failed `CLINIT_SIDE_EFFECT`.

`run.sh [--update] [<repo root>]`: four JVMs, one at a time, about 40 CPU s alone (20 s wall). No file carries the fixture marker.

| file | what |
|---|---|
| `tools/review/Child.java` | one configuration of the product: the five components (and the drivers, in their packages) defined child first from the planted copy, the drivers and the install's jars; `Hooks.hit("<class>.<method>")` at the entry of the 29 methods of `HOOKS`, nothing else of the bytes changed |
| `tools/review/Hooks.java` | crash injection: a check arms a callee's entry with a throwable (thrown once, as the callee would throw it, checked ones too), or holds a worker there (the interruption checks) |
| `tools/review/Plants.java` | the switch of the planted copy: `Plants.on("<id>")` |
| `tools/review/Judge.java` | runs every check in a fresh `Child` (a thread each, 120 s limit, in a thread group of its own: the line is returned only when every thread the check started has ended, M8-T8e); pins the lines; builds the planted copy (every plant of `tools/plants.txt` applied, each old text exactly once in its file, compiled once against the install); the copy with no switch on must give the product's lines; each plant, alone, must move a line of a check that is ok on the product (`FAIL`, or `moved`: its form, message or cause is no longer the product's) |
| `tools/forced/forced.sh`, `tools/forced/Hooks.java` | M8-T8e's forced order (not run by `run.sh` or the gate): `forced.sh <Judge.java> <out dir> [<root>]` runs part 1 with a `Hooks` whose structurer worker, started under S2.interrupt's hold, reaches its hook only after the check has ended |
| `records/M8-T8e.md` | M8-T8e's run record (the forced order, the set alone and inside `make gate`, the gate's table), for `docs/runs/M8.md` "M8-T8e" |
| `tools/review/Census.java` | the census plant: each module's own `CatchCensusTest` (compiled here against the pinned JUnit API) on a copy of its `src/main/java` passes, and fails (`AssertionFailedError`) when a catch is added to a class or a caught type changed; round 2: the lift module's where-check fails on each of `WHERE` (W1 to W11: a second call, a statement, a call or `new` as an operand, a chained receiver, a `finally`, two answers swapped in an answer try; `OnlyD` overriding `loadClass`; `define`'s body changed) |
| `tools/lift/ReviewF3.java` | 91 checks of the lifter (L1 to L21, V1 to V3, F1; 17 of them round 2's, 2 M6-T2g's) and three of G0's decided problem |
| `tools/structure/ReviewF3.java`, `tools/own/ReviewF3.java`, `tools/emit/ReviewF3.java` | 11, 4 and 4 checks (S1 to S3, O1, O2, E1, E2) |
| `tools/plants.txt` | 93 broken versions (3 of them read in the G0 JVM); round 1's `repair-F1` is gone, F1 is repaired on the product, and `F1a` plants it again |
| `expected/checks.txt`, `expected/g0.txt` | the checks' lines on the product (110; 3 with `-Dreview.g0=on`); `F1.java-package`'s line is the text's, which the product gives since round 1's repair |
| `expected/caught.txt`, `expected/g0-caught.txt` | which checks catch each plant (90; 3) |

**The checks** (each line: `ok`/`FAIL`, then the observation: the failure's type, `internal()`, message and cause chain, or the
value). Where an input reaches a site it is used (ASM's own exceptions on bytes CF accepts, the JVM's `VerifyError`, the JDK's
answers, a module descriptor at version 0x7fff, a `LineNumberTable` entry inside an instruction, `max_stack` 0, D's initializer);
where only a crash reaches it, the crash is thrown at the entry of a callee inside the catch's scope (L1 `Checks.check`, L3
`readChecked`, L4 `Calls.sites`, L5 `translateBlocks`, L6 `Translator.lift`, L9/L10 the verifier's `unaryOperation` (an
`AnalyzerException` for the decided reading, an `IllegalStateException` for the crash), L10 `castCannotThrow` (the world's
decided and internal failures keep their objects), L11 `maximumFrame` and the worker's `OnlyD`, L14 `verifierChoice`, L15 the
scratch loader, L16 G0's anonymous definer, L17 `measureProblem`, L18 the reader, L19 `readInitializer`, L20 `Flow.leaders`, L21
`ClassFiles.parse` under `World.jdkFile`, V1 the walk's frame, V2 the flow's interpreter, S1 `Finish.finish`, S2 `method`, S3
`IrWriter.write`, O1/E2 `OwnChecker.run`, E1 `program`). Each site is read both ways where both exist; L7 and L8 through
`Lifter.validate`'s `Check` seam, L13's walk through `ConstantExtraction.read`'s seam, V3 through `KotlinPin`'s loader parameter.
V2: a static write's row; a getstatic method lifted (the flow ran once); the flow's throw on a lifted method is the crash form with
the planted throwable in its chain and no second run; on a method step 1 refuses the reasons are the same and the flow is not
asked (J6); on a method whose class L12 refuses the planted throw is the crash form at step 3, before the verifier is asked (J6:
until then L12's decided failure came first); `max_stack` 0 fails at L10 as before. (V2's two lines were brought to J6 at
M5-T2-f1's reviewer step before round 1: `docs/reviews/M5-T2-f1.md`, "Step before round 1".)

**The plants** (two or more per site: one forgets the crash form, one marks a check internal; for a site with no decided form of
its own, the decided failure that passes through its wrapper; O2 shares O1's method, so O1b is its second): every one is caught
(`expected/caught.txt`). Also the plan's three: the census plant (`Census.java`), the constants worker whose bare
`RuntimeException` gives `CLINIT_SIDE_EFFECT` (L13a), E2 dropping the `OwnException`'s `internal()` (E2a); and for V1 to V3 each
old value (V1a `ran = false`; V2a the flow's throwable swallowed at step 3, V2b the flow run at step 1 on a refused method too (main's place before J6), V2c a guard by the throwable's type, V2d the
throwable dropped at its source; V3a, V3b, V3c `Optional.empty()` for no `kotlin.Unit`, no code source, another throwable) and
each wrong failure form (V1b decided; V3d an `IOException`).

**Finding F1** (`docs/reviews/M5-F3b-f3.md`, round 1): a D in a package `java.*` (javac compiles `package java.foo;`). D's own
loader cannot define it, and the JDK says so with a `SecurityException` ("Prohibited package name", `ClassLoader.defineClass`): the
JDK's answer that defining D failed, `CLINIT_SIDE_EFFECT` by L38.4 as main gives it. Round 1's branch recorded only
`ReflectiveOperationException | Error` at `Class.forName(D)` as L38.4's answer, so the bare `SecurityException` became the crash
form: `achates extract` stopped with "internal error: java.lang.SecurityException: Prohibited package name: java.foo", exit 2,
where main writes the document. Two checks: `F1.java-package` (expected/checks.txt holds the text's line) and run.sh's check 4
through the CLI. Round 1's repair (L13 by where) passes both; `F1a` plants F1 again (define's answer read by type).

**Determinism.** Every observation is a function of the inputs, except one the set normalizes: ASM's index exception in L2's
input is the JVM's implicit `ArrayIndexOutOfBoundsException`, which HotSpot may replace by its preallocated instance (message
`null`) once the JIT has compiled ASM's reader; L2.asm's line reads that message as `<ASM's index exception>`. The interruption
checks hold the worker at its entry, so the join is still waiting when the interrupted caller reaches it. The Judge's 120 s per
check is a hang guard (a plant that loops), about a thousand times a check's time; the set judges no time, so it is not one of
`scripts/gate.sh`'s `TIMED_REVIEW_SETS`.

**Round 2: L13 by where** (decision "M5-F3b-f3, round 1's F1"). Every throwable that leaves one of the five calls on D
(`loader.define()`, `Class.forName(binary, true, loader)`, `privateLookupIn`, `findStaticGetter`, `getter.invoke()`), each alone
in its try, is L38.4's answer, whatever its type; a VM error first, and every throwable of the tool's code around the calls, is
the crash form. The checks added:
- the answers by call: define's `SecurityException` (`F1.java-package`, `F1.java`), a wrong name (`NoClassDefFoundError`) and a
  truncated class file (`ClassFormatError`) at define, findStaticGetter on an instance field and with another type; a D in
  `javax.review` is read (`F1.javax`), as is the plain holder (`L13.value`);
- the crash form around the calls, a crash at the entry of: `OnlyD.<init>` (the loader's construction), `Ir$FieldKey.name` (the
  key's name), `Ir$Prim.descriptor` (the getter's type), `ConstantValues$Value.<init>` (the list); the walk's seam as before;
  a VM error first: D's initializer throws a `StackOverflowError`, forName's answer, and it is the crash form (`L13.clinit-vm`);
- L11 through the new loader: the measurement passes; a `ClassFormatError` at `OnlyD.define` is decided, a crash there internal;
- L15, G5's complete list: Link(T) of `java.review.T` (Scratch's `ClassNotFoundException`) and of `p.S extends java.review.Base`
  (the VM's `NoClassDefFoundError`) are `NOT_LINKED`, decided.

The plants added: `F1a` (define's `SecurityException` the crash form, by type) and `L13k` (every answer of define internal);
`L13j`, `L13e`, `L13f`, `L13g`, `L13h` (an answer try that encloses a second call: the loader's construction, the getter's type,
the key's name, the list, the walk); `L13i` (`OnlyD` overrides `loadClass` and throws there); `L13l` (the answer read
before the VM-error check); `L11d` (L11 forgets `define()`),
`L11e` (L11's `LinkageError` the crash form); `L15e` (Scratch defines a `java/` name, so `defineClass`'s `SecurityException` is
`TOOL`). `L13b` and `L13c` are re-planted in the getter's and forName's own tries. The where-check's own plants are `Census.java`'s
W1 to W11.

**C1-N1's reviewer step (2026-10-20), and its merge of `main` (step (e)).** C1-N1 gives `Lifter`'s `Stage` the caller's sites and
translated calls (L19 (d) asked after the complete step-3 verdict) and runs step 2 (`Refusal.unreachable`) apart from step 1
(`Refusal.scan`), after the class and link rows (section 7's order). On the branch merged with `main` (M5-T2-f1's J6 and J7), the
first line of `L5a`'s old text is `out.add(new Stage(new Closure.Candidate<>(u.id(), compiler, reasons, links, body), shape,
u.sites(), translatedCalls, meter));`, and `V2b`'s is `List<Ir.Reason> scan = Refusal.scan(cn, mn, code, Refusal.Subset.BLOCKS,
world);` (step 1 alone, where `main`'s `Refusal.reasons` gave steps 1 and 2). Both are re-anchored on them: `L5a` the same wrapper of
step 3, the same switch, still caught by `L5.crash`; `V2b` the flow asked at step 1 of a method that step 1 refuses (`h`'s `FLOAT`
is step 1's), still caught by `V2.refused-crash`; `expected/caught.txt` unchanged. The branch's two new catches (`Constructors`'
receiver scan and `Stage.rangeLinks`) are in the lift module's census and are not sites of this set.

**M6-T2g's reviewer step before round 1 (reviewer, 2026-10-20; `docs/reviews/M6-T2g.md`, "Step before round 1").** The branch
replaces the index of `ClassPath.of` by `PathIndex` (2.6's CP1 to CP4 and P2k as `main`'s text has them since M6-T2a): every class
file of every element goes through the shared reader when the index is made, and the first stop is raised by every lookup in L18's
carriers (`World.IndexStop` beside `World.IndexFailure`), which `World.index`, `World.find` and the other readers unwrap to the
`LiftFailure` itself (CF3's form). So L18's site moved from `ClassPath.moduleDescriptor` to `PathIndex.inspect` and `World.index`, and
its three lines moved with it: the decided refusal of the reader (`L18.cf2`) is now the class's own `LiftFailure`
(`module-info: the class file cannot be read: CF2: duplicate field x:I`, cause `Malformed`), not the class path's `cannot be read`
failure with an `IOException` in its chain; the reader's internal failure (`L18.asm`) and a crash of the header read (`L18.crash`)
keep the crash form with the class's message and the reader's cause. Two lines were added for the index's own stops, both decided:
`L18.cp4` (a directory's `p/Wrong.class` that says `q/Other`: `class path: CP4: <tmp>/l18-cp4!/p/Wrong.class: ...`) and `L18.p2k`
(a `kotlin/jvm/internal/Intrinsics.class` in a directory after the pinned jar: `class path: P2k: ...`). The three L18 plants are
re-planted in `PathIndex.inspect` with the same meanings (a header crash decided, a decided refusal internal, an internal refusal
decided), and `L18d` plants main's old form in `World.index` (the decided stop as the class path's `cannot be read` failure): its
lines move on `L18.cf2`, `L18.cp4` and `L18.p2k`. `run.sh --update` rewrote the four pins; the diff is these lines alone.

## M6-T3b's reviewer step before round 1 (2026-10-21; `docs/reviews/M6-T3b.md`, "Step before round 1")

M6-T3b's lifter moved three plants' anchors and one plant's reach; no check and no product line (`expected/checks.txt`, `g0.txt`) moved.
- `L8b` re-anchored on `Lifter.culprit`'s new check, `new Ir.Document(List.of(m), doc.classes(), constantsFor(doc, m))` (the request's
  "culprit's constant-aware diagnostics"): the same planted throwable on a culprit picked by a returned error.
- `L13j` re-anchored on `new OnlyD(binary, definitions)` (L38.4's loader of N(D)): the same loader made inside define's try.
- `L13i` re-anchored inside `OnlyD.loadClass`, which the loader of N(D) overrides itself now (L38.4: a name of N(D) is answered before
  any delegation): the same crash in the tool's code inside define (the superclass's resolution) and forName.
- `L11d` (the measurement forgets `define()`) is caught by `L11.define-linkage` and `L11.define-crash` alone: L38.4's loader defines a
  name of N(D) when the JVM first asks for it, so `forName` defines the measurement's class anyway and every check that only needs the
  measurement to pass no longer sees the plant. `expected/caught.txt`'s line moves with the text; the plant stays caught.

**M6-T3b's merge of `main` after C1-N1 (2026-10-21).** Git merges `tools/plants.txt` from both sides (C1-N1's `L5a` and `V2b`, this
branch's `L8b`, `L13i` and `L13j` hunks are apart). On the merged sources the Judge applies all 92 plants in 17 files (each old text
found once), and no pin moves at the merge (`expected/caught.txt` as this branch's step left it, main's being the base's):
`expected/checks.txt` (108 lines), `expected/caught.txt` (89), `g0.txt` and `g0-caught.txt` (3 each).

**M6-T3b's merge of `main` after M6-T2g (2026-10-21).** Git merges `tools/plants.txt` from both sides block by block: this branch's
`L8b`, `L13i` and `L13j`, M6-T2g's `L18a` to `L18c` in `PathIndex.inspect` and its new `L18d` in `World.index`; every other block is
the base's. It merges `expected/caught.txt` the same way: this branch's `L11d` line, M6-T2g's L18 lines. `expected/checks.txt`, `g0.txt`
and `g0-caught.txt` are M6-T2g's. On the merged sources the Judge applies all 93 plants in 17 files (each old text found once), and no
pin moves at the merge: `expected/checks.txt` (110 lines), `expected/caught.txt` (90), `g0.txt` and `g0-caught.txt` (3 each).

**M6-T1c owner update (2026-10-21).** Plant L8b is re-planted on the text M6-T1c's code gives `Lifter.culprit` (each method is checked with the constants it reads: `new Ir.Document(List.of(m), List.of(), constants)`); its break is the same, and `expected/caught.txt` is unchanged.
Carried onto `main`'s README at merge step (3) of the merge of main after C1-N1 (`2c015f04b`): on the merged branch L8b's old text is once in `Lifter.java` (`culprit`), beside main's re-anchored `L5a` and `V2b`; every block's old text is once in its file, and the set is green alone with `expected/caught.txt` unchanged.
Carried onto `main`'s README at merge step (5) of the merge of main after M6-T3b (`af530f0b3`): the merged `Lifter.culprit` is M6-T3b's (`new Ir.Document(List.of(m), doc.classes(), constantsFor(doc, m))`, each method checked with the constants it reads), so `tools/plants.txt` is main's, with L8b anchored there by M6-T3b's step above; this paragraph's anchor is no longer in the code. The planted copy compiles (93 plants in 17 files), and the set is green alone with `expected/caught.txt` unchanged (90 lines).

## M8-T8e: the set's outcome independent of timing and host load (reviewer, 2026-10-26)

M8-T5f's gate (runs C and D, 2026-10-26) saw `S2e caught by S2.runtime(FAIL) S2.interrupt(FAIL)` against the pinned
`S2.interrupt(FAIL)`; alone the set was green (`docs/runs/M8.md`, "M8-T8c", section 2). **The cause.** S2.interrupt
(and O2.interrupt) sets its own interrupt flag before `Structurer.structure`, so the product's `join` throws at once: the started
`achates-structure` worker may reach its hook only after the check has ended. `Judge.runAll` then disarmed the hooks and went on
while that worker was still running; the next plant's S2.runtime armed `Structurer.method`, the late worker took the armed
throwable on its own thread, and S2.runtime's worker ran clean: `S2.runtime FAIL no failure`. Forced with
`tools/forced/forced.sh` (the late worker waits for the check's thread to end and for the key to be armed again): the Judge
before this change (`dc15c2130`) moves S2d, S2e and S2b by `S2.runtime(FAIL)`, S2e's line being the gate's; the repaired Judge
is all ok, each late worker meeting its own hold; the repaired Judge with only the wait removed fails as the old one.
**The repair (`Judge.java` only).** Each check's thread is in a thread group of its own; the product's workers
(`new Thread(null, ...)`) join it; `Judge.one` returns the line only when every thread of the group has ended (120 s limit,
then a `FAIL` line), so before the plant is turned off and the hooks disarmed: no worker of one check meets the next check's
hook, switch or hit count. When a plant's catch line differs from `expected/caught.txt`, the Judge prints its moved lines
(product and plant) under the line. No check, plant or pin changed: `expected/` is as it was.

