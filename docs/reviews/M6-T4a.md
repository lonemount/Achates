status: approved
Diff range: `main...M6-T4a`

# M6-T4a — limited merge-resolution and renumbering review request

Builder-trusted, 2026-10-19. This requests the limited round of
`plan/M6-tasks.md`, “Order”, item 4.2, and decision `M6-T4a-number`, item 5.
The earlier text-round-2 approval and all prior rounds are retained below.

- Merge commit: `602a6cbd4b11226f5d4bdbfbddcc0637bb515e5b` (parents `c6904a3a`, `76cca7c9`).
- Renumbering commit: `8ef69be47b560ad2dafe79cf7efd4405370cc467`, the merge's direct child.
- Separate rule-5 STATUS cleanup: `cb8da515b3d5f3b5b92237038d8e644dbdfdb129`.

Read the merge commit's resolutions alone: both approved texts present
in each conflicted region, with no sentence changed outside those regions.
Then check that the renumbering commit changes only `10e` to `10f` at
exactly the nine places of decision `M6-T4a-number`, item 3.

```sh
git show --remerge-diff 602a6cbd -- docs/ir-spec.md docs/ownership.md
git show 8ef69be4 -- docs/ir-spec.md docs/ownership.md docs/naming.md docs/notes/m6-t4a-text.md docs/notes/m6-t4a-text-check.py
```

| Region | Resolution to check |
|---|---|
| IR after L39 | Entire L40, entire closed-tree 6.1, entire metadata 6a, each retaining its approved words. |
| IR section 7 | This branch's `instanceof` row beside main's step-4 row including `or a marker call fails L40`. |
| IR before section 11 | Both entire approved validator sections, each still headed 10e in the merge; the next commit renumbers only the closed-tree section. |
| Ownership after section 3 | Entire data-class/marker paragraphs and entire closed-tree 3.1. |

Contracts: PLAN 3, 4 (D5, D7, D11, D12), 6, 7 and 8;
`docs/ir-spec.md` 2.6.1, 3.2.4, 3.3, 4.1, L40, 6.1, 6a, 7, 7.3,
10e/10f; `docs/ownership.md` 3 and 3.1; `docs/naming.md`,
“Closed class trees (M6, KS2 and KS3)”. Both approved rule sets keep
their meaning. The earlier N5/N7 handoff stays in the text-review history.

Validation on lane T (nproc 4, affinity/cpuset `0,2,4,6`): required
foreground Gradle command PASS, W314.301 s; IR 164/164, no failure/error;
repeated after STATUS cleanup PASS, W0.410 s. Existing focused text probe
PASS, 30/30. Merge hook T0 PASS W20.0 s, C/f52.1/240 s; renumber hook's
budget-only failure (all steps ok, C/f348.8/240 s) followed CLAUDE.md's
permitted low-load retry, PASS W5.4 s, C/f6.5/240 s; STATUS-only hook PASS
W5.6 s, C/f6.6/240 s. No bypass. No new `make gate` by the explicit
continuation brief; the operator's merge gate decides.

Resolution map, exact-substitution checks, STATUS reading and complete
hook tables: [m6-t4a-main-merge.md](../notes/m6-t4a-main-merge.md).

---

## The merge of `main` and the renumbering, the limited round (reviewer, 2026-10-19): APPROVED, no finding

**Read:** the merge commit `602a6cbd` (parents `c6904a3a`, the branch after the port, and `76cca7c9`, `main`; base `9ad4c4a1`), the
renumbering commit `8ef69be4`, decision "M6-T4a-number" (items 3 and 5), `plan/M6-tasks.md` "Order" item 4.2, and the request above.
Not read: `docs/notes/m6-t4a-main-merge.md` (the builder's map) beyond its name; the readings below are from the commits alone.

**The property.** The merge commit's tree is Git's automatic merge of its parents except in the conflicted regions of
`docs/ir-spec.md` and `docs/ownership.md`; in each of those regions both approved texts are present whole, every line from one
side verbatim and nothing from neither, so no rule of either text changes; the renumbering commit changes "10e" to "10f" at
exactly the nine places of item 3 and no other byte, and `main`'s 10e keeps its number and every cite.

**What was checked** (`tests/fixtures/review/M6-T4a/tools/merge/check.sh .`, pinned in `expected/merge.txt`; M6-T3a's
`regions.py`/`threeway.py` copied unchanged, `order.py` and `renumber.py` new; not run by `run.sh`, it needs the history):
- `git diff --name-only <automatic merge tree> 602a6cbd` names the two texts only: STATUS.md, `docs/decisions.md`, `docs/naming.md`,
  the plan files, the notes and every other file are the automatic merge's, so the code at the merge is `main`'s.
- Outside the four regions (three in ir-spec: after L39, section 7's table, before section 11; one in ownership: after section 3's
  class-flow bullets) both texts equal the automatic merge line for line, in order (`git show --remerge-diff` has hunks in those
  places only).
- Region "after L39" (168 lines): `main`'s L40 (7 nonblank lines), then this text's 6.1 (58), then `main`'s 6a (50); each side's
  lines all present, in its order, 115 = 58 + 57. Region "before 11" (79 lines): `main`'s "## 10e. Validator rules for M6
  default-argument markers" whole (47 nonblank, its JSON example included), then this text's "## 10e. Validator rules for closed
  class trees (M6)" whole (19); 66 = 19 + 47; the two `| Rule | Requirement | Violation |` headers and separators are each section's
  own. Ownership (25 lines): `main`'s data-class and marker paragraphs, then 3.1 whole (11); 13 = 11 + 2.
- Region "section 7" (2 lines): the three-way union of two adjacent rows. The branch edited the "Any other instruction" row
  (`instanceof` whose class is in no closed tree or is not accessible to the caller (3.2.4, 7.3)) and left the step-4 row as the
  base; `main` edited the step-4 row (`or a marker call fails L40`) and left the other as the base. The resolution has each side's
  edited row verbatim and the base's two copies dropped; `threeway.py` reports no line from neither side.
- Renumbering: `git show -U0 8ef69be4` is nine removed and nine added lines in five files (ir-spec 195, 213, 975, 1865; ownership
  137, 149; naming 937; `docs/notes/m6-t4a-text.md` 7; `docs/notes/m6-t4a-text-check.py` 68); each pair differs by one `10e` to
  `10f` and each is one of item 3's nine places, none left. After it, `10f` occurs 4, 2 and 1 times in the three docs and the lines
  holding `10e` are exactly `main`'s (4, 1 and 1, M6-T3a's). The 10x headings read 10, 10a to 10e, 10f, 11: the two new sections are
  in numeric order. `tools/text4a.py` finds the section by its title and judges it under 10f: `run.sh .` ok at `2bf48aca`
  (473 probe checks, trees, trees5, cycle.json, 30 text checks; W10.8 s).
- `cb8da515` (rule 5, outside this round's scope, read for the Done line): `git diff main -- STATUS.md` at the head adds the
  builder's Done line only; no union-restored line remains. `2bf48aca` adds the request and the note only.

**What was tried that did not break it** (plants against the tools, by hand): one word changed outside a region
(`### 7.1 Callees and the closure`): the text segment is not found and the outside check is False; the V-CLS-2 row dropped from
the closed-tree section: region 3 BAD, one ours line neither in the resolution nor in the base; one word changed inside the
`instanceof` row ("in a closed tree"): region 2 BAD, a line from neither side, with the edit shown against the base; a renumbering
diff with a stray tenth pair and the naming cite left out: two BAD lines. Duplicate headings in the three docs: none. Rule ids that
occur in more than one rule table (V-CLS-2, V-TYP-1, V-CALL-1 and the others) are each the pattern the earlier extension sections
already use: a later section's row amends the earlier one by its id; the closed-tree V-CLS-2 row amends the reach, the marker
V-TYP-1 row the type exception, and neither names the other's constructs.

**Observations, no finding.** O1: the ownership marker paragraph's cite "admits under 10e" is M6-T3a's and stays 10e, as it should.
O2: the README's trial-merge note of text round 2 ("finds this section under 10e or 10f") held on the real merge. O3: the set's
printed labels keep "10e" for the text as reviewed (decision item 4: nothing needs them moved).

**Runs on lane T** (nproc 4, cpuset 0,2,4,6): the required one-off foreground `./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist` PASS, exit 0, W2.3 s (up to date); `run.sh .` ok, W10.8 s; `tools/merge/check.sh .` ok (15 ok lines equal
the pin). No gate: the operator's merge gate decides. `make t0` in the hook.

---

## Earlier text approval and request (historical)

status: approved

diff range: `main...M6-T4a` (main `4927fbcd`; round-1 verdict/repair base `8789381b`; repair is the commit containing this request).

# M6-T4a text review — round 2 requested

Builder-trusted, 2026-10-14. Review the repair of text-round-1 F1–F3: non-tree or inaccessible `instanceof` remains step 1, only an accessible tree target is decided at step 3; a lifted call selecting a node method is refused by the checker's `callee-models` at the line; naming includes P itself in both the test and projection. The four MyInteger goldens and KRPair/KAPt pins are named and stay unchanged.

N1–N4, N6 and N8 are applied: the root in the drop list, the left-column L12 citation and clause labels, intermediate nodes in link 4, the redundant test seed removed, PLAN's D11 qualified, and every tracked file searched without a file-type filter. The inventory now includes both missing M4 pins and all broad matches. **N5 and N7 remain explicitly recorded for M6-T4b's reviewer step** in `docs/notes/m6-t4a-text-round2.md`; ownership text and examples are unchanged.

Implements **PLAN §3.1–§3.2, §4 (D5, D7, D11, D12), §6.1–§6.3, §7, §8**, with process **§11.6–§11.8**; `plan/M6-tasks.md`, “Task 4: the design” KS1–KS8 and “Every text task” items 2–3; ir-spec **2.6.1, 3.2.4, 3.3, 4.1, 6.1, 7/7.1/7.3, 10e**; ownership **3.1, 6–8**; naming **“Closed class trees”**. The canonical right column, V1–V6, D1–D12, the sole validator-rule statement, all 17 patches, both examples, Lean snippets and held design material remain unchanged. No promise change.

Acceptance **PASS**: the whole `bash tests/fixtures/review/M6-T4a/run.sh .`, 473 checks and both sweeps, followed by **28/28 text checks**; the builder's **65 checks / 17 patches / seven Lean equalities**; unfiltered inventory regeneration and byte-identical `cmp`; protected-content comparison; `git diff --check`. Foreground T0 **PASS**: W72.5/180 s, C/f212.4/240 CPU s, Q4/1, f1.00; normal commit hook independently enforced. Complete output/timing table: `docs/notes/m6-t4a-text-round2.md`.

The plan's **one lane-T text gate already passed**, recorded below and in `docs/notes/m6-t4a-gate.md`. This docs-only continuation needs no new gate under the brief and “Every text task” item 2; no gate is run on this slow lane. **Round 2 is requested; merge still waits for C1's close and reviewer approval.** The entire original step-0 and text-round-1 review records remain below.

## Original request and lane-T gate record

Original request status after text round 1: rejected.

diff range: `main...M6-T4a` (main `4927fbcd`; text `13e5cef3`; tested HEAD and lane-S handoff `84856746`).

# M6-T4a text review request

Builder-trusted, 2026-10-13. Review the closed-class-tree text and examples after step 0's five rounds. Approved input: `plan/M6-tasks.md`, “Task 4: the design”, KS1–KS8, and decisions **`M6-T4a-r1` through `M6-T4a-r4`** in `docs/decisions.md`. Round 5 found nothing that rejects; the text places wording notes N35–N38. The original step-0 status line and all five rounds are retained verbatim below.

## Sections implemented

- `docs/ir-spec.md` **2.6.1**: closure, node record, class-set reach, one canonical validator table/rule, five library exceptions; **3.2.4**, **3.3**, **4.1**: test, marked narrowing, JVM meanings; **6.1**: L12/L30/L33–L36, linked delegations, Nest(C, D), D1–D12, block/structured must-analysis; **7.3**: reason codes, stages, stops; **10e**: V1–V6 word for word, test/narrowing checks, executable patches; **11**, “M6 closed-tree examples”: two documents. Existing sections 10–10d and earlier examples are byte-identical.
- `docs/ownership.md` **3.1**, **8**, **10**: variants, locals/stack-only node types, injection/projection, ownership, dispatch, existing `closed_world` trigger and waits.
- `docs/naming.md`, **“Closed class trees (M6, KS2 and KS3)”**: flattened per-node inductives, final-variant payloads and case order, inline test/injection/projection, total unreachable fallback, write-back, exact exception names.
- `docs/notes/permitted-subclasses.md`, `nestmates.md`, `typeswitch.md`: required primary-spec/API readings and committed evidence. `m6-t4a-fixtures.md`: reproducible fixture inventory for owners to derive headers from this text.

PLAN sections: **§3.1–§3.2, §4 (D5, D7, D11, D12), §6.1–§6.3, §7, §8**; process: **§11.6–§11.8** and `plan/M6-tasks.md`, “Every text task”, items 2–3. Nodes at parameters/results/fields wait for approved promise v4 and its boundary task; sealed interfaces and `typeSwitch` remain refused. The promise is unchanged.

## Validation

Acceptance **PASS**: 65 text checks, 17 executable patches, seven Lean equalities; inventory byte-identical. Lane-S IR 164/164, ownership 419/419 and emitter 121/121 passed; T0/hook tables: `docs/notes/m6-t4a-text.md`.

One foreground lane-T `make gate` **PASS, exit 0**: W194.7/1800 s, C/f686.4/2400 CPU s, Q4/1, f1.00. All **110 check rows / 87 review sets** ok (71 fresh rows, 39 memoized); no cap failure, cancellation, limit end, reader refusal or rerun. Full goldens and evidence equal; 14,157 differential methods pass with zero mismatches. Complete table/probe readings: `docs/notes/m6-t4a-gate.md`; milestone-record patch for triage: `docs/notes/m6-t4a-gate-runs.patch`.

Final foreground T0 PASS (W4.1 s, C/f4.7/240 CPU s); the normal commit hook runs independently. The text review follows this request. **Merge waits for C1's close and reviewer approval.** Text only: no trusted product, fixture, golden, promise or governance change or affected deep.

## Original step-0 record (all five rounds retained)

status: step 0, round 5 done (the person's, PLAN §11.8): no finding that rejects. The fourth redesign's one statement of the validator's rule (KS1's table and the rule under it) is KS1's clauses with the listed substitutions and nothing more, agrees with V1 to V6 and the per-entry reading on every document tried (round 4's 38 million and 1.1 million more of 8 and 12 names, mutated), and N30 to N32 hold on the compilers, the JVM, the lifter and the loader. Four notes of wording, N35 to N38 (the drop list's "a class with a record is not throwable" misstates 2.6; KS2.2's parenthetical; the plant count; where World reads a library class). The design may go to the text. Round 4 (the person's, R10 (c)) rejected the third redesign on F7; rounds 1 to 3 found F1 to F6 (below).

# Review of M6-T4a: the text for closed hierarchies

## Step 0, round 1 (reviewer, 2026-10-13): "Task 4: the design", KS1 to KS6

**Under review.** `plan/M6-tasks.md`, "Task 4: the design" (decision "M6-plan", item 6), as `main` holds it at `9ad4c4a1`: KS1 (the
closed hierarchy by the JVM's own rules), KS2 (the type), KS3 (the test and the cast, L36's must-analysis), KS4 (the default arm),
KS5 (`typeSwitch` refused, the chain forms taken) and KS6 (dispatch and `closed_world`), with the reviewer's question for step 0.
Read with `docs/ir-spec.md` L34 and L36, `docs/ownership.md` ("Class flow", `dispatch`, the type rule), `docs/promise/assumptions.md`
(`closed_world`, cases 1 to 3, "Which classes of a run are outside"), `docs/promise/same-behavior.md` section 2 (the leaf-class row),
`docs/notes/m6-plan.md` section 2, `plan/M6.md` ("Carried from M3-T9c", "M3-T9d", "M4-T16a") and JVMS §4.7.31, §5.3.5 and §6.5.
No text and no code exist: this round attacks the form, as rule 1 says, with probes of seconds under `build/`, no store and no gate.

**The property.** For a method that the design takes, the test, the cast and the default arm of a closed hierarchy agree with the
JVM on every execution in A: the leaves are exactly the classes of the instances that a place of the hierarchy's type can hold;
no cast that the lifter writes as no statement throws; and every object that the activation meets in such a place has a model
value, or a promise word puts the execution outside A.

**The set.** `tests/fixtures/review/M6-T4a/` (`run.sh`, about 4 CPU s; `README.md` has the tables). `kt/Seal4.kt` (a sealed class
with an intermediate sealed node, a one-leaf sealed class, a sealed interface, an `object` case, a companion, two dispatch shapes,
the chain forms KS5 takes, eight casts a test does not dominate) and `java/Seal4j.java` (a leaf of two hierarchies, a concrete
root, an enum leaf, a `non-sealed` case, a leaf and a root whose superclass is `ArrayList`, nested interface roots, a default
method, nodes with a field, a constructor argument and a constructor through another) are compiled by `tools/Seal4a.java` with the
CLI's own compilers and the fixture flags (the pinned kotlinc, javac, ECJ). It prints what they write (`expected/probes.txt`:
version, flags, `PermittedSubclasses`, fields, the constructors, the instructions of every test, cast, `invokedynamic` and throw),
runs each function on the pinned JVM with the inputs that `expected/reading.md` names, and loads class files that ASM writes
against JVMS 4.7.31 and 5.3.5 as HotSpot applies them (L1 to L13 below). `expected/reading.md` is my reading of the design for
each probe, by hand. No file carries the fixture marker; the set waits for the sealed tasks from the switch on.

