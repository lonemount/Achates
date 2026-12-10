# M5-F3b-f2, round 2: an `internal-failure` under a mutant (architect, 2026-10-12)

Evidence for decision "M5-F3b-f2, round 2". The code read at `f3f52559` (main `bb6e4c85` merged; its trusted trees are `c1-trusted-b`'s). The record is `docs/runs/M5-mutation.json` (M5-T6a, on `7d66e1cb`). The census is `docs/notes/m5-f3b-f3.md`, section 2. No probe of the plant: the builder's focused run (`docs/notes/m5-f3b-f2-data/repair-cf2.log`) is the measurement. One run of the runner's self-test in its isolated form, to check the line named below.

## 1. How `lift-cf2-name-only` reaches L12 on today's trees

The patch keys CF2's set of members by the name alone (`ClassFiles.Checks.members`: `new Member(member.name(), "")`). `java/lang/Object` declares `wait()V`, `wait(J)V` and `wait(JI)V`.

1. `JvmVerifier.link` reads G0's measurement before any link it does not decide by the JVM's choice (`measurementProblem()`, once per JVM, `Self`).
2. The measurement builds a verifier over two canaries of the tool's own, `achates.lift.canary.Broken` and `Sound`, which extend `Object`, and links `Broken` (`measureProblem`, `execute`).
3. The scratch loader computes P before it defines a class, over its supertypes, image supertypes included (`docs/ir-spec.md`, Link(T): "The loader's work W"). `paths` asks `World.known("java/lang/Object")`, which reads the image's bytes through `ClassFiles.parse` (`World.jdkFile`).
4. The planted CF2 refuses those bytes: a decided `LiftFailure` (L1, `Malformed`). `jdkFile` gives no answer, as CF3 says of an image class that fails (L21, decided). `World.classFile` finds no `Object` on the canaries' class path. `paths` throws "the image class cannot be read for P", a decided `LiftFailure`.
5. `Scratch.loadClass` turns every `LiftFailure` into `IllegalStateException("the reader failed during a link", failure)`. The census files it under "decided into unchecked, the conservative way". `classify(LOAD, …)` gives `TOOL`, since it is neither `ClassNotFoundException` nor a `LinkageError`.
6. `measureProblem` reads `TOOL` for `Broken`: "the JVM's check class failed for another reason than the verifier", `Problem.crash` (L17).
7. Every later link in that JVM is `TOOL` with that problem. `fail` builds `LiftFailure.internal` (L15). The CLI writes `internal-failure`, and the runner reads a harness error.

So under the plant, every method that reaches L12 fails in the crash form, whatever its fixture. A unit whose analysed classes hold an overload stops earlier, at the index, with CF2's decided failure.

The builder's dump shows step 6's message first, at `assembler/java/spec/ArrStoreNarrow.error`, `boolStore(I)I`. f3's reviewer saw the same root in `review/M5-F3b`'s `cf-nest55` row: "the deepest cause is now the reader's failure in G4's P (`JvmVerifier.paths`)" (`docs/reviews/M5-F3b-f3.md`, "The sweep").

**Why M5-T6a recorded a catch.** M5-T6a ran on `7d66e1cb`, before `Merge M5-T1-f1` (`7e38beba`). Its L12 did not read the image through the shared reader, so the plant showed only at the index. There CF2 is decided: "`OwnCtorFreshField#*`: the class file cannot be read: CF2: duplicate method `<init>:(II)V`", 603 changed parts. From `7e38beba` on, G0's measurement fails under the plant. Round 1's probe r3 saw `JvmVerifier$MeasurementFailure` first, read then as F1. f3 gave that failure the crash form.

**What the plant can do.** It refuses every class file that CF2 refuses, and more. It admits none that CF2 refuses. So no output can differ from the control's except by a failure: CF2's decided one, or the crash form at L12. No fixture avoids the crash form, because the measurement links the tool's own canaries before the first link of any fixture, in every JVM that lifts.

## 2. M5-T6a's 212 catches, by the line that made each

From `docs/runs/M5-mutation.json`: each caught entry's attempts and `detail`, read against the census.

| component | caught | by oracle | by error | the error lines, and their site on main | `internal()` on main |
|---|---|---|---|---|---|
| runtime | 105 | 99 | 6 | the proof suites' failures (`AchatesProof/Array.lean`, `Runtime.lean`): no part line | 0 |
| jdk | 26 | 26 | 0 | — | 0 |
| lift | 26 | 16 | 10 | 9 "the lifted document is invalid (a bug of the lifter): V-…" (L7, `Lifter.validate`: the validator's errors, decided); 1 "the class file cannot be read: CF2" (L1, `Malformed`, decided) | 0 |
| structure | 6 | 6 | 0 | — | 0 |
| own | 30 | 28 | 2 | `internal-error` from the emitter's `internal:` checks (`Flow.refuseFrozenWrite`, `Heap.<init>`): rethrown unwrapped, not one of the four types (census, "Rethrown unwrapped"); R2's F2 | 0 |
| emit | 13 | 9 | 4 | the differential's own per-method results (rows and methods named in the detail): no part line | 0 |
| ir | 6 | 3 | 3 | V-SWITCH-1, V-NN-1, V-DIV-1 through L7 (decided) | 0 |
| **all** | **212** | **187** | **25** | | **0** |

So no catch on record was made through a line that is `internal()` on main. One moves anyway: `lift-cf2-name-only`, by section 1's path, which is M5-T1-f1's and not f3's reading of its line. On the record otherwise unchanged, that gives 211 of 242, 87.19 %, where it read 87.60 %. At least 90 % is 218 of 242.

Who else is in the class is known only by a run: the whole of step 3, or a `--check-patches` over every `java-patch` entry. The record cannot show it, because it keeps one evidence line per entry. The CF family on the record: `lift-cf2-name-only` was its only catch. The other seven (`lift-cf1-compare-decoded-only`, `lift-cf1-unused-entries-skipped`, `lift-cf2-off`, `lift-cf3-checks-used-classes-only`, `lift-cf4-off`, `lift-cf4-nesthost-threshold-56`, `lift-cf4-code-attributes-unchecked`) are `not applicable`. `lift-cf4-nesthost-threshold-56` is the only other entry that refuses more. The image's class files are at version 65, so it does not touch them.

## 3. The preflight's eight entries

`--one-per-path` takes the first entry of each (kind, component) in catalog order (`RunCatalog.onePerPath`; computed from `mutation/catalog.toml`):

| kind, component | entry |
|---|---|
| replace-def, runtime | `rt-ishl-mask6` |
| ir-rewrite, structure | `ir-break-outer` |
| lean-rewrite, emit | `lean-exit-tag-swap` |
| java-patch, lift | `lift-drop-check-index` |
| java-patch, own | `own-off-alias-store-params-borrowed` |
| java-patch, emit | `emit-tuple-drop-this` |
| replace-def, jdk | `rt-jdk-abs-i-saturate` |
| java-patch, ir | `ir-reader-long-const-wraps-32` |

`lift-cf2-name-only` is not among them. All eight passed the builder's run on `89671f6d` (lift: changed 618, through V-IDX-1, a decided line).

## 4. The runner's exits, read in the code

- `checkPatch` and `onePatch` (`RunCatalog`): when the dump holds a part `internal-failure`, `dumpFailures` returns "harness error: <part>:1: <line>". The entry's verdict is `harness error`, with `changed` already counted.
- `checkPlanting` prints `FAILED` for every verdict other than `caught`, `survived` and `not applicable`, and exits 2.
- The long run continues past such an entry. Its last line returns 2 when any verdict is `harness error`.
- A control's dump with one stops the run (`dumpFailures(…, true)`).
- `java --class-path <a new empty directory> mutation/RunCatalog.java --self-test`, under `env -i` with only the JDK's `bin` on `PATH`: exit 0, "RunCatalog self-test: all checks pass" (this session, about 8 s).
