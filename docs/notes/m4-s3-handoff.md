# M4-S3: the hand-off of M4, and M4's lessons (evidence)

Architect, 2026-10-08, branch `M4-S3` from `main` at `1318e2a1` (Merge M4-genrun2). Decision "M4-S3" in `docs/decisions.md` cites the sections below. Line numbers of `STATUS.md` are those of `git show 5d9dfa53:STATUS.md`, this task's claim commit, whose file is `main`'s plus the claim line.

## 1. M4's closing conditions

| Condition | Where it is met |
|---|---|
| Every task of `plan/M4-tasks.md` merged | `git log --first-parent main` has a `Merge M4-<id>` for every id of the task list but four. M4-T1b reached `main` with M4-T1a, and M4-T1c with M4-T2a, as planned. M4-T11b closed with no change (decision "M4-decide"). M4-T8d closed, rejected after three rounds, replaced by M4-T8e (decision "M4-T8e"). M4-T10a/b are deferred to M5 (decision "M4-T10e"). |
| M4-R2 approved | `docs/reviews/M4-R2.md` line 1, `status: approved`; round 2 (2026-10-08) confirmed the activation (`f6cce77a`). |
| The acceptance block and "Done when" | M4-T9b, `docs/runs/M4.md`, "M4-T9b": `make gate` ok 410.3/600 s; `coverage --scan` 725 of 725; the scan's exit 2 met under decision "M4-T9b, the scan acceptance" (two ECJ classes HotSpot rejects). "Done when" items 1 to 3 met there; item 4 (M4-genrun2) was still running then. |
| M4-genrun2 green (decision "M4-decide", item 3) | `docs/runs/M4.md`, "M4-genrun2, second resume": seed 20261008, 9,999 programs x javac, ECJ, kotlinc = 1,200 units, **516,648 methods, 516,648 pass**, 0 mismatches, 0 timeouts, 0 not modeled, 0 errors, 101,904,399 rows, on `9693b8d4`. The first run (`ad9282a1`) died of a heap limit before any unit built; M4-genmem bounded the lift pass; the run on `9693b8d4` left five javac timeouts under host load (10 to 27, beside a mutation run), and one resume ran those five alone, all pass (classified environment, PLAN 9.6). Every result counted is of `9693b8d4`. |

## 2. Trusted paths on `main` after M4-genrun2's `HEAD`

