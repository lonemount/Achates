status: reviewed, round 3 (promise package v1 as revised by M3-T9d: findings for the person; the reviewer neither approves nor rejects)

# Promise package v1, round 3: the reviewer's reading of the second revision

**Reviewer**, 2026-10-03, on branch `M3-T9d` at `db82aa2`, as the promise-package section of `agents/reviewer.md` and the M3-T9d section of `plan/M3-tasks.md` say. The package is the four drafts `docs/promise/soundness.md`, `assumptions.md`, `same-behavior.md` and `licenses.md` (`proof-templates.md` is unchanged, M8's skeleton). Read with them: `git diff 272b726..db82aa2 -- docs/promise/` (M3-T9c's tip with `main` merged, to this branch's commit), `docs/notes/promise-v1-revision.md` section 4 (which quotes the second opinion's round-2 findings S2 and S20 to S24; I did not open `docs/reviews/promise-v1-second*.md`), my rounds 1 and 2 (`docs/reviews/promise-v1.md`, `promise-v1-r2.md`), decision "M3-T9d", "Carried from M3-T9d" in `plan/M4.md` to `plan/M7.md`, PLAN §6, §13 and §11.6 to §11.8, `docs/ir-spec.md` L12 and L19 and `docs/notes/lift.md` ("The JVM's verifier first"), `docs/fixture-format.md` sections 6.3 and 8, `frontend/ir` (`IrReader`, `JsonTree`, `IrWriter`) and `frontend/cli/.../LeanCommand.java` for how the IR document travels between stages, `gradle/libs.versions.toml`, `ops/merge` step 4, and the JVMS (§4.10.1.2, §5.4.3, §5.5, §5.7) and JLS (§12.8, §17.4.5). There is no builder session to read.

As in rounds 1 and 2: the code-review rule about `docs/promise/**` does not apply, and no fixture is filed, since nothing below is a claim about the tool's behaviour today. No probe was needed this round: the two new findings are a reading of the code on this branch (N7) and of a file layout (N8), and the text says where each is checked.

## 1. The property, unchanged

Take any method whose manifest says `ACCEPTED` and any execution of it that satisfies the manifest's `assumes` list A together with the standing conditions of `assumptions.md` section 3. The package must define "satisfies A" and "agree" so that, on every such execution, the three bullets of PLAN §13 are true of the JVM's activation and the generated Lean function, and so that no execution on which no model of the method could be right is left inside A. Every word must be one the checker can list from the signature and the facts of `assumptions.md` section 4, and every comparison must be one `docs/value-format.md` can implement.

## 2. The revision as a whole

- **Every round-2 finding is closed**, each as the revision note says (section 3 below). N1 and N3 are closed by definitions, as I asked: a write from outside is *ordered with the activation* by happens-before, and an execution ends or takes infinitely many steps. Both are stated once, in `assumptions.md` section 1, and used from the words and from `soundness.md` and `same-behavior.md` without being restated differently anywhere.
- **The claim is still PLAN §13 word for word.** `soundness.md` 3.1 lists where A is narrower, now with `clinit_ok`'s erroneous class and the classes that linking loads, and where it is wider (M6). No `assumes` word was added, removed or renamed; `clinit_ok`, `unshared`, `extracted_constants` and `closed_world` changed in meaning, as the note says and as the person asked. The manifest of any M3 method is unchanged by this round: the three words it lists are listed on the same terms.
- **The revision opened no gap in the claim.** I looked for an execution inside A on which the claim is false with no bug anywhere (section 7). The two new findings are elsewhere: the trusted base's list of libraries (N7, `soundness.md` 6.4) and the covering files of a jar (N8, `licenses.md`). N7 is the one that touches soundness, and it is a naming gap, not a wrong sentence: a library on the path that no part of the package names.
- **The S20 and S21 changes** (the second opinion's, quoted in the note's 4.2) hold under the programs I tried: `clinit_ok`'s three cases cover a class erroneous before the entry, during the activation, and in another thread, and leave a class that the activation never needs out of the condition; the linking bullet puts a missing or changed `Derived` outside A while a `VerifyError` under L12's own classes stays inside, which is the direction a counterexample needs.
- The diff touches nothing beyond what `docs/notes/promise-v1-revision.md` section 4 lists. `proof-templates.md` is unchanged.

## 3. Each round-2 finding

