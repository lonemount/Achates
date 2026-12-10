status: approved

# Promise v5 (layout only): the reviewer's reading, round 1

**Reviewer**, 2026-10-24, branch `M7-P1` at `21295cb53` (the draft `c5d9c8544`; base `main` = `90d0a0fc1`). The request: `plan/M7-tasks.md`, "M7-P1", and the carried entry it cites (`plan/M6-tasks.md`, "Promise v5, layout only", with "Carried from M6-G4's R1"). Read: v4 (`git show main:docs/promise/<file>`), v5 (`docs/promise/*.md` on this branch), and the texts they cite where a finding needed one (`PLAN.md` §11.7, §13; `scripts/check-promise.sh`, `scripts/approve-promise.sh`, `ops/merge`). Not read: `docs/notes/promise-v5-summary.md`, the generator, the sentence script, decision "M7-P1, the v5 draft", or any other review of v5. No fixture filed, no review set, no gate: a promise text review.

## The property

v5 means what v4 means, read against v4 alone. Every case and claim of v4 is in v5 with the same meaning and scope; nothing is added; each removed sentence names no case and carries no claim; M6-G4's R1 wording is carried (the one wording change that the person's standing answer (a), `8f20f80f`, sends into v5); and `docs/promise/evidence-assumptions.md` falls under `scripts/check-promise.sh`'s glob.

## How I checked

My own scripts under `build/rvp5/` (not committed): every v4 line looked up verbatim in the v5 files; the lines that are not verbatim paired by similarity and diffed word by word; the four moved blocks compared line by line, in order; every section reference in `evidence-assumptions.md` listed with its context and resolved in its new file; every sentence of the page traced to its v4 source.

## Findings

### F1. M6-G4's R1 wording is not in v5

- **v4** (`soundness.md` section 7, the row "Heap-shape monitor and verdict evidence (checks 3 and 4)", column "When it runs"): "On every differential run and every fixture (from M3)".
- **v5** (`evidence-assumptions.md` section 1, the same row and column): "On every differential run and every fixture (from M3)". Unchanged; no other v5 sentence names verdict fixtures, document fixtures or stop fixtures (grep of `docs/promise/*.md`).
- **Why it fails the property.** `plan/M6-tasks.md`, "Carried from M6-G4's R1", and `plan/M7.md`'s carried item say that v5's wording of this cell names verdict fixtures with class files, so that a document fixture (M6-G4) and a stop fixture (M6-G3), which carry no verdict evidence, are outside the sentence as they are outside the claim. `plan/M7-tasks.md`, "M7-P1": "M6-G4's R1 wording kept". As drafted, the sentence still says that verdict evidence runs on a document fixture, which it does not, so the M6-G4 note's section 3 stays the reading after v5.
- **Repair.** The cell reads, for instance, "On every differential run and every verdict fixture with class files, whose verdict is about code that the JVM runs (from M3)". Then the texts that say the moved sections are unchanged must name the one change: `evidence-assumptions.md`'s version line ("with their text unchanged but for references") and the forward under `soundness.md` section 7 ("its text unchanged but for its references") add "and M6-G4's R1 wording of section 1's row for checks 3 and 4".
- **Owner.** Architect.

### F2. The page's A: the standing conditions "listed", and one condition of A missing

