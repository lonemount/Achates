# M6-T4a, the fourth redesign after step 0's round 4: the evidence

Architect, 2026-10-13, on branch `M6-T4a`, after the reviewer's round 4 (`docs/reviews/M6-T4a.md`, "Step 0, round 4", at
`38e6c605`; the set `tests/fixtures/review/M6-T4a/`, 438 checks and the sweep). The person allowed a fifth round that day, at
about 15:30 on their clock (UTC-7; 22:30 UTC), under PLAN §11.8. The redesign is `plan/M6-tasks.md`, "Task 4: the design"; the
reasons are in decision "M6-T4a-r4". It is limited to F7 and the notes N30 to N32. This note holds what the redesign rests on
that the plan does not quote:
- section 1: F7, the rule's one statement, and the mechanical check against the reviewer's own readings;
- section 2: every place that worded the rule, and what each does now;
- section 3: where each note N30 to N34 went;
- section 4: promise v4's draft (M6-P1), sentence by sentence;
- section 5: the runs.

This note states neither the rule nor the checks. Both are `plan/M6-tasks.md`, KS1, "The validator's rule is the definition,
read on the records": its table and the rule under it, and V1 to V6.

## 1. F7: the rule is stated once

**What F7 is, by class.** At `2683ea7b` the rule on records had two wordings of its own. The plan's (c) read "every name of it but
the root has a record whose `super` is the candidate record that lists it". The note's (c) read "every listed name has a record
whose `super` is its lister". The two parted on a root that a list of its own tree names (`F7a` to `F7c`), and the plan's
presumed one lister (`F7d`). V3 and KS1 (c) on class files exempt no entry. The class is a second wording of one rule, which can
drift from the first. Repairing the clause would leave two wordings, so the redesign leaves one.

**The one statement.** The plan's KS1 bullet is now a table. Its left column quotes KS1's own clauses on class files: the Words'
candidate, tree, root, node and variant, and (c) to (e). Round 2 wrote them, and rounds 3 and 4 held them byte for byte. The right
column is the same clauses on records. A fixed list of word substitutions makes it from the left column: a class by its name,
a class file by its record, the flags by `kind`, `super_class` by `super`, the attribute by the mark and the list. The
substitutions keep KS1's quantifiers and their order. So (c) on records is KS1's (c), per entry, the root's own list included.
What the right column drops is listed beside it. It is what "What a record cannot hold" said, less the list's length, which the
record shows (N33). V1 to V6 are kept word for word, as the one statement of the checks.

The other two options of the brief were weighed (decision "M6-T4a-r4", "The other forms"):
- *The note's per-entry wording, as it stood:* its "its lister" presumes one lister, as the plan's did. The table's (c)
  quantifies over entries, as KS1 (c) does.
- *The six checks as the definition:* the claim that the marked records are the nodes of KS1's closed trees still needs KS1
  read on records. That reading would then live in the proof, as a second text. The table makes it KS1's own clauses, checkable
  word by word, and V is proved equal to it (r3, section 1) and measured (below).

**The mechanical check.** `docs/notes/m6-t4a-r4/Trees4W.java` is the reviewer's `tests/fixtures/review/M6-T4a/tools/Trees4.java`,
with every line kept and in order. It differs in its class name and in added lines: reading W, which computes the table's
right column and the rule under it clause by clause, and the lines that print W. W was written from the plan's table, not from
the reviewer's reading N of the note. W walks the entries of each candidate record's list for (c), and every list of the tree
for (e), as the table words them. N walks the members of the tree and their listers, and reads (e) on candidate records'
lists. The two read the same pairs for (c). For (e) they differ only on a marked record that is no candidate record, which is
never a node, so the rule fails on that document under both. Every line that W adds to the output starts with `  W`, so the output without
those lines is the reviewer's pin. `diff tests/fixtures/review/M6-T4a/tools/Trees4.java docs/notes/m6-t4a-r4/Trees4W.java`
shows one line on the reviewer's side, `public final class Trees4 {`.

From the repository root, inside the agent image (about 6 CPU s):
```
d=build/m6t4a-r4b; mkdir -p $d/cls && javac -J-XX:ActiveProcessorCount=1 -J-XX:TieredStopAtLevel=1 -nowarn -d $d/cls docs/notes/m6-t4a-r4/Trees4W.java && java -XX:ActiveProcessorCount=1 -XX:+UseSerialGC -XX:-UsePerfData -cp $d/cls review.Trees4W > $d/w.txt && grep -v "^  W" $d/w.txt | cmp - tests/fixtures/review/M6-T4a/expected/trees.txt && grep -c "^  W" $d/w.txt
```
It prints `35` (four sweep lines and 31 plant lines of W) and exits 0. The output is `docs/notes/m6-t4a-r4/w.txt`.