### Findings (each one stays caught by the set)

**F1. KS1 (c)'s constructor form refuses every kotlinc hierarchy with a nested sealed class** (`review/M` in `expected/probes.txt`).
KS1 (c) says each node constructor "only calls its superclass's `()V` constructor, or another constructor of its own class that
does, and returns (`aload_0; invokespecial …<init>()V; return`)". The pinned kotlinc writes, for `sealed class M : S()`, the
private `()V` as `aload_0; aconst_null; invokespecial review/S.<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V; return`:
it calls the superclass's synthetic marker constructor with `aconst_null`, not its `()V` (which is private to `S`), and the
`aconst_null` is not in (c)'s sequence. So no intermediate node of a kotlinc hierarchy is "itself the root of a closed hierarchy by
KS1" (b), which KS1 (b), KS5's `is M` arm and `plan/M6.md`'s goal mean to take: the form refuses what it was meant to take (rule 1).
The leaves' constructors have the same shape (`review/A`: `aload_0; aconst_null; invokespecial review/S.<init>(…Marker;)V`), which
(c) does not read; KD3 takes the marker on the callee's side. Repair: (c) also takes a constructor whose body is `aload_0;
aconst_null; invokespecial <super>.<init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V; return` where that constructor is a
node's synthetic marker constructor of (c)'s form (a KD3 marker, "no instruction loads or stores its slot"). javac's and ECJ's
intermediate nodes meet (c) as written (`review/SM`, `review/Mid6`).

**F2. An empty `PermittedSubclasses` list meets KS1 (a) and seals nothing on the pinned JVM** (`load L3`). A v65 abstract class whose
attribute lists no class loads, and so does an unlisted subclass of it: HotSpot takes an empty list as "not sealed"
(`InstanceKlass::is_sealed` is false for the empty array). JVMS 5.3.5 as written would refuse the subclass ("No entry in the
`classes` array … refers to a class … with the name N"), so the pinned JVM is lenient here; either way the design must not rely on
it. KS1 (a) reads "has a `PermittedSubclasses` attribute", so such a root is a closed hierarchy with no leaf: its Lean type has no
constructor, a method over it is vacuous, and an analysed class `X extends R` (rule 4 of the class set shows it) loads and reaches
the method with an object that has no model value, while no promise word puts the execution outside A (`X` is analysed, so case 3
does not speak of it). javac and kotlinc never write an empty list, but KS1 is "by the class file, not by the compiler", and the
reviewer's question names assembler class files. Repair: (a) requires at least one entry, and (b)'s "every permitted subclass" then
ranges over a non-empty list; the text's note on JVMS 5.3.5 records the leniency.

**F3. A sealed interface root admits an object that implements nothing, with no word to exclude it** (`L11`, `L13`). The verifier
checks nothing against an interface type (JVMS §4.10.1.2; assumption A12, which L36 and the M4 type rule rest on): a method whose
parameter is the sealed interface `I` runs on `new Object()` from a verified caller (`jvm L11 … call(Object) -> ok 0`: `iface`
returns its else arm), and `putfield` of an `Object` into a field of type `I` verifies and runs (`L13`); only `aastore` and
`invokeinterface` check the class at run time (`ArrayStoreException`, `IncompatibleClassChangeError`). The model takes a value in an
`I` place as a value of `I`'s inductive (KS2); an `Object` there equals no model value (`same-behavior.md` section 2's rule for an
object with no structure), and the promise puts outside A only what a word names: `closed_world`'s case 3 speaks of a class that
"implements an interface … whose subclasses such a match lists", and `java.lang.Object` implements no interface; cases 1 and 2 and
the standing conditions do not reach it. Inside lifted code the checker's "Class flow" rule refuses the descriptor mismatch, so the
caller `L11` is never lifted; but the activation's entry state (the argument, the field read from an object the harness did not
build) comes from outside the lifted code, and an exhaustive chain then reaches KS4's default arm, which KS4 calls unreachable "for
every state in A". For a sealed **class** root the verifier closes every place (`L11`'s `VerifyError` on `callClass`; a class type
is checked at a call, a `putfield` and an `areturn`). Repair, one of: (i) KS1 takes class roots only in M6 (the JVM's choke point,
R7), with interface roots refused until a promise round; or (ii) M6's own promise round ("Carried from M4-T16a" plans one) adds to
`closed_world` (or to the entry-state conditions of `assumptions.md` section 1) that every object the activation meets in a place
of a sealed interface type is an instance of that interface, and the harness checks it (as `docs/fixture-format.md` 9.1 checks
hooks). Until then KS3's "false on `null`, true when the value's leaf is P or under P" has a third case on the JVM.

### Notes (no design change needed, or the text's to decide)

- **N1. A root whose superclass is outside** (`review/RL extends java/util/ArrayList permits AL`, javac and ECJ compile it). KS1 (c)
  reads declared fields and the `()V` call only, so `RL` meets (a) to (c) though its leaves inherit `ArrayList`'s state. Every
  access to that state is a platform call that the lifter refuses, so I found no disagreement; but the type rule's reason ("an
  inherited field … needs a representation") applies, and the text should say a class root's superclass is `java/lang/Object` and
  a node's is a node. (b) already refuses a leaf with an outside superclass (`Ext`), through "a type the checker takes".
- **N2. A listed class that does not extend the root** loads (`load L10`), and no instance of it has static type `SU`. KS2 would
  give the inductive a constructor with no JVM counterpart; harmless for the claim, but the text should require each permitted
  class to name R as its direct superclass or superinterface (JVMS 5.3.5 checks only the subclass's side).
- **N3. "A local that holds the same value" needs a definition.** kotlinc's own `when` with an `object` case copies the subject
  (`obj`: `aload 0; astore 1`, the test on local 1, the cast on local 0), as does `twoLocals`. `storeBefore` shows the trap: the
  copy `c` of `s` is made, `s` is stored again, then `c` is tested and `s` is cast: `ClassCastException` on `(A, B)`. The analysis
  must carry the equality of locals as a fact made by `aload x; astore y`, killed by any store to either, intersected at joins, and
  require it at the test and at the cast. `loopStore` (the kill on the back edge), `orBypass` (a join of two tests), `handler` (an
  exception edge from the false edge's `athrow`), `castElse`, `sibling`, `viaBool`, `nulAs` and `plain` pin the other refusals;
  `neg` (the true edge is the `ifne` jump), `mid`/`midThenLeaf` (a node's test, then a leaf's), javac's `pat`/`patNeg` (the
  pattern binding is the chain, the binding's `astore` after the cast) pin the takes.
- **N4. KS3 lacks L36's accessibility clause for `instanceof`.** The JVM resolves the class before the test and throws
  `IllegalAccessError` for a package-private leaf named from another package (`L12`), and pushes 0 on `null` without resolving it.
  The text should say it as L36 does for `checkcast`.
- **N5. KS2's "both are total on the representations".** A projection from the inductive to a leaf's structure is total only by
  returning something for the other constructors; it is sound only where a KS3 cast proved the constructor, which is R7's choke
  point. The text should say the projection is written only at a cast that the must-analysis proved (and at the IR type change
  it induces), never from the IR types alone elsewhere. A recursive hierarchy (a leaf with a field of the root's type) is one
  `mutual` block of structures and an inductive, which the pinned Lean (v4.34.1) accepts (`build/rv6t4a/lean/Mut.lean`, a probe).
- **N6. JVMS 5.3.5 and HotSpot**, for `docs/notes/permitted-subclasses.md`: a permitted subclass must be in the root's run-time
  module, and in its run-time package only when it is not `ACC_PUBLIC` (`L6`: a public listed subclass in another package loads;
  a package-private one is refused); the name must match (a hidden class never does, `L8`; a listed class defined by a child loader
  is in another module, `L7a`); the attribute is read at version 61 and above only (`L2`: ignored at 60 and 52, whatever the
  subclass's version, `L1`'s `X49`); a final class with the attribute is a `ClassFormatError` (`L4`); a concrete root and a root
  that lists itself load (`L4b`, `L4c`); a class of a listed name with other bytes loads by name, and its subclasses after it
  (`L9`: outside the analysed classes by the promise's definition, which case 3 then excludes); a subclass of a final class is an
  `IncompatibleClassChangeError` at 49 and 65 alike (`L5`). The plan's question quotes "the same run-time package": that is the
  non-public case only.
- **N7. A test of a node of another hierarchy** (`diamond`: `r instanceof R2` on an `R`, where `P` implements both). KS3 says "P a
  node of R's hierarchy"; the text should say which R, and refuse the other (the cast `diamondCast` is L36's interface refusal).
- **N8. The compilers' forms**, pinned: kotlinc tests a parameter in place (`aload 0; instanceof A; ifeq`, no copy; the copy is
  for a `when` with an `object` case); its upcasts (`checkcast S` after `new A`, `up`) are L36's as today; `only` (one `is` arm) is
  the chain with KS4's throw, `two` is `typeSwitch`; ECJ's `handler` pops the exception where javac stores it, and ECJ's
  `typeSwitch` uses `tableswitch` where javac uses `lookupswitch`. `kotlin.NoWhenBranchMatchedException` (v52) extends
  `java.lang.RuntimeException` directly and its `()V` calls `RuntimeException.<init>()V` alone (KS4's condition holds).
- **N9. KS6** holds on the probes: `disp` (an override in one leaf) has two selections, `dispOne` one; `dispV` through a default
  method two. The hierarchy's classes are the whole receiver set once F1 to F3 are repaired.

### What I tried that did not break the form

The leaf-level closure: an unlisted subclass, implementation or subinterface at 61 (`L1`), a hidden class (`L8`), a same-name leaf
from a child loader (`L7a`; a second loader makes a second hierarchy that the first's root does not cover, `L7b`); `instanceof` on
`null`; a nullable subject (`nul`, `nulAs`); the `object` case (refused at `areEqual`); the one-leaf exhaustive `when` (KS4's arm
is a plain throw of a modeled class); a companion on a node (M5's form); an enum leaf, a `non-sealed` case, a record leaf, a leaf
of two hierarchies; the kotlinc and javac chain forms of `expected/reading.md`.

**Next:** the architect's redesign of KS1 (c) (F1), KS1 (a) (F2) and the interface root (F3), then round 2 of this step 0 with the
set brought to the redesign.

## Step 0, round 2 (reviewer, 2026-10-13): the redesign, KS1 to KS8 (decision "M6-T4a-r1")

**Under review.** `plan/M6-tasks.md`, "Task 4: the design" as branch `M6-T4a` holds it at `b04bc573`: KS1 as what the JVM enforces,
with its HELD/REFUSED/NOT CLAIMED table; KS2.5's delegations; KS3.3's must-analysis and its validator check; KS7's reading of
promise v2 and its first form (a node a type of locals only); KS8 (nodes are classes). Read with `docs/notes/m6-t4a-r1.md` (the
constructor probe, the promise reading, the verdicts for round 1's set), decision "M6-T4a-r1", `docs/ir-spec.md` 2.6 (CF4, R5-N1,
the class set, "a class that cannot be written"), L12 and Link(T), L15, L19's strict link, L30, L31, L33, L34, L36, L38.2, V-USE-2
and section 4's *Assigned*, `docs/ownership.md` section 3 (the type classes, "Class flow"), `docs/promise/same-behavior.md` section
2 (the final-class row), `docs/promise/assumptions.md` (`closed_world` cases 1 to 3, standing condition 1: one loader, one
run-time module) and JVMS §4.7.28, §4.7.29, §4.7.31, §5.3.5, §5.4.4 and §6.5. No text and no code exist: probes of seconds under
`build/`, no store, no gate, no set run as a record.

**The property.** For a method that the design takes, the test, the cast and the default arm agree with the JVM on every
execution in A: every object in a place of a node's type is an object of a leaf of its tree (before v4, because every such
place is a local or a stack entry whose value came from a leaf the activation names); a delegation that the lifter drops does
on the JVM nothing that the model leaves out, and completes; no narrowing that the lifter writes throws; and a shape that
kotlinc, javac or ECJ writes for a sealed class by default is taken.

**The set, brought to the redesign.** `tests/fixtures/review/M6-T4a/` (`run.sh`, 301 checks, about 4 CPU s). `expected/reading.md`
is rewritten from the redesign, by the note's section 3, with a verdict before and from v4 for every probe; `README.md` has the
tables. New in `kt/Seal4.kt`: the note's constructor forms `P1`, `P2`, `P5`, `P6`, `P7`, and `PS` (a `String` parameter), `PD`
(a `Double`), `KN` (nested leaves); and methods that hold a node in a local only, which KS7 takes before v4: `joinTest`,
`midJoin`, `kn` (a join of two leaves), `upTest`, `chain3`, `reCopy`, `loopNoKill`, `testInLoop`, `reuse`, `onlyLocal`,
`callInherited`, `fieldIs`, `retNode`. New in `java/Seal4j.java`: the class root `SR` with `jpat`, `jand`, `jsw`, `jcast`,
`jreuse`; `J2`, `J3`; `JN` and `JM` (private root constructors, nestmates); `EB` (an enum with bodies). New in `tools/Seal4a.java`:
the shape lines carry `NestHost`/`NestMembers`; every new function and constructor runs on the JVM; section 3b loads `L14a` to
`L14e` (a delegation chain's access and resolution), `L15` (a class listed twice), `L16` (a listed leaf that cannot be written),
and runs `T17a` to `T17d` (the edges of a test, version-49 class files on kotlinc's `S`).

### Findings (each one stays caught by the set)

**F4. KS2.5 drops a delegation's call, and the calls of its chain, without a link** (`L14a`, `L14c`, `L14d`; `jn`, `jm`).
KS2.5 says an `invokespecial` of a node's `<init>` on `this` "is no statement and no node" when the callee is a delegation, and
defines a delegation by its instructions, its chain ("one `invokespecial` of an `<init>` of its own class or of its direct
superclass, which is itself a delegation or `Object.<init>()V`") and its exception table. Neither the leaf's call nor any call of
the chain is required to be *linked* (L33's object-class bullet, L19 (a) to (c)): the verifier checks neither access nor existence
of an `<init>` (JVMS §4.10.1.9 checks the receiver and the descriptor), and the JVM checks both at the call (§5.4.3.3, §5.4.4).
Measured: a leaf whose constructor calls the private `()V` of its root, with no nest, throws `IllegalAccessError` at
`new` (`L14a`); the same one level up, from an intermediate node's package-private delegation into the root's private one,
throws it *inside the chain that the model drops* (`L14c`); a delegation that names a constructor its superclass does not
declare throws `NoSuchMethodError` there (`L14d`). The model's constructor completes in each case. Repair: the leaf's call is
linked as L33 already says for a constructor of an object class, *and* every call of the chain is linked from the class that
makes it, by the same form (the chain is dropped as a whole, so each of its calls must be as sure as the first). *The
consequence, measured* (`JN`, `JM`, javac and ECJ alike): the idiomatic Java form, a sealed abstract class with a **private**
constructor and its leaves as nested classes, writes `invokespecial JN.<init>()V` from `JN$NA` through the nest
(`NestHost`/`NestMembers`; the JVM allows it, `L14b`), and L19's strict form leaves nestmates out. So with the link the leaves'
constructors are `UNKNOWN_EXTERNAL:JN#<init>()V`, every `new JN$NA(…)` is refused, and `jn` and `jm` with them: the form refuses
a shape javac writes for a sealed class by default (the reviewer's question, last bullet). The architect's choice: keep the
refusal in M6 (a follow-up for the nest, as L19 words it), or add to L19's form, for an `<init>` only, the nest clause the JVM
applies (§5.4.4: the caller's `NestHost` names the callee's class, or both name one host, and that host's `NestMembers` names the
member; the attributes are read from the class files of the run, and the JVM resolves the same names in one loader by standing
condition 1; a host that does not list the member, or a `NestHost` that names a class of another package, is an access error at
the call, `L14a`'s). kotlinc needs neither: its nested leaves call the public synthetic marker constructor (`KN`).

**F5. KS1's (b) and (d) define "node" through each other, and the text does not say which solution** (`S`/`M`, `JM`/`JM$Mid`).
(b): N's superclass is `Object`, "or a node whose list names N"; (d): "every such P is `ACC_FINAL` (a leaf) or a node". For a root
`S` that lists an abstract `M`, "`S` is a node" needs "`M` is a node" by (d), and "`M` is a node" needs "`S` is a node" by (b).
Both "`S` and `M` are nodes" and "neither is" satisfy (a) to (e). The least solution, the one an implementer reaches by induction
("a class is a node when…"), has no intermediate node at all: kotlinc's `M`, javac's `JM$Mid`, the plan's "`is M` arm" and
`mid`, `midThenLeaf`, `midJoin` are refused, and `S`, `JM` with them. Repair: define the tree from its root, without recursion
through "node": a *candidate* is an analysed object class with `ACC_ABSTRACT`, no `ACC_INTERFACE` and a non-empty list; the
*tree of a root* R (a candidate whose superclass is `Object`) is the smallest set that holds R and every class a member's list
names; R is a node, and so is every candidate of its tree, when every member of the tree is R or a class that the list of its
own `super_class`, a member, names ((b)), every listed class meets (c), is `ACC_FINAL` or a candidate ((d)), and no class is
listed twice or by two members ((e)). The validator's shape check is then the same induction over the records.

### Notes (no design change needed, or the text's to decide)

- **N10. KS1 (a) should say "an analysed object class"** (`L16`). A listed leaf with two instance fields of one name loads on
  the JVM, cannot be written (2.6), and by rule 4's propagation neither can the node that it names as `super`: no record, so no
  local of the node's type and no tree. That is the right outcome; the text should reach it in one step, as (a), rather than
  through 2.6's propagation, so that the validator's "each listed class has a record" never meets a document without one.
- **N11. The test's edge is defined by L16's `op`** (`T17a`, `T17b`, `T17d`). KS3.3 adds the fact "on the edge where the test is
  true". For `cmp(op, test, const 0)`: `ne` and `gt` make the jump edge the true one, `eq` and `le` the fall-through; `lt` and
  `ge` make no edge (`ifge` jumps on 0 and on 1: `T17a`, `ClassCastException` on `B`). A branch whose two edges enter one block
  (`T17b`) is a join of a true and a false edge, so the fact dies there; the text should say that the join rule applies to the
  edges, not to the predecessor blocks. `T17c` (the tested value kept on the stack across the branch) is taken: L15's `s0` is
  `assign(s0, load 0)`, a copy, and the design's class of locals covers it as it says.
- **N12. The loop head** (`loopNoKill`, `testInLoop`, `loopStore`). "Intersected at joins" over a forward analysis needs the
  usual start: the state on an edge not yet visited is "every fact" (or the fixpoint is computed from the top), else the back
  edge of `loopNoKill`'s loop kills `A` before the first iteration and a shape kotlinc writes for `while` under a test is
  refused. The text should say it (V-USE-2's *Assigned* has the same choice on the structured form).
- **N13. kotlinc folds a test it can decide** (`upTest`): `s is A` on a parameter of type `A` is a `checkcast A` with no
  `instanceof`; L36's "P is C" takes it with no statement, as the design says. Nothing to change.
- **N14. A smart cast on a `val` property reads the getter twice** (`fieldIs`): the test's operand is a call result, not a local;
  no fact, the narrowing unproved, the method refused, soundly (the getter could return another object). Before v4 the class
  with the field is open anyway; from v4 (M6-T4e) this is kotlinc's default form for `if (h.s is A) h.s.x`, and the text of
  M6-T4e should say it is refused, or extend the analysis to a `final` field of a local that no store between the reads touches.
- **N15. A `double` parameter on a node** (`PD`): kotlinc's marker constructor `aload_0; dload_1; invokespecial …(D)V` is no
  delegation (KS2.5 has no `dload`), and the leaf's own constructor pushes `dconst_1`, a type the IR lacks, so the leaf is refused
  first; nothing is lost. `PS` (a `String` parameter) is a delegation: the synthetic marker constructor carries no
  `checkNotNullParameter` (measured), and the private primary constructor does not read it.
- **N16. (e) should say "lists a class twice"** (`L15`): HotSpot loads a root whose list names `ADup` twice, and `ADup`. "No
  class appears twice in the tree" may be read as a set, where a duplicate entry vanishes. javac refuses `permits A, A`; ASM
  writes it.
- **N17. The word "leaf" collides with the promise's "leaf class"** (`assumptions.md` section 1: a class of kind `class` with no
  analysed subclass, M4's). KS1's leaf is a final class of a tree. The text should choose another word (a *case*), or always say
  "a leaf of a tree", since a manifest's reader meets both.
- **N18. A protected root constructor and a public leaf in another package** (`L14e`): the JVM allows the call (a subclass);
  L19's strict form does not link it (the owner is not in the caller's package). No compiler writes it in the unnamed module
  (JLS 8.1.6; Kotlin requires the same package), so nothing on record is lost. Pinned for the text's "what it refuses".
- **N19. KS4's arm before v4.** K2 folds an exhaustive `when` over a local whose initializer is the one leaf into a `checkcast`
  (`onlyLocal`), so the default arm first appears with a node parameter, from v4. KS4's class rests on M6-T2a: 2.6's *modeled
  exception class* is a predefined class or an analysed throwable, and `kotlin.NoWhenBranchMatchedException` is a platform
  class read from the pinned standard library (7.1); KS4's "becomes an exception class of the models when KU3's listing shows…"
  needs the sentence of 2.6 that M6-T2a adds (a standard-library throwable whose chain reaches a predefined class through
  trivial constructors), and the text of M6-T4a should cite it rather than restate it.
- **N20. The enum with constant bodies** (`EB`): javac and ECJ write `PermittedSubclasses` on an abstract enum (JLS 8.9), its
  cases are nestmates with private constructors through `Enum.<init>`. (b) refuses it (`java/lang/Enum`), and `getstatic EB.X`
  is outside D2's types. The text's "by the class file, not by the compiler" should name it, since it is the one sealed class
  javac writes without the keyword.
- **N21. Before v4 no method declared on a node can be called** (`callInherited`): `WA().g()` resolves to `W.g` (L34), whose
  `this` is a node, so `W.g` is `UNSUPPORTED_TYPE` and the call `UNKNOWN_EXTERNAL`, on a leaf receiver too. KS6's `dispOne`
  row and the plan's "`cha` over a tree" are from-v4 verdicts; KS7 should say so, and M6-D1's "a node of locals only" reading
  should count it: before v4 the construct is a test and a narrowing over a local, and nothing else of a sealed class.

### What I tried that did not break the redesign

- *KS1's table, link by link.* Link 1 (the verifier closes a class type's places): a leaf-typed value, a join of two leaves
  (`joinTest`, `jpat`: the frame's and L30's join is the node), `null` entries (L15). Link 2: `Conc`, `L4b`. Link 3: `L1`, `L2`,
  `L3`, `L6`, `L7a`, `L8`, `L15`; standing condition 1's one run-time module makes JVMS §5.3.5's module test the same in the
  tool's fresh loader and the program's. Link 4: `L9` is unreachable before v4, since every value of a local of a node's type
  comes from a `new` of a leaf (L31: an object class the run read, linked by Link) or a leaf-typed parameter, field, result or
  stack entry (final classes by the verifier); the arrays of a node's type are another reference (L30), a static of one is
  outside D2's types, a modeled exception's fields are never read (L35), `this` of a node's constructor or method is refused
  (N21), `arraycopy` takes arrays only. Link 5: `L10`. Link 6: `L5`, and a final leaf that also carries the attribute is `L4`.
  Link 7: (e), `L4c`, `SDup`. A tool's Link that says no where the program's JVM says yes (the work bound, version 50) refuses,
  and the other direction cannot happen with the same bytes in one loader (`L7b`: a second loader is a second tree).
- *The delegations.* Every form of the note's section 1 is built and classed (`expected/reading.md`); `PS`, `PD`, `KN`, `JN`,
  `JM` beyond it. A push of a `Class`, `String` or `MethodType` constant (resolution, loading) is outside the list; `ldc` of an
  `int` or `long` loads nothing; an `invokespecial` of `<init>` on `uninitializedThis` must name the class or its direct
  superclass (verified); class initialization is `new`'s, not the constructor's (`clinit_ok`); `StackOverflowError` is
  `no_stack_overflow`'s. What a delegation can still do is F4's.
- *The must-analysis.* Copies through two locals (`chain3`), a re-copy after a kill (`reCopy`), the stack copy (`T17c`), the loop
  with and without a kill (`loopNoKill`, `loopStore`), the test inside the loop (`testInLoop`), a reused slot (`reuse`, `jreuse`),
  two tested locals joined (`orBypass`), a stored result (`viaBool`), the false edge (`castElse`, `T17d`), a sibling (`sibling`),
  both edges into one block (`T17b`), a branch other than `ifeq`/`ifne` (`T17a`), a handler (`handler`), `null` (`nul`, `nulAs`).
  Each refusal is on an input where the JVM throws, each take on none.
- *KS7's first form.* A field (`H`, `fieldIs`), a result (`retNode`, `mk`), a parameter (every round-1 function), a static
  (`eb`, `obj`), an array element, an exception, a constructor's receiver, a node's own method (`callInherited`): no value of a
  node's type reaches a lifted method from outside. The leaf row of `same-behavior.md` section 2 ("object of a final class":
  every instance field, inherited ones included) needs no superclass clause, so KS2.1's "except for its superclass" is the
  checker's to amend and the promise's row holds for a leaf as it is.
