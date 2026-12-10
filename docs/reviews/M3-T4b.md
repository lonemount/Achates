status: approved (round 2)

# Review request: M3-T4b, the emitter for M3

Requested by builder-trusted, 2026-10-04, branch `M3-T4b` (worktree `wt/M3-T4b`). `plan/M3-tasks.md`, "M3-T4b", with "Amended at M3-integ-merge"; decisions "M3-integ", "M3-integ-merge", "M3-T1c" (item 3, `Deferred`), "D2 sealed".

## The diff

- **Range:** `main...M3-T4b`, and `8a1d929..M3-T4b` for what this task adds (`8a1d929` is the merge commit of `main` at `473959a`, the first commit; `a52aef6` and the commits before it are M3-T1c's, approved in `docs/reviews/M3-T1c.md`, and are not reviewed again).
- **The merge's own changes:** `git diff 8a1d929^2 8a1d929 -- tests/fixtures/expected/ frontend/cli/` (the 25 manifest goldens, the 17 evidence results and the two lines of `EvidenceJudgeTest`). The role that made that commit is the untrusted **`builder`** (decision "M3-integ-merge", item 2), because `make t0` needed `frontend/cli` and builder-trusted may not write it. The three stale evidence results (`javac/review/M1-T1a/Refuse`, `assembler/review/M2-T2b/NopCallee` and `NopDead`) are written by this task's builder-trusted in the first commit after the round that derives the four headers again.
- **This task's commits:** `2699f81` (the emitter, the tests, `docs/naming.md`, the notes, the seven Lean goldens) and `7ce4922` (the fuel variant of one test); the commit that carries this file and `STATUS.md` follows.

## What the change implements

The emitter for M3. It runs the checker on the document and writes a function for each method the checker accepts, from the checker's resolution (`docs/ownership.md` section 9); the methods the lifter refused and those the checker rejects are listed in `Funs.lean` with their reasons. `Deferred` and `DeferredTest` are deleted, and with them every `default -> throw ... M3-T4b` of `Flow` and `Translator`.

| Spec | Where |
|---|---|
| PLAN §6.3: `JResult (ret × p₁' × …)` for the written parameters only; a loop returns the written parameters first | `Translator.resultComponents`, `MethodReturn`, `Region` (`returnLive`), `Heap.written` |
| PLAN §8, `docs/naming.md` "Arrays (M3)": the names of the 77 sealed operations | `Translator.loadOp/storeOp/leaf`, `assign`, `store`; `RuntimeNamesTest` |
| `docs/ownership.md` section 9, "What the emitter owes" (six bullets) | below |
| `docs/ir-spec.md` 3.1 to 3.3, 4, 5 rule 8: the nodes of M3, the order of the checks | `Translator.stmts` (one step for each check, in array order) |
| `docs/value-format.md` section 6: `post` of the written parameters, in parameter order | `LeanEmitter.bridge` (`Bridge.respondOn`), `Heap.written` |
| decision "D2 sealed": every `_root_.Java.<name>` is a sealed operation | `RuntimeNamesTest` (the names the translator derives, and those in the text of the shapes, against the `sealed def`s of `lean/AchatesExec/Java`) |

The six bullets of "What the emitter owes", in the code:

1. *Roots are not locals.* A root is a variable of the function (`Heap.roots`: `«#P<k>»`, `«#A<n>»`); `Translator.translate` binds a reference parameter's root with `let «#P0» := a` before the first statement. The updated parameters of the result are the roots' final values (`MethodReturn`).
2. *A path is read where it is used.* `Translator.descent` renders each step's expression at the statement that uses the path (one `aaload` for each step); `Flow.uses` reads the locals of the steps there, so they are live up to that use. `alen(x)` in a step is `Java.arraylength x` on the local's variable, never a binding (`Translator.expr`, `JoinLen`).
3. *A write goes to the root.* `Translator.store` and `ascend`: the operation, then one `aastore` per step back up, then the root is rebound.
4. *A move copies the tree of `A(s)` into the slot.* `store` with `heap.moved(s)` writes `Java.aastore <array> i «#A<n>»`; the resolution gives later uses the slot's path.
5. *A `Null` binding is `none`, a `Ref` binding is `some` where the value is needed.* A reference local is a snapshot (`Option.none` for `const null`, `Option.some arr` for an allocation, the row read for `aaload`); the checks, `alen`, `nullcmp` and the copy read the snapshot (nullness and length are the identity of the object and no write changes them); contents go through the root. The argument is in `docs/notes/emitter-m3.md` section 1, and the text in `docs/naming.md`.
6. *Every check stays.* `check.nonnull`, `check.index`, `check.newsize` and `check.divisor` are one step each, in the order of the array.

Files: `frontend/emit/src/main/java/achates/emit/` `Heap.java` (new), `Flow.java`, `Translator.java`, `LeanEmitter.java`, `Emitted.java` (`NotEmitted` has a `Source`; `isDeferred` is gone); `frontend/emit/build.gradle.kts` (`api(project(":frontend:own"))`); tests `ArraysTest`, `ArraysRunTest`, `ArrayHarness`, `RuntimeNamesTest`, `FlowTest`, `SpecExamples`; `docs/naming.md` ("Arrays, narrow types and the checker (M3)", and the edits in "The package", "Names", "The shape of a method", "The entry and the registry", "What the emitter does not do"); the Lean goldens of seven fixtures (`tests/fixtures/expected/lean/...`: the 19 modules that differ; the IR and manifest goldens do not change; every `ACCEPTED` entry of the 532 manifests names a function that its Lean golden defines, every `REJECTED` one is listed); notes `docs/notes/emitter-m3.md`, `docs/notes/emitter-m3-gate.md`, `docs/notes/emitter-m3/`.

## What to attack

- The snapshot rule. Is there a program where the snapshot of a reference local is read for something a write changes? (The contents are read only in `Translator.assign`/`store`/`stmts` for `Return`, through `Heap.access`; everything else uses `scope.get(local)`.)
- The statement with no entry of the resolution (`Heap.access` gives `Own`): written over the local's own value, never run. Is any statement without an entry reachable? (The checker records the facts in the judged pass of each loop, once for each address.)
- Roots in control flow: a root written in a loop, in an outlined block, in a join function; a `return` inside two nested loops with two written parameters; `void` methods (`hasRet` without a value component); an allocation in a loop that is moved into a row of a parameter; a root that is live into a loop and not written in it.
- Aliasing the checker accepts: two reference locals bound to one path, a parameter assigned to another (`a = b`), a path whose step reads `alen(x)` after a join (`JoinLen`).
- The bridge: `respondOn` types (`short` against `char`, `[Z`, `[[B`), `post` in parameter order, the old `respond` kept for `Z`, `I`, `J`.
- Names: locals called `some`, `none`, `Java`, `JArray`; the temporaries `len`, `row`, `arr` with a local of that name; the root names against a program name (a `#` is no name of the program).
- Determinism: nothing in `Heap` or `Translator` depends on the order of a map.

## What was run, and what is red

All of it is in `docs/notes/emitter-m3.md` (design, findings, how to repeat) and `docs/notes/emitter-m3-gate.md` (the tables).

- `./gradlew :frontend:emit:test`: 91 tests, ok; `make t0`: ok.
- **`make gate` in the worktree FAILED at `review fixtures: M3-T11`**, the first red set. The other sets, each alone (36 `run.sh`): red are `M1-S1`, `M2-T6a`, `M3-T1c`, `M3-T4a` (`Deferred`, as the plan says), `M3-T3c` (check 3: the four headers, as the plan says), and four that the plan does not name:
  - `M3-T11` and `M2-T3b`: **`frontend/emit` now depends on `frontend/own`** (the emitter runs the checker), and these sets build their class path by hand from the jars of `emit`, `ir` and `value` (`NoClassDefFoundError: achates/own/OwnException`). The review changes them: add `frontend/own/build/libs/own-0.1.0.jar` to the class path and `:frontend:own:jar` to the Gradle call.
  - `M3-T6`: the three stale evidence results (NopCallee, NopDead, Refuse, as the plan says for `evidence --all`) and 4 of its 102 expected lines, where M3-T1c's lifter writes `EXCEPTION_HANDLER` for `tryCatch` and `tryCatch2` and the set's header lists `UNSUPPORTED_INSN` (not this branch's change).
- The same tree with those eight sets switched off, in a scratch copy (not the gate): every step ok except `evidence --all`, whose red is the one the plan allows (the four headers' methods and the three stale results, nothing else; 4,078 methods judged, 4,074 pass, 3,846 differential results read). 428.5 s at host load 10 to 17.
- `AFFECTED=1 make deep`, scratch copy with the same eight sets off: the tier stopped at its fresh gate on `evidence --all` (the allowed red), so the steps it never reached were run by hand, once each: `gradle deepTest` of `:frontend:cli :emit :lift :structure` ok (3,465 s, 0 failed); `conformance --profile deep --affected`: 0 of 81 operations affected; `diff --profile deep --affected`: 868 methods pass, 4,394,375 rows, 0 mismatches (339 s). **Not run: `generator at scale (9999 programs)`, about 16 hours on this host** (`docs/notes/emitter-m3-gate.md`, section 4).
- **The waiting fixtures** (run by hand with `--with-waiting`; the gate does not run them before the Done lines): the build of generated code over all 55 packages ok (fixpoint check included); the differential over `tests/fixtures/java`, `kotlin` and the reviewers' programs: 3,838 of 3,840 and 1,754 of 1,755 methods pass, and every mismatch is a model timeout against a JVM answer. **This needed a change that is not in the tree** (next paragraph).

## Outside this task's paths (STATUS.md, "Needs a human")

0. **The Done lines of M3-T1c and M3-T4b are withheld**, and `M3-T3c` has no Done line on `main` either: of the seven tasks the waiting lines name it is the one nobody has written, so the fixtures stay waiting whatever the other two say. In a scratch copy with all three lines written, `make gate` stops at `achates fixtures build` (item 3), before the differential.

1. **`frontend/cli`'s `DiffUnits` gives a fixture unit no `Unit.Shape`.** `achates diff` on any array method of a fixture unit is an `error` ("the unit does not say which parameters the method writes"), and a `diff+monitor` verdict has no result to read. `docs/notes/emitter-m3/diffunits-shapes.patch` is the change (it applies clean; the manifest's `writes` and the IR's parameter names); the run above used it, from outside the tree, in front of the class path. A builder step; until it is made the Done lines stay out.
2. **The fixtures that the Done lines would activate fail the differential by timeout**, not by a wrong answer: `pitfall/PitNullLocalUse#afterLoop` (javac, ecj, kotlinc) and 22 (method, compiler) entries in each of the reviewers' sets `M3-T3a` and `M3-T3b` (loops of up to 2^31 turns driven by an `int` parameter with no `bound:`; the model does 370 ns a turn). Findings for the test writer and the reviewer.
3. **`review/M3-T1c/{Depth.java, NullIf.java, Kt.kt}` have 59 `bound-target` errors** (`bound: n` on methods without a parameter `n`) that `fixtures build` reports as soon as they are active. The reviewer's files (the same kind as M3-R3).
4. Overloads that differ in a narrow or array type are still refused as a whole (`docs/naming.md`, "Overloads"). A coverage gap for the architect, not soundness.

## For the reviewer

- Derive the four headers again from the text (`review/M1-T1a/Refuse.java` `arrays([I[I)I` and `v()V`, `review/M2-T2b/NopCallee.asm` `voidCallee(I)V`, `review/M2-T2b/NopDead.asm` `nopBesideRefused(I)I`): the manifest now says ACCEPTED for all four, and `Funs.lean` defines them (`Refuse.arrays` returns the constant `0`, `Refuse.v` is `.ok ()`, `NopDead.nopBesideRefused` is `Java.i2b p0`).
- Bring the sets named above to the new emitter: `M1-S1`, `M2-T6a`, `M3-T4a` (their re-emitters: the line "Lifted, and not yet modeled" is gone and the methods are emitted), `M3-T1c` (`Judge.java:294`), `M3-T3c` (the headers), `M3-T6`, `M3-T11` and `M2-T3b` (the class path).
- The tools I used are in `docs/notes/emitter-m3/`: `scratch.py` runs any Java source through javac, extract, check, lean, `lake build` and the JVM against the model's executable, with the manifest's `writes` as the post-state. 44 methods of mine (`docs/notes/emitter-m3/Adv1.java` and `Adv2.java`) that press roots, paths, moves, early returns, nested loops and narrow arrays: 39 modeled, 5,190 rows, all equal (one run stopped by the memory limit at `n = 2^31 - 1`, A9).

## Review, round 1 (reviewer, 2026-10-04): approved

Diff read: `8a1d929..7ce4922` (the emitter) and the merge's own changes; the sessions after it (`ccf90d8`, `cbee5c4`, `0caba01`) are the request, the builder's `DiffUnits` step and the test writer's bound.

**The property.** For every method the checker accepts, the function the emitter writes computes the value model of `docs/ownership.md` section 2: every write reaches the root along the resolution's path and the result hands back the written parameters' roots in parameter order; a reference local is read only for what no write changes (nullness, length); every check of the IR is one step in the array's order, none dropped or reordered; and the `_root_.Java.<name>`s are the 77 sealed operations, chosen by the array's type. A method the lifter refuses or the checker rejects has no function.

**Filed: `tests/fixtures/review/M3-T4b/`** (eight fixtures, 164 judged (method, compiler) parts, judged by the fixture pipeline: `fixtures build --with-waiting`, `diff --with-waiting --profile quick`, `evidence --with-waiting`; no `run.sh`, nothing timed):

| File | What it presses (the request's "What to attack") |
|---|---|
| `Roots.java` (javac, ecj) | roots apart from locals: `a = b` on parameters before and after writes; two written parameters in reverse name and position order; a `return` inside two nested loops with two written parameters; a `void` method with a `return` in a loop; a root live into a loop and not written; roots in `if`, `switch` (fall-through, `return`), outlined blocks, labeled `break`/`continue`, a `switch` in a loop |
| `Snapshots.java` | the snapshot rule: a copy, a row, two aliases, a copy of a copy, a fresh array after a move, each read after a write through another name; `alen` in the index of a path; `checkOrder`; the rejects `AMBIGUOUS_PATH` and `NULL_ELEMENTS` the text names |
| `Moves.java` | a fresh array written in a loop and returned from its root; a fresh matrix holding a moved row; two moves into a three-dimensional parameter; a move in both arms of an `if`; `ALIAS_RETURN` with a witness |
| `Checks.java` | every check as one step: index then divisor, divisor then index, an index that is an element, a count that is an element, the checks of a two-step path and of a store, negative counts of `newarray` and `multianewarray`; the unreachable statements (after a certain NPE, in the dead arm of a null test) |
| `Narrow.java` | `baload`…`zastore` by the array's type, `i2b/i2s/i2c` of compound assignments, `toByte/toShort/toChar/toBool` of returns, `respondOn` for `S` against `C`, `[Z`, `[[B`, `[[J`, three-dimensional `multianewarray` |
| `Names.java` | locals named `some`, `none`, `Option`, `Nat`, `Java`, `JArrayRef`, `JArray`, `Bridge`, `List`; the temporaries `len1`, `row1`, `arr1`, `q1`, `r1`, `sel1`, `ret1`, `tag1`, `b1`; a parameter named `fuel` written in a loop |
| `Arrs.kt` (kotlinc) | `checkNotNullParameter` as the entry check, two parameters in one loop, a reborrowed row, `IntArray?.size`, `when` on an element, `Unit` with a write, `ALIAS_STORE` with a witness |
| `BoolStore.asm` (assembler) | stores into `boolean[]`, `byte[]`, `char[]`, `short[]` that no `i2b/i2s/i2c` narrowed (the store narrows: `boolTwo(z, 3)` stores 1), `astore_0` of `aload_1` on parameters, `dup2` across the value |

Result against the branch: `diff --with-waiting --profile quick`: 153 methods in 14 units, 151 pass, 0 fail, 2 not modeled (the lifter's refusal below), 22,479 rows, 0 mismatches; `evidence --with-waiting`: 164 judged, 164 pass. No filed fixture fails against the branch.

**Power** (plants in the generated Lean of the set, `build/review/plant`, a copy of the pack of `Checks` and `Snapshots`, rebuilt with `lake build`; not kept): (1) `copyLenAfterWrite` reading the contents through the snapshot `r` instead of the root: the model answers 301 on `[1,2,3]`, the JVM and the unplanted model 305, caught by the fixture's rows; (2) `idxThenDiv` with `checkDivisor` moved before `checkNonnull`/`checkIndex`: the planted model throws `ArithmeticException` on `([1], 5, 0)` and `(null, 0, 0)`, where the JVM throws `ArrayIndexOutOfBoundsException` and `NullPointerException`, both among the differential's edge rows. A dropped `checkDivisor` is not observable (`Java.idiv` tests the divisor itself, "Division: where the check is"), so the check steps' presence is pinned by the order plants, not by their absence.

**Finding F1 (the first session of this round was killed by it): a model process's memory is not bounded by the differential, and D4's representation costs 32 bytes an element.** `JArray` is a `List` (D4, `lean/AchatesExec/Java/Array.lean`: `filled` is `List.replicate`), so `new int[n]` in a model is `n` cons cells of boxed `UInt32`: measured on `review.Checks#newsize(I)I` (`build/review/mem/hwm.sh`, `VmHWM` of the executable), against the JVM's 4 bytes an element:

| `n` | model peak RSS | model time | JVM (`-Xmx512m`, `Worker.java`) |
|---|---|---|---|
| 2^20 | 15 MB | 30 ms | ok |
| 2^24 | 520 MB | 274 ms | ok |
| 2^26 | 2,061 MB | 976 ms | `ok 67108864` |
| 2^27 | 4,115 MB | 1,911 ms | `fail out-of-memory` |
| 2^30 | 5,485 MB at 1,083 ms, still growing | killed by my 5.5 GB watchdog | `fail out-of-memory` |

The int edges of `InputGenerator` (`ScalarType.edges`: `2^k ± 1` for every `k < 32`, `MAX`, and uniform random ints) send every unbounded count parameter through `2^26`…`2^31 - 1`. For `n >= 2^27` the JVM's row is `fail` (always a mismatch, `docs/value-format.md` section 8: the fixture is red whatever the memory), and the model allocates at about 5 GB/s until the 2 s timeout of `BatchProcess` kills it: nothing stops it before, and `achates diff` runs up to four units at once. In the first session the method was `Checks.newsize` with no `bound:` (the set's own fault, not the emitter's: `new int[n][m]` shares one row `n` times in the model, `allocDims`, so `newsizeTwo` is cheap for the model and `fail` for the JVM at `2^16 x 2^16`). The model's answers are right on every row the JVM answers (2^26 included), and the growth is linear, not unbounded: a representation constant of D4, not a defect of the emitter or the runtime, so no finding against the diff. What is filed: `Checks.java` carries `bound: n in -2..40` on `newsize` and `bound: n in -2..8, m in -2..8` on `newsizeTwo` (every other allocation by a parameter in the review sets is bounded or in a `REJECT` part: checked over `tests/fixtures/review` and `tests/fixtures/{java,kotlin}`, `fixtures build --with-waiting`: 173 built, 0 errors). During the gate's run below the watchdog saw no model process above 9 MB.

**Should the differential cap a model process's memory? Yes**, and it is a builder's change in `frontend/conformance/BatchProcess.java` (untrusted), recorded under "Needs a human": a process over the cap must die so that `BatchProcess` writes its `{"fail":"crash"}` row and restarts (the path that exists), instead of the kernel choosing a victim (the session, in the first run). Measured on the executable: `ulimit -v` (RLIMIT_AS) below 3 GB kills it at startup ("failed to create thread": the runtime reserves its thread stacks), and at 4 GB or more it exits with `INTERNAL PANIC: out of memory`, exit 1, after answering the small rows (`n = 5` ok, then `2^27` panics), which is the clean failure wanted; `ulimit -d` behaves as `-v`. So an address-space limit of 4 to 6 GB on the model's command, or an RSS watchdog in `attempt` (poll `/proc/<pid>/status` as the timeout thread does, `destroyForcibly` over the cap), makes a runaway model a recorded `fail crash`. The cap must stay above what a row the JVM answers needs: with `-Xmx512m` the JVM answers `int[2^26]`, which the model needs 2.1 GB for.

**Header corrections to my own set during the round.** `Checks#deadRowStore(I)V` (`int[][] g = null; g[0] = new int[1];`) was filed `ACCEPT`; the manifest says `REJECTED (UNSUPPORTED_INSN:aastore)`, and the text agrees (`docs/ir-spec.md` L22, step 3, line 485 and the table at 551: the element type of a `null` is not known, so an `aastore` on a `null`-typed array is refused by the lifter, M3-T1c's approved rule); the header now says so. No verdict was edited to match the tool against the text.

**Item 3 of the STATUS entry ("Needs a human", M3-T4b), done in this round:**
- The four headers derived again from the text (`review/M1-T1a/Refuse.java` `arrays([I[I)I` and `v()V`, `review/M2-T2b/NopCallee.asm` `voidCallee(I)V`, `NopDead.asm` `nopBesideRefused(I)I`): `ACCEPT`, `diff+monitor`, and judged by `evidence --all`: 4,078 methods, 4,078 pass. The three evidence results (`tests/fixtures/expected/evidence`) are stale, as the plan says, and are builder-trusted's step 4 (`evidence --update`), outside my paths.
- The sets brought to the emitter: `M1-S1` and `M2-T6a` (`Reemit.java`, `Reemit2.java`, `Goldens.java`, `M2Goldens.java`: the methods are emitted, the line "Lifted, and not yet modeled" is gone), `M3-T4a` (`Reemit3.java`, `Flow.java`), `M3-T1c` (`Judge.java`: `NotEmitted.Source` instead of `isDeferred()`; the two `Deferred.Funs.lean` goldens; `run.sh`), `M3-T3c` (the headers), `M3-T6` (`attribution.txt`, `Right.evidence.json`, the three probes), `M3-T11` and `M2-T3b` (`own-0.1.0.jar` on the class path, `:frontend:own:jar` in the Gradle call, `reads`).
- The 59 `bound-target` errors of `review/M3-T1c/{Depth.java, Kt.kt, NullIf.java}`: fixed (`fixtures build --with-waiting tests/fixtures/review`: 0 errors).
- The reviewers' loop fixtures of item 2: `bound:` lines on the 22 + 22 (method, compiler) entries of `review/M3-T3a` and `review/M3-T3b` (`AllocAgain`, `Closure#fact`, `JoinLen`, `LoopPass`, `NullFlow`, `OuterSend`, `Assigned`, `Callees`, `Chains`, `OutlineLoop`, `Switches`, `Shapes.kt`).

**Every set alone** (`bash tests/fixtures/review/<set>/run.sh .`, foreground, this tree): 35 of 36 ok; `M3-T6` FAILED on its check 1 only, the three stale evidence results above (the plan's allowed red until step 4). `M3-T6`'s other checks pass.

**Gate of this round** (`make gate`, this tree at `8cebf19` with the verdict commit following; host quiet, probe factor 1.00 throughout; a 4 GB RSS watchdog on `main` processes beside it, which saw at most 9 MB and killed nothing): **FAILED at 385.6 s on `review fixtures: M3-T6`** (the allowed red), the pool then cancelled `M2-T1e`, `M3-S1`, `M3-T4a` and did not start the sets after them or the steps after the pool (`evidence --all`, the determinism check); each of those was run alone, above, and `evidence --all` alone: 4,078 judged, 4,078 pass, 3 results differ (the stale three). Not rerun (one gate).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.3    598.7      0.3
achates fixtures lint                        ok                  0.9    597.7      0.8
achates fixtures build                       ok                  2.0    596.8      1.7
achates fixtures list                        ok                  0.9    594.8      0.8
no forbidden keyword in AchatesExec          ok                  0.0    593.8      0.0
mutation runner self-test                    ok                  2.4    593.8      2.9
make check-promise                           ok                  0.0    591.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    599.0      0.0
review fixtures: M3-T6                       FAILED (1)         63.8    282.2     20.7
gradle build                                 ok                  4.5    597.7      0.7
review fixtures: M1-S1                       ok                 75.3    424.0     32.2     1.00     32.2
review fixtures: M1-T1a                      ok                 41.0    557.2     21.6     1.00     21.6
review fixtures: M1-T1d                      ok                 47.3    306.5     19.9     1.00     19.9
review fixtures: M1-T6                       ok                102.2    459.2     35.5     1.00     35.5
review fixtures: M2-T1a                      ok                 59.4    486.1     29.5     1.00     29.5
review fixtures: M2-T1d                      ok                 70.2    426.3     30.1     1.00     30.1
review fixtures: M2-T1e                      cancelled             -        -        -
review fixtures: M2-T2b                      ok                 73.2    557.8     29.0     1.00     29.0
review fixtures: M2-T3b                      ok                 74.1    430.2     43.0     1.00     43.0
review fixtures: M3-D2spike                  ok                 73.2    355.8     30.8     1.00     30.8
review fixtures: M3-R2                       ok                 71.2    557.5     26.5     1.00     26.5
review fixtures: M3-S1                       cancelled             -        -        -
review fixtures: M3-T11                      ok                 64.7    348.5     17.6     1.00     17.6
review fixtures: M3-T12                      ok                 81.5    356.0     15.7     1.00     15.7
review fixtures: M3-T13a                     ok                 56.3    515.7     18.7     1.00     18.7
review fixtures: M3-T1a                      ok                 49.8    356.6     34.1     1.00     34.1
review fixtures: M3-T3c                      ok                 60.0    484.4     23.3     1.00     23.3
review fixtures: M3-T4a                      cancelled             -        -        -
build of generated code                      ok                 62.3    557.9     24.5
conformance --profile quick                  ok                 13.6    273.8      6.0
diff --profile quick, fixtures + generated   ok                 64.5    495.3     23.3
coverage rule (achates coverage)             ok                  1.7    593.8      1.3
total                                        FAILED            385.6    600.0
```

**Tried, and it did not break:** the snapshot read for something a write changes (none found: every content read goes through `Heap.access`, and the twelve shapes of `Snapshots` and `Moves` agree with the JVM, the moved fresh array read through its old local included); a statement without an entry that runs (the dead reads and stores of `Checks` are text after a certain throw, never reached; the dead arm of `a == null` on a parameter the same); the result order against the write order (`twoWrittenOrder`, `swapParams`); `void` with written parameters in a loop with a `return`; a root written in an outlined block, in a `switch` with fall-through, after a labeled `break`; `respondOn` for `S`/`C`/`[Z`/`[[B`/`[[J` results and written parameters; the program's names against the text's globals and temporaries; the assembler's unnarrowed stores into narrow arrays; kotlinc's `checkNotNullParameter`; determinism (two builds of the set's packages, byte for byte, through the gate's determinism check in earlier runs of the sets and `fixtures lean` twice here).

**Reject rules:** no filed fixture fails against the branch; the 19 Lean goldens changed with the stated reason (the emitter writes the methods of M3; IR and manifest goldens unchanged); `docs/promise/**` untouched; no new `assumes` word (`git diff 8a1d929..HEAD`).

**Outside my paths, recorded in STATUS "Needs a human":** the memory cap of F1 (builder, `frontend/conformance`); the three stale evidence results and the Done lines (builder-trusted, step 4, unchanged).

## Reviewer step after the stop of activation attempt 1 (reviewer, 2026-10-04): findings 1 and 2 closed

The request: `STATUS.md`, "Needs a human", the M3-T4b activation entry, item (1); the evidence is `docs/notes/m3-t4b-activation.md` (sections 2 and 4). The round-1 verdict above stands (`status: approved`); round 2 confirms the activation commit. No product file was touched; every change is under `tests/fixtures/review/` and this file. Working copies and logs: `build/review/act/` (git-ignored).

**The property of this step.** Every header of my sets says what `docs/ownership.md` and `docs/ir-spec.md` say of the method, and every `ACCEPT` part has the evidence the format asks for; the two golden judges of `M2-T6a` and `M3-T4a` read the goldens of the activation tree (992 pairs) as the text does, and pass before and after the activation commit.

### Finding 1: the 62 methods, derived again from the text

Derived by hand from `docs/ownership.md` sections 4 to 6 (the bindings, the uses, the rules) and `docs/ir-spec.md` L29 and 7.1, never from a manifest; the manifests of `review/M3-T3c` check 2 agree with every one. **No header stands against the checker: the 58 headers were the slips**, written in M3-T1a/M3-T1c (before the checker existed) with the lifter's verdict in mind. The headers now say `REJECT`, the code, `evidence: none`, and each file's comment says why. By rule:

| Rule (`docs/ownership.md` 6) | Code | Methods |
|---|---|---|
| `null-elements`, a maybe-null binding `Null ⊔ Ref(p)` used by a `nullcmp`, a heap read, a store, an `alen` or a `return` | `NULL_ELEMENTS` | `M3-T1a/Guards#whileNull`, `MergeLift#nullOne`, `Nulls#{joinOne, nullIndex, mixedSlot, retNull (the stack variable at the areturn is Null ⊔ Ref((A(s)))), loopNull (three lines, three reasons)}`, `Refusals#objFromNull`, `NullShapes#{loopMerge, switchTyped}`, `M3-T1c/NullIf#{loopExitNull, whileNotNull}` (the loop head joins `Ref((P(0)))` and `Null`), `NullTable#{storeNullOneType, flushNullVar}` |
| `null-elements`, a `null` returned or stored into a row | `NULL_ELEMENTS` | `NullShapes#retNull2`, `NullTable#{returnNull, storeNullThenLoadNull (return load a1, a1 Null), aastoreNull, nullUnderDupX2}` |
| `merge-paths`, two paths at a use | `AMBIGUOUS_PATH` | `MergeLift#{same, sameObj, cloneSame, serialSame, loopSame, rowAndArr ((P(1)) ⊔ (P(1), 0)), rowSame}`, `Nulls#{lenJoin, elemJoin, storeJoin}`, `MergeStack#{sameAtJoin, sameLoopStack}`, `Stack#{lenInFlush, lenReadsStack}`, `Kt#elvisChain` (the stack variable of `a ?: b`) |
| both | `AMBIGUOUS_PATH, NULL_ELEMENTS` | `Nulls#switchNull` (`Null`, `a` and `b` meet; section 4: "both are then reported") |
| `params-borrowed`, a parameter's array stored into a row of another parameter | `ALIAS_STORE` | `M3-T1c/Refusals.asm#{aastoreRow, aastoreCube}`: `evidence: monitor`, witness `RefusalsDriver#run` (new in the listing: `new int[1][1]` and `new int[2]`, the call, then two slots of one tree; the same for `[[[J`) |

What I checked that could have made a header stand: `Nulls#lenNull`, `storeNull`, `twoNull`, `reuseName`, `nullThenArr`, `joinTwoNull`, `objNull`, `paramNull`, `NullShapes#loopNull` and `switchNull`, `NullTable#storeNullNoType` bind `Null` alone (usable; the `check.nonnull` makes the rest `⊥`) and stay `ACCEPT`, as the manifests say; `MergeLift#unread` joins two parameters and never uses the join (`assign` is not a use): `ACCEPT`; `Refusals#objFromNullUnused` the same with `Null ⊔ Ref`.

**(b) `Refusals.asm#ldcBeforeCheckNotNull([I)I`:** `UNSUPPORTED_INSN:ldc` alone. `checkNotNull(Ljava/lang/Object;)V` is one of the three callees of L29 with its descriptor, and 7.1 says such a call "gives no `UNKNOWN_EXTERNAL`"; the `ldc` is refused because the instruction after it is not `checkNotNullParameter` or `checkNotNullExpressionValue`. My header listed `UNKNOWN_EXTERNAL` against my own comment in the file (the slip); the set's pin `expected/assembler/Refusals.ir.json` had the lifter's `ldc` alone all along (the set compares documents, not headers).

**(c) `textEntry`, `checkNotNullBare`, `expressionValue`:** `ACCEPT` stands (a `check.nonnull` of a `Ref` binding is a no-op, section 6 `nonnull-params`), and the evidence is had: the listing now carries a class `kotlin/jvm/internal/Intrinsics` with the three static functions, each `ifnonnull L; new NullPointerException; dup; invokespecial <init>; athrow; L: return`, what the pinned stdlib does for a caller (L29: "throws `java.lang.NullPointerException` when it is `null`, and does nothing else that a caller can see"). `fixture-format` section 7 allows several classes in a listing and section 8 any package under `review/`; the differential loads it from the fixture's build output (6.3), where a `kotlinc` fixture has the jar. It changes nothing in the lifter's reading: L29 matches owner, name and descriptor and reads no class, and 7.1 adds no record for them. **Checked on the product:** `fixtures ir --with-waiting` on the listing before and after the class is byte for byte the same document (29 records). The M3-T1c kit's judge takes every static method of a listing as an entry, so the set's pin gains four refused records (the three functions: `UNSUPPORTED_TYPE:Ljava/lang/Object;`, `new`, `invokespecial`, `athrow`; and `RefusalsDriver#run()V`), 40 added lines and none removed. The PLAN §11.8 route (the test writer drops the three methods) is not needed.

**Pins written again** (line numbers move with a header, `docs/reviews/M3-T1a.md` "the goldens carry source lines"; the main tree has no golden of these fixtures yet, the activation writes them): `review/M3-T1a/expected/{javac,ecj}/{MergeLift,Nulls}.ir.json` (only `"line"` values differ) and `review/M3-T1c/expected/{javac,ecj}/NullIf.ir.json` (the same), from the sets' own kits (`Probe`, `Judge`), each compared with the committed pin before the header change (byte for byte) and after. `Guards.java`, `Refusals.java` and `Kt.kt` keep their line counts (a comment shortened, or a `bound:` line for a `reason:` line); the `.asm` listings have no lines (`MergeStack`, `NullShapes`, `NullTable`, `Stack` pins unchanged). `bound:` lines went from every `REJECT` part (fixture-format 9.2: "`bound` with `REJECT` is an error"); `MergeLift`'s file-level bound moved to `unread`.

**Judged:** `bin/achates evidence --all --with-waiting --show 100`: **7,665 methods judged, 7,665 pass, 0 fail** (6,864 differential results read; the 460 results of the waiting fixtures listed as missing, as the activation writes them); on the eleven files alone: 238 judged, 238 pass, the witness of `aastoreRow`/`aastoreCube` run under the monitor, the three `Intrinsics` methods through the differential. `fixtures lint`: 669 valid, 0 errors.

### Finding 2: the readers of `M2-T6a` and `M3-T4a` on 992 goldens

Reproduced on the activation tree (`fixtures golden --update --with-waiting` in this worktree, 3,220 new files, none modified; removed again after the step, `git clean` of the untracked files under `tests/fixtures/expected/`, 532 packages left): the `M2-T6a` judge 290 failures, `Flow goldens` of `M3-T4a` `same 986, different 6, skipped 0, partial 394`, the numbers of the note. Three readings of the text that the readers lacked, all in reviewer tools:

1. **`Linked.java` (M2-T1e's tool, the run set and the linking of 7.1):** `l29(target)`: the three functions of L29 are not callees of the run, add nothing to the run set and give no `UNKNOWN_EXTERNAL`, whether or not the class is on the class path (`docs/ir-spec.md` 7.1, the last sentence, and L29 "The call"). Closes the 96 kotlinc documents (the stdlib is in the class map, so M2's closure reached `Intrinsics#checkNotNullParameter` and four more) and `Refusals.asm#ldcAtTarget` (the second reading had `UNKNOWN_EXTERNAL` for the `invokestatic`). 282 of the 290.
2. **`Reemit2.java` and `Reemit3.java` (the second emitters), a call of an accepted method whose body is M3's:** `docs/naming.md`, "Which methods": "every `call` in a function names a function of the package", and the checker accepts the caller only if the callee has a model. The readers wrote no function for a body of M3 (the M3-T4b set judges those) and threw on a call of one. Now such a method is an *external* of the document: its name from "Names" (the overload count over every record), its result type and its `Unit` parameter are read, the call is written `_root_.<name>` (an external is in no block of the reader's), and its function is not; the caller's block is judged block by block as before. Closes the 5 `EXC` (`OwnCalleeAccepted#lenOfNew(I)I` under javac, ecj, kotlinc; `M3-T1c/Deferred#lenOfNew(I)I` under javac, ecj).
3. **`Reemit2.java` and `Reemit3.java`, `const null`: the `DIFF` on `javac/review/M3-T1a/Refusals#objFromNullUnused(Z[I)I` is the reader's, not the emitter's.** `docs/naming.md`, "Arrays, narrow types and the checker (M3)", the row `assign x (const null)`: `let x := (_root_.Option.none : _root_.JArrayRef T')`, "the type is written, because `Java.isnull` has nothing to infer it from"; the golden has `let o := (_root_.Option.none : _root_.JArrayRef _root_.JInt)  -- line 109` and then `let o := a` for the copy (the row `assign x (load y)` copies it). The readers rendered the constant as an M2 constant; `Reemit.m3Body` did not count a `const null` as a node of M3 (the method has no read of `o`: no `nullcmp`, `alen` or `elem`, so it is the one shape of `const null` a reader of M2 meets). The row is now implemented, and the block is judged in full. **Probe:** a copy of the golden with the type dropped (`let o := _root_.Option.none`) is a `DIFF` for both judges; a copy of `OwnCalleeAccepted` with the callee's name changed in the caller's call (`lenOfNew2`) is a `DIFF` for both (the two plants, `build/review/act/plant`).

The count pins: `M3-T4a/run.sh` wanted `goldens same 532, different 0, skipped 0, partial 0`; it now wants `same <the number of Funs.lean under tests/fixtures/expected/lean>, different 0, skipped 0, partial <n>` with at least 532 packages, so the set passes on the tree before the activation (532, partial 0) and after it (992, partial 400). `M2-T6a/run.sh` already asked for at least 528 goldens; its label says so.

**Judged, activation tree:** the `M2-T6a` judge `992 goldens judged (assembler 46, ecj 323, javac 366, kotlinc 257), 0 missing, 0 JVM runs, 0 failures`; `Flow goldens` `same 992, different 0, skipped 0, partial 400`; then both sets' `run.sh` in full on that tree: `M2-T6a review fixtures: all ok` (19 s wall), `M3-T4a review: all checks pass` (51 s wall). **Tree as the gate sees it today (532 goldens), each set alone, `bash tests/fixtures/review/<set>/run.sh .`, all ok:** `M3-T1a` 47 s, `M3-T1c` 27 s, `M2-T6a` 16 s, `M3-T4a` 45 s, `M2-T1e` 29 s (it compiles `Linked`), `M3-S1` 13 s and `M3-D2spike` 22 s (they compile the `M2-T6a` judge). `M1-S1` compiles none of the changed files. `M3-T3c` and `M3-T6` read the headers of active fixtures only and are unchanged until the activation.

**Not a finding against the product.** The checker's 58 verdicts, the lifter's `ldc` reading and the emitter's `const null` text are the text's; the product's 7.1 adds no record for a listing's own `Intrinsics`. **For the activation session:** expect `evidence --all --update` to exit 0 and write 460 results; the two counts of finding 2 are no longer the allowed red; `M3-T3c` check 3 and `M3-T6` check 1 judge these headers through the pipeline and should pass with them.

## Reviewer step after the stop of activation attempt 2 (reviewer, 2026-10-05): finding 5, the CPU of `review/M3-T4a` and `review/M3-T3a`

**The property.** Decision "M2-plan2" item 5: a set that a gate reads `OVER CAP` keeps every check and the cap stays at 60 CPU s; what the gate part cannot afford goes behind `run.sh --deep`. The two sets read 93.1 and 74.0 CPU s in the activation's gate (`docs/notes/m3-t4b-activation-2.md`, section 4), every check passing, on the tree before and after the activation; earlier gates read them at 23.8 and 25.3 (`docs/reviews/M3-T4a.md`, `docs/reviews/M3-T3a.md` round 3).

**What made them grow: not the work, and not the trees.** Each piece of the two scripts run on its own, in order, with the gate's JVM options (`-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`), host load 1 to 3 (scratch `build/review-probes/capfix/`, git-ignored; CPU = user + sys of bash `time`):

| `M3-T4a` piece | CPU s | `M3-T3a` piece | CPU s |
|---|---|---|---|
| javac of the tools | 2.1 | javac of the kits and `Probe` | 2.6 |
| check 1, `Flow goldens` (532 packages) | 1.7 | one probe JVM (12 files, javac, 24 inputs) | 1.8 |
| check 2, the three `Flow random` runs | 3.1 + 3.9 + 6.6 | the same at 1 input, at 200 inputs | 1.7, 2.0 |
| check 3, `gen`, `javac`, `extract`, `check`, `lean`, `Flow dirs` | 0.3 + 1.0 + 1.1 + 0.8 + 1.5 + 0.6 | nine probes, one after another | 16.9 |
| check 4, the two `Reemit2` runs | 1.9 + 2.8 | | |
| check 5, `-Dalt=jpWhole` | 1.8 | | |
| **sum** | **about 30** | **sum** | **about 20** |

The scripts read 91 and 69 on the same tree in the same hour because each ran its JVMs *at once* (`M3-T4a`: the four `Flow` JVMs of checks 1 and 2 beside check 3; `M3-T3a`: three probe JVMs in check 1, six in check 3), and in this container several JVMs at once account about three times their CPU:

| experiment (the four `Flow` JVMs of checks 1 and 2; the probes of `M3-T3a`) | CPU s | wall s |
|---|---|---|
| four `Flow` JVMs one after another | 15.2 | 13.8 |
| the four at once | **49.4** | 27.2 |
| the four at once, pinned to two cores (`taskset -c 0,1`) | 15.9 | 9.6 |
| the four at once, pinned to one core | 15.5 | 16.1 |
| the four at once with `-XX:ActiveProcessorCount=1` | 17.0 | 10.8 |
| the four at once with `-XX:CICompilerCount=1` | 17.0 | 11.0 |
| one after another beside one neighbouring `Flow` JVM without the flag | 18.1 | 18.0 |
| one after another with the flag beside that neighbour | 16.9 | 21.1 |
| at once with the flag beside that neighbour | 34.7 | 27.2 |
| three probes at once | 18.8 | 10.0 |
| six probes at once; six two at a time | **47.6**; 31.8 | 25.7; 17.1 |
| three probes at once with the flag; six at once with the flag | 5.4; 11.7 | 3.1; 6.5 |
| nine probes one after another with the flag | 16.9 | 15.0 |

The container: four visible cores, `cpu.max 200000 100000` (a quota of two CPUs), and `cpu.stat` with `nr_throttled` in the thousands at a quiet host (2,694 at the end of this step; 186 s throttled when I started). The JVM reads the quota (`-XshowSettings:system`: "Effective CPU Count: 2") and sizes two C1 compiler threads (`CICompilerCount 2`, ergonomic; `UseDynamicNumberOfCompilerThreads`); when several such JVMs exhaust the quota at once, the CPU they are accounted triples, and the single flag `-XX:ActiveProcessorCount=1` (or `CICompilerCount=1`) removes it. `docs/notes/probe.md` (M3-T13c) recorded `nr_throttled 0` and "the 2-CPU quota costs wall time, not CPU time", and `docs/notes/budget3.md` (M2) recorded half the periods throttled: the container's behaviour has moved since M3-T13c, which is when the sets' readings moved (the scripts ran their JVMs at once from their first rounds, and `M3-T3a` as of `7ce4922` reads the same 74 today). I cannot say from inside the container what moved on the host (kernel 6.14.0-37; the container's memory limit reads 10 GB where decision "M2-cores" says 5 GB, so its configuration has been touched). The gate's probe (`javac` and `lean`, one short JVM, 2 CPU s) read factor 1.00 while `M3-T4a` read 93: it does not see this kind of inflation (`probe.md` names the case: "if the probe stays at 1.0 while sets read 2").

**The change (my files only).** Both `run.sh` start every JVM one at a time and with `-XX:ActiveProcessorCount=1`: `M3-T4a` on `java`, `javac -J` and the CLI's JVMs of check 3 (through the `JAVA_OPTS` the script exports, as before); `M3-T3a` on the probe JVMs and its `javac` (its `JAVA_OPTS` export is for `bin/achates --version` only and is unchanged). The `--deep` parts run the same way (at once under the quota they were slower in wall time too). **No check moved behind `--deep`, none dropped, the cap untouched**: the work was never the cost. The `reads` declarations are unchanged: no new path is read, and a set's own files are in its key.

**Measured, alone, in the foreground, the gate's `JAVA_OPTS` exported as `short_jvm` does, host load 5 to 7 from the other containers, `nr_throttled` unchanged during both gate parts:**

| run | wall s | CPU s | result |
|---|---|---|---|
| `M3-T4a/run.sh .` | 32.0 | **34.2** | all checks pass (532 packages on this tree; the activation tree's 992 add about 1.5 CPU s to check 1) |
| `M3-T3a/run.sh .` | 17.0 | **21.5** | 0 failed (12 files under javac and ECJ, the pins, check 2, six faults seen) |
| `M3-T4a/run.sh --deep .` | 186.8 | 238.5 | all checks pass (12,000 random documents, the goldens, the 30 programs, the power and `-Dalt` checks, the text pins) |
| `M3-T3a/run.sh --deep .` | 46.0 | 74.5 | 0 failed (`Intrinsics.kt` under kotlinc byte for byte, 200 inputs, all twelve faults seen) |

**For the architect and the operator** (`STATUS.md`, "Findings"): the other sets of the activation note's table most likely read the same inflation (`M3-T1c` 51.9, `M2-S1` 49.6, `M2-T2a` 38.7, `M3-S1` 35.9 alone: each runs JVMs at once), the probe does not see it, and the gate's own pool runs four steps at once in the same quota. Not mine to change. The verdict of round 1 stands (no product file changed in this step).

## Round 2 request (builder-trusted, 2026-10-05): the activation commit and the fixes since round 1

Requested by builder-trusted, branch `M3-T4b` (worktree `wt/M3-T4b`). `plan/M3-tasks.md`, "M3-T4b", "Amended at M3-T4b-done" (steps 1 to 7, "Round 2"); decision "M3-T4b-done"; for the fixes, decision "M3-T4b-names" and `docs/naming.md` rule 4a. Notes: `docs/notes/m3-t4b-activation-3.md` (this attempt), `docs/notes/m3-t4b-activation-2.md` and `docs/notes/m3-t4b-activation.md` (the two attempts that stopped).

### The range

- **The activation commit:** `b4ce432` (`git diff b4ce432^ b4ce432`), "M3: emit: Done lines of M3-T1c and M3-T4b; the goldens and evidence results of the fixtures they activate; the waiting lines removed". It is the only commit of step 6.
- **Step 1, the merge of `main`:** none. `main` is at `43aed74`, which is the merge base of this branch (`git merge-base HEAD main`, and `git merge-tree --write-tree HEAD main` is clean with nothing new): the merge of `main` at `43aed74` is `f17600e`, made in attempt 1, and `main` has not moved since.
- **Fixes on the branch since round 1 (round 2 also reads these):** `0624a82` (`GoldenDocumentsTest`: a scalar method is accepted, or every reason is `UNKNOWN_EXTERNAL` naming a method of the document that is rejected; the assertion stays strict) and `11eb412` (rule 4a, `lean-constructors.txt`, `LeanNames.constructorSpelling`, the tests, decision "M3-T4b-names"). `git diff 0624a82~1 11eb412` is 10 files, 236 insertions and 17 deletions, in `frontend/{emit,own}`, `docs/naming.md` and `docs/decisions.md`. The deep tier for them ran at `11eb412` (`AFFECTED=1`, by hand, `STATUS.md` "Last deep run": `deepTest` of the five modules ok; 872 methods, 4,410,010 rows, 0 mismatches; the generator step is the person's, after M3-T8). **No trusted path changed after `11eb412`** (`git diff --name-only 11eb412 HEAD` lists no file under `frontend/{ir,lift,structure,own,emit,kotlin}` or `lean/`), so no deep run is owed for this commit.
- **Reviewer commits on the branch since round 1, not mine to confirm:** `024702c` (findings 1 and 2: the 62 headers, the second emitters) and `8bf2aaf` (finding 5: the CPU of `review/M3-T4a` and `review/M3-T3a`).

### The counts of step 4 (the plan's "Check them")

| what | count |
|---|---|
| `git status --porcelain -uall -- tests/fixtures/expected/` before the commit | **3,680 lines, all `??`**; nothing modified, nothing deleted |
| by kind | 460 IR, 460 manifest, 2,300 Lean, 460 evidence (3,220 golden + 460 evidence) |
| (fixture, compiler) pairs | **460** (`review/M3-T6` check 1 counted 460): javac 164, ecj 163, kotlinc 123, assembler 10 |
| per pair, checked key by key | exactly 1 IR, 1 manifest, 5 Lean modules, 1 evidence result: 0 pairs differ |
| `fixtures golden --update` | 992 documents, 992 manifests, 4,960 modules, 3,220 changed (all new) |
| `evidence --all --update` | **exit 0**; 7,665 methods judged, 7,665 pass, 0 pending, 0 fail; 6,864 differential results read; 3,587 methods in the 460 new results |
| the new results | 3,014 `ACCEPT`/`ACCEPTED` with `diff+monitor` pass; 515 `REJECT`/`REJECTED` with no evidence (`none`); 58 `REJECT`/`REJECTED` with the monitor's witness passing (the sharing refusals) |
| the new manifests | 3,598 methods: 3,021 `ACCEPTED`, 577 `REJECTED` (reason codes: `AMBIGUOUS_PATH` 183, `NULL_ELEMENTS` 179, `UNSUPPORTED_INSN` 118, `UNKNOWN_EXTERNAL` 71, `FLOAT` 43, `ALIAS_STORE` 30, `ALIAS_RETURN` 28, `UNSUPPORTED_TYPE` 18, `IRREDUCIBLE_CFG` 7) |
| after the files were written | `fixtures golden`: 992 equal in each of the three kinds, 0 failures; `evidence --all`: 992 results equal, exit 0; `fixtures lint`: 669 valid, **0 waiting parts** |
| `STATUS.md` in the commit | the two Done lines added, the 154 waiting lines and the 7 comments that head them removed (the heading and the form comment stay), nothing else |
| the commit | 3,680 files added, 1 changed (`STATUS.md`), none deleted |

The 11 methods that a new manifest lists and no new evidence result judges (3,598 against 3,587) are methods without a header (helpers of a fixture); `evidence --all` agrees with every header, which is what the gate's `evidence --all` step reads.

### The gate (step 5): once, in the foreground, `make gate` on the tree of `b4ce432` before it was committed (log `build/gate-logs/m3-t4b-activation-attempt3-gate.txt`)

**Green: `total ok 493.4 s` of 600.** No step failed, no step over its budget, **no `OVER CAP`** (the reviewer's `8bf2aaf` brought `review/M3-T4a` and `review/M3-T3a` under the cap), nothing cancelled, so no step was run alone. No set is red, so **no allowed red** is to be brought to the active state: `review/M3-T6` and `review/M3-D2spike`, the two the plan names, pass on the activation tree. Probe factors 3.2 to 3.97 from 52 s to 250 s (other containers), 1.00 from 314 s on.

| step | result | s | CPU s (factor) |
|---|---|---|---|
| `golden IR and Lean of the fixtures` | ok | 23.9 | 11.7 |
| `make check-roles` | ok | 11.0 | 2.5 |
| `review fixtures: M1-S1` | ok | 220.6 | 133.9 (3.20; judged 41.8) |
| `M1-S2`, `M2-S1`, `M2-T6a` | ok | 20.2, 27.9, 25.0 | 13.8, 16.6, 16.5 |
| `M3-D2spike` | ok | 76.7 | 37.1 |
| `M3-S1` | ok | 32.6 | 19.1 |
| `M3-T12` | ok | 268.7 | 38.1 |
| `M3-T1c`, `M3-T3a`, `M3-T3b`, `M3-T3c` | ok | 38.4, 57.1, 78.2, 67.0 | 24.7, 22.9, 34.0, 26.3 |
| `M3-T4a` | ok | 111.7 | **36.6** (was 93.1 in attempt 2) |
| `M3-T6` | ok | 205.2 | 81.3 (3.20; judged 25.4) |
| `build of generated code` | ok | 241.0 | 66.2 |
| `conformance --profile quick` | ok | 10.8 | 6.2 |
| `determinism check (extract, lean twice, cmp)` | ok | 58.3 | 20.4 |
| `diff --profile quick, fixtures + generated` | ok | 93.3 | 33.2 (7,719 methods pass, 0 fail, 0 not modeled, 1,696,322 rows, 0 mismatches) |
| `evidence --all` | ok | 34.2 | 25.6 (992 equal, 7,665 pass) |
| `coverage rule` | ok | 4.9 | 3.3 (594 of 594) |

Ok and memoized (the same inputs passed before on this tree): `gradle build` (it passed unmemoized on the activation tree in attempt 2, 15.1 s, with `GoldenDocumentsTest` and the 94 emit tests; no trusted file changed since), and 24 review sets (`M0-T3b M0-T4 M0-T5 M0-T6 M1-T1a M1-T1d M1-T2 M1-T3 M1-T4b M1-T6 M2-T1a M2-T1c M2-T1d M2-T1e M2-T2a M2-T2b M2-T3a M2-T3b M3-R2 M3-T11 M3-T13a M3-T16b M3-T1a M3-T2`); 13 sets ran in full. The other steps (lint, build, list, keywords, mutation self-test, `check-promise`, `lake build`) are ok.

### What round 2 confirms (the plan's list)

1. **The commit adds files and changes no golden or result that existed:** `git diff --name-status b4ce432^ b4ce432` is 3,680 `A` and one `M` (`STATUS.md`), no `D`.
2. **The names and counts match the newly active pairs:** the table above; the list of pairs is `git diff --name-only --diff-filter=A b4ce432^ b4ce432 -- tests/fixtures/expected/ir` (460 lines), and each of them has the other three kinds.
3. **The goldens are the approved code's output:** the gate's `golden IR and Lean of the fixtures` and `determinism check` steps pass on the tree, and every set that derives goldens on its own ran on the new ones and passed (`M3-T3c` writes the manifests again from the IR goldens; `M2-T6a` and `M3-T4a` read all 992 Lean goldens with the second emitters; `M3-T6` check 1 counts 460 pairs with a result).
4. **Each evidence result follows its fixture's header:** `evidence --all` exits 0 on 7,665 methods and `fixtures lint` is clean; the 58 `REJECT` results with `monitor` evidence are the sharing refusals (`ALIAS_STORE` 30 and `ALIAS_RETURN` 28, `docs/fixture-format.md` section 6: the monitor's witness shows the sharing); the 515 with `none` are refusals that need no run.
5. **Any set that was allowed to be red is brought to the active state:** none is red.

Not in this round: no new emitter code (round 1), no change to a fixture, no `docs/promise/**` file, no `assumes` word.

## Review, round 2 (reviewer, 2026-10-05): approved

Range read: `b4ce432` (the activation commit), the two fixes `0624a82` and `11eb412`, and the request at `4b76580`. `main` is at `43aed74`, the merge base; nothing merged since.

**The property.** The activation commit adds exactly the goldens (IR, manifest, five Lean modules) and the evidence result of every (fixture, compiler) pair that the Done lines of M3-T1c and M3-T4b activate; each file is what the approved code writes for the fixture's source, and each result follows the fixture's header; nothing that existed changes, no fixture, no product code.

**What I confirmed, in the plan's order.**

1. *Adds only.* `git diff --name-status b4ce432^ b4ce432`: 3,680 `A`, 1 `M` (`STATUS.md`), 0 `D`. In `STATUS.md`, 161 lines removed: the 154 waiting lines (each names the seven pipeline tasks) and the 7 comments that head them; 3 added: the two Done lines and the attempt-3 line under "Tasks in progress" (the request says "nothing else": the claim line is the third addition, as the plan's "Claim it" wants).
2. *Names and counts.* The 460 IR goldens are 460 pairs (javac 164, ecj 163, kotlinc 123, assembler 10), each with exactly one manifest, five modules and one result (0 pairs off, key by key). Every pair lies under a removed waiting line; the three waiting lines with no pair (`review/M3-T2/`, `M3-T3c/`, `M3-T16b/`) name directories without a fixture file. `fixtures list --json`: 669 fixtures, all active, 992 (fixture, compiler) pairs, 992 IR goldens on disk, none missing and none without an active fixture; 532 were there before, so the 460 are the newly active ones and nothing else. javac 164 against ecj 163: `java/pitfall/PitNullFirst` is javac only (decision "M3-T1c-nullcmp"). `fixtures lint`: 669 valid, 0 waiting parts.
3. *The approved code's output.* `bin/achates fixtures golden` at `4b76580`: 992 documents, 992 manifests, 4,960 modules equal, 0 failures. Then a second route, the reviewers' judges on the source of every new pair (`tests/fixtures/review/M3-T4b/round2/`, its README): the `M3-T1c` judge (the product lifter without the closure, the kit's two lifters, the kit's interpreter against the JVM) wrote 449 of the 460 IR goldens byte for byte; the 11 others differ only by what the text says: 9 by the driver's `run`, which the judge lifts and the pipeline leaves out (a witness is no entry, `docs/fixture-format.md` sections 4 and 8), `review/M3-T1a/Intrinsics.kt` by the closure's record `kotlin.UByteArray#getSize-impl([B)I` (ir-spec 7.1), `review/M3-T1c/Refusals.asm` by the driver and the listing's `kotlin/jvm/internal/Intrinsics` class (L29: not callees of the run). The two kit lifters agreed with the product on every file of a new pair; the three `FAIL` lines are old or headerless files (Lift2 on M2's `tricky/SwitchDense`; `review/M3-T3b/Overload` and `PlainNest`, whose refusals are that set's pins). The `M3-T3b` judge (the product checker on the kit's documents, `OwnModel` against the JVM, every manifest member computed again from the IR) on the same files: 2,826 `ACCEPT` lines with `lean`, `reads`, `writes`, `returns`, `callees`, `assumes` and `hazards` equal to the manifest golden's, 344 `REJECT` lines with equal reasons (code, detail, line), 158 lifter refusals with equal codes; 0 off. Its own disagreements are the kit's (an `int`-only value model: narrowing, `char`, `boolean`, `long` and multi-dimensional results; a keyword list without `at` and `prefix`, both in `lean-reserved.txt`), listed in the README.
4. *Each result follows its header.* Derived again, apart from `achates evidence`: the parts of `fixtures list --json` against each manifest and result under the rules of section 3.2 (the set of codes equal; a bare code takes any details; a detail listed must occur and no other): 3,587 judged entries, 0 off; every result's `verdict` matches its `manifest` status and its `reasons` are the manifest's; the evidence kinds are those of 6.1 and 6.2: 3,014 `diff+monitor` (every `ACCEPT`), 58 `monitor` (the 30 `ALIAS_STORE` and 28 `ALIAS_RETURN`), 515 `none`; every status `pass`, none `pending`. The `assumes` words of the 3,021 accepted entries are `clinit_ok`, `no_stack_overflow`, `no_oom`, `nonnull(p)`, `unshared(p)`, `in_range(p)`, `disjoint(p, q)`: all in `docs/promise/assumptions.md` and in the 532 goldens of before; no word is new. The 302 `bound:` lines of the new parts have `lo < hi`.
5. *Allowed red.* None: the request's gate table has no red set and no step run alone, so nothing is to be brought to the active state. I ran no gate.

**The 11 manifest methods without a result** (3,598 against 3,587) are exactly the closure's callees of judged methods (ir-spec 7.1), none of them a method a header could be asked to judge: `review/M3-T1c/Shapes.asm`'s seven helpers that its twelve listed methods call (`arr`, `num`, `takes` `ACCEPTED`; `dbl`, `flt` `FLOAT`; `obj`, `rows` `UNSUPPORTED_TYPE`); `h(I)I` in the three `OwnCalleeAfterNpe` files (`ACCEPTED`, the callee of `afterNpeGood`); and `kotlin.UByteArray#getSize-impl([B)I` in `review/M3-T1a/Intrinsics.kt` (`ACCEPTED`: a static method with code, declared in the class the instruction names, on the class path, so 7.1 gives it a record, and the lifted body is `check.nonnull; return alen`, emitted and registered in the fixture's package; `ub-*` is refused `UNKNOWN_EXTERNAL` naming it because the descriptor has an array, L19, as the header says). With method parts exactly the listed methods are judged (section 4), so none of the 11 should have a result; the entries of a document are the judged methods plus the closure (M2's `KtIfExpression` shows an unlisted, uncalled `blockArms` left out). One observation for the architect, not a finding: a method of the Kotlin standard library now has its body modeled in a committed golden; `docs/promise/licenses.md` calls the Kotlin standard library the platform.

**The two fixes.** `0624a82` changes a test only. `11eb412` (rule 4a): the diff is one spelling point in `LeanNames` through which every parameter and local passes, so binders, loop-function parameters, snapshot binders and call sites agree. Probe (`build/review-probes/r2/names`, through `achates extract`, `check`, `lean` and `lake build`): loop-carried locals `none`, `some`, `ofFin`, a literal `j_none_` beside `none` (`j_none_` and `j_none__`), array parameters `cons` and `nil`, a written array named `none` with its snapshot, `boolean` parameters `some` and `none`, `long` parameters `nil`, `cons`, `mk`, and the look-alikes `unit`, `ok`, `error`, `inl`, `zero`, `succ`, `None`, `none_`, `j_none`, written as they are: six methods accepted, the package builds with no warning, and `look`, `loopNames` and `bools` answer 32, 22 and `true` as the JVM does.

**Not confirmed by me:** the gate table and the deep run are the builder's records. Nothing in the range touches `docs/promise/**`, no fixture changed, no golden that existed changed.

**Filed:** `tests/fixtures/review/M3-T4b/round2/` (the drivers and comparers above, with the kit's gaps). No fixture of this round fails; the set stays without a `run.sh` (judged by the pipeline), and the round-2 drivers are not in the gate (about 40 CPU minutes).

## Set change (2026-10-10, M5-deeprow-f1): the bound on `Checks#sizeFromElem`

Decision "M5-deeprow" and `plan/M5-tasks.md`, "M5-deeprow-f1", step 2: `Checks.java`'s part `sizeFromElem([II)I` gains
`// bound: elem(a) in -2..40`, the element range that the new `elem(p)` target gives an array parameter (`docs/fixture-format.md` 9.2).
Without it the deep profile draws counts from the whole `int` range, and some rows ask the JVM for more than `-Xmx512m` holds
(`fail: out-of-memory`) and the model for more than it holds from 2^26 (a crash). The range keeps every behaviour that the file's
comment names for the method (the index `i` stays unbounded, so an index out of range before the count is read stays). One blank
line after `package review;` went with it, so the class stays on line 41: the IR, manifest and Lean goldens of the file are equal
(`fixtures golden`: 2, 2 and 10 equal), and so are its 14 stored evidence results. Deep: pass, 5,060 rows under javac and ECJ.
`review/M5-deeprow-f1`'s check 3 judges the file's bounds and rows in every gate. The record is `docs/reviews/M5-deeprow-f1.md`.