| # | Round 2 | Closed? | Where I checked | Remark |
|---|---|---|---|---|
| N1 | `extracted_constants` is anchored, and nothing excludes another writer of the constant's objects | **Yes.** Part 3, "No other writer": every write from outside to f or to what f reaches is ordered with the activation. "A write from outside" and "ordered with the activation" are terms of section 1, by happens-before (JLS §17.4.5); the false sentence now says that parts 2 and 3 leave the activation's own code as the one writer; section 5 says the run is on one thread and that an accepted method cannot start one | `assumptions.md` 1, 2 (row, part 3, "Why the word is anchored"), 5; `soundness.md` 3.1, 7; `plan/M5.md` | P1 of round 2 (`T[0] = 5` from a thread with no happens-before edge to the call) is now outside A: the write is neither before the entry nor after the last action. Stated in the memory model's order rather than in time, it also excludes a racing write that ran *before* the call, which the `d(a) = a[0] - a[0]` example under `unshared` point 3 shows is right |
| N2 | A method that Achates did not read may resolve its class and not its method | **Yes, a little wider.** Standing condition 2 has a "Resolution" bullet for the fields and methods of a class that Achates did not read (JVMS §5.4.3.2 to §5.4.3.4), with the Kotlin 1.4 example; a member of an analysed class is said to stay inside A, so a wrong L19 link stays a counterexample | `assumptions.md` 3; `soundness.md` 3.1; `plan/M5.md`, `plan/M6.md` | Fields are right to include: a lifted `getstatic` of `kotlin.Unit.INSTANCE` (M5) is the same gap one step over |
| N3 | An execution that the JVM's exit cuts short is inside A, "diverges", and the model returns | **Yes.** An execution is taken until the activation returns or throws; one that does neither takes infinitely many steps on its thread and diverges; a run that stops after finitely many steps (exit, kill, a debugger, the scheduler, waiting forever) is not an execution. The three ways of ending are exhaustive again, and `same-behavior.md` 1 and `soundness.md` 3.3, 4 and 7 say the same | `assumptions.md` 1 ("Execution", "A run that stops short"); `same-behavior.md` 1; `soundness.md` 3.3, 4, 7 | Counting steps rather than time (the note credits the second opinion) is the right unit: it makes a thread that waits forever a stopped run, which the `clinit_ok` "Waiting" bullet then also fails, so that case is doubly outside A |
| N4 | `closed_world`'s "extends or implements" should be transitive | **Yes.** "Is a subclass of a class, or implements an interface, directly or not"; the `class C extends A` example is in the text and `C` is excluded, with the model's reading of `C` left to M6 as a promise change | `assumptions.md` 2 (row, `closed_world`); `plan/M4.md`, `plan/M6.md` | — |
| N5 | `licenses.md` rule 3: `COPYRIGHT` and `NOTICE` | **Yes.** Rule 3 reads `COPYRIGHT` and `NOTICE` files beside READMEs, in any case and with any extension; the name decides what a license file is, so `LICENSE.header` is one that matches no entry; section 4 logs the file that decided a skip | `licenses.md` 2, 4; `plan/M7.md` | N8 below is the jar-shaped remainder of the same question |
| N6 | "No model throws an `Error`" must bind the JDK models | **Yes.** `assumptions.md` 5: from M5 no JDK model throws one; a JDK method that can throw an `Error` on the pinned JDK, other than the two that `no_stack_overflow` and `no_oom` exclude, gets no JDK model; `plan/M5.md` task 2 carries it | `assumptions.md` 5; `plan/M5.md`; PLAN D11 (`d61b4fe`) | — |

Round 2's three notes are where the revision note says: the module clause in `plan/M7.md` (libraries run from the class path), the monitor's rule (3) against item 4(b) in the monitor row of `soundness.md` 7 and in `plan/M5.md`, and the `null` inside a constant in `plan/M5.md`. Round 2's section 6 (promises the checks cannot test) is the new paragraph "What no run exercises" in `soundness.md` 7.

## 4. New findings, from the revised text

Ranked. Each says where the text is, what is wrong, a scenario, and the smallest change that closes it.

### N7. `soundness.md` 6.4 names `frontend/ir`, and not the JSON library its reader is built on

**Where.** `soundness.md` 6.4, the first row of the table ("The IR's records, its JSON reader and writer, and its validator | `frontend/ir`"), and 6.1, where PLAN's list names ASM as a library trusted "for reading a class file as the JVM reads it".