- **v4.** `assumptions.md` section 3: "Three conditions are part of every A without being listed, because they are about the JVM and the code it runs rather than about one method". The same section, "Two kinds of condition": "and, from M6, the condition that `soundness.md` section 5, item 2 states on the classes of the pinned Kotlin standard library's packages, for a method whose IR document a run of Achates with that library on its class path wrote. Like the standing conditions, it is part of A without being listed." `soundness.md` 5, item 2: "an execution in which the JVM has defined such a class, before or during the activation, is outside A. This does not rest on standing condition 2". `soundness.md` 3.1 lists it among the places where A is narrower ("The classes of the standard library's packages (from M6)").
- **v5** (the page, "The conditions"): "A is what the manifest lists (`assumptions.md` section 4): its words (`nonnull`, …, `no_oom`; `assumptions.md` section 2) and the three standing conditions of `assumptions.md` section 3 (*The JVM and the classes*; *Code that Achates did not read*; *No other virtual machine error*)."
- **Two differences.** (a) The colon makes the standing conditions part of what the manifest lists, which v4 says they are not. (b) The enumeration of A has no place for the fourth unlisted condition, which v4 states apart from the standing conditions.
- **Scenario for (b).** An accepted Kotlin method `fun total(xs: IntArray): Int = xs.sum()`, whose IR document Achates wrote with the pinned standard library on its class path. Before the call, the program defines `kotlin.Extra` from bytes it generates, in its own `ClassLoader` subclass by `defineClass` (only `java.*` is a prohibited name). The activation never touches `kotlin.Extra`. v4: outside A, "whatever the class does" (`soundness.md` 3.1). By the page: inside A. The words hold, and standing condition 1 binds only the library classes that the activation depends on, so the page's claim covers an execution that v4's does not.
- **Repair.** "A is the words that the manifest lists (`assumptions.md` section 4: …; section 2), and, part of every A without being listed, the three standing conditions of `assumptions.md` section 3 (…) and, from M6, the condition of section 5, item 2 on the classes of the pinned Kotlin standard library's packages."
- **Owner.** Architect.

### F3. The page's rule for where it differs covers only "says less"

- **v4.** There is no page. Every claim sentence is in a section.
- **v5** (the page, its first paragraph): "It adds nothing to them, and where it says less, they govern."
- **Why it fails the property.** The page is promise text, so where a page sentence and a section disagree, the package contradicts itself unless a rule settles it. This rule settles an omission only if "says less" means fewer words. If it means a weaker claim, then an exclusion that the page leaves out is a stronger claim, and the rule does not cover it. Instances:
  - F2 and F4, where the page says something other than the sections, not less.
  - The page's "What it does not cover" against v4's section 4. It drops "time, and memory" from "Effects on anything other than the arguments and the result, time, and memory". It also drops "A call of `m` whose class fails to initialize", "a method paired with a manifest written from another document", "A definition that someone writes into `JdkExternal_Template.lean`", and the edited package ("or edited"). Read alone, the page's list has the claim cover how long `m` takes.
  - The page's "Calls" drops "in `AchatesExec`" from v4's "a model in `AchatesExec` of a method of the pinned Kotlin standard library". Read alone, a model of a library method written anywhere would make it an external.
- **Repair.** "It adds nothing to them. Where it and they differ, in what it says or in what it leaves out, they govern." Restore "in `AchatesExec`" in "Calls".
- **Owner.** Architect.

### F4. The page's trusted base leaves out `kotlin-metadata-jvm`

- **v4** (`soundness.md` 6.1): "A library that a part reads its input through is trusted with that part. PLAN's list names two: ASM for the lifter, and `jackson-core` for the IR's reader. This file names the third: `kotlin-metadata-jvm` for the Kotlin metadata reader (above)." The table row: "The Kotlin metadata reader | `frontend/kotlin` (M6), through the pinned `kotlin-metadata-jvm` library".
- **v5** (the page, "What it rests on"): "It rests on the trusted base, PLAN §13's list: ASM, the lifter, the structurer, the ownership checker, the Kotlin metadata reader and the emitter; the IR's records, reader, writer and validator (`frontend/ir`), with Jackson's streaming parser under the reader; …"
- **Why it fails the property.** The page names both libraries that PLAN's list names, ASM and Jackson's parser, under the part it serves, but not the third. Its apposition "the trusted base, PLAN §13's list:" makes that list the whole base. That changes what the claim is said to rest on, which `soundness.md`'s paragraph right after the page counts as a change to the package ("changing what the claim is said to rest on").
- **Scenario.** `fun f(s: String): Int = 1`, public. A defect in the library's decoding of the type flags reports `s` as `String?`. The IR then marks `s` `nullable`, `nonnull(p)`'s first part is waived, and a `null` argument is inside A (v4 3.1, "Where A is wider"). The correct flag would keep it out. On `null`, the JVM throws `NullPointerException` from the compiler's `Intrinsics.checkNotNullParameter` at entry. If the model takes that intrinsic for a no-op, it returns `ok 1`. The resulting counterexample's cause is the library, which v4 trusts: 6.1 trusts the reader for "the `nullable` and `unsigned` flags of the IR (D12)", "through the pinned `kotlin-metadata-jvm` library". The page's base does not hold that library.
- **Repair.** "… the Kotlin metadata reader, with the pinned `kotlin-metadata-jvm` under it (6.1), and the emitter; …", and "the trusted base (section 6): PLAN §13's list, …".
- **Owner.** Architect.