| Documents (the reviewer's) | Count | W against V1 to V6 | W against N (the note's per-entry reading) | W against the plan's sentence of `2683ea7b`, P(all) |
|---|---|---|---|---|
| sweep A: two names, all four kinds, lists of up to three names | 431,649 | **0** | **0** | 45 |
| sweep B: three names, kinds `final`, `class`, `abstract`, lists of up to two | 36,264,691 | **0** | **0** | 1,453 |
| random C: four names, seed 4 | 1,000,000 | **0** | **0** | 2,119 |
| random D: six names, seed 6 | 500,000 | **0** | **0** | 484 |
| the reviewer's plants (`F7a` to `F7d`, `F6a` to `F6c''`, `T1` to `T16`, `K1` to `K8`) | 31 | as V on all 31 (8 hold, 23 fail) | as N | |

The last column equals the pin's "P(all) disagrees with V" on each sweep, so W parts from the third redesign's sentence exactly
where V does. The pin shows each such document to be a root named by a list of its own tree. On `F7a` to `F7d`, W fails, as V
does (V3).

## 2. Every place that worded the rule, and what each does now

The places were found by searching M6-T4a's files for the rule's words, not from memory:
```
grep -n "candidate record\|V1 to V6\|its lister\|nodes of the closed trees" plan/M6-tasks.md plan/M6.md docs/decisions.md STATUS.md docs/notes/m6-t4a-r2.md docs/notes/m6-t4a-r3.md docs/notes/m6-t4a-r3/Trees.java
```

| Place | Before | Now |
|---|---|---|
| `plan/M6-tasks.md`, KS1, "The validator's rule is the definition, read on the records" | the third redesign's four bullets, (c) with "but the root" | **the one statement**: the table, the rule under it, the substitutions, what the right column drops; V1 to V6 unchanged |
| `plan/M6-tasks.md`, "The six are the rule" and its *Measured* | the proof's summary, in the rule's words | unchanged; one *Measured against the one statement* added (section 1) |
| `plan/M6-tasks.md`, "Redesigned after round 3" | quotes the rule's sentence | unchanged: a record of round 3's redesign, and the sentence it quotes is the rule's |
| `plan/M6-tasks.md`, "Redesigned after round 4", round 5's question, M6-T4a's "It writes", M6-T4b's work line | — | describe the repair, or name "V1 to V6"; none words the rule |
| `docs/notes/m6-t4a-r3.md`, section 1 | worded D, V and what stays the lifter's | points to the plan (amended); the proof uses the plan's words |
| `docs/notes/m6-t4a-r3/Trees.java`, D's comment | worded D | points to the plan (amended). Its output is unchanged, run again (section 5) |
| decision "M6-T4a-r3", items 1 and 2 | worded D and V | marked: the record of that decision, not a statement |
| decision "M6-T4a-r4"; `STATUS.md`'s current lines | — | point to the plan |
| records: the reviews, decisions "M6-T4a-r1" and "M6-T4a-r2", the notes r1 and r2, the commit messages, `STATUS.md`'s history, the header of the reviewer's `Trees4.java` | say what was decided or found then | unchanged. The statement names them as records, in one sentence |

When M6-T4a's text exists it is the statement: "It writes" asks it to state the rule once, as the table and the rule, and V1 to
V6 once, with every other sentence of the text citing them.

## 3. Where each note went

- **N30** (an `object` case tested with `is`). Round 4's `kt/Seal4r4.kt`, section 5: kotlinc writes `s is O4` as
  `aload 0; instanceof review/O4; ifeq`. `O4` is final and its node lists it, so it is a variant (KS1), a type (KS2.1, no
  instance field), and the test is KS3.1's: `isObj`, `whenIsObj`, `notObj` from v4, `isObjLocal` before v4. The refused form is
  the equality one, `when (s) { O4 -> … }`, which kotlinc writes as `getstatic O4.INSTANCE` and `Intrinsics.areEqual` (`obj`,
  `whenEqObj`, `whenObjA`). Placed in "What the form refuses" and in KS5's parenthesis, which no longer cites KD2 (companions'
  constants, no test). KS3.4's "refused anyway at `areEqual`" speaks of `obj`, the equality form, and stays.
