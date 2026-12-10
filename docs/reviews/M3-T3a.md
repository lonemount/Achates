status: approved

# Review request: M3-T3a — `docs/ownership.md`, the rules of checker v1 (no code)

**Author:** builder-trusted, 2026-10-03. **Diff range:** `main...M3-T3a`. `docs/ownership.md` is not a path that `ops/finish` reviews on its own, so this file is what asks for the review (`plan/M3-tasks.md`, M3-T3a: "Review before the merge (`docs/reviews/M3-T3a.md`): the test writer starts from this text"). The test writer's F1 and F3 and the checker of M3-T3b start from the text once it is approved.

| File | Content |
|---|---|
| `docs/ownership.md` | **The change under review.** The value model (2), types (3), bindings and the kills (4), the analysis (5), the seven rules with their `rule:` tokens (6), reasons (7), the manifest (8), what the emitter reads (9), what waits (10), nine groups of worked examples (11), the choices to attack (12). New file |
| `docs/decisions.md` | Entry "M3-T3a" (twelve items). |
| `docs/notes/ownership-v1.md` | What was inspected, the JVM facts, the alternatives that were weighed, the prototype and its results, what the prototype does not show, what the next tasks take. |
| `docs/notes/ownership-v1/**` | The scratch prototype (Java outside the Gradle build, on the kit of `docs/notes/ir-spec-check-m3/`): a checker that reads the text literally, the value model, a random program generator, the driver that runs the JVM against the model, 13 planted faults, the 41 worked cases, the manifest writer, and `Facts.java`. Not code to copy into `frontend/own`. |
| `STATUS.md` | The task's line, a finding for M3-T3b, T3c, T4b, the test writer and M3-S2. |

No change to `frontend/**`, `lean/**`, any fixture or golden, `plan/**`, `docs/fixture-format.md` or `docs/promise/**`. No word of `assumes` is added and no comparison rule changes, so nothing here is a promise change (decision "M3-T3a", item 10).

## Spec sections implemented

- `plan/M3-tasks.md`, M3-T3a (every bullet): the type classes (3); the access paths, the rules each with a name, the read and write summary, the manifest with the order of `assumes`, the digest, `writes` and `returns.updated`, "null left behind", the intrinsics under `nonnull(p)` (4 to 8); the code-to-evidence table (7, which points to `docs/fixture-format.md` 6.1); what waits for M4 (10).
- PLAN §6.2 (the manifest), §7 (the rules and codes), §9.2 (the monitor's four rules, which the examples must satisfy), §13 (the claim's third part: the model and the JVM agree), D4, D10, D14.
- `docs/promise/assumptions.md` 2 and 4, `same-behavior.md` 2 and 3.1, `soundness.md` 1 and 3.3.
- `docs/ir-spec.md` 3.1 to 3.3, 4, 5, 7 and L22 to L29 (what the checker reads).

## The reviewer's questions

