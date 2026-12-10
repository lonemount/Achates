status: approved

Diff range: **`main...M6-T4e`**. Round-3 incremental range:
**`aafa0835d..1d58cb370`**, after round 2's approval through the gate head.
This handoff adds records only.

## Current request: round 3 after group B's activation (2026-10-23)

Review only **the activation and what followed round 2 APPROVED at
`aafa0835d`**. Round 1 APPROVED at `1942372ed`, round 2 and all steps
below are retained. The full branch range remains `main...M6-T4e`.

| Change after round 2's approval | Commit and scope |
|---|---|
| Second dry run | `b44fddbcd`: the four source fixtures' 105 parts pass; the scratch activation adds only review/M6-T4e's packages/results, with no earlier golden or stored result moved. Its four `Funs.lean` differences from dry run 1 are the approved omitted post-call reads and subsequent temporary numbering. All 139 sets pass alone; affected deepTest passes, 16 modules / 97 tests. |
| Group B's activation | `70b2914af`: activation Done line, the one waiting line removed; six fixture/compiler packages add 6 IR documents, 6 manifests, 30 Lean modules and 6 evidence files, all under `*/review/M6-T4e`. No existing golden or result changes. The committed evidence --all record is green: 12,920/12,920 judgments, 2,036 stored results equal. Confirm that these packages implement the approved node-boundary text, exact variant codecs and F1/F2 write-backs. |
| Main audit and gate | `1d58cb370`: separate rule-5 STATUS audit after `git merge-tree --write-tree HEAD main` (exit 0, no conflict) and required `git merge main` (Already up to date). Local main is still `25251b89c`, already merged at `2423938bf`; no additional merge of main occurred. STATUS adds only this task's records and removes its waiting line; no main-removed line was restored. The root command and ordinary audit hook pass. |
| Final records | The gate's exact table/result, Done handoff, preserved STATUS history, this limited request and the run-entry patch for triage. No product, reviewer fixture, golden or promise edit in this continuation. |

**One foreground `make gate` on
`1d58cb37024f38138746ab2f7dcfb4065c93af6c`: PASS, exit 0, `total ok`.**
2026-10-23 17:18:42Z–17:25:51Z, lane T (nproc 4, cpuset `0,2,4,6`,
Q4/1, 7 GiB), nothing else timed beside it. All **162 check rows / 139
review sets ok** (67 fresh review sets, 72 memoized; 73 memoized rows
overall). W428.0/1800 s, budget600; C1263.0/f1.00 =
**judged1263.0/2400 CPU s**. No failed check, set over cap, cancellation,
wall-limit end or rerun. Full table, output and resource/load records:
[post-activation gate](../notes/m6-t4e-round3-gate.md).

Quick differential: **19,021/19,021 methods, 3,838,028 rows**, zero
mismatches/timeouts/crashes/errors, all memoized. All **2,044 IR / 2,044
manifests / 10,515 Lean modules equal**; evidence **12,920/12,920 pass**,
2,036 stored results equal, none stale or missing. Conformance: 139
operations, zero failures. review/M6-T4e: **6 ok, 0 failed**;
review/M3-T4a and the other updated readers pass. No native-trace stop.

Implemented sections remain PLAN §§3.1, 6.2, 6.3, 7 and 8;
`docs/ownership.md` §§3.1, 4, 5, 8 and 10; `docs/naming.md`, Closed class
trees / Node boundaries, Paths through boundary nodes, Boundary injection
arguments, After a call and Source lines; `docs/value-format.md` §15;
`docs/ir-spec.md` §§2.6.1 and 10f / L36; approved promise v4's exact-variant
node row and named-class closure. The activation follows
`plan/M6-tasks.md`, Every task / rule 2 and M6-T4e. No rule or assumption
vocabulary changes in this request. Earlier observations remain recorded
with their original scope; this request adds no repair of them.

All earlier requests, rounds 1 and 2, the pre-round-1 step, dry run,
Sets after the dry run, F1 after the text repair and Check 7 after F2's
repair remain below. Task validation is Done in STATUS; **round 3 is
requested**, and the operator's merge still waits for its verdict.

After the final STATUS edit, item 11's foreground root command passed,
exit 0, W0.566 s; the ordinary commit hook still enforces T0. Output and
result are in the linked gate record. No native-trace stop occurred.

Diff range: **`main...M6-T4e`** (main `25251b89c`, already merged at
`2423938bf`). Round-2 incremental range: **`1942372ed..baf5cb098`**, since
round 1's approval; the final handoff commit changes records only.

## Round-2 request after the lane-T gate (2026-10-23; history, approved at `aafa0835d`)

Review the changes since **round 1 APPROVED at `1942372ed`**, retaining that
verdict and all steps below. Gate head:
**`baf5cb098ff781e9275466917e5b0596d74c5463`**, the committed reviewer handoff
“check 7 reads F2's repair; the gate on lane T next”. Main has not moved
since its last merge; no merge or separate rule-5 audit was required here.

| Change since round 1 | Commits and review scope |
|---|---|
| F1's naming text | `65de28342` gives the exact helper lines, binder order/numbering, compatibility, empty/nonempty suffixes, field/array steps, boundary-injection parentheses and source comments in `docs/naming.md`, Closed class trees / Paths through boundary nodes. Its interim prescription to read the whole argument path again is superseded by the F2 repair below. |
| F2 and F1 (c), emitter and text | `1df073a30` removes the unused separate post-call full read in `Translator.writeBack`. Node paths reconstruct from the projected written result with fresh helpers and the next free number; node-free paths read only to the last parent, including a local whose class belongs to a closed tree. Conversions and guards are retained. Naming specifies the projected store value's parentheses, differing-view conversion, empty-root rebind, examples and call-statement comments. Five fast `CallWriteBackTextTest` cases pin the literal lines for viaField, viaVariantField, viaDeep, an empty node path and a node-typed field. This is the only product-code change since approval. |
| Readers after the dry run | `e9023dc20` brings review/M1-S1's test reading, review/M4-T2a's typed class-flow reading and Trees6 node-call case (141 checks), and review/M6-T1c's flag pin/plants to node boundaries. `1c6669d51` brings review/M4-T4a's Reemit4 and review/M3-T4a check 7 to F1's text with independent documents and alternate readings. |
| Readers after F2 | `5244bf6eb` brings Reemit4.writeBack to the repaired text; check 7 gains Example3, the Java/Kotlin write-back shapes, 26 example lines, the four f2 alternate readings and text pins. The reviewer records all twelve alternate readings caught on the branch and a new scratch activation, every named set green alone, and exactly four scratch-activation Funs changes (removed reads and subsequent view numbers). The full step and its observations remain below at `baf5cb098`. |
| Records | `c27d1cfe9` retains triage's dry run; `65befc6c8`, `ace0aeec8`, `9d825ef99` and `baf5cb098` retain the stops and subsequent checks. No committed golden changes occur in this incremental range. |

**One foreground `make gate` on lane T: PASS, exit 0, `total ok`.**
2026-10-23 15:38:59Z–15:49:21Z, nproc 4, cpuset `0,2,4,6`, Q4/1,
7 GiB, nothing else timed beside it. All **162 check rows / 139 review
sets ok**: 104 fresh review sets, 35 memoized (36 memoized rows overall).
No failed/cancelled row, set over cap, wall-limit end or rerun.
W622.2/1800 s (budget 600), raw C1843.0 CPU s, f1.02,
**judged1794.6/2400 CPU s**; wall exceeds the budget, CPU is within its
share. Exact table, full output and resource/load records:
[round-2 gate record](../notes/m6-t4e-round2-gate.md).

The formerly red **review/M3-T4a passes**, W43.9/C27.1 s, judged24.0;
review/M6-T4e is **6 ok, 0 failed**. Quick differential:
18,935/18,935 methods, 3,827,779 rows, zero mismatches/timeouts/crashes/errors,
all 18,935 memoized. All 2,038 IR, 2,038 manifests and 10,485 Lean modules
equal; 12,815 evidence judgments pass and 2,030 stored results equal;
139 conformance operations pass. The earlier emit acceptance is retained:
137 tests pass, including the five new literal-text cases (exit 0,
W82.338 s; `docs/notes/m6-t4e-writeback-repair.md`).

Implemented sections remain PLAN §§3, 6.3, 7 and 8; `docs/ownership.md`
§§3.1, 4, 8 and 10; `docs/naming.md`, Closed class trees (in this round,
Paths through boundary nodes, Boundary injection arguments, After a call,
Source lines); `docs/value-format.md` §15; `docs/ir-spec.md` §§2.6.1 and
10f / L36; approved promise v4's exact-variant row. This continuation
changes records only. **Round 1's approval, the pre-round-1 step, dry run,
Sets after the dry run, F1 after the text repair and Check 7 after F2's
repair are kept in full below**, including observations without verdict
effect. Group B's waiting line stays; the task remains in progress for
round 2 and the later activation. No Done line is claimed by this gate
continuation. Required item-11 foreground root command PASS, exit 0,
W2.473 s, no MutationNativeTraceTest stop. Standalone T0 PASS, exit 0,
W6.9/180 s, judged8.6/240 CPU s. The ordinary hook independently decides
this record's commit.

## Round-1 request after the lane-T gate (2026-10-23; history, approved at `1942372ed`)

Diff range remains **`main...M6-T4e`**; main `25251b89c` is merged at
`2423938bf`. Separate rule-5 STATUS audit / **gate head:**
`a0762a538fa3e86935cfec433eb606c260800274`.

The builder step (`dce37c612`) and reviewer step before round 1
(`14255100b`) are committed. One foreground `make gate` on lane T
(nproc 4, cpuset `0,2,4,6`) **counts as green under CLAUDE.md's budget-only
rule**: exit 2, raw `total FAILED, over budget`; **all 162 check rows / 139
review sets ok**, 122 fresh sets and 17 memoized, no failed/cancelled row,
set over cap, wall-limit end or rerun. W1415.0/1800 s (budget 600),
C4942.3/f1.00 = judged4942.3/2400 CPU s, Q4/1. The exact table, full log,
load samples and prior hook result are in
[the lane-T record](../notes/m6-t4e-lane-t-gate.md).

review/M6-T4e: **4 ok, 0 failed**. Quick differential: **18,935 methods /
3,827,779 rows**, all pass, zero mismatches/timeouts/crashes/errors,
0 memoized. Every golden equals its recorded value; evidence and 139
conformance operations pass. No native-trace stop or repair in this
session. **Round 1 next**; the task remains in progress, group B's waiting
line stays, and activation/dry-run/affected-deep steps remain later work.
The implemented PLAN and docs sections are listed in the original request
below; this session changes only records after merging main.

## Original S1 request (history; subsequent steps are recorded below)

This is the trusted text/code handoff. **Round 1 waits for the separate
builder step and the reviewer-reader step**, then the planned lane-T
validation. No gate, affected deep, group-B activation or Done line is
claimed from lane S1.

A supported closed-tree node can now be a parameter (including `this`),
result or field. Classification includes acyclic node-typed fields in its
least fixed point and keeps recursive field-type cycles open. The manifest
lists `closed_world` whenever the activation names a node, through its
fields, permitted lists and transitive callees; an unused node local counts,
a static declaring class alone does not. N14 keeps the repeated-getter
refusal. Abstract-node constructor entries have no model or zero object.

The emitter preserves the exact variant in boundary injections, projections,
fresh moves, node methods and write-backs through node roots/fields. Its
path helpers share suffixes rather than expand the field-type DAG. The Lean
bridge uses `null` or `{"binary.Variant":{...fields...}}`; equally shaped
variants stay distinct. Ordinary variant formats retain their earlier form.
No promise file, assumption word, same-behavior rule or IR member changes.

Implemented sections:

- PLAN §§3.1, 6.2, 6.3, 7 and 8.
- `docs/ownership.md` §§3.1, 4 (typed junctions), 8 and 10.
- `docs/naming.md`, Closed class trees: node boundaries, codec template,
  paths through boundary nodes and ordinary class-boundary conversions.
- Approved promise v4: `assumptions.md` §§1, 2 and 4, and
  `same-behavior.md` §2's exact-variant node row.
- Existing `docs/ir-spec.md` §§2.6.1 and 10f / L36 supply the checked tree
  and narrowing facts; their rules are not changed.

Validation on S1: 478 own + 132 emit fast tests and five dependent emit
module gate tests pass; `lake build AchatesExec AchatesProof` passes;
fixtures build (2,125), full no-cache goldens (2,038 IR, 2,038 manifests,
10,485 Lean modules), and final-code R6 (all nine checks) pass. All 112
patches apply unchanged. All 14,535 smoke methods pass, 695,056 rows,
zero mismatch/timeout/crash. T0's budget-only first attempt is recorded;
the retry alone and ordinary code-commit hook pass without bypass.

The seven intentional golden additions are each named and read against the
codec template and IR permitted order in
[the implementation record](../notes/m6-t4e-boundary.md). Every addition is
seven lines in `Bridge.lean`; no existing golden line, IR, manifest,
function or fixture verdict moves. Raw R6 results, timing summaries and T0
tables are committed beside that record.

The builder must now implement/document the Java value codec and input
builder using the exact variant class, each variant in turn, including
node fields, nullable slots and gen-hook exact-class checks. Module tests
here feed node JSON directly to compiled Lean; new JVM boundary inputs wait
for that builder. The existing raw boundary probe on main is
`review/M6-T4a/kt/Seal4.kt`; group B's sole waiting path `review/M6-T4e/`
stays and its directory has not yet been created.

The reviewer-reader step must bring the KS7/named-node readers and second
emitters to the text before round 1. The implementation record names their
sets and preserved members, including `review/M4-T2a`, `M4-T16d`, `M6-T4a`,
`M6-T4b`, `M1-S1`, `M3-T4a`, `M4-T4a`, `M4-T4b` and the seven activated
packages of `M6-T4c`; it also records source-reference checks to make for
`M6-T1b`, `M6-T6` and `M6-F6`. No reviewer source is edited by this role.

## Step before round 1 (reviewer, 2026-10-23, lane S2 (cores 16–19)): done; no finding for round 1

A step, not round 1: no verdict, and the request's first line stays `status: requested`.

**Precondition met.** The builder's line 'M6-T4e builder, the value format's class and the input builder done; the reviewer step
before round 1 next' is committed (`dce37c612`, STATUS.md at HEAD). Head at the start: `dce37c612`, clean. Lane S2 (affinity
`f0000`, cores 16–19, nproc 4). Nothing timed runs here and no gate. The root Gradle command (decision 'M4-S3', item 11) ran once in
the foreground before the first commit: exit 0, W4.1 s (up to date), no MutationNativeTraceTest stop.

**The property.** Every review set that reads what this change moves pins what M6-T4e's text gives, under promise v4 as approved
(`2bc50bf2`): docs/ownership.md 3.1 ("The boundary (promise v4)", node-typed fields in the least fixed point, "Dispatch", "Repeated
property reads (N14)"), section 8's named-node trigger and the refusal table without KS7's row; docs/naming.md "Node boundaries
(promise v4)" (the node format, paths through boundary nodes); docs/value-format.md 15 and docs/fixture-format.md 9.1 (a node's value
carries its variant; the input builder makes each variant in turn). Each moved line was derived from the text before the product's
line was read; nothing a set checks was loosened. A move the text does not give would be a finding for round 1: there is none.

### 1. The text, read against the promise (N14's sentence among it)