### F5. `evidence-assumptions.md`'s contents line says that the harness meets the words of A by construction

- **v4.** `assumptions.md` section 5: "The run conditions cannot be chosen. The harness sets up what it can, and the rest shows when the run happens". `soundness.md` section 7: "The harness meets some run conditions by construction".
- **v5** (`evidence-assumptions.md`, the list after "This file says"): "how the harness meets the words of A by construction, the launch of the evidence's JVMs among them (section 3);". This is a new sentence, and its own section 3 says otherwise.
- **Scenario.** `no_stack_overflow` and `no_oom`. Nothing in the harness builds them: a `StackOverflowError` shows as the runner's `fail`, a mismatch to investigate (section 3). By the contents line, the run meets them by construction. The same holds for `closed_world`, for which "never a pass" is not even the safety net (section 3's last paragraph).
- **Repair.** "how the tests meet the words of A: the entry conditions by construction, the run conditions where the harness can set them up and otherwise by what the run shows, the launch of the evidence's JVMs among them (section 3);". Or simply v4's heading: "how the tests meet the words (section 3)".
- **Owner.** Architect.

## Observations (not findings)

- **O1.** `assumptions.md` 3, standing condition 1, *Another JVM*: the bullet *The second way: its classes are the pinned ones by content* (its parenthesis "*The classes that linking loads* and section 5, item 2 ask for the bytes themselves") and the bullet *What each way decides, and what neither does* ("and section 5, item 2's condition") cite `soundness.md` section 5, item 2 without the file name. This was so in v4, where `assumptions.md` section 5 has no item 2 either. v5's forward under `assumptions.md` section 5 ("A citation of `assumptions.md` section 5 from before v5 reads there") now sends them to `evidence-assumptions.md` section 3, which also has no item 2. The meaning is unchanged; the repair is to name the file: "`soundness.md` section 5, item 2".
- **O2.** `PLAN.md` §11.7: "`docs/promise/` holds five files". v5 makes six. The lock covers the sixth (below), but §11.7's sentence is out of date once v5 is approved. Owner: the person (PLAN's text).
- **O3.** `scripts/gate.sh`'s `GRADLE_LEFT_OUT` names the five unread promise texts, not `evidence-assumptions.md`. A change to it therefore changes the Gradle key and reruns T0's tests. That errs safe (the self-test "a new promise file changes the Gradle key" expects it), so it costs time only. Owner: builder.
- **O4.** `plan/M7-tasks.md`'s "every sentence that names no case and carries no claim removed" is not done over the bodies of the files. The draft's STATUS line leaves the sweep over `assumptions.md` and `same-behavior.md` to the person. This review checks only that each sentence the draft did remove names no case and carries no claim.
- **O5.** `evidence-assumptions.md`'s paragraph after the contents ("`assumptions.md` names the place (*The controlled launch* and the evidence's options, section 3; the two checks of the evidence's JVM image, section 3)") does not say whose section 3 it means. Both readings find the text (`assumptions.md` 3 cites, `evidence-assumptions.md` 3 holds).

## What held