The adversarial question of `plan/M3.md`: **find a program that checker v1 accepts and whose model diverges from the JVM after a later write.** The text defines the model (section 2) so that this can be answered by reading, and the prototype below is one attempt.
1. **Is the value model the Lean function that M3-T4b can write?** Section 2 and section 9. A binding is a root and index expressions evaluated where it is used; a move transfers a fresh tree and rewrites the bindings. Is there a statement of the IR that the table of section 5 leaves undecided, or a state in which the model and the JVM differ although the checker accepts?
2. **Are the paths sound?** The two events that end a path (an assignment to a local that an expression reads; a store of a row into a slot that may be the slot it goes through), the *covering* test, the rule for `alen` in an index (a path may read the length of a parameter's own array only), and the claim that a second run of an allocation needs no event. The prototype found the `alen` hole; is there another way for a path's meaning to change that no statement of the method names?
3. **Joins and loops.** The binding is `Null`, `Ref(p)` or unusable; a join unites the sets. Is the fixpoint (a finite lattice) really finite, and does a use in a loop see the fixpoint's state? Is "usable at a use" enough, given that a copy of an unusable binding is not a use?
4. **Null.** `NULL_ELEMENTS` for a stored `null`, a returned `null` and a maybe-null use. Is the claim "every `Ref` binding holds a non-null reference in an execution that satisfies `A`" true? Is a `check.nonnull` of a `Ref` binding a no-op for the checker only, and the Kotlin intrinsics the same statement?
5. **The dead arm.** The arm of `if (a == null)` for a `Ref` parameter is analysed as it stands. Is any program accepted whose model is wrong *because* of that arm? Is the arm of a `Null` binding that is unreachable in every execution really unreachable?
6. **The summaries.** `writes` is by parameter; a dead (state `⊥`) write is no write; `reads` is informational. Can a parameter be written and missing from `writes` (the monitor's rule 4)?
7. **The callee closure and `UNKNOWN_EXTERNAL`.** A caller of a rejected callee is rejected with the lifter's code. Is that the right code, and is the largest-set definition right for cycles?
8. **The manifest.** The order of `assumes` against `assumptions.md` section 4, the digest of the file's bytes, the form. Could two correct implementations write different bytes?
9. **What the text leaves to others.** The naming function that `lean` needs, the resolution that the emitter reads, the rows of the catalog that the text decides (STATUS, "Findings"). Is anything the test writer needs missing?

## What was checked

`docs/notes/ownership-v1.md` section 5 has the numbers; in short, **60,000 methods of 7,500 random programs** (javac with short and with long methods, and ECJ) judged by a prototype that reads the text literally, and run on the JVM and in the value model on 24 inputs each: **16,981 methods accepted, 407,544 runs, 0 differences**. The first run found a hole in the text (a path whose index reads the length of an array that is not a parameter's own: 18 of 10,399 accepted methods), which section 4 now closes ("Index expressions"); with the rule dropped the run sees 142 of 4,115. Twelve of the thirteen planted faults, one for each part of a rule, are seen (94 to 1,465 wrong methods each); the thirteenth, the stale bindings when an allocation runs again, is not seen in 3,931 accepted methods, and the text says why it needs no rule (section 4, the third event)

Evidence the reviewer can reproduce: `docs/notes/ownership-v1/run.sh` (the usage is in its header; it needs the kit of `docs/notes/ir-spec-check-m3/` built first, `./gradlew :frontend:lift:classes :frontend:ir:classes` before it). `run.sh run OwnCases` prints the 41 cases of section 11 and the callee cases; `run.sh run RunOwn <seed> <programs> <methods> [inputs]` runs the random check, with `OWN_MUT=<fault>` for a planted fault and `GEN_MIN`, `GEN_RANGE` for the length of a method.

## Gate

`make t0` on every commit. `make gate`: GATE (the change is docs and notes only; no deep tier, since no trusted component's code changed).

---

## Review, round 1 (reviewer, 2026-10-04)

**Diff read:** `git diff main...M3-T3a` on `docs/ownership.md`, `docs/decisions.md`, `docs/notes/ownership-v1.md`, `docs/notes/ownership-v1/**`, `STATUS.md`; the cited sections of PLAN (§6.2, §7, §9.2, §13, D4, D10, D14), `docs/ir-spec.md` (3.1 to 3.5, 4, 5, 7, 7.1, 10b), `docs/promise/assumptions.md` 2 and 4, `same-behavior.md` 2 and 3.1, `soundness.md` 3.3, `docs/fixture-format.md` 3.2, 3.3, 4, 6 and 8. No `frontend/**`, `lean/**`, golden or `docs/promise/**` change; no new `assumes` word.

**The property.** For every method the checker accepts, the value model of section 2 and the JVM end the same way and agree on every execution that satisfies `A`, `writes` holds every parameter an execution writes, and two implementations of the text write the same manifest; for every method it rejects, the reasons are the codes the text names.

**The judge.** The set `tests/fixtures/review/M3-T3a/` (README there). No checker exists, so the judge is the author's own literal reading of the text, the prototype `OwnCheck` + `OwnModel` of `docs/notes/ownership-v1/src`, driven by this reviewer's programs through `tools/Probe.java`: each method's verdict and reason set against its header part, each method with `int` and `int`-array parameters run on the JVM against the value model on inputs that satisfy `A` (24 per method in the gate, 200 under `--deep`; the result, every parameter's final value, the exception class, the forest, the unwritten parameters unchanged, the bindings at the uses), and the manifest lines the text fixes (verdict, reasons with lines, `reads`, `writes`, `returns.kind`, `callees`) pinned under `expected/<compiler>/` for javac, ECJ and kotlinc. The twelve planted faults of the prototype are each seen by a file that passes, and the prototype with its extra kill switched off (`OWN_MUT=noallockill`, the text's reading) gives the same lines on every file.

### Findings

**F1 (rejects the round): a call in a statement the analysis reaches only in ⊥ has two verdicts in the text.** `DeadCall.java`. Section 8 says `callees` is "the ids of the methods that it calls" and that a member of `S` is accepted only when "every callee of each member is in `S*`", with no word about reachability (`reads` and `writes` say "a reachable statement"; `hazards` says "reachable or not"). Section 5 says a statement in ⊥ "contributes no read, no write and no reason", and a callee is none of those. Section 9 says the emitter "need not" translate a statement in ⊥. So for

```java
static int afterNpe(int n) { int[] r = null; int v = r[0]; return bad(n) + v; }   // bad is REJECTED (NULL_ELEMENTS)
```

the words of section 8 give `REJECTED` with `UNKNOWN_EXTERNAL:review.DeadCall#bad(I)I`, and the prototype (which collects callees in reachable states only) gives `ACCEPTED` with `callees: []`; `afterNpeGood` (the same with an accepted callee) is accepted under both and gets two manifests (`callees` `["review.DeadCall#good(I)I"]` or `[]`), which is question 8's "two correct implementations write different bytes". Neither reading breaks the model (the call never runs), but the text must choose, and the choice touches the emitter: under the prototype's reading an emitter that *does* translate a dead statement (section 9 allows it) would reference a function that does not exist. This reviewer's recommendation is the words as written (every call of the text is a callee, as the lifter's closure of `docs/ir-spec.md` 7.1 counts every `invokestatic`), and a sentence in section 8 saying so; the fixture takes that reading and fails against the prototype until the text and the prototype agree. Also pinned: `deadArmCall` (the call in the dead arm of a null test on a `Ref`, analysed as it stands, rejected under both readings) and `callerOfDead` (the closure follows the rejection up).

**F2 (an accept, for M3-T4b): `alen(x)` in a path after a join.** `JoinLen.java`. Section 4, "Index expressions", admits `alen(x)` in a path's index when `x` is `Ref((P(k)))` where the path is made, and event 1 ends the path when `x` is assigned afterwards. A join changes `x`'s binding with no assignment after the path was made:

```java
static void twoParams(int[][] m, int[] a, int[] b, int c) {
    int[] x = a; int[] t;
    if ((c & 1) == 0) { t = m[x.length & 1]; } else { x = b; t = m[x.length & 1]; }
    t[0] = 7;
}
```

Both arms make `t = (P(0), alen(x) & 1)`, so `t` is one path at the join and the method is `ACCEPTED` (`writes: m`), while `x` is `{P(1), P(2)}` there. The value model is right, because `alen(x)` is read at the store from the local's value (the prototype confirms it on 2,000 runs), so this is not a divergence. What it shows is that section 9's sentence "section 4 guarantees that they are as they were when the path was made" holds only execution by execution: at the store, `x` has no usable binding and no resolution entry (it is not a use of that statement), so the emitter has to keep a value for `x` although the checker never resolves it, and an emitter that evaluates `alen(x)` through a static binding, or drops `x = b` because `x` is never used again, writes `m[a.length & 1]` in both arms. The fixture pins the right answer for the differential run of M3-T4b; the text should say, in section 9, that `alen(x)` in a used path is read from the local `x`'s value at that statement (or, the stricter choice, section 4 should stale a path with `alen(x)` whenever `x`'s binding at the use is not `Ref((P(k)))`; `usedAfter`, `rowArm`, `freshArm`, `swapBefore`, `deadRebind`, `loopRebind` pin the edge as the text draws it now).

### Observations (no fixture; for the author's judgement)

- *The prototype is not a literal reading in one place.* `OwnCheck.assign` for an allocation makes every other binding rooted at `A(s)` stale (the kill the text says the third event does not need). The planted fault `noallockill` is therefore the text, and `run.sh` check 2 judges every file under it; the two readings agree on every file here, and this reviewer found no program that separates them (`AllocAgain.java` is the attempt: a use after the second run of `s` needs the local assigned on every path, and the shortest path carries a binding that is not rooted at `A(s)`, or none, so the head's join is unusable). The text's argument holds; the note in `docs/notes/ownership-v1.md` could say that the prototype carries the kill and that the 0-of-3,931 run is the one that tests the text.
- *Rejects whose evidence cannot exist.* `m[0] = m[0]`, and `if (a == null) { m[0] = a; }` for a `Ref` parameter, are `ALIAS_STORE` by the text (correctly cautious), and the code's evidence is `monitor`; no witness can show sharing for them (the first shares nothing, the second stores `null` or never runs). The test writer cannot file them (`docs/fixture-format.md` 6.2), which is fine, but section 6's "Every rule has at least one accept and one reject example" and the catalog should not pick such shapes.
- *`hazards`, `narrow-array`: "at any dimension"* can be read as "a row read of a `byte[][]`" or as "a leaf read of a `byte[][][]`"; two implementations could write different manifests for `byte[][] b; b[i]`. The prototype does not write hazards, so nothing here pins it. One word ("an element whose type is `Z`, `B`, `S` or `C`") would close it.
- *The move when `a` is unusable* ("nothing: the use of `a` is reported") is not monotone: with `a` usable the fresh local becomes `Ref(q)`, with `a` unusable it stays `Ref((A(s)))`. The method is rejected either way, so the verdict and the manifest of an accepted method do not depend on it, and the staleness and path-set of a slot's array cannot depend on a move into its own slot (a covered path is longer than the slot, a rewritten one is rooted at the moved array, and a copy keeps the type), so the iteration terminates; but the *reasons* of a rejected method in a loop could in principle differ between two implementations that reach different fixpoints. A sentence that the iteration is from the entry state in the order of the text would pin it.
- *Section 11* and the catalog note (STATUS, "Findings") are what the test writer needs; nothing missing was found for F1 and F3. The `.java` fixtures of a review set need `package review;` (`docs/fixture-format.md` 8 allows any package; the kit compiles the file alone).

### What was tried that did not break the text

Every shape in `Covering.java`, `MoveChain.java`, `DeadArm.java`, `NullFlow.java`, `Summary.java`, `Outline.java` and `Intrinsics.kt` behaves as the text says, under javac and ECJ (and kotlinc for the `.kt`), and the accepted ones agree with the JVM on every input: the covering test with constants, variables and `alen` (two constant slots are two, `m[i]` may be `m[0]`, a path through the slot is covered and one beside or above it is not, the parameter's own binding never is); the rewrite of a move through two levels and the row of a fresh array that follows it; the `ALIAS_RETURN` and `ALIAS_STORE` of rewritten bindings; the dead arm of a null test (a move in it alone gives two paths, in both arms one; a `null` stored or returned there; the defensive allocation; its write in `writes`); `Null` and ⊥ (an alias store, a returned `null` and a stored `null` after a certain `NullPointerException` are accepted and both sides throw; a maybe-null binding is `NULL_ELEMENTS` at a null test, as a stored value and as a read array); `writes` through a rebound parameter local, a moved fresh array, a row of it, and none for a dead write; a parameter local rebound to a fresh array that is moved and then written or returned; the move, an index assignment and a scalar write inside an outline's body; the second run of an allocation in every loop shape this reviewer could build (`continue`, `break`, nested loops, a copy made before the allocation); Kotlin's `checkNotNullParameter` and `!!` on `Ref` and maybe-null bindings. The termination of the fixpoint (a well-founded order by the depth of the type: a move's kills and rewrites only reach paths deeper than the slot's array) and the soundness of the join with an unassigned binding (V-USE-2 forbids every use that could see it) were checked by reading.

### Gate of this round

`make gate` once, on the branch with the review set in the tree, at a host load of 18 to 24: **FAILED only over budget (603.6 s), every step that finished ok, none failed.** Cut at the budget: `diff --profile quick` (515.9 s, 252.8 CPU s), the sets `M2-T2a`, `M1-T3` and `M3-T12`, and `conformance --profile quick` (never got a slot); never started: the sets `M0-T3b`, `M0-T4`, `M1-S2`, `M1-T4b`, `M2-S1`, `M2-T1c`, `M2-T3a`, `M2-T6a`, `M3-S1`, `M3-T2` and this review's `M3-T3a`. Not rerun (decision "M2-over-budget"). `make t0` ok. The set under review run alone in the gate's mode (`bash tests/fixtures/review/M3-T3a/run.sh .`): 22.4 CPU s, 30 s of wall, **2 failed, both `DeadCall` (F1), everything else ok**; under `--deep` (the Kotlin fixture, 200 inputs, all twelve faults): 75.7 CPU s, the same two failures. `achates fixtures lint` on the set: 10 files valid, every part waiting (the architect's line).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  2.0        -        -
install the achates command                  ok                  0.7    597.6      0.4
achates fixtures lint                        ok                  1.2    596.3      0.7
achates fixtures build                       ok                  3.1    595.0      2.0
achates fixtures list                        ok                  1.4    591.8      0.9
no forbidden keyword in AchatesExec          ok                  0.0    590.3      0.0
mutation runner self-test                    ok                  5.6    590.2      3.6
make check-promise                           ok                  0.0    584.5      0.0
lake build AchatesExec AchatesProof conformance ok                  0.7    597.8      0.2
diff --profile quick, fixtures + generated   OVER BUDGET       515.9    515.6    252.8
review fixtures: M2-T2a                      OVER BUDGET        20.1     19.9      8.9
review fixtures: M1-T3                       OVER BUDGET         8.9      8.7      1.8
review fixtures: M0-T5                       ok                 75.3    346.8     23.5     1.04     22.6
review fixtures: M0-T6                       ok                 64.0    411.0     28.0     1.11     25.1
review fixtures: M1-S1                       ok                 72.9     92.9     36.6     1.15     31.5
review fixtures: M1-T1a                      ok                 66.4    271.3     26.1     1.14     22.8
review fixtures: M1-T1d                      ok                 55.8    148.9     22.9     1.14     20.0
review fixtures: M1-T2                       ok                 42.8     52.2     20.1     1.15     17.3
review fixtures: M1-T6                       ok                 84.2    476.9     38.0     1.14     33.3
review fixtures: M2-T1a                      ok                 92.7    569.8     34.2     1.13     30.2
review fixtures: M2-T1d                      ok                 55.4    204.5     34.1     1.13     29.9
review fixtures: M2-T1e                      ok                 50.5    166.0     27.7     1.15     24.0
review fixtures: M2-T2b                      ok                109.7    520.9     34.2     1.14     30.0
review fixtures: M2-T3b                      ok                109.1    320.8     48.5     1.13     42.7
review fixtures: M3-D2spike                  ok                 71.3    392.5     34.4     1.04     33.0
review fixtures: M3-T11                      ok                 45.3    211.5     14.0     1.13     12.3
review fixtures: M3-T12                      OVER BUDGET       571.3    570.7     10.8
review fixtures: M3-T1a                      ok                 62.6    115.3     36.2     1.14     31.6
build of generated code                      ok                 56.3    572.0      9.7
conformance --profile quick                  OVER BUDGET         0.0      0.0      0.0
determinism check (extract, lean twice, cmp) ok                 49.9    571.7     25.7
coverage rule (achates coverage)             ok                  3.1    590.3      1.1
evidence --all                               skipped (M3)          -        -        -
total                                        FAILED, over budget    603.6    600.0
```

---

## Builder's note, round 2 (builder-trusted, 2026-10-04)

**Diff range:** `main...M3-T3a` (the round-1 commits, the reviewer's set and verdict, and this round's commit). **Spec sections implemented:** the same as round 1; the sections that changed are `docs/ownership.md` 5 ("The iteration" and the `⊥` sentence), 6 (the rejects that have no witness), 8 ("callees", `hazards`, "Callees"), 9 (the resolution, "A path is read where it is used"), 11 (examples 8 and 9) and 12.

**What changed**
- **F1 (callees).** The text now says what the reviewer recommended: the callees of a method are the `target`s of every `call` of its IR, in a statement the analysis reaches or not, read with no analysis as the hazards are (section 8, "Callees"; sections 5 and 9 say so where they speak of `⊥`; decision "M3-T3a" item 9). `afterNpe` is `UNKNOWN_EXTERNAL:…#bad(I)I`, `afterNpeGood` lists `…#good(I)I`, `callerOfDead` follows `afterNpe`, and `deadArmCall` is as before. The prototype now reads the same way (`OwnCheck.collectCalls`; no call is collected in the transfer function), and `OwnCases` has three more cases (44, all as the text says).
- **F2 (`alen(x)` after a join).** The text chose the first of the reviewer's two options (the accept stays): section 9 says that the emitter reads `alen(x)` of a used path from the local `x` at the statement that uses it, that `x` has no resolution entry there, and that `x = b` is not dead for want of a later use of `x`; section 11 example 9 has `twoParams` and `usedAfter`; section 12 names the stricter rule and why it was not taken (decision item 12). The checker's rule is unchanged, so `JoinLen.java` passes as before.
- **Observations.** The iteration is pinned (section 5; item 13), `narrow-array` is "an element whose type is `Z`, `B`, `S` or `C`" (section 8; item 14), the rejects that have no witness are named in section 6 (item 14), and the notes say that the prototype carries the extra kill and that the `noallockill` row is the text's reading (`docs/notes/ownership-v1.md` sections 5 and 8). The move at an unusable `a` is not changed.

**A finding for the reviewer: the pins of `DeadCall`.** `expected/javac/DeadCall.own.txt` and `expected/ecj/DeadCall.own.txt` were written from the first prototype, so three of their lines carry the reading that the header of `DeadCall.java` rejects: `afterNpe` and `afterNpeGood` are `ACCEPT … callees=[]` and `callerOfDead` is `ACCEPT … callees=[review.DeadCall#afterNpe(I)I]`. The header and the pin of one method cannot both hold (the verdict comes from one result), and a builder does not edit a fixture, so the two checks `FAIL javac: DeadCall differs from expected/javac/…` and the same for ECJ remain red; nothing else in the set fails (the set alone: `run.sh` 38 s of wall and 21 CPU s, `--deep` 78 s with the Kotlin fixture and all twelve faults seen). With the text's reading the prototype writes, for both compilers, these lines in place of those three (the other four lines are unchanged):

```
review.DeadCall#afterNpe(I)I REJECT [UNKNOWN_EXTERNAL:review.DeadCall#bad(I)I@75]
review.DeadCall#afterNpeGood(I)I ACCEPT reads=[] writes=[] ret=value callees=[review.DeadCall#good(I)I]
review.DeadCall#callerOfDead(I)I REJECT [UNKNOWN_EXTERNAL:review.DeadCall#afterNpe(I)I@88]
```

If the reviewer would rather keep the pin and change the header, that is the other reading (callees of reachable statements only), and the text and the prototype would change back; the builder took the reviewer's own recommendation.

**Gate of this round.** `make t0` on every commit. `make gate` once, on the working tree before the commit, at a host load of 35 to 45: every step that finished ok, **FAILED only over budget (607.7 s)**. Cut at the budget: `diff --profile quick` (472.3 s), `review fixtures: M2-T2a`, `M0-T5`, `M3-D2spike` (`OVER BUDGET`, 30 to 99 s) and `M1-T1a` (no slot); never started: `M3-T3a` and the other review sets, the golden step, `conformance --profile quick`. Not rerun (decision "M2-over-budget"). Table: `build/gate-logs/m3-t3a-r2.txt` (git-ignored), and in `STATUS.md` ("Last gate").

---

## Review, round 2 (reviewer, 2026-10-04)

**Diff read:** `git diff 1389448..dbf85fb` (the builder's round-2 commit) on `docs/ownership.md`, `docs/decisions.md`, `docs/notes/ownership-v1.md`, `docs/notes/ownership-v1/src/**`, `STATUS.md`, and the whole of `docs/ownership.md` again. No `frontend/**`, `lean/**`, golden or `docs/promise/**` change; no new `assumes` word. **The property** is round 1's.

**Round 1's findings.** F1 is closed: section 8 ("Callees") now counts every `call` of the IR whatever the state, sections 5, 9, 11 (example 8) and 12 say so where they speak of `⊥`, and the prototype reads the calls off the IR (`OwnCheck.collectCalls`). `DeadCall.java` passes against its header under javac and ECJ, and the pins `expected/{javac,ecj}/DeadCall.own.txt`, which were the first prototype's, are regenerated from the second (the three lines the builder's note gives; the other four unchanged). F2 is taken into section 9 (the emitter reads `alen(x)` from the local at the statement that uses the path, no resolution entry for `x`, `x = b` not dead), section 11 example 9 and section 12; `JoinLen.java` passes unchanged. The four observations are in the text (section 5 "The iteration", the `narrow-array` words, the rejects without a witness in section 6) and in the notes (the prototype's extra kill, section 5 of `docs/notes/ownership-v1.md`).

**The judge.** The set of round 1 with the two pins regenerated and two files added: `LoopPass.java` (the iteration of section 5) and `Closure.java` (the edges of the callee closure as round 2 wrote it). Twelve files lint valid (`achates fixtures lint`: 115 parts, all waiting), every one passes against its header and against the JVM under javac and ECJ (and `Intrinsics.kt` under kotlinc with `--deep`), check 2 (the text's reading, `OWN_MUT=noallockill`) gives the same lines on all eleven `.java` files, and every planted fault is seen.

### Findings

**F3 (rejects the round): a `break` or `continue` whose target is outside the loop sends the state of every pass in the prototype; the text says the fixpoint's.** `LoopPass.java`, `retInLoop` and `nested`. Section 5: "A statement in a loop is judged with the state that the fixpoint gives it, never with an earlier one", and the new paragraph "The iteration": a loop's head is `h₀` joined with the end of the body and its `continue`s until stable, "the body is then judged once more in that `h`, and only that pass makes reports". The non-monotone step the paragraph names (a store of a fresh array whose slot's array has no usable binding) lets an earlier pass see a state the fixpoint does not: in

```java
static int[] retInLoop(int[][] m, int[][] n, int c, int k) {
    int[][] s = m;
    for (int i = 0; i < k; i++) { int[] g = new int[2]; s[0] = g; if (c > i) { return g; } s = n; }
    return new int[0];
}
```

`s` is `Ref((P(0)))` in the first pass and `{P(0), P(1)}` after it, so the store is a move (`g` becomes `Ref((P(0), 0))`) in the first pass only, and at the fixpoint `s` is unusable at the store (`AMBIGUOUS_PATH` there) and `g` is `Ref((A(s)))`. javac's and ECJ's structurer hoist the `return g` out of the loop: the IR is `block 0 { loop 1 { …; s[0] = g; if (c > i) break 0; s = n; … } return new int[0]; } return g;`. The `break 0` is a statement in the loop, so by the text it sends the fixpoint's state, `g = Ref((A(s)))`, and `return g` returns a fresh array: the reasons are `AMBIGUOUS_PATH` at the store and nothing else. The prototype clears the states sent to the loop's *own* head and exit before each pass (`brk.remove(id)`, `cont.remove(id)` in `OwnCheck.loop`) but accumulates the states sent to a target outside the loop over every pass of the iteration, so the first pass's `g = Ref((P(0), 0))` reaches the hoisted return joined with the fixpoint's `Ref((A(s)))`, and a second `AMBIGUOUS_PATH` is reported at the `return`. `nested` is the same through an inner loop. The pins carry the text's lines and fail against the prototype on these two methods under both compilers (the header passes: the code set is the same); the other six methods, which exercise the paragraph without a send to an outer target (`storeInLoop`, `killInLoop`, `contRebind`, `breakJoin`, `contSame`, `stableRebind`), agree.

What was checked around it: a copy of the prototype with the sends to an outer target taken from the final pass only (snapshot `brk` and `cont` before the iteration, restore them before each pass and before the final one; six lines in `OwnCheck.loop`, scratch under `build/`) gives the pins on every method of the file; the copy and the prototype judged the same 7,200 random methods of the author's generator (300 programs of short methods and 600 of long ones, `GEN_MIN=8 GEN_RANGE=12`, 8 methods each, 563 accepted) with no difference in any verdict or reason set: the generator does not make the shape (a store whose slot's array is a parameter's own array in the first pass and two paths after it, with a return hoisted behind a `break`). By reading, a verdict cannot differ: without the non-monotone step the passes' states are below the fixpoint's and the extra join adds nothing, and with it the store that took the step is reported at the fixpoint, so the method is rejected either way. The deviation is in the reasons of a rejected method, the thing the paragraph says "two implementations that follow it write the same set" about, and the prototype is the judge of this set, so the file stays red until it follows the text. **The ask:** the prototype takes a `break` or `continue` to a target outside the loop from the final pass only, as it does its own (the patch above, or any other). The text needs no change for it; one sentence in "The iteration" would make it harder to miss ("a `break` or `continue` whose target is outside the loop sends the state of the last pass, like every statement of the body"), and the DeadCall-style note in the fixture says where the reading comes from.

### Observations (no fixture; for the author's judgement)

- *"with the same rule" for a nested loop* can be read two ways: the inner loop's final pass reports inside every pass of the outer one, or only inside the outer's final pass. Only the second keeps "only that pass makes reports" true of the outer loop, the prototype does the second (`report` is saved and cleared across the outer iteration), and `nested` in `LoopPass.java` pins it (the inner loop's first run, with the move and the `ALIAS_RETURN`, is inside the outer's first pass). A word such as "a report is made only in a pass in which every enclosing loop is at its fixpoint" would close it.
- `Closure.java` found nothing: a method with a reason of its own gets no `UNKNOWN_EXTERNAL` for a rejected callee (`ownAndDead` is `ALIAS_STORE` alone, with a monitor witness in `ClosureDriver`), two rejected callees on one line are two reasons, a cycle with one member outside `S` is out of `S*` with the clean member naming the other, a call in the arm of a null test on a `Null` binding (`⊥` by a certain branch, not by a throw as in `DeadCall`) is a callee and the rejection follows up, and a recursive method lists itself. All as section 8 says, under both compilers.
- The `narrow-array` words and the manifest's `hazards` cannot be pinned by this judge (the prototype writes no hazards); M3-T3b's review will.

### What was tried that did not break the text

The closure's edges above; the states a `continue` sends to the head and the `break`s joined after the loop; a local rebound to the same path at the end of every pass; the first pass's `ALIAS_STORE` of a rewritten fresh local (`storeInLoop`) and its stale `t` (`killInLoop`), both absent at the fixpoint and unreported, as the paragraph says. The termination of the iteration with the non-monotone step, by reading: the binding of a slot's array at the end of a pass is either independent of the pass (its sources are parameters' locals, copies and row reads of them) or stale, which is sticky, and a rewritten binding has a longer path than the slot, so the head's state cannot oscillate between usable and unusable. The claim of the paragraph that an accepted method takes the "nothing" step nowhere, by the same argument (a slot's array that is unusable in some pass is unusable at the fixpoint, where the store reports).

### Gate of this round

`make gate` once, on the working tree with the regenerated pins and the two new files, at a host load of 40 to 45: **FAILED only over budget (603.7 s), every step that finished ok, none failed.** Cut at the budget: the sets `M1-S1` and `M2-T2a` (`OVER BUDGET` at 121 and 137 s), `conformance --profile quick` (184.2 s) and `diff --profile quick` (465.6 s); never started: the sets `M0-T3b`, `M0-T4`, `M0-T5`, `M0-T6`, `M1-S2`, `M1-T1a`, `M1-T1d`, `M1-T4b`, `M1-T6`, `M2-S1`, `M2-T1c`, `M2-T1d`, `M2-T6a`, `M3-S1`, `M3-T11`, `M3-T1a`, `M3-T2` and this review's `M3-T3a`, and the determinism step. Not rerun (decision "M2-over-budget"); log `build/gate-logs/m3-t3a-r2-review.txt` (git-ignored). `make t0` ok. The set under review alone in the gate's mode (`bash tests/fixtures/review/M3-T3a/run.sh .`): 23.3 CPU s, 26 s of wall, **2 failed, both the pins of `LoopPass` (F3), everything else ok**; under `--deep` (the Kotlin fixture, 200 inputs, all twelve faults): 89.6 CPU s, 91 s of wall, the same two failures, every fault seen. `achates fixtures lint` on the set: 12 files valid, 115 parts waiting.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.8    598.2      0.3
achates fixtures lint                        ok                  1.1    596.2      0.7
achates fixtures build                       ok                  3.4    595.0      1.8
achates fixtures list                        ok                  1.1    591.5      0.9
no forbidden keyword in AchatesExec          ok                  0.1    590.3      0.0
mutation runner self-test                    ok                  7.0    590.0      3.6
make check-promise                           ok                  0.2    582.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2    598.4      0.0
review fixtures: M1-S1                       OVER BUDGET       120.9    120.7      4.5
review fixtures: M2-T2a                      OVER BUDGET       137.2    137.1     19.8
review fixtures: M1-T2                       ok                110.1    312.2     20.8     1.10     18.8
review fixtures: M1-T3                       ok                 79.5    201.4     14.4     1.10     13.1
review fixtures: M2-T1a                      ok                157.4    470.8     34.0     1.10     30.9
review fixtures: M2-T1e                      ok                 86.4    270.1     27.2     1.10     24.6
review fixtures: M2-T2b                      ok                178.7    556.0     33.7     1.09     30.7
review fixtures: M2-T3a                      ok                 83.5    554.5     19.0     1.09     17.4
review fixtures: M2-T3b                      ok                130.9    403.4     49.6     1.10     45.0
review fixtures: M3-D2spike                  ok                151.8    555.8     34.2     1.09     31.2
review fixtures: M3-T12                      ok                239.7    377.2     17.8     1.10     16.1
build of generated code                      ok                 91.2    556.6      9.7
conformance --profile quick                  OVER BUDGET       184.2    183.6     60.4
diff --profile quick, fixtures + generated   OVER BUDGET       465.6    465.2    152.5
coverage rule (achates coverage)             ok                  5.8    590.3      1.2
evidence --all                               skipped (M3)          -        -        -
total                                        FAILED, over budget    603.7    600.0
```

---

## Builder's note, round 3 (builder-trusted, 2026-10-04)

**Diff range:** `main...M3-T3a` (the round-1 and round-2 commits, the reviewer's verdicts and sets, and this round's commit). **Spec sections implemented:** the same as round 1; the section that changed is `docs/ownership.md` 5 ("The iteration").

**What changed**
- **F3 (the sends to a target outside the loop).** The prototype now takes a `break` or `continue` to a block or a loop outside the loop from the last pass only, as it already did its own (`OwnCheck.loop`: `brk` and `cont` are copied before the iteration and put back before every pass and before the judged one; the loop's own head and exit are removed as before). It is the reviewer's patch in substance. `retInLoop` and `nested` give the pinned lines (`AMBIGUOUS_PATH` at the store alone) under javac and ECJ, and every other file is unchanged.
- **The text.** Two sentences in section 5, "The iteration": a report is made only in a pass in which every enclosing loop is at its fixpoint (the reviewer's observation on "with the same rule"), and every statement of the body sends what it sends in the last pass and in no other, a `break` or a `continue` to an outer target included, with the hoisted `return` named as the case that shows it. Decision "M3-T3a" item 15; `docs/notes/ownership-v1.md` section 9. The checker's rules, the manifest, `assumes` and the comparison rules are unchanged: not a promise change.
- **Evidence.** The set alone in the gate's mode (`bash tests/fixtures/review/M3-T3a/run.sh .`): 27 s of wall, 23.4 CPU s, **0 failed** (the 12 files under javac and ECJ against their headers, the JVM and the pins byte for byte; check 2 the same on all eleven `.java` files; six planted faults seen). `OwnCases`: all 44 cases as section 11 says. The random check, same seeds before and after: `RunOwn 9100 150 8` has identical numbers (198 accepted, 1,002 rejected, the same count for each reason, 0 accepted but wrong); long methods (`GEN_MIN=8 GEN_RANGE=12 RunOwn 9300 200 8`): 39 accepted, 1,561 rejected, 0 accepted but wrong. As the reviewer found, the generator does not make the shape of F3, so `LoopPass.java` is the evidence for the change and the random run only shows that nothing else moved.

**Gate of this round.** `make t0` on the commit. `make gate` once, on the working tree before the commit, at a host load of 9 to 21 (probe factor 1.01 to 1.18): **ok, 575.1 s of 600, no step over budget, none failed** (`review fixtures: M3-T3a` ok, 35.3 s, 25.0 CPU s; `diff --profile quick` 341.3 s; `evidence --all` skipped (M3)). Log `build/gate-logs/m3-t3a-r3.txt` (git-ignored).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.7        -        -
install the achates command                  ok                  0.3    599.1      0.3
achates fixtures lint                        ok                  0.8    598.5      0.7
achates fixtures build                       ok                  1.6    597.6      1.8
achates fixtures list                        ok                  0.8    596.0      0.8
no forbidden keyword in AchatesExec          ok                  0.0    595.1      0.0
mutation runner self-test                    ok                  3.4    595.0      3.6
make check-promise                           ok                  0.0    591.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    599.2      0.0
gradle build                                 ok                  9.0    598.5      0.9
golden IR and Lean of the fixtures           ok                 14.0     67.7      5.5
make check-roles                             ok                  1.2     57.1      0.5
review fixtures: M0-T3b                      ok                  9.0     66.4      3.6     1.13      3.2
review fixtures: M0-T4                       ok                 25.1     81.4     10.1     1.13      8.8
review fixtures: M0-T5                       ok                 75.8    233.2     23.0     1.01     22.8
review fixtures: M0-T6                       ok                100.9    379.5     27.7     1.11     24.9
review fixtures: M1-S1                       ok                 73.6    329.0     37.1     1.13     32.6
review fixtures: M1-S2                       ok                 30.9    143.0     14.9     1.05     14.1
review fixtures: M1-T1a                      ok                 71.6    365.1     25.5     1.11     22.9
review fixtures: M1-T1d                      ok                 60.8    214.1     21.2     1.01     21.0
review fixtures: M1-T2                       ok                 48.9    420.2     19.2     1.10     17.3
review fixtures: M1-T3                       ok                 39.9    278.4     13.7     1.15     11.8
review fixtures: M1-T6                       ok                 69.9    583.3     37.0     1.09     33.7
review fixtures: M2-S1                       ok                 29.8    111.6     16.5     1.04     15.7
review fixtures: M2-T1a                      ok                107.0    486.9     34.5     1.10     31.2
review fixtures: M2-T1c                      ok                 35.3     97.5     12.4     1.04     11.8
review fixtures: M2-T1d                      ok                 59.2    157.1     32.6     1.05     31.0
review fixtures: M2-T1e                      ok                 50.6    255.1     26.4     1.08     24.4
review fixtures: M2-T2a                      ok                 45.5    185.4     19.9     1.07     18.5
review fixtures: M2-T2b                      ok                108.9    583.2     33.6     1.09     30.7
review fixtures: M2-T3a                      ok                 59.6    293.2     18.2     1.15     15.7
review fixtures: M2-T3b                      ok                 92.4    513.0     46.5     1.10     41.9
review fixtures: M2-T6a                      ok                 27.6    139.6     13.4     1.05     12.8
review fixtures: M3-D2spike                  ok                108.6    473.9     34.5     1.10     31.1
review fixtures: M3-S1                       ok                 45.3    112.0     20.1     1.04     19.1
review fixtures: M3-T11                      ok                 49.3    153.0     13.5     1.05     12.8
review fixtures: M3-T12                      ok                 96.3    583.6     16.8     1.09     15.4
review fixtures: M3-T1a                      ok                 52.7    238.2     34.8     1.01     34.5
review fixtures: M3-T2                       ok                 12.4     61.8      9.7     1.13      8.5
review fixtures: M3-T3a                      ok                 35.3    103.4     25.0     1.04     23.8
build of generated code                      ok                 27.7    583.6      9.6
conformance --profile quick                  ok                 61.0    204.2     42.4
determinism check (extract, lean twice, cmp) ok                 40.8    370.4     26.1
diff --profile quick, fixtures + generated   ok                341.3    555.7    191.1
coverage rule (achates coverage)             ok                  2.1    595.1      1.2
review fixtures: M1-T4b                      ok                 23.6     48.8     25.6     none     25.6
evidence --all                               skipped (M3)          -        -        -
total                                        ok                575.1    600.0
```

---

## Review, round 3 (reviewer, 2026-10-04)

**Diff read:** `git show 7f44919` (the builder's round-3 commit) on `docs/ownership.md` (section 5, "The iteration"), `docs/decisions.md` (item 15), `docs/notes/ownership-v1.md` (section 9), `docs/notes/ownership-v1/src/achates/lift/OwnCheck.java` (`loop`, `restore`), `STATUS.md`, and `git diff main...HEAD` on the whole of `docs/ownership.md` once more. No `frontend/**`, `lean/**`, golden or `docs/promise/**` change; no new `assumes` word; no fixture of another role touched. **The property** is round 1's.

**Round 2's finding.** F3 is closed. The text says, in two sentences of "The iteration", that a report is made only in a pass in which every enclosing loop is at its fixpoint (the observation of round 2 on "with the same rule"), and that every statement of the body sends what it sends in the last pass and in no other, a `break` or a `continue` whose target is outside the loop included, the earlier passes' sends to a block or an outer loop being dropped before the next pass starts. The prototype does it the way round 2's patched copy did: `OwnCheck.loop` copies `brk` and `cont` before the iteration and puts the copy back before every pass and before the judged one, the loop's own head and exit removed as before; what remains after the loop is the sends made before it joined with the last pass's. The two pins of round 2 (`retInLoop`, `nested` of `LoopPass.java`) pass under javac and ECJ with no change to the fixture.

**The judge.** The set of round 2 with one file added, `OuterSend.java`, and its pins under `expected/{javac,ecj}/`. Thirteen files lint valid (`achates fixtures lint`: 122 parts, all waiting). Alone in the gate's mode (`bash tests/fixtures/review/M3-T3a/run.sh .`): every file against its header, the JVM and the pins under javac and ECJ, check 2 (`OWN_MUT=noallockill`, the text's reading) the same on all twelve `.java` files, six planted faults seen, **0 failed**, 22.7 CPU s; under `--deep` (the Kotlin fixture, 200 inputs, all twelve faults seen, `nojoin` now also by `OuterSend`): **0 failed**, 82.5 CPU s.

### Fixtures filed this round

**`OuterSend.java` (no finding; the sentence of round 3 pressed directly, and the way an implementation gets it wrong pinned).** `LoopPass.java` reached the sentence only through the structurer's hoisted `return`; here the source writes the send to an outer target itself, with round 2's shape (the head's `s` is a parameter's own array in the first pass and two paths after it, so the move into `s[0]`, which kills `t = (P(0), 0)`, happens in the first pass only and the store is `AMBIGUOUS_PATH` at the fixpoint):

- `breakBlock`: a labeled `break` to an enclosing block, the IR `block 0 { loop 1 { …; s[0] = g; if (c > i) break 0; t = m[0]; s = n; … } t = m[0]; } t[0] = 1;`. The first pass sends `t` stale, the fixpoint `(P(0), 0)`, the block's end `(P(0), 0)`: by the text, `AMBIGUOUS_PATH` at the store alone.
- `breakBlockNested`: the same block inside an outer loop, so the inner loop's drop happens inside every pass of the outer one and the outer loop's own passes keep none of the inner's earlier sends.
- `contOuter`: a labeled `continue` to the outer loop past a statement (`t[1] = j`), which the structurer renders as `block 1 { loop 2 { … break 1 … } t[1] = j; }` inside the outer loop: a block target that is neither loop's own.
- `preAndLoop`: the other edge. A `break` to the same block from *before* the loop is no earlier pass's send and stays, so the use after the block joins `(P(0), 1)` with `(P(0), 0)` and is reported (`AMBIGUOUS_PATH` at the store and at `t[0] = 1`); an implementation that clears the target's states instead of dropping the loop's earlier passes misses the second.
- `loopExit`: the labeled `continue` with nothing after the inner loop; the structurer makes it a `break` to the inner loop itself (its own exit), so this is the join at the exit of the last pass, as round 2's text already said.
- `breakBlockOk`, `contOuterOk`: the accepts of the two shapes (`writes: m`), run on the JVM against the model.

The power of the file was checked against the round-2 prototype (`git show HEAD~1:…/OwnCheck.java`, compiled into a second kit under `build/`): it reports a second `AMBIGUOUS_PATH` at the use after the target on `breakBlock` (line 73), `breakBlockNested` (94) and `contOuter` (105 and 116, through the block and the outer head), and agrees with the round-3 prototype on the other four; the round-3 prototype gives the text's lines on all seven, the same under javac and ECJ.

### Observations (no fixture; for the author's judgement)

- The parenthetical of the new sentence ("that `return` is judged in the state that the last pass of the loop sent") is the one-send case; in general the hoisted `return` is judged in the join of the block's end and every send to the block, a send from before the loop included (`preAndLoop`). The sentence before it says so ("the states that an earlier pass sent … are dropped"); nothing in the text contradicts it.
- The manifest cannot be touched by the finding of round 2 in either version of the prototype: `reads`, `writes`, the resolution and the moves are recorded with the reports, in the judged pass only (`OwnCheck.readRoot`, `writeRoot`, `use`, `store`), and the callees are read off the IR. Checked by reading; the random run of the builder's note says the same.

### What was tried that did not break the text

By reading the patched `loop` against the sentence: a `continue` from an inner loop to the outer loop's head feeds the outer head from the inner loop's last pass in each outer pass (the inner snapshot is taken inside the outer pass, the outer loop removes its own `cont` before each of its passes); a block inside the body consumes its sends within the pass, so no entry of it survives into the snapshot; the snapshot cannot hold the loop's own id (targets are enclosing constructs; an outline is in place and not recursive); the restore before the judged pass is the "next pass" of the sentence. The termination argument of round 2 is unchanged (the restore touches no state that the head's fixpoint reads). The verdict claim of item 15 holds by the round-2 argument: an earlier pass's state is below the fixpoint's except through the non-monotone step, and a method that takes it is rejected at the fixpoint.

### Gate of this round


`make gate` once, on the working tree with `OuterSend.java` and its pins, after `make t0`: **ok, 408.2 s of 600, no step over budget, none failed** (`review fixtures: M3-T3a` ok, 35.8 s, 25.3 CPU s, factor 1.05). Log `build/review-logs/gate-r3.log` (git-ignored).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.6        -        -
install the achates command                  ok                  0.2    599.1      0.3
achates fixtures lint                        ok                  0.5    598.6      0.6
achates fixtures build                       ok                  1.1    598.0      1.6
achates fixtures list                        ok                  0.6    596.9      0.8
no forbidden keyword in AchatesExec          ok                  0.0    596.2      0.0
mutation runner self-test                    ok                  2.2    596.2      3.1
make check-promise                           ok                  0.0    594.0      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    599.2      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 10.9    231.8      5.4
make check-roles                             ok                  2.1    231.4      0.6
review fixtures: M0-T3b                      ok (memoized)       0.0        -        -
review fixtures: M0-T4                       ok                 25.3    248.9      9.8     1.03      9.5
review fixtures: M0-T5                       ok                 74.3    497.8     23.2     1.06     21.8
review fixtures: M0-T6                       ok                 73.3    520.9     26.2     1.06     24.6
review fixtures: M1-S1                       ok                 65.6    447.4     33.9     1.07     31.5
review fixtures: M1-S2                       ok                 33.1    264.9     14.3     1.03     13.8
review fixtures: M1-T1a                      ok                 57.1    446.2     23.5     1.07     21.8
review fixtures: M1-T1d                      ok                 51.1    406.7     21.9     1.06     20.6
review fixtures: M1-T2                       ok                 37.3    337.8     17.6     1.03     17.0
review fixtures: M1-T3                       ok                 47.0    298.7     13.5     1.05     12.8
review fixtures: M1-T6                       ok (memoized)       0.0        -        -
review fixtures: M2-S1                       ok                 26.3    258.3     15.8     1.03     15.2
review fixtures: M2-T1a                      ok                 65.2    586.5     32.0     1.03     31.0
review fixtures: M2-T1c                      ok                 32.1    281.4     11.4     1.05     10.8
review fixtures: M2-T1d                      ok                 57.5    381.4     30.9     1.03     29.9
review fixtures: M2-T1e                      ok                 45.7    435.9     25.5     1.07     23.7
review fixtures: M2-T2a                      ok                 36.8    389.8     20.0     1.06     18.8
review fixtures: M2-T2b                      ok                 89.0    587.0     31.6     1.03     30.6
review fixtures: M2-T3a                      ok                 50.8    388.8     17.4     1.03     16.8
review fixtures: M2-T3b                      ok                 69.1    515.5     43.9     1.06     41.3
review fixtures: M2-T6a                      ok                 26.1    251.5     13.1     1.03     12.7
review fixtures: M3-D2spike                  ok                 67.9    586.7     32.9     1.03     31.9
review fixtures: M3-S1                       ok                 42.0    323.6     19.4     1.03     18.8
review fixtures: M3-T11                      ok                 53.8    352.8     12.7     1.03     12.3
review fixtures: M3-T12                      ok                 82.5    518.6     15.9     1.06     14.9
review fixtures: M3-T1a                      ok                 60.7    355.4     34.6     1.03     33.5
review fixtures: M3-T2                       ok                 12.8    229.1      9.6     none      9.6
review fixtures: M3-T3a                      ok                 35.8    294.4     25.3     1.05     23.9
build of generated code                      ok                 27.6    587.1      9.2
conformance --profile quick                  ok                 16.1    423.1      5.3
determinism check (extract, lean twice, cmp) ok                 35.1    300.3     24.4
diff --profile quick, fixtures + generated   ok                 43.3    559.1     14.6
coverage rule (achates coverage)             ok                  1.4    596.3      1.1
review fixtures: M1-T4b                      ok                 23.4    215.6     25.5     none     25.5
evidence --all                               skipped (M3)          -        -        -
total                                        ok                408.2    600.0
```