No defect by the texts. What was read:
- **Ownership 3.1 and 8 against `assumptions.md` sections 1, 2 and 4 and `same-behavior.md` section 2.** The named-class set of item 7
  is the promise's (section 1's three bullets, "the class of each field ... of each class in the set", "each class that the list of a
  node ... names"); the word is listed when it holds a leaf class or a node, as section 4 lists it. "A variant type alone does not name
  its ancestor nodes", "a static declaring class" names nothing (only an instance method's or constructor's class), and "the operation
  alone adds no trigger" follow from section 1, which has no closure over superclasses and no clause for a test's class. Sound: a
  method that names only variants holds only objects of final analysed classes (the variant row of section 2), and case 3 speaks of
  named nodes. The node row ("the object's class is a variant `V` of `N` ... the structure of `V` that the value holds") is what the
  boundary rule, naming's node format and value-format 15 implement; "Null remains the absent reference".
- **N14.** The text takes the plan's first option: the method is refused, "each result is a separate value for KS3.3's must-analysis",
  and "this extension does not identify repeated getter calls or repeated final-field reads as one local". Attacked on the product
  (below and in `review/M6-T4e`): kotlinc's `if (h.s is A) h.s.x` and javac/ECJ's `h.s instanceof JA ? ((JA) h.s).x : 0` are both
  refused at the second read's cast (`UNSUPPORTED_INSN:checkcast`, the lifter's, docs/ir-spec.md 7.3); a read into a local first
  (`val t = h.s`, javac's pattern binding) is a local and is taken. The sentence holds on every form tried.
- **Naming "Node boundaries" against value-format 15** (one member, the final variant's binary name, never a node's; null, a non-object
  payload, no member, two members and a name outside the node's variants are errors with section 9's ids): the two agree, and the
  bridge's node reader gives those ids on hand lines (`review/M6-T4e/README.md`).
- **Observations (wording, no meaning changes; for round 1):**
  - O1. value-format 5, "Values, not references", still says the comparison is "never identity, never the class". Read with section
    15 it is about the values of section 5 (a class that is not a node writes no class); a node's class is part of its data. One
    clause there ("a node's value compares its class too, section 15") would remove the doubt.
  - O2. naming: "`Fmt.node` has type `Option N.«#T»`": `Fmt.node` builds a `Bridge.Fmt`; the sentence means the format's Lean type.
  - O3. A node result written as a conditional of two fresh variants (kotlinc's `if (c) A(1) else B()`, javac's `c ? new JA(1) : new
    JB()`; review/M6-T4a's `retNode`) stays `AMBIGUOUS_PATH` by ownership 10's row "two fresh roots at a join", as a join of two fresh
    objects of one final value class is (probed: `jp.J#pick`, `pickVar`, `use`). The text gives that; it is a coverage limit of the
    boundary, not a defect: group B's fixtures with a node result take it from a parameter or one injected variant.
  - O4. With L36 typing a one-allocation local by its variant (`TN n = new TB(k); if (n instanceof TB b) ...`), a method names no node
    and lists no `closed_world`, where M6-T4c's match trigger listed it (review/M4-T2a's `Trees6#narrow`). Sound by the promise (it
    holds only a `TB`); the text's "a variant-only test does not name ancestor nodes" says it.

### 2. The sets brought to the text

- **`review/M1-S1`'s `Reemit`** (check 1's reader in review/M3-T4a; compiled by M1-S2, M2-S1, M2-T6a, M3-D2spike, M3-S1, M3-T4a,
  M4-F2, M4-T4a, M4-T4b, M5-T1c): `nodeFormat` writes naming's node format ("Its form is `Bridge.Fmt.node N [cases]` ... one case per
  line, with the closing bracket on its own line", the text's `p.S` example), shared with Reemit4; `typeClasses` types the nodes inside
  section 3's least fixed point ("A node-typed field is judged in the same least fixed point"; a cycle stays open). Two readings the
  text rules out: `treeNoNodeFormat`, `treeNodeFieldOpen`. Both second readers give the seven changed `Bridge.lean` goldens of
  review/M6-T4c byte for byte, and the eighth golden with a marked record (KRejects) as before.
- **`review/M4-T4a`'s `Reemit4`**: its Bridge writes a typed node's format (same `nodeFormat`). Its documents hold no tree: no pin moved.
- **`review/M3-T4a`**, check 11 (and 7 (f)): `documents/m6t` gains part 7 (a final class holding a typed node, a variant holding
  another tree's node, a cycle between two trees, a recursive tree), lifted again (13 entries, all accepted; `closed_world` exactly at
  `nhold` and `gv`, which reach a node through a field); five inductives, eleven cases, 25 formats, block by block equal to Reemit3;
  `treeNodeFieldOpen` joins the readings that differ there; `treeNoNodeFormat` differs on each of the seven goldens with a typed tree
  by check 7's reader in full (block by block a missing block is no difference); (d) pins naming's new sentences and that M6-T4c's "No
  node has a zero object or an object format" is gone. The discovery run (Reemit and `documents/m6t` already changed) was red at
  exactly those three lines. HEAD's set (with HEAD's Reemit and Reemit4, in a scratch copy, its path failures of `objdocs.py` aside) on
  the branch's product is red at check 7's readers in full (the 500 picked goldens and (f): no node format in Bridge), at check 11's
  "formats 14" line and at the naming pin.
- **`review/M3-T16b`**: `Props3.lean`'s `randVal` match is total again over the bridge's new `Ty.node` (its null is `nullObj`); the
  discovery run was red there (`Missing cases: Ty.node ...`).