`git diff --name-only 9693b8d4 1318e2a1 -- frontend/ir frontend/lift frontend/structure frontend/own frontend/emit frontend/kotlin lean/AchatesExec.lean lean/AchatesExec` is empty. The merges since are M4-T5b, M4-T9a, M4-T9b and M4-genrun2. The code they change: `frontend/cli` (`GenCommand`, `NearMissCommand`, `AchatesCommand`, their tests), `generator/` (`NearMissPrograms`, and in `Generator` and `GenRun` only the `--near-miss` path and a `near-miss` field of the generator's memo key), and `scripts/gate.sh` (the near-miss steps). The step's programs come from the unchanged non-near-miss path, and the step reads no near-miss code. So no rerun question arises.

## 3. The `assumes` words

The 1,664 manifest goldens (`tests/fixtures/expected/manifest/**`, at `1318e2a1`) hold 9,250 entries with an `assumes` list. They use eight words, all of `docs/promise/assumptions.md` section 2: `clinit_ok`, `no_oom`, `no_stack_overflow` (9,250 each), `nonnull` and `unshared` (3,595 each), `in_range` (1,169), `disjoint` (596) and `closed_world` (501). `extracted_constants` is not used; it is M5's. The receiver appears as `this`, which section 1 makes a reference parameter from M4. The reviews that read manifests again found no new word: M4-R2 (`docs/reviews/M4-R2.md` lines 28 and 223) and M4-T16e (`docs/reviews/M4-T16e.md` line 37). The generated programs' manifests come from the same checker. No word is lacking, so nothing goes to the person.

## 4. The top three reason codes (M4-T9b)

From `docs/runs/M4.md`, "Top three reason codes, for M4-S3". The counts are methods rejected with the code, from the scan of `build/fixtures` (1,664 units, 13,756 methods).

| Set | Accepted / rejected | 1st | 2nd | 3rd |
|---|---|---|---|---|
| All | 11,037 / 2,719 | `UNKNOWN_EXTERNAL` 1,022 | `UNSUPPORTED_INSN` 659 | `UNSUPPORTED_TYPE` 515 |
| Fixtures | 8,681 / 1,186 | `UNKNOWN_EXTERNAL` 314 | `UNSUPPORTED_TYPE` 264 | `UNSUPPORTED_INSN` 204 |
| Public programs | 292 / 536 | `UNKNOWN_EXTERNAL` 520 | `UNSUPPORTED_INSN` 316 | `FLOAT` 76 |

`UNKNOWN_EXTERNAL` is led by `PrintStream#println(String)` (228 methods) and `AssertionError#<init>()` (217). `UNSUPPORTED_INSN` is led by `getstatic` (374), `ldc` (276) and `new` (244). M5's task 1 (constants) and task 2 (JDK models) aim at the first two.

## 5. M4-T10's deferral

- `plan/M5.md` task 7 and "Carried from M4-T10e" carry it.
- **Findings 29 and 30** of `docs/reviews/M4-T10.md` (on branch `M4-T10`) are still the known gaps on `main`: a file that Lean reads at build, or that a program reads at start-up, is in no key. Decision "M4-T10e" item 3 found that nothing in the project does either at `6928a2ea`. The same holds at `1318e2a1`:
  - `grep -rln "include_str\|initialize\|IO.FS" lean --include=*.lean` (outside `.lake`) finds only `lean/Conformance/Main.lean`. That is the runner reading its standard streams and the vectors file named on its command line, which the vectors key hashes. The line is unchanged since `6928a2ea`.
  - In `frontend/emit/src/main`, the only hit is `lean-reserved.txt`, which lists Lean's reserved words.
  - No golden under `tests/fixtures/expected/` holds `include_str` or `IO.FS.readFile`.
- **The branches are still there** (`git branch --list`, `git worktree list` at the time of this task):
  - `M4-T10` at `e1d6009e`, worktree `wt/M4-T10`. M5's task 7 reads it, and the person drops it.
  - `M4-T8d` at `f409be0f`, worktree `wt/M4-T8d`. The person drops it now that M4-T8e is merged ("Needs a human", entry 631).

## 6. Review rounds, M4 (lesson 1)

The rounds come from each `docs/reviews/M4-*.md`, and from `git show M4-T10:docs/reviews/M4-T10.md` for M4-T10. "Person" marks a round that the person allowed after a third rejection (PLAN §11.8).

| Task | Kind | Rounds | What the rejected rounds found | What ended it |
|---|---|---|---|---|
| M4-T10 | untrusted guard (which runtime definitions a result reads) | 5, all rejected (rounds 4 and 5 were the person's); never approved | Round 1: a macro's expansion, a field default, a table read by naming convention, a key taken before the build. Round 2: a namespace capture; the naming convention read by a theorem's name. Round 3: `implemented_by` on a table entry. Round 4: `csimp`, `init`. Round 5: `io_init`, a coercion's body, files read at build or at start-up (findings 18 to 30). | Decision "M4-T10c": whole runtime files, "no claim left for a probe to break". Decision "M4-T10d": whole-file keys inside a perimeter that the kernel enforces. Deferred to M5 (decision "M4-T10e"). |
| M4-T8d | untrusted guard (rule 3's readings of license texts) | 3, all rejected (PLAN §11.8) | 35, then 44, then 47 red lines: each time, texts that said the same thing in a shape the lists lacked (`docs/reviews/M4-T8d.md` line 258: "a list leaks wherever a text says the same thing in another shape"). | Replaced by M4-T8e. |
| M4-T8e | untrusted guard (the same rule, reviewed readings of exact bytes) | 5: rounds 1 to 3 rejected; round 4 (the person's) rejected; round 5 (the person's) approved. These were rounds 4 to 8 for the person. | Round 1: a reading missed statements, and the record check accepted entries for the wrong file. Round 2: a REUSE comment; values the record check skipped. Round 3: a heading-only reading, lines that Markdown hides, a lone CR. Round 4: header values read as written instead of as Markdown shows them. | Round 5: `SOURCE.md` passes only if it is byte for byte what the adapter's writer makes of its fields, a canonical re-render (`docs/reviews/M4-T8e.md` lines 174 and 175). |
| M4-T6 | untrusted guard (evidence weaving: which constructor receivers are credited) | 5: rounds 1 to 3 rejected; round 4 (the person's) rejected; round 5 (the person's) approved. F5 was left open. | Round 1: credit for an overlap that the witness made. Round 2: a fresh object stored under input the witness shares. Round 3: a receiver written before `this(…)`. Round 4: a check that follows code-array order, beaten by a jump (`Reorder.asm`). | Round 5: a pre-pass over the class's own JVM frames (ASM's `AnalyzerAdapter`), "must follow the paths, not the array" (`docs/reviews/M4-T6.md` line 554). F5 went to the follow-up task M4-T6b (`STATUS.md` line 611, the person's routing). M4-T6b took 2 rounds. |
| M4-T15b | untrusted guard (the harness's static-field walk) | 4: rounds 1 to 3 rejected; round 4 (the person's) approved | The same cost each round, a statics walk that turns a call into a timeout, each time on a new input shape: primitive arrays, then reference arrays and scalar inputs, then decoded arrays. | One early return: the walk is skipped when the input footprint holds only arrays. This covers the whole class at once; the review argues it sound (`docs/reviews/M4-T15b.md` line 388) and does not call it by-construction. |
| M4-T15a | untrusted codec | 2 | A dotted descriptor read as a class | — |
| M4-T1c | trusted lifter | 5: rounds 1 to 3 rejected; rounds 4 and 5 (the person's) approved | Round 1: exception classes that the JVM does not run as modeled, fixed one per finding (decision items 7 to 11). Round 2: the `itf` flag on `invokespecial <init>`, a `checkcast` of an interface-typed operand. Round 3 (F11): a `new` of a class the JVM cannot load or link. Round 4's F12: the same for `getfield`/`putfield`. | Rounds 4 and 5: the lifter asks the JVM's own scratch loader whether the class loads and links (`JvmVerifier.loadable`), first for `new`, then for field access. F13 (duplicate fields) went to M4-T2a's step 1. |
| M4-T2a | trusted lifter (calls, class-path index) | 4 (and the activation's round 2): rounds 1 to 3 rejected; round 4 (the person's) approved | Round 1: versioned entries of a jar that is not multi-release, a `module-info` under `META-INF/versions`, a checker that never ends on a list walk. Round 2: a class file named `module-info.class` skipped by its name; a root `module-info` taken for a JDK class. Round 3: `ACC_MODULE` read without regard to the version. | Round 4: HotSpot's own test (the flag, and major version 53 or more), in all four places. |
| M4-T4a | trusted text (`docs/naming.md`) | 3 | Sentences that read two ways | One sentence per reading |
| M4-T1a (+T1b), M4-T3a | trusted | 2 each | — | — |
| M4-T1d, T1e, T2b, T3b, T4b, T16b, T16c, T16d | trusted | 1 each (M4-T4b had a reviewer step before round 1) | — | — |
| M4-T16e, M4-F2, M4-F4, M4-R2 | untrusted | 1 each | — | — |

So most of the trusted core (M4-T1a, T1d, T1e, T2b, T3a, T3b, T4b, T16b, T16c and T16d) took 1 or 2 rounds. M4-T4a took 3, on the wording of its text. The two lifter tasks that went past 2 rounds, M4-T1c (5) and M4-T2a (4), did so on their guard parts: which classes the JVM loads, and which class files the index takes. Both ended the way the untrusted guards did, when the code asked the JVM's own loader or HotSpot's own test instead of listing cases.

## 7. M4-T2a's activation: eight attempts (lesson 2)

From `docs/notes/m4-t2a-step5-{stop,retry-stop,third,fourth,fifth,sixth,seventh,eighth}.md`, `docs/notes/m4-t2a-a17.md` and `STATUS.md` "Findings" (lines 489 to 535).

| # | Base | What stopped it | Items and owners |
|---|---|---|---|
| 1 | `b15dce5c` | `evidence --all --update` aborted on an uncaught exception after 17 s | A1, reviewer (a header: `FieldRules#both` takes an open class); A2, builder (`DiffUnits.shapes` threw before judging) |
| 2 | `b2844288` | **48 methods failed in 16 files.** The tool was right in all 48 (`docs/reviews/M4-T2a.md` line 884; `STATUS.md` line 515): 15 verdict, 2 reason-detail, 29 monitor and 2 object-input failures; 27 reviewer-owned, 21 test-writer-owned | A3 to A8 |
| 3 | `7e9901b6` | Gate red on `review/M3-T3c` at 191.3/600 s, an assertion failure: two stale readers of the set (`Manifests3c` ran the M3 prototype on M4 methods; `headers.py` missed an `.asm` file's package) | A9, A10, reviewer |
| 4 | `377c7f49` | Gate cut at its budget (602.8/600 s), every finished step ok. `review/M2-T6a`, cut by the budget, failed alone: a third stale reader | A11 to A13, reviewer. Then every review set ran alone against a scratch activation (the person's request). That sweep found two more stale readers, `M1-S1` and `M3-T6`, fixed in the same commit `f2a0e82c` (`STATUS.md` line 505). |
| 5 | `4f70ab93` | Gate cut at its budget (604.1); affected deep red at 1,956.7 s | A14, reviewer (a set's memo control inherited `GATE_FRESH=1`); A15, four sets over their CPU cap in deep with their assertions passing (triage readings, a reviewer step) |
| 6 | `ba83ce6c` | `review/M1-S1` over its cap: 61.0 judged CPU s against 60 | A16, reviewer (the set's cost) |
| 7 | `85cb1dbb` | Gate ok (292.6 s); affected deep red: `FixtureTreeTest` resolved a deferred M4-only fixture before its part filter | A17, builder-trusted; A18 (a descriptor binding of the same test) found while checking A17 alone |
| 8 | `e1da6fbd` | Passed: gate ok 231.9 s, affected deep green (4,021.9 s; the 9,999-program scale row is out of scope by design); committed `bddadedf` | — |

**What a dry run would have done.** Attempt 2's 48 failures would all have appeared in one `achates evidence --with-waiting` over the newly written fixtures. Every stale reader that attempts 3 and 4 found one at a time, and the two that only the sweep found, appeared in attempt 4's sweep: every set run alone against a scratch activation. The two module-test bugs (A17, A18) and the over-cap sets (A15, A16) came after, one per attempt. The first could have been found by the affected modules' `deepTest` against the scratch activation. The second needs a reading of each set's cost, alone, before the gate.

The person's account says "four stale review-set readers found one per attempt because the gate was cut at its budget". The record is close but differs in detail:
- Only `M2-T6a` was hidden by a cut.
- `M3-T3c` failed outright.
- `M1-S1` and `M3-T6` were found by the sweep.

## 8. The fixture checklist (lesson 3)

- **A witness for `ALIAS_ARGS` must make the shared cell differ.** 29 of attempt 2's 48 failures were `ALIAS_ARGS` witnesses whose activation showed no sharing. In 23 of them the callee copies a cell onto itself (`a[i] = b[i]` with one array twice). In 6 (`OwnArgsSameRow`) it swaps a row with itself. Either way every cell ends as it began, and fixture-format 6.2's check (5) cannot fire on any input. 21 were written by the test writer (ten files) and 8 by the reviewer (`Calls.java`) (`docs/notes/m4-t2a-step5-retry-stop.md` lines 98 to 108 and 146 to 155; `STATUS.md` lines 514 and 515). The repair kept every summary and made the write observable (`b[i] + 1`; `swap` became `mix`).
- **Read `javap` under every compiler.** `review/M4-T3a/CtorFields.java` `Box#<init>(I)V` declared `NULLABLE_FIELD` for a read that javac keeps (`getfield` at 5, `astore_2` at 8) and ECJ drops because the value is unused, so ECJ's manifest accepted (A5, `STATUS.md` line 512). The repair uses the value (`this.x = t.length`), so both compilers keep the read. It is the one case on record.
- **Derive headers again when a rule lands after the fixture.**
  - The leaf rule (M4-T16c) changed the verdicts of entries written under the final-only text. M4-F9 found `OwnTypeNonFinal` and `OwnKtOpenClass` to be `ACCEPT` under the leaf rule, where the catalog still said `REJECT` (`STATUS.md` line 545).
  - At the activation, A1 (`FieldRules#both`) and A3 (`review/M4-T1c/Casts.java`) were derived again from section 3's type classes: an open class is no type.

## 9. Resources (lesson 4)

- **Gates in a 2-CPU container.** `STATUS.md` holds 95 "Last gate" and "Latest validation" lines dated 2026-10-05 to 2026-10-08. 23 report an ok gate. At least 41 report a run cut at its 600 s budget with every finished step ok. At least 26 report a review set over its 60 CPU s cap with its assertions passing, under throttling (M4-T12's column). These counts come from a pattern match over the lines, and a line can name both a cut and a cap. Each such run took a session's time and decided nothing: the merge gate decides (decision "M2-over-budget"). The merge gates themselves were green when the host was quiet: M4-T4b's 508.7 s at load 1.73, and M4-genrun2's 252.2 s.
- **Memory grows with a run's inputs.** M4-genrun2's first run held the three compilers' lifted documents in one 2.5 GiB heap. It died with `OutOfMemoryError` after 2 h 09 min, before any unit built, and the resume died the same way in 2 minutes (`docs/runs/M4.md`, "M4-genrun2"). M4-genmem bounded the lift pass to its chunk. The 610-unit regression then passes at `-Xmx64m`, where the old whole-world control runs out of memory. M4-genrun1's programs had fitted.
- **Timeouts under host load.** The five javac timeouts of M4-genrun2's resume ran beside a mutation run at load 10 to 27, and pass alone. Two `JvmRunCommandTest` timing assertions failed in M4-genmem's gate at load above 30 (`STATUS.md` line 585). The merge gates since were green: M4-T9a 364.7 s, M4-T9b 410.3 s, M4-genrun2 252.2 s.
- **Long runs.** M4-genrun1 took about 10 h at low priority, M4-genrun2 about 8 h of runs, and M4-T9a's mutation splice 1 h 41 min.
- **Known memory row for the deep profile.** `diff --profile deep` gives `review/M3-T4b/Checks#sizeFromElem([II)I` a `crash` row in the agent container, under javac and ECJ, 657 rows each. The JVM says `out-of-memory` for the array count, and the model's process panics out of memory (`docs/notes/M4-T1a-gate.md` section 5; `STATUS.md` line 560). The same unit on a scratch `main` fails the same way. No full deep profile has run since.

## 10. `STATUS.md` and the union driver (lesson 5)

- `.gitattributes` gives `STATUS.md` `merge=union`. When two sides change the same hunk, union keeps both sides' lines, so each side's deletions come back from the other.
- At `a1d8dac4` (main into M4-R2), **24 lines came back**:
  - 22 waiting lines of M4-T16e and the M4-leaf comment above them, which `main` had removed at M4-T16e's activation;
  - the `review/M4/` waiting line, which the branch had removed for its own activation.
- `1bfc82d6` (builder-trusted, "remove waiting entries restored by union merge") deleted the 24. Its record does not say what found them.
- `achates fixtures lint` refuses a waiting line over a part that has a golden (`waiting-active`, `frontend/fixture/.../FixtureSet.java` line 204), which these lines were. The person's account is that the lint caught it.
- Earlier instances: M4-T14's merge (`b670ab84`), M4-T11a's (`ba214504`) and `Merge M4-T3a` (`6a9e2908`; decisions "M4-decide" item 6 and "M4-S2" item 12).
- Only waiting lines have a check. A line restored in another section passes silently.

## 11. The cold Gradle step after a merge of `main` (lesson 6)

`docs/runs/M4.md`, "M4-genrun2, the commit hook's Gradle step":
- After the merge of `main` (`9693b8d4`), the branch's sources had no Gradle outputs or build-cache entries. So `make t0`'s step `gradle test (excluding deep, gate)` compiled and ran the whole suite: **125 s wall on a quiet host** (399 test-seconds on 4 CPUs), against its 57 s budget.
- It was killed four times.
- With the outputs warm the step takes 0.7 s, and `make t0` passes in 7.2 s.
- The routing is triage's "Needs a human" entry (`STATUS.md` line 599): `ops/`'s merge path, or the session, runs the Gradle command once after the merge.

## 12. The structurer's deep-test JVM and its code cache (lesson 7)

- In attempt 7 (`docs/notes/m4-t2a-step5-seventh.md` lines 235 to 239), the structure test worker reported at **1,619.027 s**: "49,152 KB cache, 49,133 KB used, compiler disabled". The `gradle deepTest (affected since main)` row took **2,335.3 s** (38.9 min) over five modules. The structure suites are about 2,322 s of it (summed from `m4-t2a-step5-seventh-findings.json`).
- It recurred in attempt 8 at **1,454.063 s** (49,148 KB used; the deepTest row 2,233.4 s; `m4-t2a-step5-eighth.md` lines 169 and 187 to 189).
- *A likely cause, not yet shown.* `build-logic/src/main/java/achates/convention/JavaModulePlugin.java` (line 70) gives every `Test` task, `deepTest` included, `-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`. The comment says this is for "a test JVM [that] lives for seconds to a minute". With C1 alone the JVM's default code cache is 48 MB, the 49,152 KB of the warning. The JDK here (OpenJDK 21.0.12.1) gives `ReservedCodeCacheSize` = 50,331,648 under those flags (`-XX:+PrintFlagsFinal`), and 251,658,240 without them. A JVM that lives 25 minutes or more fills the smaller cache, and from then on it interprets the code that is not yet compiled.
- Nothing routes it: the notes and `docs/reviews/M4-T2a.md` (line 485) record it with no setting changed.
- `build-logic/` is an untrusted builder's path.

## 13. Where each entry of `STATUS.md` went

Lines of `git show 5d9dfa53:STATUS.md`. "Removed" means the entry is in that file and no longer in `STATUS.md`.

- **Blockers.** 479, 481, 482 and 484 are all resolved by their own text. Removed; the section is empty.
- **Findings.**
  - *Closed by the M4-T2a activation and its review, approved* (A1 to A18, steps 1 to 4, the prerequisites): 489 (superseded by 491 and M4-T16e's Done line), 491, 493, 495, 497, 499, 500, 503 to 505, 507, 508, 510 to 516, 520, 521, 523, 526, 528, 530 to 532, 535, 537, 539 and 541. Removed.
  - *Answered:*
    - 533, by the reviewer. Its one optional sentence of L34 is routed below.
    - 534, closed by M4-T6: the pending kinds are judged since.
    - 545: (1) by M4-F9. (2) The text reads one way: example 17's `tickAcc` is the method with the open-class parameter (`UNSUPPORTED_TYPE`), and its callers get `UNKNOWN_EXTERNAL`, as the sentence after the example says. `evidence --all` passes (10,773 methods, M4-T9a).
    - 554: the tool and the headers agree since the activation. Its (3) was closed by M4-S2.
    - Removed.
  - *Done by the task it named:*
    - 546 and 562 (M4-T2b, M4-T4a, M4-T4b). 562's sentence for the cli goes with 559.
    - 551 and 552 (M4-S2), 553 (M4-T1e's review), 555 (M4-T1d; its `dumps.py` part by the reviewer, Blockers 484), 558 (the sets brought to M4), 561 (round 2), 565 (A17).
    - 566 and 577 (M4-T16b), 567 (M4-T2a's step 1; `Refusal.java` writes U+FFFD), 569 (M4-T7b), 571, 572, 574 (M4-T13: "refused by the lifter or the checker"), and 575, 576 and 578 (M4-F8).
    - 543's three points (the reviewer steps and the activation).
    - 548 and 550.
    - Removed.
  - *Routed to `plan/M5.md`, "Carried from M4-S3":*
    - The test writer's coverage asks: 525 (`module-info` and class-index cases), 542 (module-only cases), 544 and 547 (M4-T4b's combinations) and 568 (class names that 2.2 forbids, a `detail` with U+0085).
    - Text notes for the owners of `docs/ownership.md` and `docs/ir-spec.md`: 533 (L34's platform sentence), 543's nestmate question (L33), 549 (M4-T2b's N1 to N3), 556 (L32 through `this` only, as a second line of defence; the checker's rules 4 and 5 hold without it), 563, and M4-R2's notes N1 and N2.
    - The cli's exit code on `NodeNotHandled`: 559 and 562's last sentence.
    - Removed.
  - *Routed to `plan/C1.md`, "Carried from M4-S3":* 560, the deep profile's memory row. Removed.
  - *Routed to `plan/M7.md`, "Carried from M4-S3":* 573, the two "comes with M2" messages that go with `--split-files`. Removed.
- **Failures under triage.**
  - 581 and 584: closed by their own text.
  - 583: classified; its hand-off is "Needs a human" 599, which stays.
  - 585: environment; the merge gates since were green (section 9).
  - 587 and 589: closed by A15, A16 and the eighth activation.
  - 591: closed by A17.
  - All removed; the section is empty.
- **Needs a human.**
  - *Done or answered, removed:*
    - 611 to 614, 616, 618 to 620, 622;
    - 623 (decision "M4-S2", item 13) and 624 (decision "M4-leaf");
    - 625 to 630, 649 to 654 (v3 approved and merged), 655 to 664 (v2 approved, `0fc20c6f`, merged with M4-T16a);
    - 672 (`clang` SIGBUS: no report since M3-T2, through M4's gates).
  - *631 to 643:* done (M4-T8e merged), except its last point: the person drops branch `M4-T8d`. That point is kept, alone.
  - *Kept:*
    - 599, with lesson 6;
    - 601 to 610, with section 5's reading;
    - 644, 645, 646 (with M4-genrun2's times), 647, 665;
    - 666, with lesson 5's instance;
    - 667;
    - 668, with lesson 4;
    - 669 to 671.