**What is wrong.** On this branch the IR document goes to disk between stages and comes back through `IrReader.read` (`frontend/cli/.../LeanCommand.java`, line 91), which builds its tree with Jackson's streaming parser (`frontend/ir/.../JsonTree.java`, imports of `com.fasterxml.jackson.core`; `jackson-core` 2.22.3 in `gradle/libs.versions.toml`, listed in PLAN §6 under "Test and CLI libraries"). `IrWriter` is hand-written, so the writer is `frontend/ir`'s alone, but every string, number and token that the emitter sees is what Jackson tokenized. `JsonTree` checks the decoding and the numbers again, which is a defence, not a replacement: the tokenizer's reading of a string escape or a token boundary is Jackson's. So a library sits on the path between the class files and the function, in the same position as ASM, and no row of 6.1 or 6.4 names it. Section 6 says that "adding to the trusted base" is a change to the package; a library the base already rests on should be in the list before v1 is approved, so that the lock covers it.

The same shape returns in M6: `frontend/kotlin` (6.1, "The Kotlin metadata reader") reads the `nullable` and `unsigned` flags through the pinned `kotlin-metadata` library (`gradle/libs.versions.toml`, checked by `make bootstrap`), which is to D12's flags what ASM is to the class file.

**Scenario.** A method whose IR names an exception class or a method with a non-ASCII or escaped character (M2-F10's `größe`, or a class name that `IrWriter` writes with a `\u` escape). If `jackson-core` at the pinned version read the escape wrongly, `achates lean` would write `throw` of another class name, or the model of another method, than `achates extract` wrote; the four parts of 6.4 and the nine of 6.1 are all correct, and the claim is false. For the project's programs the Lean goldens would show it; for a user's method, as 6.4 says, nothing does.

**What closes it.** One row in 6.4's table, or a clause in the first row: "and Jackson's streaming parser (`jackson-core`, the pinned 2.x), which tokenizes the document's text for the reader: a library, as ASM is, trusted for reading the text as `IrWriter` wrote it". And in 6.1's row for the Kotlin metadata reader, from M6: "through the pinned `kotlin-metadata`". If the person makes P1 (§13's trusted line), `jackson-core` belongs there beside ASM. `versions.toml` or the catalog pins both already; nothing to build.

### N8. `licenses.md`: a license file below `META-INF/` in a jar covers nothing and is read by no rule

**Where.** `licenses.md` 2, "A class file in a jar": the covering files "are those at the jar's root and in its `META-INF/` directory, and no others"; rule 3's places in a jar: "at its root or in its `META-INF/`", `META-INF/MANIFEST.MF` and the `pom.xml` files under `META-INF/maven/`.

**What is wrong.** Jars that bundle (shade) other libraries' classes keep those libraries' license texts one level down: `META-INF/license/LICENSE.<dep>.txt` (Netty's layout), `META-INF/licenses/<dep>/LICENSE`, `META-INF/third-party/`. Under the text as written such a file is in no covering set and in no place of rule 3. The jar's own `META-INF/LICENSE` covers every class file, the shaded ones included, and nothing contradicts it unless the jar also ships a `NOTICE` that names the other license. (Stated from the layouts; I had no dependency cache to open a jar from in this worktree.)

**Scenario.** A library jar with `META-INF/LICENSE` (MIT), no `NOTICE`, a `META-INF/maven/.../pom.xml` whose `<licenses>` says MIT, and `shaded/foo/*.class` whose license is the GPL-2.0 text in `META-INF/licenses/foo/LICENSE`. Rule 1: every class file is covered (by the MIT file). Rule 2: MIT matches. Rule 3: nothing named contradicts. The jar is taken, and the GPL class files are evaluated as part of the M7 corpus.

**What closes it.** "those at the jar's root and anywhere below `META-INF/`" for the covering files, and the same for rule 3's `README`, `COPYRIGHT` and `NOTICE` in a jar. Then rule 4 applies the files together (`A AND B`): two listed licenses still take the jar, and a GPL one skips it. That is the conservative side, and the matcher's log (section 4) says which file decided it.

### Notes, not findings

- **The linking bullet and the Kotlin standard library.** Standing condition 1's "The classes that linking loads" requires each class the verifier loads to be the JDK's or to have "the same bytes as the class file of that name on the class path given to Achates". The Kotlin standard library is on that class path (L12 links against it), and verifying a Kotlin class routinely loads its classes for an assignability check. So a Kotlin library run on any standard library whose bytes differ from the one Achates read is outside A as soon as linking loads one of its classes, while standing condition 2's "Resolution" bullet reads as if another version that resolves and behaves alike were inside. Both are sound, and the first is the stronger; the person may want condition 1 to say "the pinned Kotlin standard library" plainly, or condition 2 to say that it speaks of the JDK's and the standard library's members only where condition 1 leaves a run inside.
- **"Steps".** "Takes infinitely many steps on the activation's thread" uses a unit the JVMS does not define. A reader will take a step to be an instruction of the thread's current frame, or an action of JLS §17.4; either reading makes the definition exhaustive. Saying "instructions" would remove the question.
- **The one writer after the anchor.** "Parts 2 and 3 leave one writer of f's objects: the activation's own code outside initializers" is exact only if an external (M5) that writes through a reference into a constant counts as the activation's own code; it does (section 1, "Activation": the methods it calls), and such a call is `UNKNOWN_EXTERNAL` or a counterexample, never an execution outside A. Nothing to change.

## 5. The PLAN edits proposed (none made)

- **P1** (revised, §13 "Trusted:" names `frontend/ir`): right. With N7, the line would name `jackson-core` beside ASM.
- **P6** (§6's layout, §10.4, §11.2): right, and the governance change it goes with is the person's. `soundness.md` 6.4 states the fact, so M3-S3 waits for the change, as the plan says.
- P2 to P5: made on `main` (`d61b4fe`); the texts I read on this branch match them.

## 6. Promises the checks cannot test, after the revision

Unchanged from round 2 where `soundness.md` 7 now says so ("What no run exercises"). Added by this round's reading:
- **N7's library**, for a user's document: no golden and no differential run reads a user's IR back, so the reader, Jackson included, is exercised only on the project's programs.
- **N8's jar**, until M7's task 1 runs the matcher over a shaded jar.

## 7. Tried, and the text holds

- **An execution inside A with another thread in it.** The `T[0] = 5` thread with a `join` before the call (happens-before the entry: inside A, and the model reads 5 as the JVM does, if that is the extracted constant); with no edge (outside A); a `CountDownLatch` that the activation's callee awaits halfway (an edge to a later action, not the first: outside A, the conservative side).
- **A write from outside to a row the activation already replaced** (`a[0] = new int[1]`, then another thread writes the old row): whether "reachable from p" is read at entry or at the write, the execution is outside A or the model is right; no reading makes the claim false.
- **An initializer the activation waits for, run by another thread**, that writes an argument's row (excluded by `clinit_ok`'s second sentence), that writes a constant after its anchor (part 2), or whose thread goes on to write the constant after the initialization completed (a write from outside: part 3).
- **An initializer on the activation's own thread that loops forever**: infinitely many steps, so an execution; `clinit_ok`'s third case fails (it does not complete), so outside A, where the model would have returned.
- **A class erroneous at entry in the harness**: impossible, the loader is fresh; in a user's run, `NoClassDefFoundError` with no initializer, outside A by the first case failing.
- **An instance method entered on an object that leaked from a failed initializer** (M4): "Entry" allows it, and the first `invokestatic` or `new` of that class fails `clinit_ok`.
- **A constructor entered while its class is being initialized by another thread**: not possible by JVMS §5.5 step 2 and §5.5 step 7 (`new` waits), except through that class's own initializer on the same thread, which "directly or not" covers.
- **A `Derived` missing or changed under the linking bullet** (outside A); the same classes as L12's with a `VerifyError` (inside A, a counterexample of L12 or L19, as the text wants).
- **A `NoSuchMethodError` on a call into an analysed class** (inside A, a wrong L19 link) against one on `Intrinsics` (outside A by "Resolution").
- **`System.exit` from a daemon thread, a `kill -9`, a timeout**: not executions; `same-behavior.md` 5 keeps a timeout a test outcome.
- **A shaded jar with a `NOTICE` that names the second license**: rule 3 skips it; without the `NOTICE`, N8.
- **A `LICENSES/MIT.txt` tree (the REUSE layout) with no `LICENSE`**: rule 1 fails, skipped; conservative, not a finding.
- **The two review files and `ops/merge` step 4**: the step looks for `promise-v1.md` and `promise-v1-second.md` changed on the branch, which M3-T9c's round-2 pointers do; this round changes `promise-v1.md` again (the pointer) and adds this file. The operator's check that both round-3 files are committed is in `STATUS.md`, as decision "M3-T9d" item 9 says.
- `make gate`: not run on this branch, as decision "M3-T9d" item 10 says for a branch of drafts, notes, plan and reviews; the merge gate decides.

## 8. For the person

1. Nothing in this round makes the claim false on an execution inside A. N1 to N6 are closed by the text, not only by the note.
2. N7 is a sentence in 6.4 (and, if P1 is made, three words in §13): the JSON library the reader is built on is on the path and should be named before the lock covers the list. N8 is one word in `licenses.md` ("anywhere below `META-INF/`").
3. If these go into a further round, nothing else in the package needs to move with them; both could also be made at M3-S3 by the person, since neither changes a word of A or a comparison.
