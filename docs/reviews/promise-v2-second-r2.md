# Promise package v2, second opinion, round 2: the quick check (M4-T16a)

The second opinion's quick check of round 2 of M4-T16a (`plan/M4-tasks.md`, M4-T16a, "The quick checks"). Role `promise-second-opinion`: the reviewer prompt on opus (`agents/models.toml`). Date 2026-10-05, on branch `M4-T16a` at `f5a03ce6`; the revision is `274a8473`. This step neither approves nor rejects: the person decides.

**Read:**
- `git diff 4969b4c3...HEAD -- docs/promise/`, and the three files where the diff touches them: `assumptions.md` sections 1, 2 (`closed_world`), 3 (standing condition 1) and 5; `same-behavior.md` section 2; `soundness.md` 3.1, 6.1, 7 and 8;
- my own round-1 review, `docs/reviews/promise-v2-second.md`;
- the lead and sections 2, 3 and 4 of `docs/notes/promise-v2-revision.md`;
- the routed briefs in `plan/M4-tasks.md`: M4-T16b, and M4-T15b's rule for a `gen` hook.

**Not read:**
- section 1 of the note;
- `docs/reviews/promise-v2.md` and `promise-v2-r2.md`.

Every session reads `STATUS.md` at its start, so I saw the one-line summaries that `STATUS.md` gives of those two files. Nothing below rests on them.

**The scope, as the brief sets it.** For each of S1 to S6, the check says whether the text closes it, or names the sentence that leaves it open. It adds no new finding, files no fixture and runs no gate. The smaller points of round 1 are not part of the check.

## Result

| # | Round-1 finding | Verdict |
|---|---|---|
| S1 | The footprint example is false | **closed** |
| S2 | The chain E → D (outside) → C | **closed** |
| S3 | No row of 6.1 trusts the lifter for rule 4's records | **closed** |
| S4 | "Analysed classes" is short, and one of its sets can be empty | **closed**; dated dependency on M4-T16b and M4-T2a step 1 |
| S5 | Nothing implements the leaf row's class test; "never a pass" | **closed**; dated dependency on M4-T15b |
| S6 | The DRAFT v2 line becomes false at the approval | **closed** |

All six are closed by the text. Two of them rest on tasks that are routed and not yet merged; the dated dependencies below say which.

## S1. The footprint example: closed

`assumptions.md` section 1, "Footprint", *Why leaf classes are here*, now uses `class L { int v; }` and `static void f(L a, L b) { a.v = 1; b.v = 2; }`. With no `L` in any footprint and the two arguments one `L`, fp(a) and fp(b) are empty. So `disjoint(a, b)`, `unshared(a)` and `unshared(b)` hold. The JVM leaves `a.v` at 2, and the model's `a.v` is 1. The example now shows what it claims.

The added sentence ("with `int[] w` for `v`, the array is in both footprints, and `disjoint(a, b)` fails") gives round 1's reason why an array field would not show the point. It also blocks the misreading that round 1 warned of: that `disjoint` does not look through a field.

## S2. The chain through a class outside: closed

The scenario: `E` in `app.jar`, given to Achates; `D` in `plugin.jar`, not given; `D extends Cell`. Round 1 found five places that said less than case 2. Each now speaks of an instance of a class outside:
1. **Case 2's last sentence.** It now gives section 1's condition: "An analysed class whose superclasses up to the leaf class are all analysed would make it no leaf class". It then adds: "An analysed class below a class outside is not one of those, and its objects are instances of the class outside." The false "an analysed subclass would make the class no leaf class" is gone.
2. **The leaf row of `same-behavior.md`.** It reads "an instance of a class outside the analysed classes that extends `C`, directly or not: an object of such a class, or of an analysed class below one". Its last sentence is the condition with all superclasses analysed. Both halves now hold for `E`.
3. **`soundness.md` 3.1, "narrower".** It says "meets an instance of a class outside …: an object of such a class, or of an analysed class below one".
4. **`soundness.md` 3.1, "wider".** The "only where" clause now reads "where the activation meets an instance of a class outside the analysed classes that extends it". An object of `E` is an instance of `D`, so it no longer contradicts case 2.
5. **`soundness.md` section 7.** It says "an object that the activation meets that is an instance of a class outside the analysed classes that extends a leaf class".

The worked case in *A chain through a class outside* now names the two jars and `put(new E(), 1)`, and says that `Cell` stays a leaf class. Under the new "Analysed classes" (S4), `E` is analysed: it is on the class path given to Achates. `D` is outside, and rule 4 gives `E` no record, so the scenario reads as case 2 says.

In round 1's scenario, every one of the five texts now puts `put(new E(), 1)` outside A. Triage would therefore sort it the same way from either file.

## S3. The trusted base for rule 4's records: closed

The lifter's row of `soundness.md` 6.1 now trusts it "from M4, [for] the class records of `docs/ir-spec.md` 2.6, among them a record for each analysed class whose superclass is a member of kind `class` (rule 4 of the class set)". The row also says what the checker reads from that: a member that no record names as `super` is one that no analysed class extends. That is the row round 1 asked for.