- **Every v4 paragraph is in v5.** Each v4 line is in v5 verbatim, or with references rewritten, or is one of the removals below. `licenses.md` and `proof-templates.md` are byte for byte v4's.
- **The moved blocks.** Line for line and in order: `soundness.md` section 7 → `evidence-assumptions.md` 1 (37 lines), 6.3 → 2 (9), `assumptions.md` 5 → 3 (27), `same-behavior.md` 5 → 4 (19).
- **The reference rewrites.** Every changed word in a paired line is a reference, and each new target holds the cited text. Checked by hand, among them `(soundness.md sections 6.3 and 1)` → `(section 2; soundness.md section 1)`, "(but the options that section 5 names, below)" → "…`evidence-assumptions.md` section 3 names)", and `(3.1, items 1 and 2)` → `(same-behavior.md 3.1, …)`. Outside O1, no unchanged sentence of the package cites `soundness.md` 6.3 or 7, `assumptions.md` 5 or `same-behavior.md` 5 without the file name. The four forwards keep the old numbers, and the numbering of every other section is unchanged.
- **The split bullet.** `soundness.md` 1's *The JVM that `achates extract` runs on* has eight sentences in v4. In v5, five are verbatim, three carry reference changes only, and one forward sentence is new. Two of the three sit in `evidence-assumptions.md` 5, beside the sentence that defines the pinned JDK by its files. The claim's scope sentence ("One that such a build of Achates wrote on a copy … was written on the pinned JDK, and the claim is about it") stays in `soundness.md` 1, and "such a build" still has its referent.
- **The removals.** `soundness.md`'s outline ("This file says what Achates promises …" and its six items) and the lineage in the three version lines name no case and carry no claim.
- **The claim's quote.** The page's claim is byte for byte v4 section 2's quote of PLAN §13 and `PLAN.md` line 667.
- **The rest of the page.** Its other sentences trace to v4: section 1 for "what it is about"; 3.1 for the conditions, its "A holds more …, and in two places less" (two bullets under "wider") and "A `bound` narrows nothing"; 3.3 for "Agree"; section 2 and 3.4 for "No bound"; section 2 for the footprint; section 5 for "Calls"; section 6 and 6.4 for "What it rests on", F4 aside; section 7's table rows for "What tests it"; section 8 for "A counterexample". The standing conditions' three names are `assumptions.md` 3's headings.
- **The lock.** `scripts/check-promise.sh` and `scripts/approve-promise.sh` both iterate `docs/promise/*.md`, so `evidence-assumptions.md` is hashed into the lock and checked against it. `ops/merge`'s `^docs/promise/[^/]+\.md$` requires both reviews for it.

## Round 2