- *KS8.* `L11`, `L13` stand; a node that implements an interface changes nothing (its places are the class's).
- *The compilers' default shapes* for a sealed class: the chain forms of KS5 (javac's binding, `&&` on the binding, kotlinc's
  test in place), the joins, the markers, `this(…)`; what the form refuses on record is F4's nested private constructor,
  `typeSwitch` (KS5, the person's), `init` with a call, a default argument on a node's constructor and javac's dead local
  (each measured in round 1's note).

**Next:** the architect's answer to F4 (the link of a delegation and its chain; the nest clause or a refusal) and F5 (KS1's
definition from the root), with N10, N11, N12, N16 and N21 as sentences; then round 3 of this step 0, or the text if the
redesign's answer is sentences only (`plan/M6-tasks.md`, "Every text task", item 2).

## Step 0, round 3 (reviewer, 2026-10-13): the second redesign, KS1 to KS8 (decision "M6-T4a-r2"), the last before the person

**Under review.** `plan/M6-tasks.md`, "Task 4: the design" as branch `M6-T4a` holds it at `550c3a91`: the Words (a candidate, the
tree of a root, a closed tree, nodes and variants), KS1's (a) to (e) with its table and the validator's four bullets (F5's class);
KS2.5's linked delegation call, `Nest(C, D)` and the table D1 to D12 (F4's class); KS3.3's edges and start (N11, N12); KS4's
sentence (N19); and what round 2 attacked, on what changed. Read with `docs/notes/m6-t4a-r2.md` (the nest probe, the greatest
solution, the verdicts, where the notes went), `docs/notes/m6-t4a-r2/` (`Nest.java`, `nest.txt`, `Outer.java`, `outer.txt`),
decision "M6-T4a-r2", `docs/ir-spec.md` 2.6 (CF4's thresholds: `NestHost`/`NestMembers` at 55.0, `PermittedSubclasses` at
61.0; R5-N1; the predefined classes; the class set and V-CLS-1, V-CLS-2, V-THROW-1), section 6's constants table (`ldc` by the
raw pool tag), L2 (a dropped entry never drops a check), L12's Link, L16, L19's *Linking*, L33, L35 (trivial and clean), L36,
`docs/promise/assumptions.md` (standing conditions 1 and 2, `clinit_ok`), JVMS §4.6, §4.7.28, §4.7.29, §4.7.31, §4.10.1.9,
§5.3.5, §5.4.3.3, §5.4.4, §5.5 and §6.5 (`invokespecial`, `ldc`, `instanceof`), and HotSpot's `InstanceKlass::nest_host`,
`has_nestmate_access_to` and `Reflection::verify_member_access` as JDK 21 has them. No text and no code exist: probes of seconds
under `build/m6t4a-r3/`, no store, no gate, no set run as a record; C1 ran beside.