The new paragraph under the table, *Rule 4 rests on the lifter alone*, says three things:
- "Faithful" does not cover a missing record.
- The row does, so "such a counterexample is a bug of the lifter (section 8), not a gap in the words".
- The validator reads no class file. Only the golden IR and the fixtures' verdicts check rule 4, and only for the project's own programs.

Take round 1's scenario: the lifter drops `Tagged`'s record, and `put(new Tagged(), 1)` runs. That now breaks the lifter's row. Section 8's first sort, "a bug of the trusted base (section 6, with 6.4)", catches it before the "gap" clause can, and the paragraph says so explicitly.

## S4. "Analysed classes": closed

Round 1 had two consequences. The new term in `assumptions.md` section 1 answers both.
1. **The classes read for records and fields.** From M4, the analysed classes are "every class whose class file is on the class path of the run of Achates that wrote the method's IR document … other than a platform class …, whatever entries the run has". The term also says that "the classes whose records and fields the document holds, are among them". In round 1's `put`, `Cell` is on that class path, so it is analysed. Standing condition 1's *The classes the code names* ("an analysed class, a class of the JDK, or a class of the Kotlin standard library") can then hold. That bullet is unchanged, and it now reads with this sense.
2. **The set from class-hierarchy analysis can be empty.** The set no longer depends on what class-hierarchy analysis happened to read. The term says that "Class-hierarchy analysis … and the search for the subclasses of a class … read them all, whether or not the method has a call that needs them". It also says that "the set does not depend on the entries, … or on the closure of 7.1". So `class Tagged extends Cell` in the same build is analysed even when `put` has no virtual call. `Cell` is then no leaf class, and *A mistake stays visible* holds: its first sentence now says "whatever entries the run has (section 1)".

Two more sentences keep the set from shrinking quietly:
- "A class file on that class path that Achates cannot read is a failure of the tool, never a class left out."
- "To read a class file is to parse it": a class that cannot be linked, or whose name the IR cannot write, is still read.

The set is wider than the fix that round 1 proposed (the class path, not the classes that some rule read), and it closes both consequences.

**Dated dependency, not a gap in the text.** The promise states what Achates does: "Achates reads each of them in every run". It also points to `docs/ir-spec.md` 2.6 for "for which methods" a class file that cannot be read fails the tool. On `M4-T1a`, 2.6 and L34 do not yet say either thing. M4-T16b writes them: its brief, "Which set that is", has the three bullets and "Say for which methods". M4-T2a's step 1 builds them: one index over every class file of the run's class path. Until both merge, these sentences of the promise describe the lifter that is planned, not the one on `main`.

## S5. The leaf row's class test, and "never a pass": closed

Round 1 asked for one of two routings, and for a sentence in section 5 that says which one holds. The person chose the hook rule:
- **Section 5 now states the rule.** It says: "A hook must return an object whose class is the declared class itself, and each object reachable from it through a field must be of that field's declared class itself; the harness checks both (`docs/fixture-format.md` 9.1, from M4-T15b)".
- **A new paragraph in section 5.** It says that "`closed_world` is not covered by 'never a pass'". It explains why: "the value format writes no object's class". So section 5 no longer claims "never a pass" where a run that broke case 2 could pass.
- **`soundness.md` section 7.** It now lists the row's clause "the object's class is `C` itself" with what no run exercises. It also says that a run that met such an object could pass, and points to the hook rule.

Round 1 named two sources of a subclass object. Both are now kept out:
- *A double-brace `Cell$1` in the fixture.* It is in the fixture's build, so by S4's answer it is analysed. `Cell` is then no leaf class, and the fixture's verdict shows it.
- *A hidden class that a hook defines.* The harness's `getClass()` check refuses it.

**Dated dependency, not a gap in the text.** `docs/fixture-format.md` 9.1 does not yet hold the rule, and the harness does not yet run the check. M4-T15b's brief writes both ("the rule for a `gen` hook", with the three tests), and section 5 marks the sentence "from M4-T15b". Until M4-T15b merges, section 5's "the harness checks both" describes a planned check.

## S6. The opening line: closed

Each of the three files now opens with the same line: "**Version 2** (…): leaf classes, decision "M4-leaf". It is a `DRAFT` until `docs/promise/APPROVED.lock` holds this file's hash, and the promise from then on. Until then v1, which the person approved on 2026-10-04, is the promise." Every clause is true before the approval and stays true after it:
- the version;
- the condition for the draft state;
- "the promise from then on";
- "Until then v1 … is the promise", which after the approval speaks of the past.

The four false clauses that round 1 listed are gone: "DRAFT v2" as a standing label, "v1 on `main` is the promise", "promises nothing that v1 does not" and "fails on this file". A `grep -i draft` over the three files finds only the new line. `DRAFT` stays as a word in it, which PLAN §11.7's "marked DRAFT in the file" asks for.

S6 was about the three files of v2. `licenses.md`, which v2 does not change, still opens with v1's "Until then the gate only warns, and nothing here is promised yet". Round 1 quoted that sentence only as the same defect in v1, and it is outside this round's diff, so it does not bear on S6.