- **`review/M4-T2a`**: `tools/trees6.py` reads M6-T4e's text in both readings (no KS7; a node constructor entry `UNSUPPORTED_TYPE` of
  the node; the nodes inside the fixed point, in the leaf reading's `type_classes` and the prototype's `classify`; section 8's set N
  closed over the permitted lists, the named-node trigger in place of the match trigger). `documents/src/Trees6.java` gains a node
  result, node fields (a holder; a variant holding another tree's node), a node's instance and static methods, its constructor as an
  entry and a cycle between two trees (19 entries, 27 methods); the product's manifest of it agrees with both readings on every line.
  `goldens4.py` has 35 tree plants (closed_world dropped at a named node or at an injection alone, added at a variant alone; a node
  parameter or a node's own method reported open, KS7's first form, as a manifest and as a reading; a node constructor entry accepted;
  M6-T4c's match trigger; a node-typed field open; and the earlier ones), each reported; `want` 125 → 135. Every golden agrees with
  both readings, as before.
- **`review/M4-T16d`**: the two CallGraph plants keep the third trigger as the branch has it, `namesNode()` for `closedTree` (their
  text was gone, so the plain run's `leafNotPropagated` would fail). `plainFinalOnly`'s text had been gone since `8be33d373` (main's
  `--deep` red, not this change's); repaired to the code's text, `--deep` all ok (W1.9 min).
- **`review/M6-T4b`**, four documents, each line derived from the text before the product ran: `b12` (`G` holds an `S`: `G` owned, `t`
  accepted with `closed_world`), `b13` (`p` accepted; `r` returns its owned parameter: `ALIAS_RETURN`; `S#g` accepted; the static `M#h`
  accepted, no `closed_world`; `M#<init>` stays `UNSUPPORTED_TYPE:Lr/M;`), `b18` (`plain`'s node local lists `closed_world`), `b19`
  (`viaNode` accepted: one selected node method). The product's lines equal them; `expected/judge.txt` re-pinned, ten lines: those
  nine and `a55`'s `n` (a node local by injection alone, `closed_world`). 286 expectations hold.
- **`review/M6-T1b`**, check 8: `useGood(Lreview2bt/Good;)I` (a Kotlin sealed class at a parameter, its one variant a value class) is
  ACCEPTED with `nonnull(g),unshared(g),clinit_ok,closed_world,no_stack_overflow,no_oom`, the promise's list for one node parameter;
  `useShape` stays refused by its name. 76 checks ok.
- **`review/M6-T4a`**, the boundary probe: `expected/reading.md` gains "M6-T4e's text": each "from v4" row read again, with the
  product's verdict on the branch (kt/Seal4.kt through the install's kotlinc, 40 methods): the node-parameter tests, `mk`, `mkC`, `up`,
  `H` (a node field), `dispOne`, `callInherited` and `W#g` ACCEPTED with `closed_world`; `retNode` REJECTED `AMBIGUOUS_PATH` (O3; the
  step-0 forecast "take" does not hold, by ownership 10's row); `fieldIs` REJECTED `UNSUPPORTED_INSN:checkcast` (N14); `disp`
  `UNRESOLVED_DISPATCH`. The set's checks (probes, trees, text4a) are unchanged and ok.
- **`review/M6-T4e`** (new, group B's review set; its waiting line holds it): `Boundary4e.kt` (kotlinc) and `Boundary4eJ.java` (javac,
  ECJ) hold the boundary probe's forms as judged parts, each verdict the text's: tests and narrowings of a node parameter (the
  intermediate node and two empty variants among them), node results, a node field, an owned node parameter narrowed and written, a
  node's own method (ACCEPT, `diff+monitor`); the two-fresh-roots result (REJECT `AMBIGUOUS_PATH`) and N14's form (REJECT
  `UNSUPPORTED_INSN:checkcast`). `run.sh`: lint, build (3 units) and `evidence --with-waiting`: 11 and 20 parts judged, all pass (W12 s,
  about 14 CPU s). By hand: the model and the JVM give 1 and 2 for `{"review4e.B":{}}` and `{"review4e.D":{}}`, return each line's
  class from `same`, write `{"review4e.Cnt":{"n":5}}` and `{"review4e.Fix":{"k":1}}` back from `bump`.

### 3. The readers the request named, read and run (not moved)

`review/M4-T4b` (objects and codecs: no document of it holds a node), `review/M6-T4c` (its seven activated packages' Bridge node formats
are read by M3-T4a checks 7 and 11 and by Reemit4; its own run.sh is the fixtures' evidence, unchanged), `review/M6-T6` (its F3 asks
section 14 to name M6-T4e for a node at the generator's boundary, which the m6 recipe still has none of; reasons6's rows are M6-T4c's
locals), `review/M6-F6` (its "node" names are ASM's tree classes), review/M6-T5 and review/M4-F4 (their "boundary" is not a node's),
and the value-format readers (M4-T15a's second codec claims the first three vector files, as section 11 lets a reader of objects;
M4-T15b, M6-T1d and the rest read sections the change leaves as they were): each read, each ok in the sweep below.

### 4. Every gate set alone

Final run, `build/rv4e-s0/sweep.sh` on the step's tree (every edit above in place), 08:07:55 to 08:59:39 UTC, one set at a time
as the gate gives it: a plain set `bash run.sh .` with the gate's short JVM flags; a set whose `reads` declares `cli loaded` through
`scripts/review-loaded-run.sh` with a fresh memo (`GATE_FRESH=1`: its whole run, then its cut), no probe log (no cap applied here;
the CPU column is the set's raw user + system seconds, at the host's 1-minute load shown). The timed sets (`TIMED_REVIEW_SETS`) are left
out: nothing timed runs here. The discovery run before the edits (`build/rv4e-s0/sw1`) was red at review/M3-T16b and review/M3-T4a
only (section 2).

| Set | Kind | Result | W s | CPU s | Load |
|---|---|---|---|---|---|
| C1-codecache-f1 | plain | ok | 28.5 | 39.8 | 4.80-8.65 |
| C1-N1 | plain | ok | 28.8 | 43.9 | 8.65-9.43 |
| C1-S2-f2 | plain | ok | 6.1 | 6.7 | 9.43-9.07 |
| C1-S4-f1 | plain | ok | 9.9 | 13.6 | 9.07-8.14 |
| C1-S4 | plain | ok | 8.6 | 11.8 | 8.14-7.65 |
| C1-S5-f1 | plain | ok | 20.8 | 33.0 | 7.65-7.55 |
| M0-T3b | plain | ok | 3.1 | 3.0 | 7.55-7.42 |
| M0-T4 | plain | ok | 6.1 | 7.8 | 7.42-7.55 |
| M0-T5 | plain | ok | 11.6 | 12.9 | 7.55-7.37 |
| M0-T6 | plain | ok | 15.7 | 18.7 | 7.37-6.61 |
| M1-S1 | plain | ok | 23.5 | 27.3 | 6.61-6.95 |
| M1-S2 | plain | ok | 5.3 | 13.8 | 6.95-7.36 |
| M1-T1a | plain | ok | 11.4 | 21.0 | 7.36-8.45 |
| M1-T1d | loaded | ok | 44.4 | 69.3 | 8.45-10.99 |
| M1-T2 | plain | ok | 6.8 | 18.1 | 10.99-11.21 |
| M1-T3 | plain | ok | 8.2 | 11.1 | 11.21-11.59 |
| M1-T4b | timed | left out | | | |
| M1-T6 | plain | ok | 20.0 | 33.0 | 11.59-11.85 |
| M2-S1 | loaded | ok | 40.4 | 69.4 | 11.85-12.18 |
| M2-T1a | loaded | ok | 57.3 | 88.8 | 12.18-13.95 |
| M2-T1c | plain | ok | 7.8 | 12.1 | 13.95-13.47 |
| M2-T1d | loaded | ok | 52.7 | 84.8 | 13.47-12.53 |
| M2-T1e | loaded | ok | 43.4 | 78.7 | 12.53-12.19 |
| M2-T2a | plain | ok | 9.5 | 20.5 | 12.19-12.18 |
| M2-T2b | plain | ok | 22.7 | 40.9 | 12.18-12.45 |
| M2-T3a | plain | ok | 11.8 | 14.6 | 12.45-12.99 |
| M2-T3b | plain | ok | 21.2 | 37.7 | 12.99-13.09 |
| M2-T6a | plain | ok | 22.6 | 31.6 | 13.09-12.41 |
| M3-D2spike | plain | ok | 31.8 | 43.9 | 12.41-12.39 |
| M3-R2 | plain | ok | 19.0 | 20.2 | 12.39-11.50 |
| M3-S1 | plain | ok | 10.9 | 19.4 | 11.50-11.44 |
| M3-T11 | plain | ok | 15.3 | 17.5 | 11.44-10.82 |
| M3-T12 | plain | ok | 33.5 | 21.0 | 10.82-10.95 |
| M3-T13a | plain | ok | 53.6 | 53.4 | 10.95-6.95 |
| M3-T16b | plain | ok | 17.3 | 23.9 | 6.95-6.01 |
| M3-T18 | plain | ok | 0.3 | 0.3 | 6.01-6.01 |
| M3-T1a | loaded | ok | 41.6 | 78.8 | 6.01-5.13 |
| M3-T1c | plain | ok | 9.8 | 23.1 | 5.13-4.88 |
| M3-T2 | timed | left out | | | |
| M3-T3a | loaded | ok | 42.4 | 59.7 | 4.88-3.78 |
| M3-T3b | plain | ok | 42.0 | 59.0 | 3.78-3.23 |
| M3-T3c | loaded | ok | 65.4 | 88.9 | 3.23-2.68 |
| M3-T4a | plain | ok | 34.0 | 41.9 | 2.68-2.71 |
| M3-T6 | plain | ok | 25.7 | 37.9 | 2.71-4.41 |
| M4-F2 | loaded | ok | 33.6 | 52.8 | 4.41-5.35 |
| M4-F4 | loaded | ok | 36.5 | 48.2 | 5.35-4.83 |
| M4 | loaded | ok | 43.1 | 58.8 | 4.83-5.12 |
| M4-T15a | loaded | ok | 19.3 | 25.7 | 5.12-6.26 |
| M4-T15b | loaded | ok | 25.5 | 33.2 | 6.26-6.76 |
| M4-T16b | loaded | ok | 24.7 | 31.0 | 6.76-7.57 |
| M4-T16c | plain | ok | 10.7 | 12.3 | 7.57-6.95 |
| M4-T16d | plain | ok | 16.4 | 23.3 | 6.95-6.09 |
| M4-T1a | loaded | ok | 20.9 | 27.0 | 6.09-4.97 |
| M4-T1c | loaded | ok | 24.0 | 30.7 | 4.97-3.61 |
| M4-T1d | loaded | ok | 39.7 | 57.1 | 3.61-2.41 |
| M4-T1e | plain | ok | 7.1 | 8.2 | 2.41-2.30 |
| M4-T2a | loaded | ok | 47.5 | 55.8 | 2.30-2.89 |
| M4-T2b | loaded | ok | 166.4 | 181.3 | 2.89-1.16 |
| M4-T3a | plain | ok | 17.1 | 20.5 | 1.16-1.12 |
| M4-T3b | plain | ok | 5.6 | 6.1 | 1.12-1.11 |
| M4-T4a | plain | ok | 18.6 | 28.9 | 1.11-1.14 |
| M4-T4b | plain | ok | 36.4 | 43.9 | 1.14-1.27 |
| M4-T6 | loaded | ok | 41.3 | 53.8 | 1.27-1.57 |
| M4-T8e | loaded | ok | 60.6 | 67.5 | 1.57-1.26 |
| M5-cpubudget | timed | left out | | | |
| M5-deeprow-f1 | plain | ok | 13.4 | 16.8 | 1.26-1.36 |
| M5-diffmemo | plain | ok | 13.1 | 19.1 | 1.36-1.36 |
| M5-F3a | plain | ok | 16.1 | 23.0 | 1.36-1.28 |
| M5-F3b-f1 | plain | ok | 4.8 | 6.2 | 1.28-1.34 |
| M5-F3b-f2 | plain | ok | 11.8 | 31.0 | 1.34-1.44 |
| M5-F3b-f3 | plain | ok | 20.2 | 39.7 | 1.44-1.47 |
| M5-F3b | plain | ok | 33.1 | 43.0 | 1.47-1.45 |
| M5-F4 | loaded | ok | 61.2 | 79.1 | 1.45-1.28 |
| M5-t0warm | plain | ok | 4.4 | 2.2 | 1.28-1.26 |
| M5-T10a | plain | ok | 34.1 | 27.0 | 1.26-1.38 |
| M5-T10b-port | plain | ok | 17.1 | 23.3 | 1.38-1.30 |
| M5-T10b | timed | left out | | | |
| M5-T1a | plain | ok | 11.9 | 14.5 | 1.30-1.37 |
| M5-T1b | plain | ok | 3.4 | 5.3 | 1.37-1.58 |
| M5-T1c | plain | ok | 16.5 | 21.6 | 1.58-1.45 |
| M5-T1d-d3 | plain | ok | 10.7 | 15.4 | 1.45-1.38 |
| M5-T1d | plain | ok | 13.5 | 19.1 | 1.38-1.29 |
| M5-T1-f1 | plain | ok | 36.7 | 46.0 | 1.29-1.22 |
| M5-T1-f2 | loaded | ok | 38.1 | 46.8 | 1.22-1.27 |
| M5-T2a | loaded | ok | 70.8 | 85.9 | 1.27-1.26 |
| M5-T2b | plain | ok | 9.4 | 9.9 | 1.26-1.30 |
| M5-T2c | plain | ok | 30.0 | 43.9 | 1.30-1.38 |
| M5-T2d | loaded | ok | 25.2 | 30.8 | 1.38-1.45 |
| M5-T2-f1 | plain | ok | 23.2 | 30.1 | 1.45-1.32 |
| M5-T7b | plain | ok | 0.1 | 0.1 | 1.32-1.32 |
| M5-T8-f1 | plain | ok | 2.1 | 3.3 | 1.32-1.29 |
| M6-F1 | plain | ok | 10.5 | 20.7 | 1.29-1.88 |
| M6-F2 | plain | ok | 18.5 | 27.7 | 1.88-1.77 |
| M6-F4 | plain | ok | 20.6 | 31.0 | 1.77-1.78 |
| M6-F5 | plain | ok | 23.4 | 34.3 | 1.78-1.93 |
| M6-F6 | plain | ok | 19.9 | 33.8 | 1.93-1.90 |
| M6-F7 | plain | ok | 12.6 | 17.0 | 1.90-1.78 |
| M6-flake2-f1 | plain | ok | 14.7 | 25.6 | 1.78-18.16 |
| M6-flake3-f1 | plain | ok | 32.5 | 4.9 | 18.16-11.19 |
| M6-flake5 | plain | ok | 16.5 | 30.2 | 11.19-8.49 |
| M6-flake6 | plain | ok | 13.8 | 6.5 | 8.49-7.48 |
| M6-flake7 | plain | ok | 23.5 | 31.7 | 7.48-5.34 |
| M6-flake8 | plain | ok | 26.2 | 31.9 | 5.34-3.86 |
| M6-flake-f1 | plain | ok | 1.5 | 2.2 | 3.86-3.79 |
| M6-G3 | plain | ok | 37.1 | 46.3 | 3.79-2.69 |
| M6-G4-r | plain | ok | 34.6 | 41.0 | 2.69-2.00 |
| M6-G4 | plain | ok | 20.2 | 26.0 | 2.00-1.94 |
| M6-G5 | plain | ok | 6.5 | 8.8 | 1.94-1.95 |
| M6-G7 | plain | ok | 16.2 | 25.5 | 1.95-1.83 |
| M6-P1-f1-mw | plain | ok | 0.7 | 1.0 | 1.83-1.83 |
| M6-P1-f1-p7 | plain | ok | 23.2 | 27.3 | 1.83-1.83 |
| M6-P1-f1 | plain | ok | 24.5 | 30.9 | 1.83-1.73 |
| M6-r12-f1 | plain | ok | 0.4 | 0.5 | 1.73-1.73 |
| M6-S1-f2 | plain | ok | 67.8 | 71.2 | 1.73-8.52 |
| M6-S1-f3 | plain | ok | 4.5 | 8.6 | 8.52-8.08 |
| M6-S1-f4 | plain | ok | 23.5 | 25.6 | 8.08-6.27 |
| M6-T1a | loaded | ok | 62.7 | 98.8 | 6.27-3.01 |
| M6-T1b | plain | ok | 16.8 | 24.3 | 3.01-2.72 |
| M6-T1c | plain | ok | 21.3 | 29.9 | 2.72-2.27 |
| M6-T1d | plain | ok | 31.2 | 38.1 | 2.27-2.08 |
| M6-T1e | plain | ok | 9.0 | 13.9 | 2.08-1.91 |
| M6-T2a | plain | ok | 31.7 | 41.4 | 1.91-1.66 |
| M6-T2b | plain | ok | 18.2 | 19.1 | 1.66-1.47 |
| M6-T2c | plain | ok | 17.8 | 26.0 | 1.47-1.52 |
| M6-T2d | plain | ok | 21.2 | 28.2 | 1.52-1.69 |
| M6-T2g | plain | ok | 10.9 | 16.6 | 1.69-1.96 |
| M6-T2h | plain | ok | 2.9 | 4.2 | 1.96-1.96 |
| M6-T3a | plain | ok | 14.9 | 22.2 | 1.96-2.14 |
| M6-T3b | plain | ok | 9.1 | 12.7 | 2.14-2.12 |
| M6-T4a | plain | ok | 17.8 | 24.6 | 2.12-2.51 |
| M6-T4b-f1 | plain | ok | 18.9 | 28.1 | 2.51-2.17 |
| M6-T4b | plain | ok | 37.8 | 58.1 | 2.17-1.81 |
| M6-T4c | plain | ok | 17.1 | 21.7 | 1.81-1.70 |
| M6-T4e | plain | ok | 11.5 | 14.6 | 1.70-1.55 |
| M6-T5 | plain | ok | 3.0 | 4.0 | 1.55-1.55 |
| M6-T6 | plain | ok | 31.1 | 44.5 | 1.55-1.40 |

**132 sets ok, 0 failed, 4 timed sets left out**; W 3105 s, CPU 4183 s in all. The most CPU: M4-T2b 181.3, M6-T1a 98.8, M3-T3c 88.9 (each a loaded set's
two runs, whole and cut, with a fresh memo; no set is judged against the cap here). review/M6-T4e, new, reads 14.6 CPU s.

### 5. The deep parts of the moved sets, alone (`bash run.sh --deep .`)

- `review/M4-T16d`: all ok (W1.9 min), after `plainFinalOnly`'s repair (red on main before it).
- `review/M3-T4a`: all ok (W3.4 min; `documents/m6t/Trees.ir.json` is the lifter's document, 13 entries).
- `review/M4-T2a`: `documents/Trees6.ir.json` is the lifter's document (19 entries); 149 FAIL lines, all in main's known null-model
  reds (OwnKtNullableField, OwnNullReturn, FieldDefaults, KRejects' KRHold: O3 of M6-T4c's step), none in what this step touched.
- `review/M1-S1`: check 3 (Reemit) reports no difference over every javac fixture; check 1 (Relift, the M1 reader) is red at C1-S4's
  JdkArraycopyObjectOperand (O2 of M6-T4c's step) and at review/M6-T4c's SlotJoin and SlotStale (Relift refuses M6's `instanceof`: red
  on main since M6-T4c's activation, `bb2d3a90b`), neither from this change.

### 6. What I tried that did not break it

The boundary probe on the product (above); a join of two fresh objects of a plain final value class (AMBIGUOUS_PATH, as for a node:
O3); hand node lines on both runners (B/D, a written owned variant, the five malformed forms); kotlinc 2.4's shapes for chains of
`is` tests (an `else if` chain of two compiles to a typeSwitch, INVOKEDYNAMIC; successive `if` statements and a test in a `then` arm
stay `instanceof`): no form found that the text and the product read differently. For round 1: the paths through boundary nodes
(naming's sum-path helpers, equally named fields of different variants), nullable node boundaries, fresh variant moves into node
fields, write-backs through node fields, and O17 of review/M6-T4b (the node-root filter).

## Round 1 (reviewer, 2026-10-23, lane S2 (cores 16–19); nothing timed): APPROVED

**Precondition met.** The request is committed with first line `status: requested` (range `main...M6-T4e`). The branch's last lane-T
gate, one foreground `make gate` on `a0762a538`, is recorded green by CLAUDE.md's budget-only rule (`docs/notes/m6-t4e-lane-t-gate.md`:
raw exit 2, `total FAILED, over budget`, all 162 check rows and 139 review sets ok, no cap failure, cancellation or limit end); the one
commit after it, `3c9565870`, holds only records (STATUS.md, the gate's notes, this file). Head at the start `3c9565870`, clean. Lane S2
(nproc 4); no gate, no timed set. The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before the commit:
exit 0, W4.1 s (up to date), no MutationNativeTraceTest stop.

**The property.** A supported node of a closed class tree is a type at a parameter (`this` included), a result and a field, and the
model holds the exact variant through every boundary injection, projection, fresh move, write-back and path through node roots and
node-typed fields, as the JVM does; the bridge reads and writes the variant's class (`null` or `{"binary.Variant":{...}}`), so two
variants with equal fields stay two values. `closed_world` is listed exactly when the activation names a node by the named-class
closure, and what the text still refuses (a node's constructor entry, a downward class flow, two fresh roots at a join, N14's repeated
reads, a stale binding, an open or recursive tree) stays refused for its own reason (docs/ownership.md 3.1, 4, 5 and 8; docs/naming.md,
"Node boundaries (promise v4)" and "Paths through boundary nodes"; promise v4's node row of `same-behavior.md` section 2;
`assumptions.md` sections 1 and 4; docs/value-format.md 15; docs/fixture-format.md 9.1).

### 1. Earlier findings

None: this is the first round, and the step before round 1 had no finding. O1 to O4 stay observations. **review/M6-T4b's O17 is
closed** (its repair's node-root filter in `Heap.access` rested on KS7's first form): the replaced `ObjectTypes.hasPathView` follows each
variant at a node and has a view for a node root narrowed to one of its variants (`compatible(S, A)`), so a live narrowing of a
node-typed root is a `Via` and not an `Own` snapshot. Attacked by `o17` (a call's result root typed `X`, narrowed to `XB` and written)
and `o17Move` (the same, moved into a node field, then written again through the local): the model and the JVM agree, and the post-state
carries the second write (`{"s":{"review4er.XB":{"y":6}}}`).

### 2. Attacks by construction, and the fixtures filed

Every program was built (`fixtures build --with-waiting`), judged and run by `achates evidence --with-waiting` (the headers' verdicts and
reasons, the differential of each ACCEPT part), and the deepest paths were also run by hand on both runners (`achates jvm-run` with the
pinned Kotlin stdlib on the class path, `achates run` on the package `achates lean` writes; `build/rv4e-r1/`, not committed), with
edge values (`MAX_VALUE` overflow through two node levels, empty and null arrays in variants, null node fields outside `nonnull`). No
line differed. Filed in `tests/fixtures/review/M6-T4e/` (group B's waiting line holds them):

- **`Round4e.kt`** (kotlinc, 54 parts; every field `@JvmField`, so a read is a getfield and not a getter's result):
  - *paths through boundary nodes* (naming, "Paths through boundary nodes"; ownership 4, "Typed junctions"): `setX` (A.x: Int and
    B.x: Long, equally named, each narrowed from one node field and written), `deep` (`G.h.s` (C) `.t` (TC) `.n`: two node levels, two
    trees), `arr` (an index step after a node), `mixT` (QA.t a node, QB.t an int[]: one name, two types; the helper of the other variant
    gives the absent view and keeps its value), `chain`, `g3`, `projChain` (three node levels; projection to an intermediate node and
    back through a callee's write), `boxed` (a generic field erased to its node bound), `dag`, `dagHolder` (a variant of Y holds a Z, a
    variant of Z holds a variant of Y: the emitter writes the structures, inductives and formats in dependency order);
  - *fresh variants moved into node fields*: `putB`, `putMid` (through an intermediate node's local), `moveIn` (written after the move:
    the write reaches the field), `o17`, `o17Move`;
  - *write-backs through node parameters, fields and `this`*: `setS`, `viaNode` (a variant argument, projected back from the callee's
    node parameter), `viaField`, `narrowCall`, `twice` (two locals narrowed from one field, both written), `takeT`, `passM` (an
    intermediate node's parameter), `both` (two node fields of one holder as two written arguments), `W#bump`, `viaThis`, `viaThisVar`
    (a node's method writing its narrowed `this`, on a node field and on a variant receiver), `W#take`, `callTake` (`this` and a second
    node of the tree, both written);
  - *nullable node boundaries*: `nulField`, `setNul` (null and a fresh variant stored into a nullable node field), `asq` (`as?`),
    `bang` (`!!`);
  - *value and mixed trees*: `upV`, `putVM`, `idV`, `callIdV` (a value intermediate node's field and result); `retXM`, `retXA` (a value
    node and a value variant returned from inside an owned node's field: a copy, ownership 5's `return` rule), `bumpIn`, `callBumpIn`,
    `callBumpLater` (a binding to a node field across a callee that writes inside the variant: kept, and right);
  - *Kotlin's nested and `object` variants*: `nested`, `nestedPut` (the class `review4er.N$NA` in the value and the format);
  - *refused by the text*: `stale`, `staleNew`, `callRepl`, `replLocal` (a binding to a node field after a store or a callee replaced
    it) `AMBIGUOUS_PATH` (ownership 4); `openNode`, `openHolder` (a `double` field opens every node of its tree and a class holding one;
    `openVariantOk` keeps the other variant's type), `len` (a recursive tree), `crossP` (a cycle between two trees), `ownTree` (O6)
    `UNSUPPORTED_TYPE` of the node or holder (ownership 3.1, the refusal table's recursive row).
- **`Round4eJ.java`** (javac and ECJ, 10 parts each): `JS#k`, a static method declared on a node, ACCEPT (its manifest has no
  `closed_world`: "a static declaring class alone does not" name the node); `JS#<init>`, the node's constructor as an entry, REJECT
  `UNSUPPORTED_TYPE:Lreview4erj/JS;` ("a document that presents one as an entry"); `viaArr` (a callee writes the int[] of a variant
  reached through a node field), `deepM` (an intermediate node's field, two narrowings, a node of another tree), `callTwo`,
  `callChain`, `JW#a`, `JW#b` (a node's method calling another of its own methods on `this`: one selected target), ACCEPT;
  `callOne` REJECT `UNSUPPORTED_TYPE:Lreview4erj/JOneA;`: the one target that class-hierarchy analysis selects for a node-typed
  receiver is a variant's method, so the receiver flows from the node down to the variant, "an ordinary unequal-class flow" (3.1, "Flow
  and narrowing"), not a selected node method.
- `run.sh` and `README.md` take the two files: lint (4 files), build (6 units), `evidence --with-waiting`: 11, 20, 54 and 20 parts judged,
  all pass. The set alone on the branch: **6 ok, 0 failed**, W20.0 s, CPU 26.8 s (user 24.2 + system 2.6), load 0.33 at the start.

**Every filed part passes on the branch: no finding.**

### 3. What else was tried, read against the text (not filed)

- *Aliasing through node fields* (M4's rows, unchanged by this task; an `ALIAS_*` reject needs a monitor witness): `g.s = h.s`
  `ALIAS_STORE`; `return h.s` of an owned node `ALIAS_RETURN`; `h.s = a` for a parameter `ALIAS_STORE`; a swap of two node fields
  `ALIAS_STORE`, `AMBIGUOUS_PATH`; an owned variant parameter returned as its node `ALIAS_RETURN`. A value variant (or a value
  intermediate node) stored into a field of an owned node is `ALIAS_STORE` too (O7).
- *The `closed_world` trigger* (ownership 8, item 7, against `assumptions.md` sections 1 and 4), on the manifests: a variant's
  constructor naming only the variant and scalar or array fields (`JA#<init>`, `B#<init>(J)V`): no word ("a variant type alone does not
  name its ancestor nodes"); a variant's constructor whose field is a node (`JC#<init>`): listed; a node's static method: no word; a
  node's instance method and every caller of it, a variant receiver's included (`viaThisVar`): listed (its `this`, a transitive callee).
  `Scan.closedTree` (the test/narrow flag) is no longer read by the manifest; a test names what its operand's local names.
- *Identity and object methods on nodes*: `s == t` (javac, ECJ) and `h.s == a` are `IDENTITY`; Kotlin's `==` on data-class variants is
  `UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#areEqual(...)`; a data-class variant's `copy` is accepted and equal.
- *N14 under ECJ*: `if (h.s instanceof JA a) a.x++` compiles under ECJ to a second getfield before the checkcast and is
  `UNSUPPORTED_INSN:checkcast`, as "repeated final-field reads" are not one local; javac stores the first read in a local, and the method
  is accepted and equal. Compilers are a file-part field (docs/fixture-format.md 4), so the two verdicts are not one fixture's.
- *A single selected target in a variant for a node receiver* (`callOne`, filed): refused by the class flow, as the text gives it.
- *The Lean bridge* (`lean/AchatesExec/Bridge/Json.lean`), read against value-format 15 and naming's node format: `readVal`'s `.node`
  arms give section 15's six steps in its order (null; not an object `type-mismatch`; no member `missing-member`, two or more
  `unknown-member`; a name outside this node's variants `unknown-member` before the payload; a payload that is no object, null included,
  `type-mismatch`; then section 5's object); `Fmt.node`'s `toVal` writes the constructor's own case (`unpack` matches the exact
  constructor) and `ofVal` packs the named case; `nullObj` carries the same schema both ways; `Ty.codable` refuses an empty or repeated
  variant list and a case that is not `.obj` of its own name; `Val.fitsDepth` counts a node's two levels as the JSON does; `Val.ty` is
  read by no check. No `sorry`, `axiom`, `@[implemented_by]` or `unsafe` is added under `lean/AchatesExec`.
- *The texts and goldens*: no file under `docs/promise/` changes; no assumption word is new (`closed_world` is item 7's); the seven
  golden changes are the seven `Bridge.lean` node formats of review/M6-T4c's packages, each named and read in
  `docs/notes/m6-t4e-boundary.md`, "The seven intentional golden changes".
- *Every gate set that lists, lints or builds review fixtures*, alone after the two files were added (`build/rv4e-r1/sweep.sh`, the step
  before round 1's sweep; plain `bash run.sh .`, loaded through `scripts/review-loaded-run.sh` with a fresh memo): C1-S4-f1, C1-S4,
  M1-S1, M2-S1, M2-T3b, M2-T6a, M3-D2spike, M3-S1, M3-T18, M3-T3c, M3-T6, M4-F2, M4-F4, M4, M4-T1e, M4-T2a, M4-T3b, M4-T6, M5-deeprow-f1,
  M5-F3a, M5-F4, M5-T1d-d3, M5-T2c, M6-F1, M6-F2, M6-F4, M6-F5, M6-F6b, M6-F7, M6-flake3-f1, M6-flake6, M6-G3, M6-G4-r, M6-G4, M6-G5,
  M6-T1c, M6-T3a, M6-T4c and M6-T4e: **all ok** (M5-cpubudget is a timed set and was left out). M2-S1's first try failed in my harness
  only (a relative scratch path that the loaded runner's `cd` lost); with an absolute path it is ok.

### 4. Observations (wording or coverage; no verdict effect)

- O1 and O2 (the step before round 1) stand.
- O5. `docs/value-format.md` 11 says "every reader of objects passes the third, every reader of nodes the fourth", and then "the
  fourth is the Java codec's"; the header paragraph gives the bridge's node reader the tests of `AchatesProof.BridgeM3` and `BridgeM6`
  instead. The Lean bridge reads nodes and runs no line of the fourth file (nor of the third: the same pattern stands for objects since
  M4). One clause ("the Lean bridge's object and node readers excepted: their tests are …") would remove the contradiction.
- O6. A variant holding an intermediate node of its own tree (`RA(m: RM)`, `RM` below `R`, `ownTree`) is open, with no field-type cycle in
  the data: a node is a type only when every variant of its tree is, and `RA` is a type only when `RM` is, so the least fixed point the
  text names leaves both open. That is what ownership 3.1 gives ("A cycle through a node and its variants remains open"), and it is
  sound; a coverage limit for M6-T4a-f1's design.
- O7. Ownership 5's store rows decide by the slot's type ("the slot of an array type or of an owned class"), and 3.1 has an owned
  node's uses follow the owned rules, so a value variant stored into an owned node's field is `ALIAS_STORE` (`h.s = a`, `A` a value
  class, `S` owned by its other variant). Section 5's prose for `params-borrowed` ("An object of a value class ... may be stored in a
  field") reads wider; the table governs, and the refusal is conservative.

**Verdict: APPROVED.** No filed fixture fails on the branch, no golden changed without a stated reason, `docs/promise/**` is untouched
and no assumption word is new. The task is trusted: its affected deep on lane T follows this approval, then triage's dry run and group
B's activation (plan/M6-tasks.md, M6-T4e).

## Sets after the dry run (reviewer, 2026-10-23, lane S2 (cores 16–19); a step, no verdict): review/M1-S1, M4-T2a and M6-T1c read the node boundaries; F1 for builder-trusted (review/M3-T4a, check 7); stopped

Not round 2: no verdict, and the first line stays `status: approved`. Triage's record is committed (`c27d1cfe9`, "dry run (a) 105/105,
(b) no golden moves, 4 review sets red to the reviewer, (c) deep ok on rerun"; `docs/runs/M6.md`, "M6-T4e — dry run", "Mismatches";
raw `docs/runs/M6-T4e-dry/`), checked first. Head at the start `c27d1cfe9`, clean. Lane S2 (affinity `f0000`, nproc 4). Nothing timed,
no gate. The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before the first commit: exit 0, W4.1 s (up
to date), no MutationNativeTraceTest stop. Sets committed at `e9023dc20` (hook t0 ok, W12.4 s). Scratch (not committed):
`build/rv4e-dr/` (tools, logs, sweeps), `build/rv4e-act/` (the scratch activation).

**The property.** Each of the four sets reads the 12 golden files that group B's activation adds under `*/review/M6-T4e/` as the texts
give them, from the texts alone (docs/ownership.md 3 and 3.1, "The boundary (promise v4)", "Flow and narrowing", "Dispatch"; section 8;
docs/ir-spec.md 2.6.1, 3.2.4, 6a and 7.3; docs/naming.md "Closed class trees", "Node boundaries (promise v4)", "Paths through boundary
nodes"; docs/value-format.md 15; promise v4 as approved), and a form that differs from the text turns the set red: a closed-tree test
(M1-S1), a variant's refusal (M4-T2a), a node's nullable flag (M6-T1c), a node boundary's `Funs` block (M3-T4a). Nothing a set checks
was loosened.

### 1. review/M1-S1: brought (`e9023dc20`)

Triage's mismatch 1: the judge (Goldens, Relift's M1 reading) failed seven methods of `Boundary4eJ.java` (picked by the gate's rule):
Relift refuses every `instanceof` (`UNSUPPORTED_INSN:instanceof`, an M1 reason), and the golden has a body. The text: ir-spec 3.2.4,
"The lifter writes it for `instanceof P` only when P is accessible to the caller (public or in its package), as well as the same-tree
condition ... Every other `instanceof` ... stays `UNSUPPORTED_INSN:instanceof`"; 7.3, "an `instanceof` whose class is in no closed tree
or is not accessible to the caller stays at step 1. Only an `instanceof` of an accessible class in a closed tree is decided at step 3: it
is the test of 3.2.4 or the type row `UNSUPPORTED_INSN:instanceof`". `Goldens.closedTreeClasses` reads 2.6.1's words on the fixture's
class files (candidates: analysed object classes, "can be written" by 2.2 and rule 4, not throwable, `ACC_ABSTRACT` without
`ACC_INTERFACE`, a non-empty `PermittedSubclasses`; the tree of a root over `java/lang/Object`; (c) to (e)); `Goldens.closedTreeTest`
reads Relift's row at such an accessible class as an instruction of M6 (`laterReason`: the method is a later lifter's) and the golden's
row there as step 3's type row (`m3Row`); any other `instanceof` stays step 1's row, an M1 reason the golden must hold (the public
`jpf_regression.MyInteger#equals` pair of 7.3 is that form). Plant (`run.sh`): a copy of `review/M6-T4c/SlotJoin.java` with its node
`N` not sealed (no candidate, no tree), beside its committed golden, which reads `x instanceof V1` as a test: the four methods with a
body each FAIL ("the golden has a body, the spec refuses it for [{"code":"UNSUPPORTED_INSN","detail":"instanceof",...}]"), and the
reading that takes every `instanceof` as M6's (`-Dgoldens.alt=anyInstanceof`, ruled out by the text) does not see it. The plant runs on
the branch (M6-T4c's golden is active there). The four node goldens through the judge alone on the activation (Boundary4eJ, Round4eJ and
review/M6-T4c's SlotJoin and SlotStale, no pick): 0 failures; the last two are main's known `--deep` red of this set since `bb2d3a90b`,
which this reading closes (the `--deep` run itself was not repeated). Their ECJ goldens through the same judge by hand
(`-Dgoldens.compiler=ecj`): 0 failures. review/M2-S1 (the ECJ goldens of M1's fixtures, by this judge) and review/M1-S2 compile the
changed `Goldens.java`: both ok on the branch and the activation.

### 2. review/M4-T2a: brought (`e9023dc20`)

Triage's mismatch 3: the leaf reading failed `Round4eJ#callOne` (javac, ECJ): `UNSUPPORTED_TYPE:Lreview4erj/JOneA;` at line 39 was "no
declared open type of the method and no class flow", since M4's reading takes a flow reason only into an open record ("Between two
classes that are not open, verified bytecode has no such flow", section 3); the two plants of a node constructor entry failed only
because their first document with the shape, Round4eJ, failed unplanted. With trees verified bytecode has one: the one target that
class-hierarchy analysis selects for a node receiver is a variant's method (3.1, "Dispatch"; L34), and the receiver flows from the node
into that method's `this` ("an argument for a parameter", section 3, "Class flow"), which 3.1 refuses: "Section 3's Class flow gains
exactly one ordinary unequal-class flow: C into D when D is a node and C lies below D in its tree ... Every other ordinary unequal-class
flow retains `UNSUPPORTED_TYPE:<destination descriptor>` at its statement". `trees6.unequal_flows` reads section 3's list of flows (two
locals, a heap read or a call result into its target, an argument for a parameter, `this` included, a field store's value, a return)
with 3.1's one exception and the narrowing exempt; the leaf reading takes a reason of a typed variant or node, every one with a line, as
a class flow only where such a flow into that class is at that line. `documents/src/Trees6.java` gains the shape before the activation
(`ON` with one variant `OA` implementing its abstract `f`; `nodeCallsVariant(ON)`, the product's `UNSUPPORTED_TYPE:Lreview2a6/OA;` at
line 76, as the text gives it; 20 entries, 29 methods; re-lifted, as `--deep` lifts it). Six more checks, each on the first document
with the shape (Trees6 on the branch, Round4eJ on the activation): the reason moved off its flow's line (the leaf reading; the
prototype's comparison drops the lines of an `UNSUPPORTED_TYPE`-only refusal, judge16d's N1), the reason naming the receiver's node in
place of the destination (each reading), the method accepted (the prototype), the reading `flowany` (any such reason with a line a
flow, unread) not reporting the first plant, and M4's reading alone (`noflowtree`) reporting the unplanted manifest. `want` 135 → 141, the
same on the branch and the activation; on the activation the leaf reading counts 2 class flows into a tree class (callOne, both
compilers) and the node constructor plants pass. The converse (an accepted method whose body has such a flow) is not added: the
checker reports a flow only on a reached state, and the prototype's line already holds every accepted method.

### 3. review/M6-T1c: brought (`e9023dc20`)

Triage's mismatch 4: check 4 (every golden's flags against `expected/flags-fx.tsv`, the reader's pin) found the kotlinc Round4e golden's
`p0:nullable` (`bang`), `ret:nullable` (`retXA`, `retXM`) and `field:nullable` (`HN.s`) unexplained: Round4e.kt was written at round 1,
after the pin. The text (ir-spec 6a, KN1 to KN3; "Placement": "Set `nullable` only when the metadata value is marked nullable and the
descriptor position is an array or class type") flags a node like any class type; from the declarations I derived five lines first:
`HN(@JvmField var s: S?)` gives its constructor `<init>(Lreview4er/S;)V` `p0:nullable` and its field `s` (`fieldSignature`, not
delegated) `field:nullable`; `retXM(h: HX): XM?` and `retXA(h: HX): XA?` `ret:nullable`; `bang(s: K?)` `p0:nullable`; nothing else of
Round4e.kt or Boundary4e.kt is marked nullable. The README's recipe (`Dump1c`, main's reader, on the 937 class files of the scratch
activation's `fixtures build`; `frontend/kotlin` equal to main's) gives exactly the 76 lines byte for byte and those five (81 members).
Four plants once that golden exists (a note before it): the pin without the line of a node parameter's (`bang`), an intermediate node
result's (`retXM`) or a node field's (`HN.s`) flag leaves the golden's flag unexplained, one difference each; a reader flag on a node
parameter that the golden lacks (`chain(k: K)`) is seen. 61 checks on the branch, 65 on the activation.

### 4. F1 (for builder-trusted): docs/naming.md does not give the Lean of a path through a boundary node that the goldens hold

Triage's mismatch 2: review/M3-T4a's check 7, whose reader is review/M4-T4a's `Reemit4` (every picked golden in full, over the product
checker's facts), differs from the `Funs.lean` of `ecj/review/M6-T4e/Boundary4eJ` and `kotlinc/review/M6-T4e/Boundary4e` ("goldens in
full same 498, different 2"), and its (f) (check 11's goldens with a marked record in full) from all six M6-T4e packages ("same 8,
different 6"); `Types`, `Consts`, `Bridge` and `Main` are the same in each (`build/rv4e-dr/Show4.java`, the reader on one package).
Written from the text, the reader cannot give these bytes:

- (a) **The sum-path expression.** The text says what it does: "The sum-path expression uses one local typed helper for each pair
  (current type, remaining path), shared across arms that reach the same pair. Helpers are emitted after their dependencies. A helper
  takes the current optional reference and returns `JResult` of the final view on a read, or of its own reference type on a
  reconstruction. At a node it matches the optional reference, then its constructor; at a field or array step it uses `Java.getfield`
  or `Java.aaload`, and on reconstruction `Java.putfield` or `Java.aastore`. A missing intermediate reference throws NPE; the final
  absent reference remains absent. The empty suffix converts the checked view as above. Incompatible cases return the absent final view
  on a read and the unchanged current reference on reconstruction. Generated helpers, arguments, case payloads and operation results
  reserve the next `view` temporary by the existing scope rule." Unlike the node format, the injection, the test and the projection,
  it gives no line. The goldens (the activation's, byte-equal to the dry run's) write, for a node parameter returned
  (`{javac,ecj}/review/M6-T4e/Boundary4eJ/Funs.lean` line 68, `same`):
  `let view1 ← (let view2 : (_root_.Option _root_.review4e.JS.«#T») → _root_.JResult (_root_.Option _root_.review4e.JS.«#T») := fun view3 => .ok view3; view2 «#P0»)  -- line 35`
  and `.ok view1`; for a field read through a node field narrowed to a variant (line 117, `unbox`) the helpers `view5` (the empty
  suffix's projection) then `view2 ... := fun view3 => (do let view4 ← _root_.Java.getfield view3 (fun c => c.«#s»); view5 view4)`,
  applied to `«#P0»`; for a write through the narrowed node parameter (line 28, `bump`) the reconstruction
  `let «#P0» ← (let view7 : (_root_.Option _root_.review4e.JQ.«#T») → _root_.JResult (_root_.Option _root_.review4e.JQ.«#T») := fun view8 => .ok (((match _root_.Option.some obj1 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.review4e.JQ.«#T».«#v0» value)) : _root_.Option _root_.review4e.JQ.«#T»)); view7 «#P0»)  -- line 38`;
  and through a node field to a variant's array (`kotlinc/review/M6-T4e/Round4e/Funs.lean` lines 50 and 52, `arr`) a helper per
  constructor, `fun _ => .ok _root_.Option.none` for the variants without the path, `.throw _root_.JExn.nullPointerException` at the
  node's none, payload binders `view14`, `view20`, ..., and the reconstruction
  `(do let view38 ← ...getfield...; let view41 ← view39 view38; let view42 ← _root_.Java.putfield view37 (...) view41; .ok (_root_.Option.some view42))`.
  None of this is in the text: the binder form `let h : (T) → _root_.JResult (U) := fun x => e;` with parenthesized types, the `;`
  between helpers, the whole in parentheses after `let viewK ←` and applied to the root; dependencies printed first while the numbers
  go outer first (`view1` the result, `view2` the root's helper, `view5` its dependency); a field step's `(do ...; h v)`; the identity
  at an equal type as `.ok x`; an unused argument printed `_` while its number is still taken (line 50: `view21 ... := fun _ =>`, no
  `view22`); the NPE's spelling; and at the empty suffix of a reconstruction a conversion that does not read the current reference
  (`fun view8 => .ok (((match _root_.Option.some obj1 ...`), where "At a node it matches the optional reference, then its constructor".
- (b) **The boundary injections.** "Ordinary class arguments, returns and field stores inject at their declared boundary": the injection
  has its one line only as an assignment's value ("the assignment lines are"); "As an argument, a test expression takes one further pair
  of parentheses" is said of the test alone. The goldens give the injection the further pair as `.ok`'s argument (Boundary4eJ line 124,
  `up`: `.ok (((match «#P0» with ...)) : _root_.Option _root_.review4e.JS.«#T»))  -- line 36`) and as a call's argument (Round4e line
  246, `callIdV`: `_root_.review4er.Round4eKt.idV (((match «#P0» with ...)))`).
- (c) **A read before a call's write-back that no sentence gives.** "A call's written result is projected back to its caller view before
  reconstructing that view's path." After the call, the goldens read the argument's path again into a temporary that nothing uses, then
  reconstruct from the written result: `kotlinc/review/M6-T4e/Boundary4e/Funs.lean` line 64 (`bump`: `let view7 ← (...; view8 «#P0»)`
  after `let wb1 ← _root_.review4e.Cnt.setN view4 ...`, `view7` used nowhere; line 65 reconstructs from `wb1`) and
  `{javac,ecj}/review/M6-T4e/Round4eJ/Funs.lean` line 128 (`viaArr`: `let view29 ← (...)` after `wr view7`, `view29` used nowhere). That
  read is no projection of the written result, and M4's write-back reads a path again only down to its last step's parent (naming,
  "Calls", case 3). On A it is pure (the call has just read the same path), so it is a redundancy, not a soundness question.

The product's Lean is not claimed wrong: review/M6-T4e's evidence passes on the activation (105 methods), and round 1's hand lines agree
on both runners. The text that a second emitter is written from does not say what `achates lean` writes; a reader that gave these bytes
would have them from the goldens.

**Repair (builder-trusted):** naming "Paths through boundary nodes" gives the bytes: the sum-path expression's line for a read and for
a reconstruction (binders, types, separators, order, numbering and `_`), at a node (the constructor match, the incompatible arms, the
NPE), at a field and an array step, and at the empty suffix (the identity and the conversion, on a read and on a reconstruction), with
an example of each; the injection as `.ok`'s argument, a call's argument and a field store's value; and for (c) either a sentence that
gives the read before a call's write-back, or the emitter leaves it out (goldens move: the dry run's (b) again). Then the reviewer brings
review/M3-T4a's check 7 (`Reemit4`: paths through boundary nodes, the boundary injections) from the repaired text, with plants (a node
boundary's `Funs` block written another way), and the four sets and review/M6-T4e run alone on a new scratch activation. **Stopped
here, as the step's instruction says for such a disagreement:** no `Reemit4` change is made, and the activation waits for F1. No fixture
is filed for F1 (as for M6-T4c's F3): the set's check 7 is red on the activation's goldens as they stand, and a red check on the branch
would wait for the reviewer's reader as well as the builder's text.

### 5. Each set alone, on the branch and on a scratch activation

A plain set `bash run.sh .` from the root, a `cli loaded` set through `scripts/review-loaded-run.sh` with a fresh memo, both worlds
(`build/rv4e-dr/sweep.sh`, the step before round 1's with the root a parameter); CPU is the shell's user + system seconds, untimed (no
cap applied); host 1-minute loads shown. The scratch activation (`build/rv4e-act/`) was made as the dry run's (b): `git archive HEAD`
(`e9023dc20`) into build/, STATUS.md with a Done line for M6-T4e and the one waiting line `tests/fixtures/review/M6-T4e/` removed, a
one-commit repository, `installDist` (W54.8 s), `fixtures build --out=build/fixtures` (2131 built, 0 errors), `fixtures golden --update`
(2044 documents, 10515 modules, 42 changed), `evidence --all --update` (12920 judged, 12920 pass, 87 stops) and `evidence --all` again
(2036 results equal, 0 differ). Its `tests/fixtures/expected` equals the dry run's (`build/m6t4e-dry`) byte for byte (`diff -rq`):
the 12 entries under `*/review/M6-T4e` (48 files), none changed or removed.

| Set | Branch (`e9023dc20`): rc, W s, CPU s | Scratch activation: rc, W s, CPU s |
|---|---|---|
| review/M1-S1 | 0, 24.1, 28.2 | 0, 24.5, 28.6 (200 judged, 0 failures) |
| review/M3-T4a | 0, 34.3, 42.2 | **1**, 36.4, 44.3: check 7 and 7 (f) alone (F1) |
| review/M4-T2a (both worlds) | 0, 47.9, 56.1 (whole C19.2, trace C16.7; 141 ok each) | 0, 47.8, 56.0 (whole C19.2, trace C16.6; 141 ok each) |
| review/M6-T1c | 0, 21.3, 30.0 (61 checks; the four node plants a note) | 0, 22.5, 31.1 (65 checks) |
| review/M6-T4e | 0, 20.1, 26.4 (its four files wait) | 0, 32.9, 48.5 (6 ok: lint, build, evidence 11/20/54/20) |
| review/M2-S1 (both worlds; `Goldens.java`) | 0, 38.1, 70.4 (whole C22.3, trace C22.2) | 0, 37.7, 70.2 (whole C22.3, trace C21.8) |
| review/M1-S2 (`Goldens.java`) | 0, 5.2, 13.3 | 0, 5.1, 13.2 |

Loads 0.2 to 1.5 on the branch, 5.8 falling to 1.9 on the activation. Before the commit the three brought sets ran on triage's clone
(`build/m6t4e-dry`) too, with the same results.

### 6. What I tried that did not break it

- The closed-tree reading on every `instanceof` form of the four fixtures (tests of a node, an intermediate node, a variant, an empty
  variant, `this` in a node's method, N14's second read refused at its cast): each method either M6's or refused for a reason the judge
  reads, under javac's goldens and ECJ's.
- `unequal_flows` on every method of every golden with a marked record on the activation: it finds two flows into a tree class, callOne's
  (javac, ECJ), each at its reason's line; none in an accepted method. Every injection of a variant into a node (returns, arguments,
  stores, locals) is 3.1's exception and none is reported.
- The flag pin read again on the whole fixtures build: no other member moved (the 76 lines byte for byte).

## F1 after the text repair (reviewer, 2026-10-23, lane S2 (cores 16–19); a step, no verdict): check 7 reads F1's text; F2 for builder-trusted; stopped

Not round 2: no verdict, and the first line stays `status: approved` (committed: `git show HEAD:docs/reviews/M6-T4e.md` at the start, head
`65de28342`, builder-trusted's "specify boundary path and injection bytes for F1", clean). Lane S2 (nproc 4). Nothing timed, no gate. The
root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before the first commit: exit 0, W4.0 s, no
MutationNativeTraceTest stop. Sets committed at `1c6669d51` (hook t0 ok, W12.1 s). Scratch (not committed): `build/rv4e-f1/` (tools,
probes, logs, plants), `build/rv4e-act2/` (the new scratch activation).

**The property.** A second emitter written from docs/naming.md "Paths through boundary nodes" alone (review/M4-T4a's `Reemit4`, check 7's
reader) gives the product's `Funs` byte for byte wherever a path holds a node or a class crosses a node boundary: the goldens (in every
gate check 11's fourteen with a marked record, review/M6-T4e's six among them after the activation), documents that hold every form the
text names, and the text's own example lines; and a node boundary's block written another way turns review/M3-T4a red.

### 1. F1's repair read against its statement ("Sets after the dry run", section 4)

- (a) The sum-path expression now has its lines: "A read reserves its result temporary first and writes `let viewK ← (helpers; h root)`;
  a reconstruction writes `let root ← (helpers; h root)`"; the helper declaration `let h : (T) → _root_.JResult (U) := fun x => e; `
  with both types in their pair; one physical line, `; ` after every helper; dependencies printed first in finishing order, numbers in
  entry order ("Numbers and binders": helper then argument, a node's optional payload binder then per constructor its payload binder,
  helper and, on reconstruction, the arm's result binder; a step's loaded child, then on reconstruction the updated child and the store's
  result; `_` for a read's incompatible helper, its number still reserved); "Empty suffix and incompatible suffix" (compatibility decided
  first, `.ok none` / `.ok x`, the conversion with one further pair, equal types unchanged, `some obj1`/`some arr1`/`wb1` as the
  replacement, no match of the old argument); "Nonempty node suffix" (the NPE arm, an arm per constructor, even an incompatible one
  through its helper); "Field and array steps" (getter, setter, index texts evaluated once before the read or reconstruction).
- (b) "Boundary injection arguments": the further pair as `.ok`'s sole argument, a call argument and a field store's value, none as a tuple
  component, `((none : T))` for a crossing null; with examples.
- (c) "After a call": the full read again, before the reconstruction, "for each written argument ... whose path contains a node", with its
  result reserved and unused, E2's guard around both; with an example.

Every byte F1 named is now given: `Reemit4`, written from these paragraphs (the emitter's source read only afterwards, for F2),
equals all 2036 goldens of the activation (the six of review/M6-T4e included) and all 2030 of the branch, and the paragraph's fourteen
example lines are lines the product writes (section 2 (i)). The source-line rule ("The call, the unused reread and the reconstruction
each get the call statement's line comment") is what the goldens hold.

### 2. review/M3-T4a's check 7 brought (`1c6669d51`)

- **Reemit4** (review/M4-T4a/tools): `MethodEmitter.SumPath` and `boundary`. `⟦x⟧` of a path with a node at its root, at a step's declared
  type or at its end is the sum-path read; a store through such a path is the read, the operation and the reconstruction from `some
  objK`/`some arrK`; a write-back to such a path is the full read again and the reconstruction from the written result, projected back
  ("from its declared parameter type back to its caller local's checked view": the projection's inline form as the replacement, also at a
  bare node-free root, `let R := ((match wbN …) : T)`); E2's maybe line and guard hold these lines. Class arguments, returned references
  and stored field values of another class are injected at the declared boundary. What the text gives no spelling (a view of another tree
  class at a node-free path's end, a projected write-back into a node-free path with steps, an element store of another tree class) is an
  exception, never a guess. Nine readings the text rules out: `-Dalt=f1Binder` (a read's incompatible helper names its argument),
  `f1Order` (declarations in entry order), `f1Numbering` (a read's result after its helpers), `f1ArmsInline` (an incompatible arm calls no
  helper), `f1ArmsNpe` (a node's none arm the absent view / unchanged reference), `f1EmptyParens` (no further pair at the empty suffix),
  `f1EmptyMatch` (a reconstruction's empty suffix matching the old argument first), `f1InjParens` (no further pair around a boundary
  injection or crossing null), `f1NoReread` (no read before a call's write-back).
- **documents/m6n** (review/M3-T4a): `Example1v` (m6-tree as value classes and an owned `H`: same, toA, up, callId, put), `Example1o` (A
  owned with a field `x`: callSet, setS, callS), `Example2` (the path example: fill, fillW, row) and `Nulls` (an entirely kotlinc document:
  a crossing null as a result, a call argument and a field store's value), by hand from `src/examples.py` (every method accepted, validated
  by `achates validate-ir`); `Paths.ir.json` lifted from `src/Paths.java` with javac (a helper shared across arms, array steps in a read, a
  store and a write-back's read again with index text `(_root_.Java.iand p1 1#32)`, a tuple-component injection, node-to-ancestor
  injections as a call argument and a field store's value, a projected write-back) and `PathsK.ir.json` from `src/PathsK.kt` with the
  install's kotlinc (E2's maybe line and guard through a node field). Clause counters (`-Dtrace`) over them and the goldens: every
  sentence of section 1 decides something.
- **run.sh**, check 7: (h) documents/m6n in full against the product (`m6 documents 6, reemit4 same 6, ...`); (i) `Flow paths`: the
  paragraph's fourteen example lines are lines of both emitters' `Funs` for the Example documents, each line's `view` numbers moved by one
  constant (the text gives each example's numbers from a start of its own: "starting with free `view1`", "next", "each considered from free
  `view1`"), a helper declaration inside a line moved to start at `view1`, the injection lines' operand `a` read as the written root
  `«#P<k>»`, and a block the product writes as a run (the lines after a call, the equal-type and the S-to-A pairs, which are a read again
  and its reconstruction) a run in Reemit4 too; (d) keeps the ten lines before "Paths through boundary nodes" (`Flow examples` stops
  there); (j) each reading differs on `Paths`; (f) each reading differs on exactly the goldens with a marked record that hold its part (by
  grep on the product's `Funs`, the set of changed goldens compared, not only the count; none on the branch; on the activation Binder,
  ArmsInline, ArmsNpe 3, InjParens, NoReread 4, Order, Numbering, EmptyParens, EmptyMatch 6); (k) fifteen sentences pinned; `--deep` writes
  the four documents and lifts the two again and wants the same bytes. With the text changed under it, the set was red at (d) on the branch
  (`examples 24, product writes 10`) before this step.

### 3. Each reading planted as the text (`build/rv4e-f1/plantf1.sh`: a copy of review/{M2-T1a,M1-S1,M2-T6a,M4-T4a,M3-T4a} with `alt()` true for the reading, the set run from the copy)

| Reading | Branch (`1c6669d51`) | Scratch activation |
|---|---|---|
| f1Binder | red: (h), (i) | red: (f) in full, (h), (i), (f) f1InjParens |
| f1Order | red: (h), (i) | red: gate pick (500), (f) in full, (h), (i), five (f) readings |
| f1Numbering | red: (h), (i) | red: gate pick, (f) in full, (h), (i), five (f) readings |
| f1ArmsInline | red: (h), (i) | red: (f) in full, (h), (i), (f) f1InjParens |
| f1ArmsNpe | red: (h), (i) | red: (f) in full, (h), (i), (f) f1InjParens |
| f1EmptyParens | red: (h), (i) | red: gate pick, (f) in full, (h), (i), five (f) readings |
| f1EmptyMatch | red: (h), (i) | red: gate pick, (f) in full, (h), (i), five (f) readings |
| f1InjParens | red: (h), (i) | red: gate pick, (f) in full, (h), (i), four (f) readings |
| f1NoReread | red: (h), (i) | red: gate pick, (f) in full, (h), (i), four (f) readings |

The copy unplanted is green on the branch. The gate's pick holds `ecj` Boundary4eJ and `kotlinc` Boundary4e, which have no incompatible arm
(so Binder, ArmsInline and ArmsNpe are red there by (f) and (h), not by the pick). (i) sees NoReread through the run rule.

### 4. F2 (for builder-trusted): the read again and the projected value of a write-back on a node-free path to a tree class

Probing past the goldens (`build/rv4e-f1/probe1/`): a written call argument whose local is a class of a closed tree, bound to a concrete
path with a step and no node on it. Accepted by the checker; the product's `Funs` (javac):

```java
abstract sealed class S permits A, B { }  final class A extends S { int x; }  final class B extends S { }
final class HA { A a; HA() { a = new A(); } }  final class HH { HA h; HH() { h = new HA(); } }
static int incA(A a) { a.x = a.x + 1; return 1; }
static int setS(S s) { if (s instanceof A a) { a.x = a.x + 1; return 1; } return 0; }
static int viaField(HA h) { return incA(h.a); }            // no projection
static int viaVariantField(HA h) { return setS(h.a); }     // the written S projected back to A
static int viaDeep(HH g) { return setS(g.h.a); }
```

- (a) **A read again that no sentence gives.** `viaField`: `let (res1, wb1) ← _root_.probe4f.Probe2.incA fld1`, then
  `let fld2 ← _root_.Java.getfield «#P0» (fun c => c.«#a»)` (used nowhere), then `let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c
  with «#a» := v }) wb1`. `viaDeep`: `fld4`, `fld5` (the whole path, unused), then `fld6`, M4's read down to the last parent. The same
  program with `A` a plain final class (no tree in the document) has no such line, as M4's text says ("the path is read down to its last
  parent"). "After a call" gives the full read again only "for each written argument ... whose path contains a node"; this path holds
  none (`HA`, then `A`). (In the emitter, `Translator.writeBack` writes the descent of every caller local whose class is in a closed tree
  before asking whether the view is adapted.) Like F1 (c), it is pure on A, a redundancy, not a soundness question.
- (b) **The projected written result as a field store's value.** `viaVariantField`: `let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c
  with «#a» := v }) ((match wb1 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => (match value with |
  _root_.probe4e.S.«#T».«#v0» payload => _root_.Option.some payload | _root_.probe4e.S.«#T».«#v1» _ => _root_.Option.none)) :
  _root_.Option _root_.probe4e.A.«#T»)`: the projection's typed expression with no further pair. The text gives the further pair to an
  injection as a field store's value and to a conversion as `.ok`'s argument at the empty suffix ("one further pair around an application
  argument"); no sentence gives a projection as an argument, and "Concrete paths without nodes retain the earlier descent and reconstruction
  text" with "projected ... back" gives no spelling of the projected value there. Reemit4 stops ("a projected write-back into a concrete
  path with steps: no spelling in the text"); a reader taking the empty suffix's rule by analogy writes `(((match wb1 ...)))`.

No golden holds the shape (Reemit4 equals all 2036), so nothing moves on the activation; but a second emitter from the text does not give
these bytes. **Repair (builder-trusted):** for (a) a sentence that gives the read again for that case (e.g. "whose path contains a node or
whose caller local is a class of a closed tree", with the M4 path lines it writes), or the emitter leaves it out (no golden moves); for (b)
the projected value's spelling in a node-free write-back with steps (with or without the further pair), with an example. Then my next step
brings Reemit4 and adds the probe's shapes to documents/m6n ((h)), and the activation follows. **Stopped here, as the step's instruction
says for a defect by the texts.** No fixture is filed for F2 (as for F1 and M6-T4c's F3): the shape becomes a document of check 7 once the
text gives its bytes; filed now, check 7 would be red until both the builder's repair and my reader land.

### 5. Each set alone, on the branch and on a new scratch activation

A plain set `bash run.sh .` from the root, a `cli loaded` set through `scripts/review-loaded-run.sh` with a fresh memo, both worlds
(`build/rv4e-f1/sweep.sh`); CPU is the shell's user + system seconds, untimed (no cap applied). The scratch activation (`build/rv4e-act2/`,
`build/rv4e-f1/mkact.sh`) was made as the last step's from the head `1c6669d51`: `git archive HEAD`, STATUS.md with a Done line for M6-T4e
and the one waiting line `tests/fixtures/review/M6-T4e/` removed, a one-commit repository, `lean/.lake` copied, `installDist` (W51.9 s),
`fixtures build --out=build/fixtures` (2131 built, 0 errors), `fixtures golden --update` (2044 documents, 10515 modules, 42 changed),
`evidence --all --update` (12920 judged, 12920 pass, 87 stops) and `evidence --all` again (2036 results equal, 0 differ). Its
`tests/fixtures/expected` equals the dry run's (`build/m6t4e-dry`) and the last step's activation byte for byte (`diff -rq`: nothing); against
the branch's, the 12 entries under `*/review/M6-T4e`. The sets that compile Reemit4 are review/M3-T4a, M4-T4a, M4-T4b, M5-T1c and M6-T1c;
review/M3-T11 compiles the changed `Flow.java` too.

| Set | Branch (`1c6669d51`): rc, W s, CPU s | Scratch activation: rc, W s, CPU s |
|---|---|---|
| review/M3-T4a | 0, 35.3, 43.3 | 0, 38.4, 46.7 (check 7: 500 picked same; (f) 14 same, 13 with a typed tree) |
| review/M3-T4a `--deep` | 0, 204.6, 326.1 (2030 goldens same) | 0, 207.7, 332.7 (2036 goldens same) |
| review/M1-S1 | 0, 24.2, 28.3 (199 judged, 0 failures) | 0, 23.9, 28.0 (200 judged, 0 failures) |
| review/M4-T2a (both worlds) | 0, 47.8, 56.0 (whole C19.2, trace C16.7; 141 ok each) | 0, 47.9, 56.1 (whole C19.3, trace C16.7; 141 ok each) |
| review/M6-T1c | 0, 21.3, 30.0 (61 checks) | 0, 22.5, 31.1 (65 checks) |
| review/M4-T4a | 0, 18.7, 29.9 | 0, 20.7, 33.3 |
| review/M6-T4e | 0, 20.1, 26.4 | 0, 32.8, 48.5 (6 ok) |
| review/M4-T4b | 0, 36.1, 43.6 | 0, 36.2, 43.7 |
| review/M5-T1c | 0, 16.5, 21.6 | 0, 16.5, 21.6 |
| review/M3-T11 | 0, 14.7, 16.8 | 0, 14.7, 16.8 |

Loads 0.2 to 1.7 on the branch, 1.1 to 5.5 on the activation (5.5 at the start of its plain M3-T4a run, after the activation's evidence).

### 6. What I tried that did not break it

- Reemit4 against the product on every golden of both worlds, on documents/m6n, and on probes past them: a write-back through a narrowed
  variant of a node field (the conversion of the projected `wb1` inside the reconstruction, `match ((match wb1 …) : Option A) with …`),
  E2's guard and maybe line through a node field, a crossing null at each boundary, a shared helper, array steps: equal everywhere but F2.
- Each clause's other reading (section 3): none passes.
- The examples' numbering: read without the run rule, NoReread passed (i), since the read again has the argument read's form; the
  equal-type and S-to-A pairs turned out to be the product's read again and reconstruction after `callS` and `callSet`, moved by three.

### 7. Observations (wording; no verdict effect)

- O1: "After a call"'s example calls `_root_.r.A.set`, which writes an `r.A` of the earlier example, whose structure has no field; the
  Example1o document gives `A` a field `x` (no line depends on it).
- O2: The three injection examples inject `a`; at an accepted boundary the injected reference is the argument's path reference (a root
  `«#P<k>»`, a `viewK` or a `maybeK`), the local itself only in an unreachable statement. (i) reads them with the written root as `a`.
- O3: The equal-type and S-to-A pairs "starting with free `view1`" are the read again and the reconstruction after a call, the
  reconstruction's numbers following the read's: "next" would say it.
- O4: A null constant crossing unequal class types arises only in an entirely kotlinc document; Java documents reject a null at those
  boundaries (`NULL_ELEMENTS`, `NULLABLE_FIELD`), and no lifter writes the const at another type there, so `Nulls.ir.json` is by hand.

## Check 7 after F2's repair (reviewer, 2026-10-23, lane S2 (cores 16–19); a step, no verdict): check 7 reads F2's repair; the gate on lane T next

Not round 2: no verdict, and the first line stays `status: approved`. Head at the start `9d825ef99` (builder-trusted's "record
reviewer-set gate stop"); both commits the step names are on the branch (`git merge-base --is-ancestor`: `1df073a30` "omit unused call
write-back path reads" and `9d825ef99`), clean tree. The repair's gate on lane T was red only in this set (`review fixtures: M3-T4a
FAILED (1)`: (h), (i), (j) `f1NoReread` and the pin of the read again, all from the text having moved under check 7). Lane S2 (nproc 4).
Nothing timed, no gate. The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before the first commit: exit 0,
W4.1 s, no MutationNativeTraceTest stop. Sets committed at `5244bf6eb` (hook t0 ok, W12.2 s). Scratch (not committed): `build/rv4e-f2/`
(tools, probes, logs, plants), `build/rv4e-act3/` (the new scratch activation).

**The property.** As in "F1 after the text repair", with "After a call" as it now stands: a second emitter written from docs/naming.md
"Paths through boundary nodes" and "Closed class trees" alone (review/M4-T4a's `Reemit4`, check 7's reader) gives the product's `Funs`
byte for byte on the goldens, on documents that hold every form the text names and on the text's own example lines; and each form written
another way turns review/M3-T4a red.

### 1. The repaired text read against F2 and F1 (c)

- F1 (c) and F2 (a), the read again: "There is no separate full read of the argument's path after the call." Through a node, "evaluate its
  index-expression steps in path order, then emit the reconstruction with a fresh helper table, starting at the scope's next free `view`
  number"; on a node-free path, "M4's write-back reads only down to the last parent, even when the caller local is a class of a closed
  tree", and "There is no read of the old final child for either conversion". The repair takes the emitter's side (the reads dropped), so
  four goldens move on the activation (section 4).
- F2 (b), the projected value: "The projected written result used as the last `putfield` or `aastore` value is its complete typed
  expression above, **without a further pair** of argument parentheses"; a local's view other than the path's declared final type is
  converted back "with the further argument pair"; "An empty path simply rebinds its root to the converted replacement". Examples:
  `viaField`, `viaVariantField`, `viaDeep`, a nonempty node path's call and reconstruction, and the empty node path's two lines.
- Source lines: "The call and each reconstruction line get the call statement's line comment." What the goldens and the lifted documents hold.

### 2. review/M3-T4a's check 7 brought (`5244bf6eb`)

- **Reemit4** (review/M4-T4a/tools), `writeBack` from the paragraph alone: through a node, the index texts and the reconstruction from the
  projected written result, no read first; on a node-free path, `writeAt` down to the last parent (M4's), the stored value the projected
  written result as it is, converted back to the path's declared final type in one further pair where the local's view differs; a bare
  root `let R := <the converted replacement>` (an assignment line, no pair). The read of such a local at its node-free path in another view
  still has no spelling and stays an exception (O1). The reading `f1NoReread` is the text now and leaves; four readings the text rules out
  come in: `-Dalt=f2Reread` (F1's text: the full read of the path again before a write-back through a node, its result unused),
  `f2RereadNumbers` (that read's numbers reserved, no line), `f2LeafReread` (the product before `1df073a30`: a node-free path to a class of
  a closed tree read again in full, unused, before M4's write-back) and `f2ProjParens` (the projected written result stored with a further
  pair). `treeClass` now stops at a class with no record in the document (a library class on a superclass chain is no node): planting
  `f2LeafReread` first made Reemit4 throw on review/M4's `Accepts` (javac, ecj), a crash and not the reading, which turned the gate's pick
  red for the wrong reason; with the guard all 2030 branch goldens are the same under each f2 reading, and with none.
- **documents/m6n**: `Example3.ir.json` by hand (`src/examples.py`) over "After a call"'s trees as the text writes them (S with A then B, A
  with `x : int`, HA with `a : A`, HH with `h : HA`, HS with `s : S`; `r.Use` with incA, setS, viaNode, viaField, viaVariantField,
  viaDeep; valid by `achates validate-ir`, every method accepted); `src/Paths.java` gains incA, setS, viaField, viaVariantField, viaDeep
  (`a.x` read after the call) and setBoth/viaBoth (two written arguments in callee order, a node path's reconstruction then a node-free
  write-back), lifted again with javac (17 entries); `src/PathsK.kt` gains `passNulVar` (E2's guard around a node-free write-back whose
  written result is projected back), lifted again with kotlinc (5 entries).
- **run.sh**, check 7: (h) seven documents (`m6 documents 7, reemit4 same 7, ...`); (i) `Flow paths` over the four Example documents: the
  paragraph's twenty-six example lines (`path examples 26, product writes 26, reemit4 writes 26`), the five-line `viaDeep` block, the
  three-line `viaField` and `viaVariantField` blocks and the two-line call blocks runs in Reemit4 as in the product; (j) the twelve
  readings each differ on `Paths`; (f) each on exactly the goldens with a marked record that hold its part, by the product's `Funs`: Reread
  and RereadNumbers a reconstruction from a written result `wbK`, ProjParens a `putfield` of a projected `wbK`, LeafReread a `putfield` of
  `wbK` into a field typed by a class of a closed tree (`tools/holds4e.py`, the field's type from the `Types.lean` beside it); (k) the
  sentence of the read again pinned absent, and nine sentences of "After a call" and "Source lines" pinned present (each checked: 0 times
  in the text before `1df073a30`); `--deep` writes the five Example documents and lifts the two again. READMEs of both sets say so.

### 3. Each reading planted as the text (`build/rv4e-f2/plantf1.sh`: a copy of review/{M2-T1a,M1-S1,M2-T6a,M4-T4a,M3-T4a} with `alt()` true for the reading, the set run from the copy)

| Reading | Branch (`5244bf6eb`) | Scratch activation (`build/rv4e-act3`) |
|---|---|---|
| f2Reread | red: (h), (i) | red: gate pick (500), (f) in full, (h), (i), six (f) readings |
| f2RereadNumbers | red: (h), (i) | red: gate pick, (f) in full, (h), (i), six (f) readings |
| f2LeafReread | red: (h), (i) | red: (h), (i) |
| f2ProjParens | red: (h), (i) | red: (h), (i) |
| f1Binder | red: (h), (i) | red: (f) in full, (h), (i), three (f) readings |
| f1Order | red: (h), (i) | red: gate pick, (f) in full, (h), (i), eight (f) readings |
| f1Numbering | red: (h), (i) | red: gate pick, (f) in full, (h), (i), eight (f) readings |
| f1ArmsInline | red: (h), (i) | red: (f) in full, (h), (i), three (f) readings |
| f1ArmsNpe | red: (h), (i) | red: (f) in full, (h), (i), three (f) readings |
| f1EmptyParens | red: (h), (i) | red: gate pick, (f) in full, (h), (i), eight (f) readings |
| f1EmptyMatch | red: (h), (i) | red: gate pick, (f) in full, (h), (i), eight (f) readings |
| f1InjParens | red: (h), (i) | red: gate pick, (f) in full, (h), (i), seven (f) readings |

The copy unplanted is green in both. No golden holds a node-free write-back to a tree class or a projected stored value (the branch's
2030, the activation's 2036), so LeafReread and ProjParens are seen by (h) and (i) alone, on `Example3`, `Paths` and `PathsK`; Reread and
RereadNumbers by (f) on exactly the four goldens that moved (section 4).

### 4. Each set alone, on the branch and on a new scratch activation

As the last step's (`build/rv4e-f2/sweep.sh`: a plain set `bash run.sh .` from the root, a `cli loaded` set through
`scripts/review-loaded-run.sh` with a fresh memo, both worlds); CPU is user + system seconds, untimed (no cap applied). The scratch
activation (`build/rv4e-act3/`, `build/rv4e-f2/mkact.sh`) was made as the last step's, from the head `5244bf6eb`: `git archive HEAD`,
STATUS.md with a Done line for M6-T4e and the one waiting line `tests/fixtures/review/M6-T4e/` removed, a one-commit repository
(`87c8d15c`), `lean/.lake` copied, `installDist` (W72.0 s), `fixtures build --out=build/fixtures` (2131 built, 0 errors), `fixtures golden
--update` (2044 documents, 10515 modules, 42 changed), `evidence --all --update` (12920 judged, 12920 pass, 87 stops) and `evidence --all`
again (2036 results equal, 0 differ). Its `tests/fixtures/expected` against the last step's activation (`build/rv4e-act2`): four files,
the `Funs.lean` of `ecj` and `javac` Round4eJ, `kotlinc` Boundary4e and `kotlinc` Round4e, each the read again after a call gone and the
later `view` numbers moved down (Boundary4e `bump` line 64, Round4eJ `viaArr` line 128, Round4e's nine), nothing else; against the
branch's, the 12 entries under `*/review/M6-T4e`. The sets that compile Reemit4 are review/M3-T4a, M4-T4a, M4-T4b, M5-T1c and M6-T1c;
M1-S1, M4-T2a and M6-T4e as the step names them, M3-T11 as last time.

| Set | Branch (`5244bf6eb`): rc, W s, CPU s | Scratch activation: rc, W s, CPU s |
|---|---|---|
| review/M3-T4a | 0, 36.2, 44.4 | 0, 39.2, 47.5 (check 7: 500 picked same; (f) 14 same, 13 with a typed tree) |
| review/M3-T4a `--deep` | 0, 205.2, 327.8 (2030 goldens same) | 0, 207.8, 333.3 (2036 goldens same) |
| review/M1-S1 | 0, 24.4, 28.4 (199 judged, 0 failures) | 0, 24.5, 28.5 (200 judged, 0 failures) |
| review/M4-T2a (both worlds) | 0, 48.0, 56.3 (whole C19.4, trace C16.7; 141 ok each) | 0, 47.6, 55.9 (whole C19.0, trace C16.7; 141 ok each) |
| review/M6-T1c | 0, 21.3, 30.0 (61 checks) | 0, 22.5, 31.1 (65 checks) |
| review/M4-T4a | 0, 18.6, 29.1 | 0, 18.6, 29.1 |
| review/M6-T4e | 0, 32.6, 48.3 (6 ok) | 0, 32.7, 48.3 (6 ok) |
| review/M4-T4b | 0, 36.4, 43.9 | 0, 36.0, 43.5 |
| review/M5-T1c | 0, 16.6, 21.7 | 0, 16.7, 21.7 |
| review/M3-T11 | 0, 14.7, 16.8 | 0, 14.7, 16.8 |

Loads 0.5 to 1.9 on the branch; 1.3 to 5.3 on the activation (5.3 at the start of its plain M3-T4a run, after the activation's evidence).

### 5. What I tried that did not break it

- Reemit4 against the product on every golden of both worlds, on documents/m6n's seven, and on probes past them (`build/rv4e-f2/p1`, javac
  `-g:none`: the three examples, a node path, two written arguments, bare roots with and without the projection; `p3`, joins of one path):
  equal everywhere. The text's own `viaDeep` numbering ("reading the latter uses `fld1` for its parent") is javac's and the hand
  document's alike.
- A node path's index text after the call (`callRow`, `(_root_.Java.iand p1 1#32)`) evaluated again, not taken from the argument read:
  the same text, as the paragraph says.
- Two written arguments in callee order, a node path's reconstruction then a node-free write-back (`viaBoth`): the second's M4 lines
  follow the first's reconstruction; E2's guard around a projected node-free write-back (`passNulVar`): the guard holds the `putfield`
  and the rebind, as for other write-backs.
- Each other reading (section 3): none passes.

### 6. Observations (wording; no verdict effect)

- O1: The conversion "back to that type" (a local whose view differs from its node-free path's declared final type) and the empty path's
  "converted replacement" are reached by no lifted document: the lifter types such a local by its value, `A` (javac `-g:none`, javac
  `-g` with `S s = h.a`, kotlinc's `val s: S = h.a` with its local variable table: `build/rv4e-f2/p4`), and a join of two paths is
  `AMBIGUOUS_PATH` (`p5`). A hand document reaches them (`build/rv4e-f2/p2/Wide`: `wide`, `wideRoot`, `wideDeep`, valid and accepted),
  but needs the read of that local at its node-free path in its view, which no sentence gives (Reemit4 stops there, as since F1's step:
  "a view of another tree class at a node-free path's end"); the product writes that read as the conversion with one pair as the call
  argument, `setS ((match fld2 with … ) : _root_.Option _root_.r.S.«#T»)`, where "Boundary injection arguments" gives an injection used as
  a call argument one further pair. Its write-backs are as the new sentences say (`putfield … (((match wb1 … : Option A)))`, `let «#P0» :=
  ((match wb1 …) : Option A)`). Not a finding, as the read's earlier exceptions were not: no lifter writes the shape. If documents by hand
  are to reach it, the read wants a sentence.
- O2: "as in the earlier concrete reconstruction" names no paragraph; read as M4's ancestor stores, whose `(_root_.Option.some objK)` is an
  application argument in its pair.
- O3: "this conversion takes the further argument pair" comes right before "An empty path simply rebinds its root to the converted
  replacement"; the rebind is read as an assignment line (no pair, as "Inline spelling"'s), which is what the product writes. Only a hand
  document reaches it (O1).

## Round 2 (reviewer, 2026-10-23, lane S2 (cores 16–19); nothing timed): APPROVED

**Precondition met.** The request is committed (`e2b8a5f0d`) with first line `status: requested`. The branch's last lane-T gate, one
foreground `make gate` on `baf5cb098`, is recorded green (`docs/notes/m6-t4e-round2-gate.md`: exit 0, `total ok`, all 162 check rows and
139 review sets ok, no cap failure, cancellation, wall-limit end or rerun); the one commit after it, `e2b8a5f0d`, holds records only
(STATUS.md, the gate's notes, this file). Head at the start `e2b8a5f0d`, clean. Lane S2 (nproc 4); no gate, no timed set. The root Gradle
command (decision 'M4-S3', item 11) ran once in the foreground before the commit: exit 0, no MutationNativeTraceTest stop (its wall time
was not taken: the timing wrapper called `bc`, which the container lacks). Scratch (not committed): `build/rv4e-r2/`.

**Scope.** Only what changed since round 1's approval (`1942372ed..baf5cb098`): docs/naming.md's text for F1 (`65de28342`) and F2
(`1df073a30`), the emitter's `Translator.writeBack` (`1df073a30`, the one product change), and my sets' steps (`e9023dc20`, `1c6669d51`,
`5244bf6eb`). In that range no golden, fixture verdict, file under `docs/promise/`, `lean/` or `conformance/` changes (`git diff --stat`
empty), and no assumption word is new.

**The property.** After a call, each written argument's path is rebuilt from the callee's written result alone, projected back to the
caller local's checked view, with the effect the JVM's in-place write has: through a node, the index expressions evaluated again and a
reconstruction that keeps every ancestor's variant; on a node-free path, M4's write-back from the last parent (docs/naming.md "After a
call"; docs/ownership.md 5, "Calls"). And docs/naming.md "Paths through boundary nodes", "Boundary injection arguments", "After a call"
and "Source lines" give every byte of these lines, so a second emitter written from them (review/M4-T4a's `Reemit4`, review/M3-T4a's
check 7) gives the product's `Funs`, and each other reading of a sentence is seen.

### 1. F1 and F2, read against their statements

- **F1** ("Sets after the dry run", section 4). (a) The sum-path expression has its lines: the read and reconstruction forms, the helper
  declaration with its parenthesized types, one physical line with `; ` after each helper, finishing order for the declarations and entry
  order for the numbers, `_` for a read's incompatible helper with its number reserved, the node body with its NPE arm and an arm per
  constructor (an incompatible one through its helper), the field and array steps, the empty suffix both ways (identity, conversion with
  the further pair, no match of the old argument), each with an example. (b) "Boundary injection arguments": the further pair as `.ok`'s
  sole argument, a call argument and a field store's value, none around a tuple component, `((none : T))` for a crossing null, with
  examples. (c) The read before a write-back took the statement's second option: first a sentence (`65de28342`), then the emitter leaves
  it out (`1df073a30`): "There is no separate full read of the argument's path after the call." Four goldens move at the activation
  (Boundary4e `bump`, Round4eJ `viaArr` under javac and ECJ, Round4e's nine lines), none on the branch, where review/M6-T4e waits: the
  statement's "goldens move: the dry run's (b) again", for triage's second dry run.
- **F2** ("F1 after the text repair", section 4). (a) The emitter leaves the read out: "For a node-free path, M4's write-back reads only
  down to the last parent, even when the caller local is a class of a closed tree" (no golden held the shape). (b) "The projected written
  result used as the last `putfield` or `aastore` value is its complete typed expression above, **without a further pair**", with
  `viaVariantField` and `viaDeep` as examples.
- **The emitter's diff, read against the paragraph.** Through a node, `descent` plus `ascendReference` become the index texts and one
  `writePath`, with the view (`heap.typeOf(local)`), root, index texts and written value that `ascendReference` used, so the only change is
  the read's line and the numbers it reserved. On a node-free path, the descent of the whole path for a local of a closed tree's class is
  gone; the stored value is the projected result as it is, converted back (with the pair) only where the local's type differs from the
  slot's declared type, which only hand IR reaches (O1 of the last step); a bare root is rebound to the converted value.

Both are repaired as stated.

### 2. Attacks by construction (nothing filed: no find)

Three probe programs aimed at the write-back paths the diff changed (`build/rv4e-r2/p1`, `p2` (javac) and `k1` (the install's kotlinc)),
each lifted with `--closure`, checked and emitted. On each, the product's `Funs` and Reemit4's from the text are the same byte for byte,
and every accepted method ran on both runners (`achates jvm-run` and `achates run`) on edge values: **178 lines over 20 methods, 178 the
same** (results, post-states, `ArrayIndexOutOfBoundsException`, `NullPointerException`, `ArithmeticException`):

- a JDK model's written array through a node: `Arrays.fill` of A's and of B's equally named `w`; `System.arraycopy`'s destination (a short
  source, a null source, empty and null rows);
- a constructor that writes an argument read through a node (`new K(a)`: the new object's write-back first, then the reconstruction);
- two written arguments of one root, a node-free path then a node path and the reverse (`setAS(h.a, h.s)`, `setSA(h.s, h.a)`), and one
  level deeper (`deepBoth`, whose node-free write-back reads its last parent after the first's reconstruction);
- a division or a remainder in a node path's index at a write-back (`divRow`, `remRow`, `nested` with `w3[i / j][j / i]`, a division in an
  index and in a scalar argument of the same call), with `j = 0`, `MIN_VALUE / -1`, negative and out-of-range indices: each index is
  evaluated again after the call (a new `qK` step), as "evaluate its index-expression steps in path order, then emit the reconstruction"
  says;
- a write-back through a node on each turn of a loop (`MAX_VALUE` overflow);
- kotlinc: E2's guard around a node path's write-back (`nulVar`, and `nulArr` with a null array in the variant), a JDK fill through a
  narrowed node, a nullable variant field passed to a node parameter and to a nullable variant parameter (`passA`: the projected value
  without a further pair inside E2's guard), `bothAS`, and a node root written twice (`twice`).

Arrays of class types (`A[]`, `S[]`) stay `UNSUPPORTED_TYPE` (`elemVar`, `elemNode`, `divIdx`), so the text's "`aastore`" value of a
projected result, and a node at an element, are reached by no lifted document (as O1 of the last step).

### 3. A gap in check 7 brought (review/M3-T4a and review/M4-T4a)

No document of check 7 held a write-back through a node whose index is evaluated with a step: `callRow`'s `i & 1` reads the same whether
the index is evaluated again or the argument read's text is reused. So a reader that took the argument read's index texts after the call
was seen nowhere, and the sentence "For a path containing a node, evaluate its index-expression steps in path order, then emit the
reconstruction ..." (pinned in (k)) decided no byte. Brought, nothing loosened:

- `documents/m6n/src/Paths.java` gains `divRow` (a division in the index of a row passed to a callee that writes it), `fillRow` (a
  remainder's index, the row written by `Arrays.fill`), `copyRow` (`System.arraycopy`'s destination through a node) and `ctorNode` (a
  constructor writing its argument read through a node); `Paths.ir.json` lifted again with javac (21 entries, all accepted).
- `Reemit4` gains the reading `-Dalt=f2IndexReuse` (the argument read's index texts reused after the call; `MethodEmitter.readIx`, kept for
  that reading only). The plain reading is unchanged: Reemit4 equals the product on every golden of the branch (2030) and of the scratch
  activation (2036), in full.
- `run.sh`: the reading joins `F1_ALTS` ((j) on `Paths`; (f) on the goldens with a marked record that hold its part,
  `tools/holds4e.py --index`: a division's or a remainder's step right before a reconstruction from `wbK`, or inside E2's guard). No golden
  of either world holds it (0 of 2030 and 0 of 2036), so (f) wants it to change none. The READMEs of both sets say so.
- Planted as the text (a copy of review/{M2-T1a,M1-S1,M2-T6a,M4-T4a,M3-T4a} with `alt()` true for it, `build/rv4e-r2/plantf1.sh`): red
  at (h) on the branch and on the activation; the copy unplanted is green.

### 4. Each set alone, on the branch and on the scratch activation

`build/rv4e-f2/sweep.sh` (a plain set `bash run.sh .` with the gate's short JVM flags); CPU is user + system seconds, untimed (no cap
applied). The scratch activation is `build/rv4e-act3` (the last step's, from `5244bf6eb`: STATUS.md with a Done line and the waiting line
gone; only records changed on the branch since), with the two sets' changed files copied in.

| Set | Branch: rc, W s, CPU s | Scratch activation: rc, W s, CPU s |
|---|---|---|
| review/M3-T4a | 0, 36.7, 44.9 | 0, 40.1, 48.4 (check 7: 500 picked same; (f) 14 same) |
| review/M3-T4a `--deep` | 0, 206.4, 329.8 (2030 goldens same in full; `Paths` the lifter's, 21 entries) | 0, 208.9, 333.5 (2036 goldens same in full) |
| review/M4-T4a | 0, 18.8, 29.9 | 0, 19.1, 30.0 |
| review/M4-T4b | 0, 36.4, 43.9 | 0, 36.3, 43.9 |
| review/M5-T1c | 0, 16.6, 21.7 | 0, 16.7, 21.8 |
| review/M6-T1c | 0, 21.3, 29.9 | 0, 22.5, 31.1 |
| review/M6-T4e | 0, 20.1, 26.4 (6 ok; its four files wait, judged `--with-waiting`) | 0, 20.0, 26.4 (6 ok: evidence 11/20/54/20) |

These are the sets that compile Reemit4 or read `documents/m6n`, plus review/M6-T4e. Loads 0.7 to 2.9.

### 5. Observations (no verdict effect)

- O1 (round 2; outside round 2's limit, there at round 1): `docs/ir-spec.md` 7.3's table still has the row "A node parameter (`this`
  included), result or field | Checker's `UNSUPPORTED_TYPE:<descriptor>` by ownership 3.1 | Promise v2 has no comparison row for this
  declared JVM type". docs/ownership.md 3.1 ("The boundary (promise v4)"), promise v4's node row and the product now accept these. The
  row came with M6-T4c's text (`13e5cef34`), and M6-T4e changes no line of ir-spec. The row a few lines below already qualifies itself
  ("A call selecting a method declared on a node before v4"). No set pins the row, and no verdict moves. For builder-trusted (or the
  person): the row qualified the same way ("before v4"), or removed, with M6-T4e's text.
- The step before round 1's, round 1's and the last two steps' observations stand.

**Verdict: APPROVED.** F1 and F2 are repaired as stated. Every probe aimed at the changed write-backs gives the product's bytes from the
text and the JVM's values. No filed fixture fails on the branch, no golden changed without a stated reason (the four activation `Funs`
moves are F1 (c)'s and F2 (a)'s, named above), `docs/promise/**` is untouched and no assumption word is new. Next: triage's second dry
run, then group B's activation (plan/M6-tasks.md, M6-T4e).

## Round 3 (reviewer, 2026-10-23, lane S2 (cores 16–19); nothing timed): APPROVED

**Precondition met.** The request is committed (`aeb3ec805`) with first line `status: requested`. The branch's last lane-T gate, one
foreground `make gate` on `1d58cb370`, is recorded green (`docs/notes/m6-t4e-round3-gate.md`: exit 0, `total ok`, all 162 check rows and
139 review sets ok, no cap failure, cancellation, wall-limit end or rerun; its `preflight.json` names the head `1d58cb37…`); the one
commit after it, `aeb3ec805`, holds records only (STATUS.md, the gate's notes, this file). Head at the start `aeb3ec805`, clean. Lane S2
(nproc 4); no gate, no timed set. The root Gradle command (decision 'M4-S3', item 11) ran once in the foreground before the commit:
exit 0, W4.1 s, no MutationNativeTraceTest stop. Scratch (not committed): `build/rv4e-r3/`.

**Scope.** Only what followed round 2's approval (`aafa0835d..aeb3ec805`): triage's dry run 2 (`b44fddbcd`, records), group B's
activation (`70b2914af`: STATUS.md's Done line, the waiting line removed, and 48 new files under
`tests/fixtures/expected/{ir,manifest,lean,evidence}/*/review/M6-T4e/`), the rule-5 audit (`1d58cb370`) and the records (`aeb3ec805`).
In that range no product code, text, file under `docs/promise/`, fixture or existing golden changes (`git diff --name-only` over
`frontend lean docs/{naming,ownership,value-format,ir-spec}.md docs/promise plan tests/fixtures/review` is empty), and no assumption
word is new.

**The property.** The activation makes review/M6-T4e's six fixture-and-compiler units active, and what it commits is what the approved
product writes and the approved texts give: the IR and the manifests (`closed_world` by the named-class closure), the Lean packages (a
node's format with its exact variant, paths through boundary nodes, boundary injections, F1's and F2's write-backs) and evidence
results in which the model and the JVM agree on every accepted part; no other golden or stored result moves, and STATUS.md loses only
group B's waiting line (plan/M6-tasks.md, rule 2 and "Waiting fixtures"; docs/value-format.md 15; docs/naming.md, "Node boundaries
(promise v4)" to "After a call"; docs/ownership.md 3.1, 4, 5 and 8; docs/fixture-format.md 9.1).

### 1. Earlier findings

F1 and F2 (repaired as stated, round 2): no product or text line has changed since. The six committed packages are byte for byte those
of my scratch activation `build/rv4e-act3` (from `5244bf6eb`, after F2's emitter repair), on which review/M3-T4a `--deep` found Reemit4
equal to the product on all 2,036 goldens in full (round 2, section 4). So the four `Funs.lean` moves of the activation (Boundary4e
`bump`, Round4eJ `viaArr` under javac and ECJ, Round4e) are the ones round 2 named for F1 (c) and F2 (a).

### 2. The activation, read

- **The 48 files** equal `build/rv4e-act3`'s, 48 of 48 (6 IR documents, 6 manifests, 30 Lean modules, 6 evidence results). `achates lean`
  on each committed IR document with its committed manifest writes the five committed modules again: 30 of 30 the same. The
  differential's own packages (`build/fixtures-lean/<compiler>/review/M6-T4e/`) hold the same modules.
- **Their readers** in the gate on `1d58cb370` (all ok): review/M4-T2a's `goldens4.py` (two readings of `closed_world` and the reasons
  on every manifest golden, Round4eJ#callOne's flow plants now on its golden), review/M6-T1c (the four node-flag plants, which waited for
  Round4e's golden), review/M3-T4a's check 7 (Reemit4), review/M1-S1 (`closedTreeTest`), and the set itself (`evidence` now also wants
  the stored results equal: "1 equal to tests/fixtures/expected/evidence" per file).
- **STATUS.md.** Of the 7,677 lines at `aafa0835d`, exactly one is absent at the head: the waiting line `tests/fixtures/review/M6-T4e/`
  (the section keeps its two comment lines). The task's earlier lines moved, unchanged, under "Earlier branch validation"; the two
  `- M6-T4e ·` lines under "Done this milestone" are the activation's and the gate's, both done states.
- **Records.** Dry run 2 (105 of 105 parts; the four `Funs` differences from dry run 1 are the approved omitted reads) and the
  activation's run record agree with the tree, except a count (O4).

### 3. Attacks by construction

**(a) The exact-variant codec of the committed packages, by hand.** The committed Round4e package (`achates lean`'s output, the golden
modules, `lake build`) driven through its executable directly (`<exe> <method id>`, the protocol of `lean/AchatesExec/Bridge/Serve.lean`,
so that `achates run`'s check of each line by the Java codec does not stand in front of the bridge) and `achates jvm-run` on the same
lines, each line alone (`build/rv4e-r3/probe/two.sh`): **80 lines** on `setS`, `setX`, `mixT`, `viaNode`, `nested`, `idV` and `dag`.
They cover section 15's six steps in order:
- `null`; a value that is no object (`7`, `[]`) `type-mismatch`;
- `{}` `missing-member`; two members `unknown-member`;
- the node's own name, an intermediate node (`M`, `VM`), a variant of another tree (`TC` in `S`, `YB` in `Z`), the untagged fields
  (`{"x":7,"w":[1,2]}`), a slash, a trailing space and the empty name: `unknown-member`, found before the payload (`{"review4er.S":7}`);
- a payload `null` or an array: `type-mismatch`;
- the variant's object: unknown and missing fields, then the values, with the path through the classes
  (`args[0].s.review4er.QB.t`, `args[0].review4er.C.t.review4er.TC.n`);
- the variant chosen before its payload is read: `QB` with a tagged node at `t`, and `QA` with an array at `t`, are each
  `type-mismatch` by their own variant's field;
- JSON escapes in the class (`review4er.\u0041`, `review4er\u002eA`) are read as the class, and a class member twice is
  `duplicate-member`, also when the second spelling is an escape;
- 40 levels of junk inside a node's value are `syntax` before anything else;
- a variant-typed parameter refuses a class member (`viaNode`), and Kotlin's `N$NA` and `N$NO` are the classes (`N.NA` and `NA` are
  refused);
- edge values through two node levels, and exact classes in results (`idV`) and post-states.

Every line gives the same outcome or the same error id on both readers. The messages differ in wording, which section 9 does not
compare (O3).

**(b) The differential's reach: a gap in my own set, brought.** Each accepted part's differential, run alone into its own store
(`achates diff --method`; `build/rv4e-r3/cov.sh`, `cov.out`), with the variants of its stored rows tabulated: 70 methods (86 results
with javac and ECJ). Some paths of the set's parts are never run, so their evidence passes without them:
- `deep`: `C` under `G.h.s` needs a fourth level, so docs/fixture-format.md 9.1's depth 3 skips it. Every one of the 81 rows returns
  `-1`, and the write through two node levels never runs.
- `dag`: `YA` never holds `ZV`, so all 81 rows return 0, and `t.b.k` is never written.
- `callTake`: `HW2.p` and `HW2.q` take the field seeds s and s + 1 over two variants, so they are never both `WC`. All 143 rows return
  `-1`, and `W#take`'s write of both nodes never runs.
- `nulField`: the nullable `HN.s` is never `A`, so `s.x` is never read.
- An inner node's second variant never comes under its parent's: `C(TC)` only in `setS`, `viaField` and `twice`; `QA(TC2)` only in
  `mixT` and `asq`; `JC(JTC)` only in `deepM`.

This is not a defect of the task. 9.1 and value-format 15 give the builder exactly this (depth 3, and a node field's variant from "its
field seed (the root seed plus the field's declaration index)"), and no text asks a part's inputs to reach its paths: the fixture
checklist's (a) is a sharing witness's. The texts' wording is O2.

By hand on all three runs (`achates jvm-run`, the executable, `achates run`; `build/rv4e-r3/probe/h-*.txt`), 56 lines on those paths
give the same outcome, and so do the 49 inside the manifests' words (a null node field only where it is `nullable`). Those include
`deep`'s `n + 5` with overflow, `dag`'s `k + 1`, `callTake` with both `WC` across edge pairs (the sum and the reset of `q`), `nulField`'s
`A` with edge values, and `JC(JTE)` under javac and ECJ.

**Filed** (`tests/fixtures/review/M6-T4e/`, no fixture marker: a helper and its pins, so no golden moves):
- `tools/paths4e.py` and `expected/paths4e.tsv`, check 3 of `run.sh`. There are 49 hand lines over 9 methods (a fixed list, R9), each
  with the JVM's outcome pinned.
- The gate portion runs the differential's own package: the one of `build/fixtures-lean` whose five modules equal the golden Lean,
  which check 2's `evidence` builds; `run.sh` now unsets `ACHATES_CACHE_BELOW` so that it does. Each output line must equal its pin byte
  for byte.
- One plant: `deep`'s inner `TC` made `TE` must not give the pin.
- `run.sh --deep` (new) runs `achates jvm-run` again against the pins.

The README says what was found. The set alone on the branch: **17 ok, 0 failed**, W20.1 s, CPU 26.9 s (user 24.4 + system 2.5;
round 1's was 26.8), load 0.39; `--deep`: 26 ok, W44.6 s, CPU 54.6 s. Planted by hand, each reported FAIL:
- a pin's outcome changed;
- a row dropped (48 of 49);
- a pin's variant changed (the model then refuses the line, `unknown-member`);
- a root with no differential package.

`fixtures lint` still reads four fixture files in the set.

### 4. What else was tried (not filed)

- Null node fields outside `nonnull` (`deep`'s `C(t: null)`, `dag`'s `ZV(b: null)`, `callTake`'s null `q`): both runners throw
  `NullPointerException`. These inputs are outside the manifest's words, so they are not pinned.
- No other review set writes `build/fixtures-lean/*/review/M6-T4e`: M4-T3b's cited files are M3's and M4's. So check 3 has no writer
  running beside it in the gate.
- The memo key of the set is the tracked checkout without the left-out paths. The new files name no left-out path and no set that the
  old ones did not already name.

### 5. Observations (no verdict effect)

- **O2** (round 3; outside round 3's range: the builder step's text and `ObjectInputs`, before round 1). docs/fixture-format.md 9.1 says
  "so successive seeds build every variant in turn". That holds for a root. It fails for a node field under a variant that the seed
  picks: the field's seed is the root's plus its index, so its variant is a function of the parent's choice. For example, `C` is
  s ≡ 2 (mod 4), so `T`'s s mod 2 is 0 and the field is `TC`; `HW2.p` and `HW2.q` always differ; `HN.s` is never `A`. Depth 3 also skips
  a node variant with a node field under two holders (`deep`'s `C`). A `diff+monitor` part's evidence then does not run those paths
  (section 3 (b)). For the builder, if wanted: a field seed independent of the parent's choice (the root seed divided by the parent
  node's variant count, plus the index, or a mixed seed), and a sentence that a variant needing a fourth level is skipped, which a
  fixture's `gen` hook reaches. Until then, review sets carry hand lines (check 3).
- **O3** (outside the range: `lean/AchatesExec/Bridge/Json.lean`, round 1's). The bridge's message at section 15's step 5 names
  `args[0]`, not the path through the class: `type-mismatch: args[0] is not a non-null variant object`, where the Java codec says
  `args[0].review4er.A is not a JSON object`. Section 15 says "A message names the path through the class". The ids are equal, and
  section 9 compares ids only. (The bridge's `range` messages name no path either, since before M6.)
- **O4.** Triage's activation record (`docs/runs/M6.md`, "M6-T4e — activation": "12 new files"; and the commit's title, "12 golden and
  evidence files") counts 12. The commit adds 48 files, as the request says.
- Round 2's O1 (docs/ir-spec.md 7.3's stale node row) and the earlier rounds' and steps' observations stand.

**Verdict: APPROVED.** The activation commits what the approved product writes and the approved texts give. The exact-variant codec
holds on both readers by hand. Every path that the default builder leaves unrun gives the JVM's values (now check 3). No filed fixture
or check fails on the branch, and no golden changed without a stated reason: the 48 new files are the activation's, and no existing
golden moved. `docs/promise/**` is untouched and no assumption word is new. The task is trusted: its affected deep follows this
approval, on lane T.