- **N31** (KS2.2's open variants). KS2.1's rule decides, by `docs/ownership.md` section 3. The sentence now says so, and gives
  its list "for instance": `float` and `double`, a platform class, an analysed class that is no type, a node's type. Round 4's
  `F4` (`float`) and `Own4` (an analysed open class) are among them.
- **N32** (KS4, "Where Link(E) finds E"). The third redesign's premise was that L12's loader has no source for a class of the
  pinned standard library. The lifter has one:
  - `docs/ir-spec.md` L12: "The loader answers an image name from the platform loader; otherwise a class-path name outside
    `java/` from World's bytes; otherwise not found";
  - `frontend/lift`'s `ClassPath.of` flags as platform the class-path element that is the pinned library's jar;
  - `World` reads that element's classes with origin `LIBRARY`;
  - `JvmVerifier.own` hands every name outside `java/` and the image to `World.classFile`.
  
  So on every kotlinc fixture (7.1: the library is on its class path) Link(E) defines E from the bytes that 2.6's sentence
  read. The text adds no source and says so. Without the pinned library on the class path, the run reads none of its classes,
  the sentence makes no class modeled, and E's `new` is refused as today. Adding a source would have changed L12's loader, and
  that is no reading of it.
- **N33** ("What a record cannot hold" listed the attribute's non-emptiness): closed with F7. The table's list of what the
  right column drops leaves the entries to the record, and V2 reads them.
- **N34** (`nestmates.md`'s lines confirmed on round 4's classes): nothing to change. M6-T4a's text writes the note.

## 4. Promise v4's draft (M6-P1): no sentence that it carries changes

The draft is on branch `M6-P1` (`git show M6-P1:docs/promise/<file>`, at `910eba7a`, round 2). It carries these sentences from
task 4's design:

| Draft sentence (`docs/notes/promise-v4-summary.md`, row) | What this redesign does to its source | Changes? |
|---|---|---|
| `assumptions.md` section 1, "Node of a closed hierarchy" (row 1): a class whose record marks it as a node; its class file's list, "each of which extends it and is final or a node itself" | The mark's validity is V1 to V6, unchanged. The draft reads the class file per entry, as KS1 (c) and the table do. F7's exemption was never in it | No |
| `soundness.md` 6.1, "A node rests on the lifter alone" (row 25): "The lifter reads from the class files whether a class lists at least one permitted subclass, and whether the pinned JVM loads each of them. The validator checks only the shape of the hierarchy that the records give." | N33 says that the list's length is in the record too. The draft's "the shape of the hierarchy that the records give" covers it, and the lifter does read it | No |
| `assumptions.md` section 3, standing condition 2's M6 kind (row 8): KS4's five classes | KS4's sentence and "What it models" unchanged | No |
| `soundness.md` section 5, "in a run of Achates whose class path holds the pinned standard library" | N32 reads the library as an element of the class path, as this sentence does | No |
| KS7's four items, "variant", and every other row | unchanged | No |

None of the three draft files speaks of an `object` case's test, of KS2.2's open variants, or of Link(E)'s source. A search
for "Link(", "areEqual", "`object`" and "float" in the three files finds none of these. So the operator carries nothing into
the draft. One status cell of the summary is out of date and changes no draft sentence. In section 8.3's table ("Sentences that rest on a part still in review"), the row for
"`assumptions.md` section 1 … ; `soundness.md` 6.1 …" says "Its redesign is next". This is that redesign, and the row's last
column ("No: the node is the lifter's mark …") stands. M6-P1's architect may bring the cell up to date.

## 5. Runs

- The command of section 1 on 2026-10-13 on the pinned JDK (Temurin 21.0.12.1). It ran in the agent's shell (`build/m6t4a-r4a/`,
  about 5.4 s wall and 5.7 s user CPU), and again there after W's (e) was brought to the table's wording (`build/m6t4a-r4d/`).
  It ran twice in `env -i` with only `/opt/java/openjdk/bin:/usr/bin:/bin` on `PATH`, the last time on the committed file, by
  the line as this note writes it. All outputs are byte-equal, and each without its `  W` lines is the reviewer's
  `expected/trees.txt`.
- `docs/notes/m6-t4a-r3/Trees.java` once after its comment changed (r3's command, `build/m6t4a-r4c/`). Its output equals
  `docs/notes/m6-t4a-r3/trees.txt`.
- No store, no tier, no gate, no review set as a record. The hook's `make t0` runs on the commit.