**Reviewer**, 2026-10-24, branch `M7-P1` at `9e73b790f` (round 1's repairs, decision "M7-P1, round 2"), lane S2, nothing timed. The architect's line "M7-P1 architect, round 1's repairs; round 2 of both reviews next" is committed in `9e73b790f`, and the tree was clean. This file's first line read `status: rejected`, not `status: requested (round 2)`. The architect's line says why: `docs/reviews/**` is outside the architect's paths. That line names `promise-v5-r2.md` for round 2; the brief of this session puts round 2 here, under this heading, and `ops/merge`'s `promise-[a-z0-9]+\.md` matches this name and not that one. v4 is `main`'s `docs/promise/`, unchanged since `90d0a0fc1` (`main` is now `6dde5aeae`). Read: `git diff 21295cb53 9e73b790f -- docs/promise/`, 13 changed lines in `soundness.md`, `evidence-assumptions.md` and `assumptions.md`; the v4 text that each one restates; the texts they cite (`plan/M6-tasks.md`, "Carried from M6-G4's R1"; decision "M6-G4-r1"; PLAN §13). Not read: `docs/notes/promise-v5-summary.md`, `docs/notes/promise-v5-build.py`, decision "M7-P1, round 2", any other note, or the second opinion's file.

**The property** is round 1's. v5 means what v4 means, read against v4 alone, and M6-G4's R1 wording is the one wording change. Checked again over each changed line. `licenses.md`, `proof-templates.md` and `APPROVED.lock` are `main`'s.

### Round 1's findings

| | v5 at `9e73b790f` | |
|---|---|---|
| F1 | `evidence-assumptions.md` 1, the row for checks 3 and 4: "On every differential run and every verdict fixture with class files, whose verdict is about code that the JVM runs (from M3)". These are the words of the carried entry ("names verdict fixtures with class files, whose verdicts are about code that the JVM runs"). The version line ("unchanged but for references and one wording … The one wording is M6-G4's R1") and the forward under `soundness.md` 7 ("and M6-G4's R1 wording of section 1's row for checks 3 and 4") both name it. No other sentence of the package says where checks 3 and 4 run (grep "verdict evidence", "every fixture", "document fixture"). | closed |
| F2 | The page: "A is the words that the manifest lists (…), and, part of every A without being listed, the three standing conditions … and, from M6, the condition of section 5, item 2 on the classes of the pinned Kotlin standard library's packages, for a method whose IR document a run of Achates with that library on its class path wrote." (a) The standing conditions are no longer among what the manifest lists. (b) The fourth condition is there, with v4 `assumptions.md` 3's qualifier word for word, so the `kotlin.Extra` execution is outside A by the page as by `soundness.md` 5, item 2. The bare "section 5, item 2" is `soundness.md`'s own, as in its 3.1 (lines 109 and 110). | closed |
| F3 | "It adds nothing to them. Where it and they differ, in what it says or in what it leaves out, they govern." This covers both a page sentence that says otherwise and an exclusion that the page leaves out (a class that fails to initialize, a manifest from another document, `JdkExternal_Template.lean`, "or edited", the milestone qualifiers in "Calls"). "time, and memory" is back as in v4's section 4 bullet, and "in `AchatesExec`" as in v4's section 5. | closed |
| F4 | "It rests on the trusted base (section 6): PLAN §13's list, ASM, …, the Kotlin metadata reader, with the pinned `kotlin-metadata-jvm` under it (6.1), and the emitter; …". The base is section 6's. The third library sits under its part and is cited to 6.1, which says that PLAN's list names two and this file the third. Whether the comma after "PLAN §13's list" is read as an apposition or as one more item, the set is the same. The scenario's cause, the library's flag decoding, is in the page's base. | closed |
| F5 | The contents line: "how the tests meet the words, and the controlled launch of the evidence's JVMs (section 3);". That is v4's heading of `assumptions.md` 5, and *The controlled launch* is a bullet of section 3. Nothing says that the run conditions are met by construction. | closed |

O1 is done: `soundness.md` is named on both citations in `assumptions.md` 3, *Another JVM*. The bytes "that ask for the bytes themselves" and the condition that "stays a condition" are `soundness.md` 5, item 2's, whose file the same bullet's first sentence names, and v4's `assumptions.md` 5 has no numbered items. O5 is done ("in this file", "all in section 3 of this file"). O2 to O4 are not texts of this round.

### The other changed sentences

- `evidence-assumptions.md` 1, *The argument*: "the first two bullets of the claim (`soundness.md` section 2) say how". In v4 (`soundness.md` 7) the sentence is the first bullet of *The argument*, so "the first two bullets" could only be the claim's return and throw bullets. The referent is the same.
- The version lines: only `evidence-assumptions.md`'s says "text unchanged", and it names the wording. `soundness.md`'s says "v4's meaning". The forwards under `assumptions.md` 5 and `same-behavior.md` 5 are about sections 3 and 4, which R1 does not touch.

### Observations (round 2, not findings)

- **O6.** The paragraph after the contents says that `assumptions.md` "names the place in this file (…, all in section 3 of this file)". Standing condition 1 also cites this file's section 4 ("a timeout is not one", `assumptions.md` line 248) and section 1 (line 249). Read as the whole list, the parenthesis is short. Each citation is exact, though, and the sentence names no case. A possible wording: "names the places in this file, among them …".
- **O7.** The version line says "which is what v4's sentence named". v4's words are "every fixture"; it is decision "M6-G4-r1", the person's answer (a), that reads them as verdict fixtures with class files. "which is how decision "M6-G4-r1" reads v4's sentence" would say so without a claim about v4's words. It is a version line and names no case.

**Verdict, round 2: approved.** F1 to F5 are closed, and no changed sentence widens, narrows or adds to v4's meaning. No fixture was filed, no review set was run and no gate was run: this is a promise text review.