**The property.** For a method that the design takes, the test, the cast and the default arm agree with the JVM on every
execution in A; a delegation call that the lifter drops, and every call of its chain, completes on the JVM and does nothing
that the model leaves out, exactly where the design links it; the tree of a root is closed exactly where the JVM admits no
object of another class in a node's place, and the validator's check admits exactly the shapes of closed trees; no narrowing
that the lifter writes throws; and KS4's sentence models a standard-library throwable only where its `new` does nothing but
make the exception.

**The set, brought to the second redesign.** `tests/fixtures/review/M6-T4a/` (`run.sh`, 426 checks, about 5 CPU s). Round 2's
three rows that the redesign changed (`JN`, `JM` and their constructors; `jn`, `jm`) are marked **r2** in `expected/reading.md`,
and "leaf" reads as "variant". New: section 3c (the nest test on the note's `n01` to `n20`, brought in as the brief asks, and
`n21` to `n28`; the flags of an `<init>`), 3d (`L18` to `L22`), 3e (`T17e` to `T17q`), 4b (every throwable of the pinned
standard library); `kt/Seal4.kt` gains `SPriv`, `SProt`, `S3`, `SD`, `deep`, `spriv`, `sd`, `andTest`, `whileIs`;
`java/Seal4j.java` gains `Outer` (r2's) and `JD`; `ir/cycle.json` is a document that `run.sh` judges with `validate-ir`.

### Finding (it stays caught by the set)

**F6. KS1's validator bullets admit three markings that are no union of closed trees** (`ir/cycle.json`; F5's class, "the
validator's shape check against the definition"). The design states the check as four bullets and concludes "so every marked
record is reached from a root, and every marking that passes is the shape of a union of closed trees". A document whose two
records are each other's `super` (`p.A$Base` with `super` `p.A$Sub`, `p.A$Sub` with `super` `p.A$Base`), both marked as nodes
and each listing the other, passes all four: neither has `super` `java/lang/Object`, so the first bullet is vacuous; each is
named by the list of its `super`, which is marked; each listed class's record names its lister as `super` and is marked; no
list names a class twice. It is reached from no root, so the conclusion is false on it. No rule of today's validator rejects
the cycle either: V-CLS-2 and V-THROW-1 read a cycle as "no exception class" and reach it as an object class, and
`bin/achates validate-ir` says `valid` of `ir/cycle.json` (a `class` record whose `super` is a final record, in a cycle), which
`run.sh` pins. Two more markings pass the bullets and are no closed tree: a marked root whose list is empty (a candidate has at
least one entry; its inductive has no case), and a marked record of kind `final`, `class` or `interface` ("final or marked as a
node" admits both, and no bullet reads `kind`: a final node would be a variant and a node at once, and a marked interface would
undo KS8 in the records). **A claim false on a member:** the member is a document, not a program, and the lifter never writes
any of the three, since the Words define a node only through a root; no verdict of any program changes. The repair is three
bullets, which the text can carry: a marked record has kind `abstract`; its list has at least one entry, and a listed class's
record has kind `final` exactly when it is not marked; and the chain of `super` members from every marked record reaches a
root through marked records. By the round's rule the verdict is rejected; by rule 1's consequence the person decides, and the
form on programs below admits nothing wrongly that I could find.

### Notes (wording that misstates nothing, or the text's to decide)

- **N22. KS2.5's pushes must be bound to section 6's table** (`L18`). "ldc, ldc_w, ldc2_w of an int or a long" reads also as an
  `ldc` of a `CONSTANT_Dynamic` with descriptor `I`, whose resolution runs a bootstrap method (`BootstrapMethodError` at
  `new NL18()`, the bootstrap thrown), and D7's list of what an `ldc` resolves names a `String`, a `Class` and a `MethodType`
  but not a dynamically computed constant. The design's "a constant of type int, long or null" is the IR's `const`, whose
  instructions the table fixes by the raw pool tag (`CONSTANT_Integer`, `CONSTANT_Long`; L38's grammar says the same), so the
  text should say "a push of section 6's table" and add the dynamic constant to D7.
- **N23. The validator's must-analysis on the structured form names `if` and `loop` only.** The state after a `loop` (its
  `break`s), after a `block` (its `break`s), after an `if` (the meet of its arms) and across a `switch`'s arms are the text's
  to write, as V-USE-2's *Assigned* does for its sets; the design's "a loop's body starts at the greatest fixpoint of its
  entry's state met with the states at its end and at every continue" is right for the body and silent on the exit. Not a
  false claim: nothing is claimed of the state after a loop.
- **N24. KS4's `new E` and Link(E)** (section 4b). L35's `new E` asks L31's Link, whose loader answers an image name from the
  platform loader and a class-path name from World's bytes; the standard library's classes are neither (2.6: read from the
  pinned library, 7.1). The text must say that Link(E) for such a class reads the pinned library's bytes, as the design's "Its
  `new` is L35's, with the bytes of the pinned standard library" intends.
- **N25. A tree with an open variant.** KS2.2's inductive holds "that variant's structure"; a variant whose own fields make it
  open (a `double`, a platform-class field, a field of a node's type: the recursive tree, KS2.6) has none. Before v4 a local of
  the node's type can never hold such a variant (its `new` is refused and it is no type), so an inductive over the closed
  variants alone would be sound; from v4 the whole tree is needed. The text decides, and should say that a tree with an open
  variant makes its nodes open until M6-T4a-f1.
- **N26. kotlinc writes no nest attribute** (`SPriv`, `SProt`, `S3`, `KN`). Its nested variants of a sealed class with a private
  or a protected constructor call the public synthetic marker constructor, which calls the private one of its own class
  (L19 (c)); the nest clause of KS2.5 serves javac's and ECJ's forms (`JN`, `JM`, `Outer`, `JD`) and ASM's. For
  `docs/notes/nestmates.md`.
- **N27. A root with both nest attributes never loads** (`n25`): `ClassFormatError`, "Conflicting NestHost and NestMembers",
  so Link fails and the tree is refused by (c) before `Nest` is asked; `n16`'s host is the same case one class up. For
  `docs/notes/nestmates.md` beside `n16`.
- **N28. Two sound shapes that the form refuses, on coverage** (`T17n`, `T17p`): a `tableswitch` on the test, and the result
  stored and reloaded at once; no compiler writes either, and the design's "only a branch on the test itself" is the right
  cut. For the text's "what it refuses".
- **N29. KS4's sentence is general, and models five classes** (section 4b): `NoWhenBranchMatchedException`,
  `KotlinNothingValueException`, `UninitializedPropertyAccessException`, `KotlinNullPointerException` and
  `io.ReadAfterEOFException`; it refuses `NotImplementedError` (`TODO()`) and `KotlinReflectionNotSupportedError` through
  `java.lang.Error`, `TypeCastException` through `ClassCastException`, the `io` ones through `IOException`, and
  `time.InstantFormatException` through a `checkNotNullParameter` in `(String)V`. The text should list the five, since a
  manifest's reader meets each as a modeled class, and the note should keep the 15 lines as the measurement.

### What I tried that did not break the second redesign

- *F4's class, `Nest(C, D)`.* On 28 nests the JVM's own determination, asked in a loader that has not run the call, predicted
  `new` of the variant: before and after linking, and with the callee's host asked first (`dfirst`), the same answer every
  time. The note's twenty, and: a package-private host (`n21`), three private levels under one host (`n22`, javac's `JD`),
  `java/lang/Object` as host (`n23`), a host with a supertype cycle, which fails to resolve and makes each class its own
  host (`n24`), the root naming nobody while the variant names a host that lists both (`n26`), a final host at exactly 55
  (`n27`), a member named by a name of another package (`n28`), and a root with both attributes, which never loads (`n25`).
  D1 to D12: the flags of an `<init>` (D6, measured again), a skipped level (`L20`: `VerifyError` at Link, D2 and D11), a
  self-cycle (`L21`: `StackOverflowError`, D9), the admitted flags (`L22`, D6), a dynamic constant (`L18`: D7 under N22's
  binding). The compilers' forms: kotlinc's private and protected primary constructors go through the synthetic marker
  constructor (no nest), javac's and ECJ's `Outer` and `JD` through one nest, taken; a variant's `super(...)` with an
  argument that a dropped call loses keeps every check, since L2 drops no check with an entry.
- *F5's class, the tree from its root.* Three node levels (`S3`, `JD`), a data-class variant (`SD`), the enum with bodies
  (`EB`), a root with both nest attributes (`n25`); two roots cannot share a class (by (c) each class but a root is named by
  its one superclass); a listed interface, enum or record fails (c) by its `super_class`; a final class with the attribute, a
  final abstract class and a subclass of a final class fail at Link; a listed class that is not on the class path fails (c);
  a variant at version 50 refuses the tree (the JVM's choice); the module and package tests of §5.3.5 are the same in the
  tool's fresh loader and the program's one loader. The validator's bullets: F6.
- *KS3.3.* Every `op` against 0 and against 1 and 2, the constant on either side (`T17e` to `T17k`), a kill between the test
  and the cast and one before (`T17l`, `T17m`), a call between (`T17o`), the operand stored across the branch (`T17q`: the
  flush rule of L3 stores nothing, since the entry reads the other local), `&&` on one edge (`andTest`), the test as a loop's
  condition with the back edge keeping the fact (`whileIs`), a test of a node on a local of a variant's type (`JD.jd`). The
  greatest solution's soundness argument holds: every solution of the equations is sound by induction on the execution's
  steps, the transfer is monotone (a copy joins a class, any other assignment leaves it alone, facts only shrink), and the
  iteration from the top descends to the greatest fixpoint on a finite lattice.
- *KS4's sentence.* All 15 throwable classes of the pinned library (section 4b): the sentence takes five whose `new` does
  nothing but make the exception, and refuses the rest for the reason the table gives; none declares `fillInStackTrace` or a
  `<clinit>`; every trivial constructor's super call is declared and not private; `java.lang.Throwable` is predefined and
  `java.lang.Error` and `ClassCastException` are not, which decides `NotImplementedError` and `TypeCastException`.
- *Round 2's attacks on what changed.* KS7's first form again, with the new forms (a variant-typed result of `make()`, a
  data-class variant's `copy`); KS2.1's row; KS6 before v4 (`JD.jd` calls nothing on the node); KS8 (`n11`: an interface may
  host a nest, but it is still no node).

**Next:** the person's decision (rule 1): the three validator bullets as an architect's sentence-level change and then the text,
or another round. The set stands at 426 checks and pins `validate-ir` on `ir/cycle.json`; when the validator rejects the
cycle, `run.sh` fails and M6-T4b's reviewer step moves the document to the patch tables.

## Step 0, round 4 (reviewer, 2026-10-13): the third redesign's validator rule and the notes' sentences (decision "M6-T4a-r3"), the person's round

**Under review.** `plan/M6-tasks.md`, "Task 4: the design" as branch `M6-T4a` holds it at `2683ea7b`, limited as the person allowed
(R10 (c), 2026-10-13, about 14:26 UTC-7) to what the third redesign changed: KS1's "The validator's rule is the definition, read on
the records" (the four bullets of the rule, "What a record cannot hold", V1 to V6, "The six are the rule", a record outside every tree,
V-CLS-2's reach, a listed class that can have no record), and the notes' sentences (KS2.5's pushes bound to section 6's table and D7;
KS3.3's validator rule statement by statement; KS4's "Where Link(E) finds E" and "What it models"; KS2.2's tree with an open variant;
the two `nestmates.md` lines; "What the form refuses"). Read with `docs/notes/m6-t4a-r3.md` (the proof, the sweep, the plants, the 15
throwables, where each note went), `docs/notes/m6-t4a-r3/Trees.java` and `trees.txt`, decision "M6-T4a-r3", `docs/ir-spec.md` 2.6
(the class record, the class set, a platform class, a class that cannot be written, the predefined classes), 3.3 (`switch`: the body of
the one case whose keys hold the value; `loop`; `block`; `break`; `continue`; `outlined`), 3.5, 6's table (the pushes), L12's Link
and its loader ("an image name from the platform loader; otherwise a class-path name outside `java/` from World's bytes"), L31,
L35, L36, V-CLS-1, V-CLS-2, 13.5 (the `if`'s negation), 13.8 (fall-through is a `block` around the `switch`), `docs/ownership.md`
section 3 (the type classes), the lifter's `ClassPath` and `World` (the pinned standard library is an element of the class path
flagged platform; its classes are in World's `read` map with origin `LIBRARY`) and `JvmVerifier` (the loader hands every name
outside `java/` and the image to `World.classFile`). No text and no code exist: probes of seconds under `build/m6t4a-r4/`, no
store, no gate, no set run as a record; C1 ran beside.

**The property.** The validator's rule on marked records, as the plan words it, admits exactly the documents whose marked records are
the nodes of the closed trees as KS1 reads them on records, and the six checks V1 to V6 admit exactly those documents; a record
outside every tree is no variant; and each of the notes' sentences says of the pinned compilers, the pinned JVM, the pinned library
and the IR's structure what they do.

**The set, brought to the third redesign.** `tests/fixtures/review/M6-T4a/` (`run.sh`, 438 checks and the sweep, about 9 CPU s).
New: `tools/Trees4.java` and its pin `expected/trees.txt`, an independent reading of the rule written from the texts (the plan's four
bullets as worded, read with "every lister" and with "some lister"; the note's per-entry (c); V1 to V6), swept over all 431,649
documents of two names and all 36,264,691 of three, 1,500,000 random documents of four and six names, and 36 plants (`F7a` to `F7d`,
`F6a` to `F6c''`, the note's `T1` to `T16` and `K1` to `K6`, `K7`, `K8`); `kt/Seal4r4.kt` with the driver's section 5 (an `object`
case tested with `is`, the equality form, a node in a local from a variant, five field types of a variant); `expected/reading.md`,
two round-4 tables (the verdict of the six on every document of the validator part, and the Kotlin functions); `ir/cycle.json`'s pin
holds (valid, no mark). The validator part of round 3 (the F6 table) stands with the third redesign's verdict beside it.

### Finding (it stays caught by the set: `expected/trees.txt`, plants `F7a` to `F7d` and the four sweeps)

**F7. The plan's record-reading of KS1 (c) exempts a listed root, and the six checks do not** (KS1, "The validator's rule is the
definition, read on the records", third bullet: "the tree is *closed* when every name of it *but the root* has a record whose
`super` is the candidate record that lists it"). KS1 (c) on class files reads every entry of every candidate's list ("P's class file
names N as its `super_class`"), the note's section 1 reads "(c) every listed name has a record whose `super` is its lister", and V3
reads "the record of each name in its list has it as `super`", on the root's list too. The plan's sentence exempts the root from
(c), so a root that a list of its own tree names is a closed tree by it:
- `F7a`, a root that lists itself (`R abstract Object [R, A]`, `A final R`): the note's `T15`, which `L4c` loads. By the plan's
  bullets the tree is `{R, A}`, `A`'s `super` is `R`, `R` is exempt, (d) and (e) hold, so `R` is a node and the marking `{R}` is
  valid; V3 fails on `R`'s entry `R` (its `super` is `java.lang.Object`); the note's `D` and `Trees.java` say "fails" (the probe
  reads (c) per entry, not as the plan words it).
- `F7b`, a root listed by its child (`R [M]`, `M abstract R [R]`), and `F7c` with two variants beside: the same.
- `F7d`, the note's `T9` (`R [A, M]`, `M [A]`, `A final R`): "the candidate record that lists it" presupposes one lister; read as
  "some lister" the sentence admits it, and V3 refuses it on `M`.

The sweep (`trees.txt`): the note's reading agrees with V1 to V6 on every one of the 38 million documents; the plan's disagrees on
45, 1,453, 2,119 and 484 of the four sweeps, every one a root named by a list of its own tree, and on 36 and 6,591 more under "some
lister". So the six checks are KS1 (c) read per entry, as the note and the proof have it, and the sentence that the plan gives as the
rule is not; "the six are the rule" is false on these documents against the rule as written. **A claim false on a member:** the
member is a document (`F7a` to `F7d`), not a program; the lifter writes none of them, since KS1 (c) on class files refuses a listed
root (`L4c` loads, (c) fails) and (e) with (c) gives each class one lister; the six checks are right, so no verdict of a document
that the lifter writes changes. The repair is one clause, the note's: "every entry of the list of a candidate record of the tree
names a record whose `super` is that candidate record" for "every name of it but the root has a record whose `super` is the candidate
record that lists it". By the round's rule the verdict is rejected; the weight is a sentence.

### Notes (wording that misstates nothing a rule decides, or the text's to decide)

- **N30. An `object` case tested with `is` is taken, not "refused at its test"** ("What the form refuses": "`object` cases are refused
  at their test (identity, `Intrinsics.areEqual`)"; KS5: "a `when` with an `object` case (whose own test stays refused, KD2)"; section
  5, `isObj`, `whenIsObj`, `notObj`). kotlinc compiles `s is O4` to `aload 0; instanceof review/O4; ifeq`: an `object` class is final,
  listed and extends the node, so it is a variant by KS1, a type by KS2.1 (no instance field), and the test is KS3.1's, taken from
  v4 (the parameter is a node) and sound, since `instanceof` agrees with the JVM; a `when` with the subject `O4 ->` is the
  `areEqual` form the sentence names, refused. KD2 is companions' constants and says nothing of a test. Wording: KS1 and KS3.1
  decide the member, and the sentence binds nothing; the text should say "an `object` case's equality test (`Intrinsics.areEqual`
  on its `INSTANCE`) is refused; its `is` test is a test like any variant's". `isObjLocal` (a local of the node's type from a
  variant, `checkcast S4` an upcast) is taken before v4, the test always false.
- **N31. KS2.2's list of open variants is not exhaustive** ("The open variants are those with a field of type `double`, of a platform
  class, or of a node's type"; section 5, `F4`, `Own4`). `docs/ownership.md` section 3 makes a variant open also for a `float`
  field (`F4`), a field of an analysed open class (`Own4`: an abstract class, an interface, a class that a record extends, a class
  with another superclass), an array of classes, and a cycle of field types; `Str4` and `Ifc4` are platform classes, in the list;
  `Arr4`'s `int[]` is a type. KS2.1's rule ("passes the type rule of section 3 for a final class") decides each, so no verdict
  changes; the text should say "for instance" or name section 3's list.
- **N32. KS4's premise about Link(E)'s sources** ("Where Link(E) finds E": "a class of the pinned standard library is neither [an
  image name nor a class-path name]"). 2.6 makes a platform class of the library "a class that the lifter read from the pinned
  Kotlin standard library", and the lifter reads it as an element of the class path: `ClassPath.of` flags the element whose bytes
  equal the tool's own jar as platform, `World` keeps its classes with origin `LIBRARY`, and `JvmVerifier`'s loader hands every
  name outside `java/` and the image to `World.classFile`, which answers from that element. So on every kotlinc fixture (7.1: the
  library is on its class path) Link(E) already defines `kotlin/NoWhenBranchMatchedException` from the pinned library's bytes, the
  bytes the sentence judged, and the text need add no source, only say so. When the pinned jar is not on the class path, no class is
  read from the library, KS4's sentence has no class to judge, and `new E` is not linked: the text's addition would define E from
  bytes the run never read, which is sound (the default arm is unreachable in A, and standing condition 2 covers the program's copy)
  but is a change of L12's loader, not a reading of it. Wording: no verdict changes either way.
- **N33. "What a record cannot hold" lists one thing a record holds.** "has a non-empty `PermittedSubclasses` attribute": the
  attribute and its version are the lifter's, its non-emptiness is the list's (V2). Wording.
- **N34. The `nestmates.md` lines, confirmed.** kotlinc writes no `NestHost` or `NestMembers` on any class of `kt/Seal4r4.kt` either
  (section 5's shapes). The note does not exist yet; M6-T4a's text writes it ("It writes").

### What I tried that did not break the third redesign

- *The rule and the six checks.* An independent implementation of each from the texts, swept as above: the note's reading and V1 to
  V6 agree on every document; each of the six is the only check that fails on some document (`T1` to `T16` as the note says, `T10`
  for V5 alone); a listed root (F7) is the one place the plan's sentence and the checks part. A super cycle of unmarked records
  (`K6`), an unmarked abstract class with final subclasses (`K7`: no candidate, no tree, valid), an unlisted class below a node
  beside a class below a variant (`K8`), two disjoint trees (`K2`), three levels (`K3`), kotlinc's `S` (`K1`): valid, with no
  record marked wrongly. The proof's direction from V to D holds as written: V5 and V6 lead up to a root through records whose lists
  name the one below, V1 to V4 close the tree; from D to V it holds with (c) per entry (with the plan's exemption V3 does not follow:
  F7). A record listed by two marked records, a listed name with no record, a listed predefined name, a marked record whose `super`
  is `java.lang.Enum` or a predefined class, a marked record of each kind: each caught by the check the note names.
- *What a record cannot hold.* The attribute, its version, "analysed", "can be written", the listed class's access and Link are not in
  a record; a listed class's package is in its name but its `public` is not, so the access test stays the lifter's; a throwable node
  or variant cannot appear in a record, since every marked record's chain reaches `java.lang.Object` through marked records (V5,
  V6), so "a throwable" in "a listed class that can have no record" is vacuous and not false.
- *A record outside every tree.* `K4` (final, `super` a node, unlisted), `K5` (`class`, `super` a variant), `K8`: no object of either
  exists on the JVM (§5.3.5, link 3; a subclass of a final class, link 6); the checker reads a variant as a listed record, and
  M4's rule gives each `UNSUPPORTED_TYPE` (a `super` other than `Object` or `Record`); rule 4 of the class set adds no subclass of
  an abstract or final class, so such a record is in the document only when a method names it, and its absence is no fact read
  from a missing record.
- *V-CLS-2's reach.* A variant that no method names is reached through its node's list; a root is reached by the `super` of a
  variant a method names; a deeper node by its root's list; so the fifth rule of the class set and the reach agree, and no record
  of a tree is unreached.
- *KS2.5's pushes and D7.* The binding is section 6's first three rows (`iconst_<i>`, `bipush`, `sipush`, `ldc` of a
  `CONSTANT_Integer`; `lconst_<l>`, `ldc2_w` of a `CONSTANT_Long`; `aconst_null`) and the `load` rows for a parameter's slot other
  than 0. None resolves, throws or runs code (JVMS §6.5 lists no linking or run-time exception for them); `ldc` of a `String`, a
  `Class`, a `MethodType`, a `MethodHandle` or a `CONSTANT_Dynamic` of any descriptor is outside by its tag (`L18`'s bootstrap ran in
  round 3); an `iload` of a `long` parameter's slot, an `aload` of slot 0 as an argument, a load of a non-parameter slot and `iinc`
  are each outside the shape or fail verification (D6, D11).
- *KS3.3's validator rule, statement by statement.* The structured `switch` runs the body of the one case whose keys hold the value
  (3.3) and fall-through is a `block` around the switch with `break`s (13.8), so "every body starts with the state" is the block
  form's meet at each arm's block; a `loop` repeats on a normal end and on `continue` (3.3), so the body's start is the greatest
  fixpoint of the entry met with the state after the body and at each `continue`, and the state after is the meet of its `break`s
  and top with none; a `block`'s state after is the meet of its end and its `break`s; the `if`'s negation (13.5) flips `op`, and
  the edge table flips with it (`gt` on `then` and `le` on `else` prove the same; `lt` and `ge` prove nothing either way); a call
  with a result is an `assign` (3.3), so "a `call` assigns no local" holds; an outline runs in place (3.5), as *Assigned* has it.
  No structure gives a state that differs from the block form's at the block its edges enter: 13.8 duplicates and reorders nothing.
- *KS4.* The five classes are the pinned library's five whose chains reach a predefined class with trivial constructors of L35's
  descriptors (section 4b's lines, unchanged); `KotlinNullPointerException` through `NullPointerException`, predefined;
  `ReadAfterEOFException` with `(String)V` alone, which L35 reads over the constructors the class has.
- *KS2.2's open variant.* The rule "a node's type is a type only when every variant of its tree is one" holds for each field type of
  section 5; the other form (an inductive over the closed variants) is sound before v4 only, as N25 said. The list is N31.
- *The nestmates lines and "What the form refuses".* N26 and N27 hold on the new classes (no nest attribute). Of "What the form
  refuses": `assumptions.md` lines 217 and 218 are the M6 example (a Java `C extends S` in another jar); the enum with bodies is
  refused by (b); the protected root constructor by L19's strict form, with JLS 8.1.6 (the unnamed module's permitted subclasses
  are in the sealed class's package) and Kotlin's same-package rule behind "no compiler on record writes it"; `T17n` and `T17p` on
  coverage; `KRSeal`'s pin. The `object` sentence is N30.

**Next:** the person's decision (rule 1, R10 (c)): the one clause of F7 as an architect's sentence-level change (with N30 to N33 as
wording) and then the text, or another round. The set stands at 438 checks and the sweep, and pins `validate-ir` on
`ir/cycle.json`.

## Step 0, round 5 (reviewer, 2026-10-13): F7's repair and the notes N30 to N32 (decision "M6-T4a-r4"), the person's round

**Under review.** `plan/M6-tasks.md`, "Task 4: the design" as branch `M6-T4a` holds it at `8dcd6a19`, limited as the person allowed
(2026-10-13, about 15:30 UTC-7, PLAN §11.8) to what the fourth redesign changed: KS1's bullet "The validator's rule is the definition,
read on the records" (the table, the rule under it, "How the right column is made from the left", "What the right column drops",
the *F7* paragraph and the new *Measured against the one statement*), every current place that speaks of the rule or the checks, and
the sentences of N30 ("What the form refuses", KS5), N31 (KS2.2) and N32 (KS4, "Where Link(E) finds E"). Read with
`docs/notes/m6-t4a-r4.md` and `docs/notes/m6-t4a-r4/Trees4W.java`, decision "M6-T4a-r4", the amended `docs/notes/m6-t4a-r3.md` and
`Trees.java`, `docs/ir-spec.md` 2.6 (the class record's `kind` and `super`, the class set, a modeled exception class's record), L12's
loader and 7.1 ("The platform"), `docs/ownership.md` section 3, and the lifter's `ClassPath`, `World` and `JvmVerifier` (unchanged
since round 4: `git diff 38e6c605 HEAD -- frontend/` is empty). No text and no code exist: probes of seconds under `build/m6t4a-r5/`,
no store, no gate, no set run as a record; C1 ran beside.

**The property.** The table's right column is KS1's own clauses on class files with the six listed substitutions and nothing else
(no quantifier, order or exemption of its own); the rule under it, the six checks V1 to V6 and round 4's per-entry reading admit the
same documents; "What the right column drops" names exactly what a record cannot show; no current place states the rule or the checks
in words of its own; and the three notes' sentences say of kotlinc, the pinned JVM, `docs/ownership.md` section 3 and L12's loader what
they do.

**The set, brought to round 5.** `tests/fixtures/review/M6-T4a/` (`run.sh`, 473 checks and two sweeps, about 11 CPU s). New:
`tools/Trees5.java` with its pin `expected/trees5.txt`, the one statement read as W from the plan's table against V1 to V6 and round
4's per-entry reading N, on 800,000 forests of 8 and 12 names that V admits, each judged as built and after one to three mutations
(a kind, a `super`, an entry, a mark added or dropped, a duplicate, an emptied list, a record removed), on 300,000 random documents
with lists of up to five, and on eight plants (a chain of nine nodes, the deepest node listing the root, a root that lists the other
root, a node that lists another tree's variant, a root of eleven variants, a cycle of five marked records below a node, a marked
interface record, a class record below a variant); `kt/Seal4r5.kt` with the driver's section 6 (an `object` case's identity form,
its three equality forms, a `data object` tested both ways, three `is` arms). `expected/trees.txt` is unchanged, and the architect's
`Trees4W.java` run here (twice) equals `docs/notes/m6-t4a-r4/w.txt` byte for byte, with the reviewer's lines equal to the pin.
`expected/reading.md` has two round-5 tables.

### Findings

None that rejects: no clause of the right column parts from its left column's, no document on which the rule and the six checks
disagree, no form that N30 to N32 misstate. The notes below are wording that misstates nothing a rule decides.

### Notes (wording; the text's to decide)

- **N35. "What the right column drops" says a class with a record is not throwable; 2.6 gives a modeled exception class a record**
  (KS1, "What the right column drops", first bullet: "that a class with a record is analysed, can be written and is not throwable
  (2.6)"). 2.6's class set holds "the `class` of every `throw` that is analysed" (rule 1), and 2.6 says "The record of a modeled
  exception class lists its fields as the class declares them". Documents on record have such records: `review.E1` (`kind` `class`,
  `super` `java.lang.RuntimeException`) in `tests/fixtures/expected/ir/javac/review/M4-T1c/ExnShapes.ir.json`, `spec.AppExn` (`kind`
  `final`) in `tests/fixtures/expected/ir/kotlinc/kotlin/spec/ThrowAppExn.ir.json`. So the sentence, read as it stands, is false on
  those documents. What it means is (c)'s first bullet: before the lifter writes N's list, it checks that each listed P is an analysed
  object class (analysed, can be written, not throwable), and the right column's "P has a record" keeps the first two of these (every
  record's class is analysed and can be written) and drops the third. The third is not only the lifter's, as N33's list length was
  not: a listed P's `super` is its node (V3), the node's chain of `super` members runs through marked records to one whose `super` is
  `java.lang.Object` (V5, V6), and `java.lang.Throwable`, a platform class, has no record and so is on no such chain; a document that
  lists a throwable with a truthful `super` fails V3. *Classification:* wording. It misstates 2.6, and decides nothing: on every
  document the rule, V1 to V6 and KS1 give the verdict they give; the lifter lists no throwable (KS1 (c)); the sweeps never had a
  "throwable" to read. The repair is one clause: "that a listed class is an analysed object class ((c)'s first bullet), read before the
  node's list was written". Decision "M6-T4a-r4", item 1, repeats the drop list in its own words ("analysed, can be written, not
  throwable; the attribute and its version (CF4); a listed class's access and Link"): the one current place found that restates a
  part of the statement rather than pointing to it (F7's class, a second wording); amend it with the clause or make it point.
- **N36. KS2.2's parenthetical names only the recursive tree** ("or of a node's type (the recursive tree, KS2.6)"). A variant with a
  field whose type is a node of *another* tree is open too: KS7's first form makes a field whose type is a node `UNSUPPORTED_TYPE`,
  and `docs/ownership.md` section 3 makes an abstract class an open class and a field of one open. The sentence and section 3 agree on
  it; the parenthetical reads as if the recursive tree were the whole case. Wording.
- **N37. The plant count: 31, not 36.** Round 4's record (above) says the sweep ran "36 plants"; `tools/Trees4.java` has 31 (`F7a` to
  `F7d`, `F6a` to `F6c''`, thirteen of `T1` to `T16`, since `T9`, `T13` and `T15` are `F7d`, a sweep member and `F7a`, and `K1` to
  `K8`). The architect's 31 is right. The round-4 text stands as a record; this line corrects it.
- **N38. Where World reads a library class** (KS4, "Where Link(E) finds E": "World reads its classes as it reads every element's").
  `ClassPath.classes()` leaves the platform element's names out, so `World.index()` reads every analysed class and no library class;
  a library class is read by `World.classFile` when a rule asks for it (`new E`, a chain, a dispatch), through the same `find` as any
  element's, with origin `LIBRARY`. The sentence's point, one source and the same bytes, holds; "as it reads every element's" is true
  of the source and not of the moment. Wording.

### What I tried that did not break the fourth redesign

- *The table against its left column.* Each quoted piece of the left column is in the Words or KS1 verbatim ((c)'s bullets flattened
  behind its colon, two elisions marked "(…)"). Each clause of the right column is its left clause under the six substitutions, read
  with 2.6: `kind` `final` is `ACC_FINAL`, `abstract` is `ACC_ABSTRACT` without `ACC_INTERFACE`, `super` is `super_class` as a binary
  name, `java.lang.Object` for a class that extends nothing; the list is the attribute's entries. Quantifiers and their order are
  KS1's: (c) runs over every entry of every candidate record's list, the root's own included, with no "but the root" and no "its
  lister"; (d) over every name of the tree; (e) over every list of the tree. "candidate record" is "candidate" with the attribute read
  as the mark: a candidate whose tree is open has no mark and is no candidate record, which is the drop the list names ("the attribute
  itself"), and the rule's "exactly" is then the one direction the records can carry (every marked record is a node); the other
  direction, that the lifter marks every node, is the lifter's as the bullet "The JVM facts of (a) and (c) rest on the lifter alone"
  says.
- *The rule against the checks.* W, written from the table, agrees with V1 to V6 and with N on the 38,196,340 documents and 31 plants of
  round 4 (the architect's run reproduced byte for byte) and on the 1,100,008 documents of `Trees5` (above): chains of nine nodes, a
  root named by the deepest node, roots listing roots, a node listing another tree's variant, cycles of five, a marked interface, a
  class below a variant, lists of five, mutations of valid forests one step from validity. W's (e) over every list of the tree and N's
  over candidate records' lists part only on a marked record that is no candidate record, which fails (d) under both, as r4's section
  1 says. The *Measured against the one statement* bullet's counts (45, 1,453, 2,119, 484) are the pin's, and "every one a root named by
  a list of its own tree" holds by construction: the plan's old sentence and N differ in `Trees4` only at the root.
- *The drop list against the records.* The attribute and its version: not in a record (the mark is the lifter's verdict, not the
  attribute). A listed class's access: its package is in its name, its `public` is nowhere. Link: nowhere. Analysed and can be written:
  true of every record's class (2.6, the class set). Not throwable: N35. The list's length and its names: in the record (N33, closed).
  Nothing the right column keeps is outside a record: kind, `super`, the mark, the list, a record per name (V-CLS-1).
- *Places that state the rule or the checks.* `grep` over `plan/M6-tasks.md`, `plan/M6.md`, `docs/decisions.md`, `STATUS.md`, the notes
  r1 to r4 and `Trees.java` for "candidate record", "V1 to V6", "its lister", "nodes of the closed trees", "but the root", "closed
  tree". r3's section 1 and `Trees.java`'s comment point; decision "M6-T4a-r3" carries its marker; r3's proof uses "(c)'s first half"
  and "second half", which are the new (c)'s two halves; "Redesigned after round 4", `STATUS.md`'s current lines and `plan/M6.md`
  describe the form of the statement; the records of earlier rounds are named as records. Decision "M6-T4a-r4", item 1: N35.
- *N30.* With the pinned kotlinc and the fixture flags (`kt/Seal4r5.kt`): `s === O5` and `s !== O5` are `getstatic O5.INSTANCE;
  if_acmpne` (`if_acmpeq`); `s == O5`, `O5 == s`, `when (s) { O5 -> }` and `a == O5` are `getstatic O5.INSTANCE; Intrinsics.areEqual`;
  `s.equals(O5)` is `getstatic; invokevirtual S5.equals`; a `data object` `D5 ->` is `areEqual` on `D5.INSTANCE` (its own `equals`:
  identity, then `instanceof D5`); `s is O5`, `s is D5` and `when (s) { is O5 -> }` are `instanceof` and `ifeq`; an exhaustive `when` of
  three `is` arms is `typeSwitch` (KS5). On the JVM (35 lines pinned) each `is` test is true on the object's instance alone and false
  on the other instance and on an `A5`, as KS3.1 says (the value's variant is P). The lifter today (`bin/achates extract`,
  `build/m6t4a-r5/n30/`): the `getstatic` of `INSTANCE` is refused by the static rule, `UNSUPPORTED_TYPE` on the field's class type at
  the `getstatic`, the same code and place as for a static of a final class with `super` `Object` (`H5.readStatic`, `P5`, a type), so it
  does not rest on `O5` being no type today, and `===` is also `IDENTITY` (an `if_acmp` of two objects, `H5.idTwo`); `areEqual` is
  `UNKNOWN_EXTERNAL`. So no equality or identity form is taken, the sentence names the equality form rightly, and the identity form it
  no longer names is refused twice over by M4's and M5's rules.
- *N31.* `docs/ownership.md` section 3, rule 3, makes a class open for a field of "any other type (a `String`, a boxed number, a
  `float`, an array of classes, a class of the JDK, an open class)" or a cycle of field types; `double` is such a type; a node is
  abstract, an open class. Each example of the "for instance" list is open by it, and a variant open by it is one KS2.1's rule refuses,
  by definition. `Arr4`'s `int[]` is a primitive array, an owned class's field: a type, not in the list, rightly. N36 is the one
  wording.
- *N32.* `ClassPath.of` flags as platform the element that is the tool's own `kotlin-stdlib` jar (`KotlinPin`: `kotlin.Unit`'s code
  source; the same file, or one of equal size and bytes); `World.classFile` reads a name through `find` and gives it origin `LIBRARY`
  when that element has it; `JvmVerifier.Scratch.loadClass` sends a name to the platform loader only when the system loader's resource
  for it has the `jrt` protocol, and every other name outside `java/` to `World.classFile`, so a `kotlin/` name is never answered by the
  tool's own loader, only by World's bytes; 7.1 puts the library on every kotlinc fixture's class path. So Link(E) defines E from the
  bytes the sentence read. A run without the jar: `World` answers absent, `ClassNotFoundException`, `new E` refused. A non-platform
  element before the jar that holds a `kotlin/NoWhenBranchMatchedException`, an exploded copy, another version: its class is analysed,
  "of the pinned library" is false of it, the sentence judges nothing, 2.6's existing rule for an analysed throwable applies, and Link
  links the bytes World read. No run was found where Link(E) defines E from other bytes, or where the sentence judges a class the run
  did not read. N38 is the one wording.

**Verdict:** the fourth redesign stands on everything this round attacked; N35 to N38 are wording. Next: M6-T4a's text ("It writes"),
with N35's clause and the three wordings as the architect or the text takes them. M6-P1's draft is untouched (r4, section 4). The set
stands at 473 checks and two sweeps, and pins `validate-ir` on `ir/cycle.json`.


## Text, round 1 (reviewer, 2026-10-14): rejected

**What was read.** The request above (`1d75b373`); the diff `main...M6-T4a` of `docs/ir-spec.md` (2.6.1, 3.2.4, 3.3's `narrow`,
4.1, 6.1, 7.3, 10e, the two `example-m6` documents), `docs/ownership.md` (3.1, 8's match trigger, 10's two rows) and
`docs/naming.md` ("Closed class trees"); the notes `permitted-subclasses.md`, `nestmates.md`, `typeswitch.md`, `m6-t4a-text.md`,
`m6-t4a-fixtures.md` with `m6-t4a-inventory.py` and `m6-t4a-text-check.py`; `plan/M6-tasks.md`, "Task 4: the design" (KS1 to KS8,
the four redesign records, round 5's question), "Every text task" and M6-T4a's line ("It writes", the fixtures it reads again);
decisions "M6-T4a-r1" to "M6-T4a-r4"; round 5's notes N35 to N38 above; the unchanged text the additions lean on (2.6's words, class
record, class set and V-CLS-2; section 7's four steps and table; L12's analysis paragraph; L36; 7.1's S0 and M*; ownership 3, 7 and
8; naming's exceptions); `docs/promise/assumptions.md` (v2: `closed_world` case 3, standing conditions 1 and 2); branch `M6-P1` at
`3cf0ec74` (v4's draft: the node's definition, case 3, where it cites task 4).

**Probes of seconds, lane L1, C1 beside** (1-minute load about 2.4 to 3.7), under `build/rv4at1/`: the set on the branch (473 checks
and two sweeps ok, 17 s wall, 23 CPU s with the load); the two `example-m6` documents through today's `validate-ir`
(`m6-unmarked-cycle` valid, `m6-tree` waits: V-SYN-2 on `sealed`/`permitted`, V-KIND-1 on `test`); V1 to V6, the D1 to D12 rows and
the table's six rows compared with the plan byte for byte; the builder's inventory rerun (byte-identical) and my own search with no
suffix filter; a survey of every IR golden and every review pin that holds an `instanceof` refusal; `tools/text4a.py` on the branch
and on a scratch copy of the text with the three repairs below planted (28 ok, 0 failed). No store, no gate, no record.

**The property, for the text.** The three texts say what step 0 approved (decisions "M6-T4a-r1" to "M6-T4a-r4", KS1 to KS8, with
N35 to N38) and nothing more: KS1's rule stated once (the table and the rule under it) and V1 to V6 once, word for word, with every
other place pointing; KS2.5 with `Nest(C, D)` and D1 to D12; KS3's test, narrowing and must-analysis on blocks and on structure; KS4's
sentence and five classes; KS6; KS7's first form and where v4's change lands; KS8; every reason code with its step, unchanged for
what the design leaves unchanged; a JVM-meaning sentence for each new node, flag, row and stop; and rule 3 (c)'s inventory complete.

### Verdict: rejected

Each finding stays caught by `tests/fixtures/review/M6-T4a/tools/text4a.py`, run last by `run.sh`; on the branch it gives 19 ok and
9 failed, and `run.sh` exits 1 at that step (every earlier step ok).

**F1. 7.3 moves every refused `instanceof` from step 1 to step 3, which changes the reasons of four goldens and two pins; the text
names none of them and keeps section 7's step-1 row beside it.** A claim false on members. 7.3's table gives "`instanceof` outside
3.2.4, or a tree cast not proved by 6.1 | `UNSUPPORTED_INSN:instanceof` or `UNSUPPORTED_INSN:checkcast` at the instruction, step 3",
and its preamble says "an unsupported test or unproved cast is a type row of step 3", while it also says section 7's scan order
continues. Section 7's table, untouched, still lists "an `instanceof`" in the untagged row "Any other instruction that section 6's
table does not translate", which is step 1; 3.2.4 says every other `instanceof` "stays" `UNSUPPORTED_INSN:instanceof`, as KS3.1 does.
The two steps are not two spellings of one result: L12 gives the analysis only to a method that steps 1 and 2 let through, so a
type row is never asked of a method that step 1 refuses.
- *Members.* `jpf_regression.MyInteger#equals(Ljava/lang/Object;)Z` in the javac and ECJ IR goldens of
  `public/jpf-regression/ExDarkoFalse` and `ExDarkoTrue` pins `UNSUPPORTED_TYPE:Ljava/lang/Object;` (the parameter row, step 1: a
  class that is not an object class) beside `UNSUPPORTED_INSN:instanceof` at 8. `review/M4/expected/KRejects.kotlinc.txt` pins the
  same pair for `review.KRPair#equals(Ljava/lang/Object;)Z`, and `KAccepts.kotlinc.txt` for `review.KAPt#equals(Ljava/lang/Object;)Z`
  (a data class's generated `equals`). None of the three classes is in a closed tree. By section 7 the reasons stay; by 7.3 step 1
  refuses first and the `instanceof` reason goes, so a lifter built from 7.3 changes four goldens and two pins that the text
  does not name (its request says no golden changes). The other two `instanceof` goldens (`UnsupInstanceof`, javac and ECJ) have no
  other reason and do not move; `review/M5-T2c`'s `R1#inst` pairs it with a step-4 reason and does not move.
- *Why the step matters for the design.* KS3.1's test needs the operand's analysis type, so an `instanceof` of a class of a closed
  tree is decided at step 3. An `instanceof` of a class in no closed tree, or of a class the caller cannot access, needs no
  analysis: P alone refuses it, as today.
- *Repair* (one way; the text's to word): an `instanceof` whose class is in no closed tree, or is not accessible to the caller,
  stays section 7's step-1 row; only one whose class is a class of a closed tree is decided at step 3 (a test by 3.2.4, or the type
  row `UNSUPPORTED_INSN:instanceof`), and the text says that a method refused at step 1 or 2 shows no reason for it, as for every
  type row. Moving every `instanceof` to step 3 is a change of M4's reasons that the design does not ask; if the text wants it, it
  names the changed goldens and pins, and the architect decides. The check passes when an `instanceof` outside every closed tree has
  step 1 alone, or when the text names the members.

**F2. 7.3 gives the refusal of a call that selects a method declared on a node to the lifter's step 4 at the instruction; by 7.1 and
`callee-models` it is the checker's.** A claim false on a member, in the stage and place only (the code and detail are right, and
fixture headers compare those, `docs/fixture-format.md` 3.2). 7.3's row "A call selecting a method declared on a node before v4 |
`UNKNOWN_EXTERNAL:<callee id>` at the instruction, step 4". The node's method is lifted: no row of section 7 refuses a method whose
`this` is an object class of kind `abstract` (today `OwnTypeLeafExtended`'s `Ctr#next()I`: IR lifted, manifest `UNSUPPORTED_TYPE`),
7.3's own row two lines above gives a node's `this` to the checker, and 6.1's L34 paragraph and ownership 3.1 say "rejected". So the
method is in S0 and, with `--closure` (the goldens' and `achates scan`'s mode), in M*; the lifter lifts the caller, and the checker
rejects it by `callee-models`, `UNKNOWN_EXTERNAL:<callee id>` at the call's line with no `at`. Member: `kt/Seal4.kt`'s `callInherited`
(`WA().g()`, resolved to `W.g`, KS6's own example). A lifter built from the row adds a lifter refusal the design does not have, and
the caller's IR golden says refused where the text's rules lift it. Without `--closure` and with `W.g` no entry, 7.1's lifter refusal
at the instruction applies, as for any callee outside R; that is not a rule of nodes. *Repair:* the row names the checker's
`UNKNOWN_EXTERNAL` by `callee-models` at the call's line (and, if it likes, 7.1's case without the closure).

**F3. `docs/naming.md`'s test of a node operand and its projection to a variant are worded with a strict "below", so they give the
wrong value on the section's own example.** A claim false on a member, in prose; the Lean snippets beside them are right, so an
emitter copied from the snippets is right and one built from the sentences is not. "For a node operand, match the inductive
constructor, giving `1#32` exactly for variants below P and `0#32` otherwise"; "a case below the destination gives its payload (a
variant destination) or rewraps it". The section's "below" is strict: the sentence before says "when that variant is P or below P",
3.2.4 says "P or below P", the must-analysis "P or a class below P", 3.3 "strictly below" where it means it. Read so, `S` tested as
`r.A` (`m6-tree`'s own test) gives `0#32` on `«#v0»`, and the narrowing to `r.A` gives `none` on every case (no case is below a
variant), where JVMS §6.5 `instanceof` and `checkcast`, 3.2.4 and the snippets give `1#32` and `some payload`. *Repair:* "variants
that are P or below P"; "a case at or below the destination" (or "the destination's own case, or one below it").

### What was checked and held (the design against the text)

- *KS1's rule, once.* The table's right column equals the plan's byte for byte, row by row; its left column is 2.6.1's own clauses
  (curly quotes, "(KS1)" and the bold dropped with the section's own wording; N2 is the one slip). "The rule:" occurs once. The
  substitution list is the plan's, word for word. V1 to V6 in 10e equal the plan's six bullets byte for byte (the builder's check
  and mine). A search of the diff for "marked record", "candidate record", "closed tree", "exactly the nodes", "list"/"super" pairs
  finds no second wording: 4.1, 3.2.4, 6.1, ownership 3.1, naming and the notes point; 10e's equivalence paragraph argues and restates
  nothing; the record paragraph's "absent on every other record" is the lifter's format, not the validator's rule.
- *10e on its examples* (part A of the tool, an independent reading of the words, not the builder's checker): both `example-m6`
  documents break no M6 rule, and each of the 17 patches is reported by the rule its row names (V1 to V6, V-SEAL-SYN-1, V-CLS-2,
  V-TEST-1, V-NARROW-1; the `icmpeq` patch fails the must-analysis on the structured form). V6's patch is r3's plant `T1`, and the
  others are r3's plants by class (V1 `F6c`, V2 `F6b`, `T8`, `T7`, V3 `T15`, V4 `T4`, V5 `T11`).
- *KS2.5.* The delegation shape (pushes of section 6's first three rows by the raw pool tag, no `CONSTANT_Dynamic`, parameter loads
  in short and wide forms), the four conditions of a linked delegation call read for every call of the chain, `Nest(C, D)` with its
  loader, order, stop and memo key, the twelve D rows byte for byte, "only this clause gains the nest test", and kotlinc's marker
  forms; argument evaluation kept (as `pop` drops an entry).
- *KS3.* The test's members, type, meaning, access and same-tree condition; the narrowing flag's form and meaning; the edges
  (`icmpne`/`icmpgt` on T, `icmpeq`/`icmple` on F against 0, `icmplt`/`icmpge` nothing, the two-value reading for any constant and
  the reversed order), the meet over edges, the start at the top and the greatest fixpoint; the structured equations statement by
  statement, with 13.5's negation and no fall-through. The text keeps L36's target-access check for every tree cast, the narrowing
  included: needed (an assembler caller in another package that tests a public variant and casts to a package-private node above
  it would otherwise lift a cast that throws `IllegalAccessError`), and it is L36 as KS3.2 cites it.
- *KS4.* The sentence's four conditions, "every constructor" over the two descriptors, the five classes, the ten others (two
  `Error`s, `TypeCastException`, six I/O classes, `InstantFormatException`), Link(E) with no new source and N38's "when the rule
  asks"; the library records that V-CLS-2 and V-THROW-1 need for a lifted `throw` (rules 1 and 2 cover analysed classes only), no
  mark, no object type.
- *KS6, KS7, KS8.* L34's sentence (G1 and G2 empty; `dispOne` after M6-T4e); the first form in ownership 3.1, the waits table's
  row naming M6-T4e, naming's "Where the boundary widening lands"; v4 neither drafted nor applied, and nothing here contradicts
  M6-P1's draft (its node definition defers to the IR's mark; its case 3 is v4's, the text keeps v2's "a match"); interfaces refused
  in 2.6.1, ownership 3.1 and 7.3. `closed_world` stays item 7, listed for a test or a narrowing anywhere in the activation.
- *Reason codes.* None added, as the design adds none; every row of 7.3 has a JVM meaning; the stops (CF3/CF4, `Nest`, Link's tool
  failure) are kept apart from D12. F1 and F2 are the two stage errors.
- *JVM meanings.* `test`, `narrow`, `sealed`/`permitted`, rule 5, L30's join, L33's dropped delegation, L34's selection, L35's library
  throw, L36's test and narrowing, the `Nest` stop: each has its sentence (4.1, 2.6.1, 7.3's third column).
- *N35 to N38.* N35's clause in 2.6.1 and `permitted-subclasses.md` (the root aside, N1); N36 in ownership 3.1; N37 in the inventory;
  N38 in 2.6.1 and 6.1.
- *The inventory.* The script reruns to `m6-t4a-fixtures.md` byte for byte; every file of the design's line is in it; my no-filter
  search adds no member but F1's (N8).
- *Forms a review set reads.* Sections 10 to 10d and the older examples byte-identical (the builder's check); the builder's lane-T
  gate ran all 87 sets ok on the text.

### Notes (wording, or the next tasks'; no verdict changes)

- **N1. The drop list misses the root.** 2.6.1's "What the right column drops" names "(c)'s first bullet on each listed class",
  but the substitution "an analysed object class" by "a record" also runs in the candidate row, so the root's own "analysed, can be
  written" is dropped too (its "not throwable" its record shows: `super` is `java.lang.Object`) and is now in neither column nor the
  list. My round-5 N35 said "meant is (c)'s first bullet on a listed class", which led here; meant is "on every class of a tree":
  the root by the candidate row, every other class by (c).
- **N2. One quote is not verbatim.** The left column's (c) ends "Link(P) is linked." where 2.6.1's (c) ends "Link(P) is linked
  (L12)."; "(JVMS §4.1)" is elided with "(…)" and "(L12)" is dropped without one. 2.6.1 also labels its clauses (c) to (e) with no
  (a) or (b), the design's reasons being folded into the paragraph after them; a reader looks for the two.
- **N3. Link 4 no longer covers an intermediate node.** "HELD by standing condition 1 for a variant the activation names"; the
  design said "for an analysed class that the activation uses". Link 7 applies link 4 at each level of the object's chain, and the
  class below the root may be a node (`r.M` in `m6-tree`). Standing condition 1 ("The analysed classes", "The classes that linking
  loads") covers it; the narrowed words do not say so.
- **N4. A seed the design does not have.** "The class names of `test` (3.2.4) also seed that reach" (2.6.1; 10e's V-CLS-2 row) adds
  nothing a document can show (V-TEST-1 puts P in the tree of the operand's class, a seed already, whose supers and lists reach the
  whole tree), but it is more than the design.
- **N5. No example needs the new reach.** 10e's V-CLS-2 patch (`delete /classes/1`) is reported by V-CLS-2's M4 clause (parameter
  `b`'s type) and by V2; in `m6-tree`, `r.B` is a parameter type and `r.M` is `r.A`'s super. A validator without the reach through
  `permitted` passes every M6 example; `m6-tree` without parameter `b` needs it. For M6-T4b's tests.
- **N6. "(D11)" in 4.1** means PLAN §4's D11, and follows 6.1's table, where D11 is "a class of the chain does not verify".
- **N7. Two ownership rules the design leaves open.** Ownership 3.1 decides a node's class (value when every variant is a value
  class, owned otherwise, "conservatively") and the write-back through a narrowed owned reference ("reconstructs the original
  inductive case at the root ..., preserving its tag"). They read as the needed consequence of KS2 under sections 3 and 4 and I found
  no execution in A they misstate, but the design does not state them and the write-back sentence presumes a node-typed root. For
  M6-T4b's reviewer step: `s := a` (a variant parameter), a narrowing of `s` to a sibling variant and a write through it (dead on the
  JVM and in the model, yet emitted, and the root has no inductive case); two aliases of one node value, a write through a
  narrowing of one and a read through the other; a node with a value variant and an owned one.
- **N8. The inventory's search filters suffixes** (`.java`, `.kt`, `.asm`), M6-T1a's text round 2 class. My search, with no filter
  (`git ls-files -z` of `tests/fixtures` and `conformance`, 18,703 files read whole for the tree, test/cast and library-exception
  words), finds 116 non-golden files outside the list: Lean `sealed def`s, prose and README tables, plant scripts, CF4 pins of
  `PermittedSubclasses` below 61 (a tool stop the text keeps), M5-T1-f1's plants against image-sealed classes (platform classes, no
  candidate), lateinit pins (an `Intrinsics` call, not a `new`), and the two review/M4 pins of F1 (their sources are listed). No
  kotlinc golden refuses a `new` of one of the five library exceptions (the eight such refusals are of `Error`, `AssertionError`,
  `StackOverflowError`, `IOException`, `HashMap`, `Thread`). Nothing to add but F1's members once the step is settled.

**The set.** `tests/fixtures/review/M6-T4a/`: `tools/text4a.py` (part A: 10e judged on its examples; parts B to D: F1 to F3), run
last by `run.sh`; `reads` declares the CLI and what the text round reads (the text and the six pinned reasons), so the gate reruns the
set when the text changes. On the branch: 473 checks and two sweeps ok, then 19 ok and 9 failed; on a scratch copy with the three
repairs planted, 28 ok. About 23 CPU s with C1 beside (the text step 0.1 s).

**Next.** The builder-trusted repair of F1 to F3 on this branch (N1 to N6 as the text likes; N7 and N5 are for M6-T4b's reviewer
step), then text round 2. The branch is not ready for its merge.

## Text, round 2 (reviewer, 2026-10-14): approved

**What was read.** The round is the repair, `git diff 8789381b..8628740c` (nine files): in `docs/ir-spec.md`, 2.6.1's sentence
on KS1's (a) and (b), rule 5's paragraph, the (c) row's left column and the drop list, link 4, 4.1's exception sentence, section
7's step-1 row, 7.3's preamble, its three `instanceof`/cast rows (one before), its node-method row and two new paragraphs, and
10e's V-CLS-2 row; in `docs/naming.md`, the test and projection sentences; the notes `m6-t4a-text-round2.md`, `m6-t4a-text.md`
and `permitted-subclasses.md`; `m6-t4a-inventory.py` and its output `m6-t4a-fixtures.md`; the request above. Read against the
unchanged text they rest on: section 7's four steps and table, 7.1, 3.2.4, 6.1's opening, section 6's table, V-CLS-2 (10c),
ownership 3.1 and 7 and `callee-models`; and, for the section number, the M6-T2a reviewer's round 2 ("The numbers each text
takes") and the headings of `M6-T1a` (`054389b9`), `M6-T2a` (`8a97c1db`) and `M6-T3a` (`f7df5da5`) against `main` (`4927fbcd`).

**Probes of seconds, C1 beside** (1-minute load 0.5 to 1.0), under `build/rv4at3/`: the set whole, twice; the builder's
acceptance (`m6-t4a-text-check.py`: 65 checks, 17 patches, seven Lean equalities, PASS; a false eighth equality planted in a copy
of its Lean file fails `lake env lean`); the inventory rerun; my own search with no filter; every tracked file that pins an
`instanceof` refusal; `OwnCalleeRejected`'s manifest golden for the form of a `callee-models` reason; a trial merge of `M6-T3a` and
this branch by `git merge-tree --write-tree` (no ref, no worktree, no commit), resolved two ways; round 1's text as a scratch root.
No store, no gate, no record.

**The property, for the round.** Each repair makes the text say what the design and the unchanged rules say on the members round 1
named, nothing else in the text changes, and the inventory is a search of every tracked file.

### Verdict: approved. No finding

Round 1's three findings are closed; the notes it asked the text to take are taken; nothing else changed. Each is checked by
`tools/text4a.py` (30 ok on the branch).

**F1 (round 1: a claim false on members): closed.** Section 7's step-1 row now names "an `instanceof` whose class is in no closed
tree or is not accessible to the caller (3.2.4, 7.3)"; 7.3's preamble keeps that `instanceof` at step 1 and gives step 3 only to
"an `instanceof` of an accessible class in a closed tree", which is 3.2.4's test or the type row; 7.3's table has the three rows
(step 1; step 3, failing 3.2.4's operand or same-tree condition; the unproved cast). With 3.2.4's two conditions (P accessible, P
and the operand's class in one tree) the rows are a partition: P in no closed tree, step 1; P in a tree and not accessible, step
1; P accessible in a tree, the test or step 3. Which moves: only the third. The text says that a method refused at step 1 or 2
shows no reason for a tree test or cast (section 7, step 3's "only if steps 1 and 2 found nothing").
- *The named members do not move, and the text says why.* The targets are `jpf_regression.MyInteger` (a plain class),
  `review.KRPair` and `review.KAPt` (data classes): no `PermittedSubclasses`, in no tree, so step 1, and both pinned reasons stay;
  the new paragraph names the four goldens and the two pins and gives the reason ("its test target is in no closed tree").
- *Nothing pinned moves.* Every tracked file that holds an `instanceof` refusal (the six IR goldens, where it is `"code":
  "UNSUPPORTED_INSN","detail":"instanceof"`, and 14 more files: their Lean goldens and evidence, `UnsupInstanceof.java`,
  `CATALOG.md`, the two review/M4 pins, review/M5-T2c's `rows.txt` and `R1.java`) tests `MyInteger`, `UnsupInstanceof`'s `Circle`
  (its `Shape` is abstract with no attribute: no candidate), `KRPair`, `KAPt` or `long[]`: no class of a closed tree. A pin with a
  tree `instanceof` beside a reason of step 1 or 2 would lose its `instanceof` reason by the rule the text now states; there is
  none.
- *Round 2's check (part B, the other half).* An `instanceof` of an accessible class in a closed tree is step 3 alone: section 7's
  step-1 row may name `instanceof` only for the class in no tree. It holds on the branch, fails on round 1's text, and fails on a
  merge with `M6-T3a` that keeps that side of the hunk in section 7's table (below).

**F2 (round 1: a claim false on a member, stage and place only): closed.** 7.3's row now gives, "when 7.1 lifts the caller and
callee with `--closure`, the checker's `UNKNOWN_EXTERNAL:<callee id>` by `callee-models` at the call's `line`, with no `at`
(ownership section 7); other cases follow 7.1", and the new paragraph says that a node's `this` alone refuses no method in the
lifter, that the checker rejects the callee for that `this` (ownership 3.1) and its caller by `callee-models`, and that without
`--closure` a callee that is not an entry gets 7.1's lifter refusal at the instruction. This is 7.1 (S0, M*, "is not an entry of a
run without `--closure`"), ownership 7 (the checker never sets `at`; the `line` is the statement's, as `OwnCalleeRejected`'s
manifest golden pins `UNKNOWN_EXTERNAL` with a `line` and no `at`) and ownership 3.1 ("Calls resolving or selecting such a method
are `UNKNOWN_EXTERNAL` on any receiver, a variant's included"). The member: `callInherited` is `new review/WA … invokevirtual
review/WA.g()I` (`expected/probes.txt`), which L34 resolves and selects to `W.g`, the callee id `review.W#g()I` the paragraph names.

**F3 (round 1: a claim false on a member, in prose): closed.** "giving `1#32` exactly for variants that are P or below P"; "a case
at or below the destination gives its payload (a variant destination) or rewraps it". The node's inductive is flattened (one
constructor per variant), so "at" adds exactly the variant destination's own case; JVMS §6.5's `instanceof` and `checkcast` agree;
the snippets are unchanged. No other sentence of the section uses "below" for a test or a projection.

**The notes.** N1 taken (the drop list on every class of a tree, the root by the candidate clause, the others by (c); the note
`permitted-subclasses.md` the same). N2 taken: the left column's (c) is 2.6.1's (c) with only "(2.6)" and "(JVMS §4.1)" elided as
"(…)"; the new sentence that the candidate and root conditions fold in KS1's (a) and (b) points to reasons that are there (the
paragraph after (e), links 2 and 3). N3 taken (link 4: "an analysed class that the activation uses ... the variant and each
intermediate node in its superclass chain"). N4 taken in 2.6.1 and 10e; part A now reads V-CLS-2 without the test seed, and a check
shows that the seed only ever added a V-CLS-2 report where V-TEST-1 fires (86 documents: the examples and patches, each with every
test's class set to each record and to a name with none; 16 differ, all with V-TEST-1). N6 taken ("PLAN §4's decision D11"). N8
below. N5 and N7 are recorded for M6-T4b's reviewer step in `docs/notes/m6-t4a-text-round2.md`, as round 1 asked; ownership 3.1 is
unchanged.

**The inventory (N8): closed.** The script lists `git ls-files` whole, selects the population by path (`tests/fixtures/`,
`conformance/`), and runs `rg --text --json` on explicit paths, so no suffix, ignore rule or binary test filters a file; non-UTF-8
lines are decoded from rg's `bytes`. Rerun: byte-identical to `m6-t4a-fixtures.md` (5.8 s): 21,399 tracked files, 18,705 in the
population, 1,637 rows, both review/M4 pins among them. My own search (Python, every tracked file of the population outside
`tests/fixtures/expected/` read as bytes, line by line, the note's five expressions) finds the same 1,634 files with the same line
numbers in every category; the other three rows are the emitted-form and approved-set rows. No symlink or gitlink is tracked.

**The section number.** This text takes `docs/ir-spec.md` **10e** ("## 10e. Validator rules for closed class trees (M6)"), and
2.6.1, 3.2.4, 4.1, 6.1, 7.3 and "M6 closed-tree examples"; ownership 3.1; naming's "Closed class trees (M6, KS2 and KS3)". Against
`main`, the other texts add: M6-T1a ir-spec 6a, ownership 5.0 and 6.2; M6-T2a ir-spec 10g, ownership 5.3, naming's "Unsigned
boundaries and external rows (M6)"; M6-T3a ir-spec **10e** ("Validator rules for M6 default-argument markers"), naming's
"Default-argument markers (M6)". Only 10e collides, with M6-T3a (approved); 10f is free. The rule names do not collide
(M6-T3a's `V-MARK-1`, `V-MARK-2` and L40; this text's `V-SEAL-1` to `V-SEAL-6`, `V-SEAL-SYN-1`, `V-TEST-1`, `V-NARROW-1`; M6-T1a and
M6-T2a add none). This text cites its number four times in ir-spec (the heading, twice in 2.6.1, once in 6.1's opening), twice
in ownership 3.1, once in naming, once in `m6-t4a-text.md`, and the builder's `m6-t4a-text-check.py` finds the section by its full
heading. The architect assigns the number at the merge. My set no longer depends on it: `tools/text4a.py` finds the section by its
title. With the old "## 10e." anchor, a merged tree stopped it with a `KeyError` on M6-T3a's `m6-default` patches.

**The trial merge with M6-T3a** (for the merger; not a finding). `git merge-tree` gives three conflicting hunks in ir-spec, both
sides appended at one place each time: 6.1 (this text) against L40 (M6-T3a) after L39; section 7's table, where this text's
`instanceof` row and M6-T3a's step-4 row ("or a marker call fails L40") are adjacent lines, so the resolution keeps this branch's
`instanceof` row and M6-T3a's step-4 row; and 10e against 10e before section 11. One more is in ownership section 3, and the
plan files conflict (the architect's). Part B fails on a resolution that keeps M6-T3a's side of the table hunk (the old "an
`instanceof`" beside 7.3) and holds on the one above (`build/rv4at3/mroot1` and `mroot3`).

**Nothing else changed.** The repair's ir-spec diff is nine hunks, each for F1, F2, N1, N2, N3, N4 or N6; naming's is two (F3);
ownership, the plan, the promise and every fixture are untouched. The table's right column, V1 to V6, D1 to D12, the two examples
and the 17 patch payloads are byte-identical (V-CLS-2's row changed its requirement cell, not its patch); the builder's acceptance
passes.

### Notes (wording only; no verdict changes)

- **N9. Section 6's table still says every `instanceof` is refused.** Its row "`monitorenter`, `monitorexit`, `instanceof`, ... |
  the method is refused (section 7, L38, L39)" and the `checkcast` row "no step when the cast cannot throw (L36)" are `main`'s. 6.1
  opens "These are the hierarchy additions to ... L36. The older rules continue outside these additions", which gives a tree test
  its `test` and a proved narrowing its marked assignment, so no claim is false; a pointer to 6.1 in the two rows (as the
  `getstatic` row points to L38) would save a reader the precedence. Section 7's list "Every other instruction ... is
  `UNSUPPORTED_INSN`: `jsr`, `ret`, `getstatic`, `instanceof`, ..." names `instanceof` as it names `getstatic` since M5. Neither is
  in the round's diff.
- **N10.** 7.3's node-method row and paragraph name the case "with `--closure`". Two entries without `--closure` get the same
  checker result (7.1 lifts both); "other cases follow 7.1" reaches it only through ownership's `callee-models`.

**The set.** `tests/fixtures/review/M6-T4a/tools/text4a.py`: the validator section found by its title; part B's other half of F1;
part A's N4 check, with V-CLS-2 read without the test seed (README, "Text, round 2"). The whole set
(`bash tests/fixtures/review/M6-T4a/run.sh .`): 473 checks and two sweeps ok, then 30 text checks ok, exit 0; 17.4 s wall, 23.4
CPU s, with C1 beside. Planted: round 1's text 20 ok and 10 failed; the merge that keeps M6-T3a's side of the table hunk, 29 ok
and 1 failed (part B).

**Next.** The branch is ready for its merge after C1 closes. At the merge the architect assigns the validator section's number
against M6-T3a's 10e (10f is free), and the merger keeps this branch's `instanceof` row beside M6-T3a's step-4 row in section 7's
table.
