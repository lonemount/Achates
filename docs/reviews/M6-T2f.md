status: approved

diff: main...M6-T2f

Requested phase: **round 3**, limited to the activation and what followed
round 2's approval. Scoped diff: **`0571a7ce9..d627602ea`**, plus the
records-only handoff containing this request. This includes the reviewer's
merge of main (`6cd39216f`, main `bb2d3a90b`; merge record `8e6f36bfa`),
triage's dry run `a0b48c58a`, activation `8aedf080f`, and the separate
rule-5 audit `d627602ea`. No new merge was needed today: merge-tree names
no conflict, and `git merge main` reports `Already up to date.`

**Gate counts as green under CLAUDE.md: budget-only failure; every check
finished and passed.** One foreground `make gate` on
**`d627602eaca77866d4af61ce794db72c620c51f6`**, 2026-10-23,
05:13:41Z–05:27:34Z, **exit 2**, raw `total FAILED, over budget`.
All **159 check rows / 136 review sets ok** (113 fresh sets, 23 memoized;
23 other rows). W830.2/1800 s, C2590.1/f1.00 = judged **2590.1/2400 CPU s**,
Q4/1. No set over cap, failed check, cancellation, wall-limit end or rerun.
The unchanged **review/M6-T2f: 78 ok, 0 failed**, W22.9 s,
C20.7/f1.17 = judged17.6/60 CPU s. All four brought K-dependent sets pass;
review/M6-T6, with both sides of the main merge, is **41 ok, 0 failed**.
Full table, command outputs, exact times, probe and host readings:
[m6-t2f-lane-t-round3-gate.md](../notes/m6-t2f-lane-t-round3-gate.md).

**Activation to review.** No U+K source fixture exists. Triage removed
only `review/M6-T2f/`'s waiting line and wrote its activation Done line.
Fixtures build: 2,125, zero errors; golden update: 2,038 IR/manifests and
10,485 Lean modules, zero changed; evidence update: 12,815/12,815 pass;
subsequent `evidence --all`: green, all 2,030 stored results equal.
The activation and these records are committed in `8aedf080f`. Its dry
run, committed in `a0b48c58a`, had all 136 reviewer sets green alone,
none over cap, and all seven affected modules' deepTest green.
The gate after activation again confirms every golden equal,
14,535/14,535 differential methods passing (2,862,349 rows, zero
mismatches/timeouts/crashes), 12,815 evidence passes, 2,030 stored
results equal and all 139 conformance operations passing.

**Rules implemented:** PLAN §§3.1, 6.1–6.3 and 8; IR §§2.6, 3.2.3
rule 7 / L19(d), 7.1, 7.2 (E2, KU2 and KU5's K activation), and 10g;
ownership §§5.2–5.3; naming's "Unsigned boundaries and external rows".
The approved promise's soundness §5 and platform assumptions supply
the K-row premise. No promise, assumption vocabulary or comparison
changes. This session adds validation and review records only.

**Earlier steps retained.** The reviewer step before round 1
(`0d41ff4e8`, `e421b2750`, `cdd79e9d6`), round 1's rejection
(`b2ae9a549`), F1's repair (`ecb9dbc9d`), round 2's approval
(`0571a7ce9`), the reviewer-owned merge and its both-sides resolution,
and triage's dry-run/activation records remain unchanged. Their requests,
verdicts, observations, sets and gates are kept below. Round 3 addresses
the scoped delta above. Round 1's O1/O2 and the activation's reading of
the earlier row-table observation remain for the reviewer.

**Done for the builder; round 3 next.** STATUS has the result and full
gate table under "M6-T2f · gate green on lane T after the activation;
round 3 next" in Done this milestone. Item 11 and the audit's normal
hook T0 passed. The final foreground item-11 command passed after the
STATUS edit (exit 0, W0.663 s, no native-trace stop); the normal hook's
make t0 decides the handoff commit. No push.

## Round 3 (reviewer, 2026-10-23, lane S2 (cores 16–19); nothing timed): APPROVED, no finding

**Precondition met.** The request is committed with first line `status: requested` (`c76825bf5`, the branch's head when this round
began; tree clean). It records the branch's last lane-T gate, on `d627602ea` after the activation (`8aedf080f`) and the rule-5 audit,
as green by CLAUDE.md's budget-only rule. Its archived log and table agree: exit 2, `total FAILED, over budget`, wall 830.2 s
against the 1800 s limit, all 159 rows and 136 sets ok, none over its cap, nothing ended by the limit, no rerun. review/M6-T2f is
78 ok there, and review/M6-T2a, M6-T2c, M6-T5 and M6-T6 (41 ok) pass too. `c76825bf5` adds records only: `git diff d627602ea
c76825bf5` outside STATUS.md, this file, `docs/notes` and `docs/runs` is empty. Main is `bb2d3a90b`, the merge base. The foreground
item-11 command passed first (exit 0, up to date), so the probes read this branch's install. No MutationNativeTraceTest stop.

**Scope and property.** The round covers `0571a7ce9..c76825bf5`. The property is round 1's (below). The branch's own product change
is unchanged: `git diff main...HEAD -- frontend lean` is byte for byte round 2's `git diff f25a12756...0571a7ce9 -- frontend lean`
(662 lines). What has changed is the lifter the K rows sit in. The merge `6cd39216f` brought main's M6-T4c: closed trees, L30's
node locals and their injections, L33's delegations, L36's tree narrowings, KS4's library exceptions. The merge does not touch
`Lifter`, `CallRanges`, `Linking`, `World`'s field resolution, `writable` or `platform`, the emitter's sources, the checker, the IR
module, the Kotlin reader or `lean/`. So the property is read again on that lifter: K rows and 3.2.3 over node locals, leaf fields,
tag tests and narrowed reads.

### F1, read again: stays repaired

`CallRanges.inRange`'s `FieldPlace` case at the head is `ecb9dbc9d`'s, which reads only the non-static field of the place's name.
The place's class is still the declaring class from `World.resolveField`. Main's new lifter files (`ClosedTrees`, `Delegations`,
`TreeNarrowings`, `LibraryExceptions`) have no field loop, so round 1's "no other lifter field loop matches by name alone" holds.
Sections 6 and 7 pass in the gate. Run alone on the head with `--deep`, the whole set is **88 ok, 0 failed** (W124 s), as it was in
round 2 before the merge. Probe 3 below puts F1's static-first twins on the leaves of a closed tree, and the repair holds there too.

### The merge, the dry run, the activation, the audit and the handoff

- **Merge `6cd39216f`.** Its tree equals `git merge-tree --write-tree 0571a7ce9 bb2d3a90b` except review/M6-T6's `README.md`,
  `run.sh` and `tools/reasons6.py`. Besides STATUS.md, which uses `merge=union`, those three are the only files changed on both
  sides. `LANDED` holds all four activations (M6-T1c, M6-T2c, M6-T4c, M6-T2f `c58ee3fd3`). The K-row rule names M6-T2f, and the
  set passes (41 ok). One cosmetic point: the docstring's J-row bullet says twice that M6-T2c is landed, because both sides' text was
  kept. It is no defect.
- **Dry run `a0b48c58a`.** Records only. All 136 sets pass alone (`b-sets-alone.tsv`, rc 0 each), and the seven modules' deepTest
  ends `BUILD SUCCESSFUL`.
- **Activation `8aedf080f`.** It changes STATUS.md and `docs/runs` only. It removes the waiting line `review/M6-T2f/` (M6-T2b,
  M6-T2c, M6-T2f), as M6-S1's comment in "Waiting fixtures" says: "group U's name M6-T2b, M6-T2c (U+K adds M6-T2f) … each removed
  by its group's last activation". M6-T2b and M6-T2c have their lines under "Done this milestone", and M6-T2f has its own. No U+K
  file exists:
  - Every `KtUnsigned*`, `JdkUnsigned*` and `PitUnsignedHelper` row of the catalog is `planned`, and no row is marked "U+K".
  - No file under `tests/fixtures/{java,kotlin,public,expected}` or `conformance/` names one of the seven K ids.
  - review/M6-T2f has no `achates-fixture` marker. `achates fixtures list --json` lists nothing under it, and nothing waits.

  The golden update changed nothing, `evidence --all --update` passes 12,815 of 12,815, and the 2,030 stored results are equal.
- **Rule-5 audit `d627602ea`.** It changes STATUS.md and `docs/notes` only.
- **Handoff `c76825bf5`.** Triage's Done line and the audit's line now sit under builder-trusted's top-level Done line, as
  "Historical activation record: …" and "Historical rule-5 audit …", with their text kept (O4).

### Attacks on the merged lifter (scratch under `build/rv2f-r3/`, not filed: none breaks the property)

Each probe uses the set's own `Probe2f` and `judge2f`. The steps are `achates extract --closure` beside the pinned jar, `check`,
`validate-ir`, `achates lean` with `judge2f lean`, `lake build`, then every accepted model against the JVM under the heap-shape
monitor, on judge2f's boundary inputs.

1. **kotlinc, KS7's first form** (`T3g.kt`). `sealed class Bx` has the leaves `Bb(byte)`, `Bi(int)` and `Bs(short)`, held in
   one-allocation node locals. The shapes:
   - a leaf's B or S field into the UByte or UShort row after kotlinc's cast (rule 7, L36);
   - an I leaf field narrowed by `i2b`/`i2s` (rule 2);
   - UByte and UShort comparisons of two leaves' fields (`Intrinsics.compare`);
   - UInt arithmetic with `Integer.compareUnsigned`, and ULong;
   - K rows in the arms of a tag test after an L30 join, and in a loop that rewrites the node local;
   - a UByte result stored into a new leaf.

   All 11 methods are accepted with 5.2's externals. Each of the 20 K calls is one call of its model, every B/S result is read with
   `ofByte`/`ofShort`, and model = JVM on 1,003 inputs.
2. **Assembler beside those classes** (`A3.asm`).
   - A tag test (`instanceof`, the IR's `test`) as the UByte or UShort argument is `UNKNOWN_EXTERNAL` at the row. 3.2.3 lists no
     `test` ("No other form is in range"), and the document is valid.
   - The same test as UInt's or `compare`'s argument links, and model = JVM.
   - A leaf field read after a guarded narrowing (L36, `narrow`) of an L30 join: in the IR the B field links the UByte row (the place
     names `Bb`), and the I field is `UNKNOWN_EXTERNAL`. The checker then refuses the method with `AMBIGUOUS_PATH`, a read through a
     join of two allocations, exactly as it does without a K row.
3. **F1 on closed-tree leaves** (`Leaf4.asm`, which replaces kotlinc's `Bb` and `Bi` with static-first twins: `static int b; byte b`
   and `static byte i; int i`).
   - The B instance field links: kotlinc's `leafB` and `storeB`, and the assembler's `okB`.
   - The I instance field is `UNKNOWN_EXTERNAL` both at the UByte row and at the program's `idB(B)I`.
   - kotlinc's `i2b`/`i2s` of that I field links.
   - Model = JVM on 90 inputs.
4. **A B parameter's slot reused for a node** (`Reuse5.asm`).
   - The row on the parameter, called before the reuse, links with and without an L30 join on the reused slot (model = JVM,
     170 inputs).
   - A tag test stored into the B parameter's slot takes it out of the B-locals (rule 5: that assignment is outside the list), so
     the call is `UNKNOWN_EXTERNAL`.
5. **Shapes refused before any K rule** (`T3f.kt`).
   - A sealed root with its own byte field is `UNSUPPORTED_TYPE` (a node with a field), so round 2's hiding cases stay IR-only, as
     round 2 said.
   - `val v = if … else …` followed by a leaf field read is `AMBIGUOUS_PATH`.
   - `when` at target 21 is kotlinc's `typeSwitch` (`INVOKEDYNAMIC`).

   None of these is the K rows' doing.

**What did not break it.** On the merged lifter, 3.2.3 reads leaf fields by their declaring class, through L36's cast or narrowing.
A `test` is never a proved B/S argument, and a node's injections never enter the B-locals. The validator agrees with the lifter in
every case above. KS4's library-exception records leave `platform(owner)` as it was: the seven owners are LIBRARY classes read from
the pinned jar, and none of them is an exception. Round 1's and round 2's lists below still hold.

**Observations (not findings).**
- O1 (round 1): `jvm-run` cannot build an object input of a class with a static and an instance field of one name. It stands. KS7's
  first form has no node parameter, so the witnesses above build their leaves themselves.
- O2 (round 1): `docs/notes/kotlin-intrinsics.md` still says "none (task 2; not linked)" in the `compare(II)I` row. That cell is
  stale now that the row links. It is a note, for its owner.
- O3 (M6-T2c's O1, read for K): the reviewer tables keyed by exact id need naming.md's seven K rows when a K caller lands in a
  golden. At this activation no golden holds one, so no table read one. The observation applies when a U+K file is written; those
  catalog rows are `planned`.
- O4: the handoff moved triage's Done line under builder-trusted's top-level line, as M6-T4c's handoff did (its round 4, O2). The
  "Waiting fixtures" rule reads the task's line under "Done this milestone", and M6-T2f still has one.

No new finding, and no fixture filed: **approved.**

**Next:** the affected deep on lane T (the task is trusted), then `ops/finish`.

## Request for round 2 (retained; approved at `0571a7ce9`)

Requested phase: **round 2**, after the gate on lane T. Round 1's F1 is
repaired in **`ecb9dbc9d`**. The committed rejection was `b2ae9a549`;
the operator chose this branch's repair route under the person's standing
answers (`docs/notes/person-standing-answers.md`, `8f20f80f`).

`CallRanges.inRange` now reads only the non-static field of the place's
name, as `ClassSet` and `World.record` already do. This implements IR
3.2.3 rule 7, L19 (d), and KU2's narrow-argument link condition without
changing a rule or the promise. The repair covers both K rows and program
callees. Main still has M4's defect (`927b7e4ee`); it receives the repair
with this branch's merge. Four new lift-module regressions cover both
declaration orders and both call kinds, with the int instance read
refused and the byte instance read linked in each case.

S1 acceptance **PASS**: lift/Kotlin module tests; review/M6-T2f alone,
plain **58 ok / 0 failed** and `--deep` **67 ok / 0 failed**, unedited;
fixtures build (2,118, no errors); every golden equal (2,031 IR/manifests,
10,451 Lean modules, zero changes); R6 (all nine plants ok). The models
match the JVM under the set's heap monitor, including F1's accepted
witness; both planted-error checks still fail as intended. Item 11's
foreground root Gradle command, standalone T0, and the repair commit's
normal hook all passed, with no MutationNativeTraceTest stop. Full
commands, timings, API/spec inspection and output archives:
[m6-t2f-f1-round2.md](../notes/m6-t2f-f1-round2.md).

**Lane-T gate after F1: PASS, exit 0, `total ok`, on `35014d53c`.**
One foreground `make gate` (2026-10-22, 23:01:40Z–23:14:35Z), all
**158 check rows / 135 review sets ok** (111 fresh sets, 24 memoized),
W773.8/1800 s, C2391.1, f1.01, judged **2351.1/2400 CPU s**, Q4/1.
Wall exceeds the 600 s budget only; no set over its cap, failed check,
cancellation, wall-limit end or rerun. The unchanged review/M6-T2f set
passes **58 ok, 0 failed**, including every F1 check (W24.2 s,
C14.7/f1.14 = judged12.8/60 CPU s); all four brought K-dependent sets
pass. Gradle, goldens, differential, evidence, conformance and every
other check pass. No native-trace stop. Main `f25a12756` is already
merged; `git merge main` was up to date, merge-tree found no conflict,
and rule 5's STATUS reading was committed on its own at `35014d53c`.
Full table, timings, preflight/end readings and foreground output:
[m6-t2f-lane-t-round2-gate.md](../notes/m6-t2f-lane-t-round2-gate.md).

**Next: round 2.** No gate ran on S1 by the operator's brief. The gate
below predates F1 and is retained as history. The affected deep, triage
dry run and activation remain for their planned phases. The task stays
in Tasks in progress at this pre-round-2 step. Round 1, its observations,
and the earlier reviewer step are kept below.

## Main merged after M6-T4c: review/M6-T6's three files, both sides (reviewer, 2026-10-23, lane S2 (cores 16–19); a merge step, not round 3: no verdict, nothing timed)

**Precondition.** Head `0571a7ce9` (round 2's approval), clean. Main is `bb2d3a90b` (Merge M6-T4c), the merge base `f25a12756`.
`git merge-tree --write-tree --name-only HEAD main` named exactly three files, all the reviewer's: `tests/fixtures/review/M6-T6/README.md`,
`run.sh` and `tools/reasons6.py`. By decision "M6-G4-merge", item (m), a reviewer step does this merge.

**The merge**, `6cd39216f` (parents `0571a7ce9`, `bb2d3a90b`; `git merge main`). Both sides had moved the same places of review/M6-T6:
main's M6-T4c step ("review/M6-T6 after the text repair", `24c5466d0`) reads M6-T2c and M6-T4c as landed, and this branch's step before
round 1 (`0d41ff4e8`) reads M6-T2c and M6-T2f as landed. Each file keeps both sides' lines; nothing is dropped or loosened:
- `tools/reasons6.py`: `LANDED` has M6-T1c, M6-T2c, M6-T4c (main's value) and M6-T2f (`c58ee3fd3`). `RULES` and `F8` are as both sides
  had them. The header names both steps, the J-row bullet keeps both sides' sentences, and the M6-T4c bullet (main's) and the K-row
  bullet (the branch's) are as written.
- `run.sh`: item 9 of the header has the branch's M6-T2f paragraph, then main's M6-T4c paragraph. Main's code (F1's cast across the
  tree, step 4b's KS5 `instanceof` count, the 25 probes) is as git merged it.
- `README.md`: the `tools/reasons6.py` row is main's, followed by the branch's sentence. Main's other rows and its section are as git
  merged them.

Check: every `+` line of `git diff f25a12756 main` and of `git diff f25a12756 0571a7ce9` over the three files is a line of the result.
The exceptions are the lines that the resolution rewrapped (the header and `LANDED` of `reasons6.py`, and the README row), and all
of their words are in the result. Every other file is as git merged it.

**Sets alone, on `6cd39216f`** (run by hand, on the install built by the item-11 command, which ran first: exit 0, W342 s, no
native-trace stop):

| Set | Result | Wall s | CPU s |
|---|---|---|---|
| review/M6-T6, plain | 41 ok, 0 failed (step 9a: 30 m6 methods under kotlinc, 29 under javac and 29 under ECJ, 0 refused) | 31 | 44.9 |
| review/M6-T6, `--deep` | 117 ok, 0 failed | 108 | 163.1 |
| review/M6-T2f, plain | 78 ok, 0 failed | 21 | 48.2 |

The 1-minute load was 4.2 to 7.4.

**O1 (STATUS.md's union driver; for the reader of rule 5, not a finding).** The branch's round-1 lane-T gate table, under "M6-T2f ·
gate green on lane T; round 1 next", and main's M6-T4c round-3 table, under "M6-T4c · gate green on lane T; round 3 next", were added
at the same base point. They have 14 lines in common: a blank line, the fence, the header, 3 tier rows and 8 memoized set rows. The
merge keeps each of those once, so the branch's table now runs inside main's. The branch's rows from `M6-flake7` on, its closing
fence and the reviewer's round-1 and round-2 lines sit between main's `M6-flake6` and `M6-flake7` rows. No line that main removed came
back: measured from the branch, the merge removes only main's three group S waiting lines. As the brief says, the file is left as git
merged it.

## Round 2 (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed): APPROVED, no finding

**Precondition met.** The request is committed with first line `status: requested (round 2)` (`5a15c6958`; the branch's head was
`8118ab197` when this round began, tree clean). It records the branch's last lane-T gate, on `35014d53c` after the repair, as green:
exit 0, `total ok`, 158 check rows / 135 review sets ok. `35014d53c` and `8118ab197` add records only (STATUS.md, this file and the
gate's notes). Main is the merge base `f25a12756`. The foreground item-11 command passed first (exit 0, up to date, W4.0 s), so the
sets read this branch's install. No MutationNativeTraceTest stop.

**The property** is round 1's (below). Since round 1 the product diff changes one condition, in the `FieldPlace` case of
`CallRanges.inRange` (3.2.3 rule 7, L19 (d)), and adds `CallRangesTest`. No golden, no `docs/promise/**` file and no `assumes` word
moves.

### F1, read again: repaired as stated

The finding: rule 7 took the first field of the place's name, static ones included. The repair asked for: read only the non-static
field of that name, `(field.access & Opcodes.ACC_STATIC) == 0`. `ecb9dbc9d` makes exactly that change (plus its import) and touches
nothing else under `frontend/`.

That field is the one the instruction reads:
- The place's `class` is the declaring class that `World.resolveField` finds by JVMS 5.4.3.2, by name and descriptor (IR 3.1).
- `Linking.fieldLinked` refuses a resolution to a static field (the JVM's ICCE). It also requires the declaring class to be an object
  class.
- An object class has no two instance fields of one name (`World.writable`, V-CLS-1).

Section 6 of the set is unchanged and passes on the branch: 58 ok, 0 failed plain, 67 ok with `--deep`. Twin2f's `twin`, `user` and
`wit` are refused at their calls and the run exits 0. `twinOk` and `witOk` are accepted, and `witOk`'s model equals the JVM. The four
module regressions cover both declaration orders and both call kinds, and they agree with section 6.

### Attacks on the repair, filed as section 7 of `tests/fixtures/review/M6-T2f/`

1. **Hiding across the hierarchy** (`probes/Hide2f.asm`, 22 methods; the IR's verdicts are pinned in `expected/hide2f.txt`; the
   document is valid). Rule 7 must read the declaring class's field, not the field of that name in the base's class.
   - `Q extends P`, `P { byte b; }`, `Q { int b; }`: `getfield Q.b:B` resolves to P's byte, so the UByte row links. `getfield Q.b:I`
     is `UNKNOWN_EXTERNAL` at the row.
   - The swapped pair (`Q2 { byte b; }` over `P2 { int b; }`) gives the swapped verdicts.
   - The program callee `idB(B)I` gets the same verdicts, and they are checked again in a run without the K row.
   - `Q3 extends P3 { byte b; }` implements `I3 { static byte b; }`. Resolution checks superinterfaces first, so it finds the
     interface's static field. `getfield` is refused (`UNSUPPORTED_INSN:getfield`; the JVM throws ICCE).
   - With `I4 { static int b; }` instead, `getfield Q4.b:B` resolves to P3's byte and links.
   - Two instance fields of one name, in either order, make the class unwritable (V-CLS-1): `UNSUPPORTED_TYPE` and the read refused.
   - The four linked reads' places name the declaring class (P, P, Q2, P3).
   - The checker's leaf rule (ownership 3) refuses these classes afterwards, and a sealed `HP`/`HQ` with the same hiding is refused as
     it is without hiding. So no hiding case reaches an accepted model today, and the IR is what is judged.
2. **F1's shape from kotlinc** (`probes/Comp2f.kt`, 23 methods, pinned in `expected/comp2f.txt`). A companion's `@JvmField` beside a
   `@JvmField` property of one name and another type gives a static and an instance field of one name with two descriptors.
   - kotlinc writes the instance field first in all four classes, so F1's static-first order needs another producer.
   - The byte instance field links the UByte row and the program's `idB(Byte)`. An int instance field is narrowed by kotlinc's `i2b`
     (rule 2).
   - `kdStatic`'s `getstatic` of the static byte stays `UNKNOWN_EXTERNAL`: rule 7 covers `elem` and `field` places, and a `static`
     place is neither.
   - `--deep` checks the three int witnesses (`makeC`, `makeE`, `makeF`): model = JVM on 51 inputs.
3. **A static and an instance field of one name and one descriptor** (`probes/Same2f.asm`, F1's order). JVMS 4.6 forbids the pair.
   The run stops at CF2 ("duplicate field b:B", exit 2, no document), and HotSpot refuses the class too (`ClassFormatError: Duplicate
   field name "b" with signature "B"`). So the instance-only lookup never meets such a twin.
4. **Power.** In a scratch install, rule 7 was changed to read the base local's class, a plausible wrong reading. One line was
   changed in a copy of `lift-0.1.0.jar` under `build/`; no product file was edited.
   - Section 7 fails 11 checks; sections 1 to 6 pass all of theirs.
   - The K-row case stops the run at V-JDK-2.
   - The validator passes the program-callee document with `pUp2` linked: P2's int `b` is taken as Q2's byte. V-CALL-1 leaves a
     program callee's argument range to the lifter, so section 7 is the only catch.

The set as the gate runs it: W20.9 s and 29.7 CPU s raw (21.1 in round 1), **78 ok, 0 failed** on the branch. `--deep`: **88 ok,
0 failed**, W124 s and 271 CPU s for the whole run.

**What did not break it.** In every case above the IR's verdict matches the JVM's resolution: the class itself, then its
superinterfaces, then its superclass, by name and descriptor. A static field of the place's name reaches rule 7 neither through
`getfield` (refused) nor through `getstatic` (a `static` place). The validator's 3.2.3 reads the class record, which lists instance
fields only, so it agrees with the lifter on every K case. Round 1's list, below, still holds; the rest of the diff has not changed.

**Observations (not findings).** Round 1's O1 (jvmrun cannot build an object whose class has a static and an instance field of one
name) and O2 (`docs/notes/kotlin-intrinsics.md`'s stale `compare(II)I` cell) stand. So does M6-T2c's O1, read for the K rows: it
applies at the activation.

No new finding: **approved.**

**Next:** the affected deep on lane T (the task is trusted), then the triage dry run and the activation.

## Request for round 1 (retained)

Requested phase: **round 1**. The reviewer step before round 1 is committed
(`0d41ff4e8`, with follow-ups `e421b2750` and `cdd79e9d6`). The S1 acceptance
and the lane-T gate are complete. Gate commit `13c5cb38c`: every one of 157
check rows / 134 review sets is ok. `make gate` exited 2 solely over its CPU
budget (judged 2429.7/2400 CPU s; wall 772.9/1800 s), which counts as green
under CLAUDE.md; no set over its cap, cancellation or wall-limit end, no
rerun. The affected deep, triage dry run and activation remain for their
planned sessions. The lane-T brief keeps this handoff in Tasks in progress;
there is no activation Done line or merge request yet.

The change links KU2's seven exact K roots after the merged promise-v4
approval, requires a platform source at the call site, and reads narrow
constructor results through their ordinary B/S-to-I boundary. Existing
3.2.3 range proofs remain the only way to link a narrow argument.

Implements PLAN sections 3, 4 (D2, D10, D12), 6, 7 and 8; IR sections 2.6,
3.2.3, L19, 7.1, 7.2 KU2-KU5 (including N6), and 10g; ownership sections
3, 5.2, 5.3 and 8; naming's “Unsigned boundaries and external rows (M6)”; and
promise v4's soundness section 5 and platform assumptions. The K runtime
models and conformance operations are already on main; this branch
changes neither. No assumption word or same-behavior rule changes.

Acceptance passed on S1: lift/Kotlin plus IR, ownership and emitter module
tests (including generated Lean builds and narrow high-bit executions),
fixtures build and golden (all 2,031 IR documents/manifests and 10,451 Lean
modules equal), and R6 (nine plants ok). All 112 mutation patches still
apply unchanged. Detailed results, timings, API inspection and complete
reviewer-tool inventory: [m6-t2f-kotlin-rows.md](../notes/m6-t2f-kotlin-rows.md).

The pre-round step below brought the K-dependent achates lines in
review/M6-T2a, review/M6-T2c's K verdicts and validator probe,
review/M6-T5's compareII, and review/M6-T6's inherited-K policy to the text.
All four ran and passed in the lane-T gate. M6-T2c's earlier J re-pin and
every member of the independent tables its review names are preserved;
the note lists their tools and consumers. Direct compare(JJ)I and the
unsigned-array accessor stay unknown. Metadata-only value-class
constructor refusals are not K roots.

No group-U fixture file or U+K catalog row is on main. The waiting line
for review/M6-T2f/ stays until the later triage dry run and activation.
Independent source fixtures for the planned unsigned constructs remain
a test-writer coverage gap; the added module tests cover all seven roots,
N6's three B/S producers, repeated narrow calls, source identity and link
refusals meanwhile. The builder did not edit source fixtures or review sets.

## Round 1 (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed): REJECTED, F1

**Precondition met.** The request is committed with first line `status: requested` (`b550d08e4`, the branch's head when this round
began; tree clean). It records the branch's last lane-T gate on `13c5cb38c` as green (budget-only failure, 157 check rows / 134 review
sets ok); `b550d08e4` adds records only (STATUS.md, this file, the gate's notes). Main is the merge base `f25a12756`. The foreground
item-11 command passed first (exit 0, up to date, W4.3 s), so the sets read this branch's install; no MutationNativeTraceTest stop.
No earlier finding to read again: the step before round 1 had none.

**The property** (`docs/ir-spec.md` 7.1's M6 paragraph, 7.2's KU1 to KU5, 3.2.3, L19 (d), 10g; `docs/ownership.md` 5.2 and 5.3;
`docs/naming.md`, "Unsigned boundaries and external rows (M6)"; promise v4, soundness 5). A call of one of the seven K rows links by E2
when it is an `invokestatic` of a `Methodref` naming the row's exact owner, name and descriptor, the owner is a platform class read from
the byte-pinned jar (a byte-for-byte copy included), and each `UByte`/`UShort` constructor argument is in range by 3.2.3 on L19's block
form. The caller's manifest lists the row and its closure's admitted members in `externals`, and the emitted model calls the row's
model and reads a B/S result through the ordinary boundary to I. The model equals the JVM. Every other such call stays
`UNKNOWN_EXTERNAL` at its instruction, or is a call of the program's own method under `--closure`. KU2: "L19 (a) to (d), including
access and narrow argument range, still applies ... An arbitrary int outside that proof never links."

### F1: 3.2.3 rule 7 reads a static field of the place's name

`CallRanges.inRange` (`frontend/lift`, L19 (d)) judges a `field` place by the first field of that name in the declaring class's file,
static ones included (`for (var field : owner.node().fields) if (field.name.equals(f.name())) return subset(field.desc, t)`).
3.2.3 rule 7 is about "a field of such a type": the field the place names, an instance field. A class file may declare a static and
an instance field of one name with two descriptors (JVMS 4.6 forbids only one name *and* descriptor twice). V-CLS-1 counts instance
names only, so the class is written with its instance field. `tests/fixtures/review/M6-T2f/probes/Twin2f.asm`, beside the pinned jar:

- `G { public static byte b; public int b; }`, the static declared first. `T#twin` passes `getfield G.b:I` to
  `UByte.constructor-impl(B)B`. The lifter takes the read as a byte and links the row. The validator then refuses the lifted document
  (V-JDK-2), and `achates extract` stops the whole run, exit 2: "the lifted document is invalid (a bug of the lifter)". The other
  seven methods of the run get no document. The text gives `UNKNOWN_EXTERNAL:kotlin.UByte#constructor-impl(B)B` at the instruction
  (KU2, 7.1), and the run goes on.
- The same read passed to the program's own `idB(B)I` (`T#user`, no K row) is linked with no validator rule to catch it. `T#user`
  and its witness `T#wit(I)I` (a fresh `G` with the given int in `b`) are ACCEPTED, with words `clinit_ok`, `closed_world`,
  `no_stack_overflow`, `no_oom`. For 200 the model returns -56 (`toByte`) and the JVM returns 200; for 65536, 0 against 65536. That
  is an unsound acceptance.
- `H { public static int b; public byte b; }`: `T#twinOk` passes the byte instance field to the UByte row. Rule 7 proves it, but it
  is refused (`UNKNOWN_EXTERNAL`) because the static `int b` comes first. `T#witOk` is refused with it.

The code predates the branch (M4's `927b7e4ee`; the diff does not touch `CallRanges.java`), and `main` has it too. The branch's K rows
are linked through it, and KU2 states its rule as their link condition; the second case is the same rule for a program callee.

**Repair (code only, no text):** in `CallRanges.inRange`'s `FieldPlace` case, read only the non-static field of that name
(`(field.access & Opcodes.ACC_STATIC) == 0`), as `ClassSet` and `World`'s class record already do. This was checked in a scratch copy
of the install under `build/` (not committed; no product file was edited), with that one-line change in `lift-0.1.0.jar`. Twin2f's run
then exits 0: `twin`, `user` and `wit` are REJECTED at `UNKNOWN_EXTERNAL` of the UByte row, `idB(B)I` and `user(Lreview2f/G;)I`, and
`twinOk` and `witOk` are ACCEPTED with the row in `externals`. `witOk`'s model equals the JVM. The whole set, `--deep` included, is
67 ok and 0 failed. The repair is in this task's trusted module. The architect may also route it to a task of its own; either way,
this review waits for it.

### Filed: `tests/fixtures/review/M6-T2f/`

`run.sh [--deep] [--update] [<root>]`, `reads` (`cli`, `lean/`), README, `tools/` (`Probe2f.java`, `judge2f.py`, `edits2f.py`), five
probes, three pins. As the gate gives it (`short_jvm`, alone): W14.9 s, 21.1 CPU s; on the branch **51 ok, 7 failed**, all 7 in
section 6 (F1). `--deep` adds W100 s and about 215 CPU s, with two more failures on the branch (F1's witnesses).

1. `probes/N2f.asm` and `R2f.asm` beside the jar, pinned (`expected/n2f.txt`, 40 lines, each read by hand). 12 calls are refused at
   their K row: an S row result into UByte (rule 6), a `caload`, a C field, a C or S parameter's copy (rules 7 and 5), `iand
   255`/`65535` (rule 4), `ixor 128` (rule 3), -129 (rule 1), a B parameter's slot overwritten by an int, and a loop's `iinc`
   (flow-insensitive X). 20 link: a B row result into UShort, `iand 127`/`32767`, `ior -128`, a Z copy, a B field, an S element,
   loop-carried row results, the S row's result as a program callee's S argument. `uintCompare`'s externals hold `compare(II)I`;
   `ulongCompare`'s do not hold `compare(JJ)I`.
2. `probes/K2f.kt` (27 functions on kotlinc's UByte/UShort shapes: `inc`, `dec`, arithmetic, `inv`, bitwise, conversions both ways,
   comparisons, division, `MAX_VALUE`, `baload`/`saload`, a range test, two loops). All 27 are accepted, with 5.2's externals (pinned,
   `expected/k2f.txt`).
3. `achates lean` on both documents: 31 and 40 K calls, each one call of its model. Every B/S result is read with
   `Java.ofByte`/`ofShort` at once into the same variable, and no I/J or dropped result is converted. A plant (arith's result
   zero-extended) is caught.
4. 10g: five edits are V-JDK-2 at their nodes (an S result, `iand 255`, `iand 65535`, an `i2c` in an `ior`, a C field, each into a
   UByte/UShort row), and two unedited proved arguments are valid.
5. Where the owner was read from (pinned, `expected/sources.txt`). R2f's seven calls are `UNKNOWN_EXTERNAL` with no jar, with the
   jar's own six owner class files in a jar of another name, and with Shadow2f's shadows but no `--closure`. All seven link without
   `--closure` beside a byte-for-byte copy of the jar under another name (soundness 5). Under `--closure` the shadows are program
   callees. The shadows before and after the jar stop the run at P2k. All of these go through the CLI's `PathIndex`, which the module
   tests (in-memory class paths) do not exercise.
6. F1, above: the text's verdicts for Twin2f's seven methods (exit 0 for the run; `twin`, `user`, `wit` refused; `twinOk`, `witOk`
   accepted), and `wit` alone without the K row.

`--deep`: N2f/R2f (27 accepted methods, 1,236 inputs) and K2f (27, 666 inputs, 13 `ArithmeticException` outcomes) equal the JVM under
the heap-shape monitor on narrow-boundary inputs (127, 128, 255, 32767, 32768, 65535 and their negatives). So does the shadow's
program package (calls `kotlin.UInt`'s program function, no K model; 2 methods, 306 inputs). Two power checks fail as they should:
the jar document's model of `R#uint` against the JVM with the shadow first on the class path (5 against 6), and arith with its result
zero-extended (builds, differs). F1's accepted witnesses equal the JVM; on the branch, `wit` differs.

**What did not break it.** The 7 rows' table, closures and models against naming.md; each emitted K call and B/S reading; every
accepted method's model against the JVM above. The source check through `PathIndex`: missing, copied, re-jarred, shadowed (with and
without `--closure`) and P2k both ways. A refused caller's narrow K call is judged by L19 (a) to (c) alone, as the text says
(`rangeLinks` returns the candidate's links). The external template lists each unlinked K call with its sites and no linked one. The
ownership terminals leave out a row that has a record, and the checker reads B/S results as scalars. The validator's 3.2.3 agrees with
the lifter's except at F1, where the validator holds. A static/instance pair in a superclass and its subclass is refused (its classes
are unsupported types). No other lifter field loop matches by name alone.

**Observations (not findings).** O1, for jvmrun's owner (untrusted): `achates jvm-run` cannot build an object input of a class with a
static and an instance field of one name ("Can not set static byte field review2f.G.b to java.lang.Integer"). It sets fields by name
and finds the static one. A differential of such a class fails loudly, so the set uses int witnesses. O2 of the step before round 1
stands: `docs/notes/kotlin-intrinsics.md`'s `compare(II)I` cell "none (task 2; not linked)". M6-T2c's O1, read for K in that step,
stands for the activation: the reviewer tables keyed by exact id need naming.md's seven K rows when a K caller lands in a golden.

**Next:** F1's repair (builder-trusted on this branch, unless the architect routes it elsewhere), the gate on lane T, then round 2.

## Lane-T gate before round 1 (builder-trusted, 2026-10-22)

Gate commit: `13c5cb38c1ea827848419b1308991029c24b7b2a`; diff: `main...M6-T2f`.
Main `f25a12756` merged without a conflict at `7d3be27d4`; rule 5's STATUS
reading is the separate `13c5cb38c` commit (only this task's additions
against main, nothing restored by the union driver). The reviewer handoff
was confirmed committed before any timed work. Lane T: nproc 4, cpuset
`0,2,4,6`, cpu.max `400000 100000`; nothing else timed in the container.
Item 11 passed in the foreground before both commits, and both normal
commit-hook T0 runs passed, without a native-trace stop.

**Gate counts as green under CLAUDE.md's budget-only rule.** One foreground
`make gate`, no detachment or rerun, 21:28:13Z to 21:41:07Z. Raw result:
`total FAILED, over budget`; command exit **2**. Every check finished and
was ok; no set over its cap, no cancellation, nothing ended by the limit.

| Wall s (budget / limit) | CPU s | Factor | Judged CPU s (share) | Check rows | Review sets |
|---:|---:|---:|---:|---:|---:|
| 772.9 (600 / 1800) | 2429.7 | 1.00 | 2429.7 (2400) | 157 ok | 134 ok |

The reviewer sets comprise 110 fresh runs and 24 memoized passes. The
four brought sets all ran: M6-T2a ok (W22.7 s), M6-T2c 84 ok (W18.6 s),
M6-T5 all ok (W2.7 s), M6-T6 40 ok (W28.3 s). Full table, load observations,
validation details and exact output archive:
[m6-t2f-lane-t-gate.md](../notes/m6-t2f-lane-t-gate.md).

The request still implements the PLAN, IR, ownership, naming and promise
sections listed above; no code or rule changed in this gate session.
**Next: round 1.** The affected deep, triage dry run and activation remain
in their planned phases. The earlier reviewer step and its observations
below are retained. After the final STATUS edit, item 11 and the normal
commit hook validate this handoff before its commit.

## Step before round 1 (reviewer, 2026-10-22, lane S1 (cores 12–15); nothing timed): done; no finding for round 1

**Precondition met.** builder-trusted's line 'M6-T2f · code done; the reviewer step before round 1 next' is committed (`c58ee3fd3`,
the branch's head when this step began; tree clean). The foreground item-11 command (`./gradlew -q -Pachates.t0=true test
:frontend:cli:installDist`) passed first (exit 0, up to date, W4.3 s), so the sets read this branch's install. No
MutationNativeTraceTest stop.

**The property** (`docs/ir-spec.md` 7.1's M6 paragraph and 7.2: KU1's "One owner", KU2 with its three narrow producers (N6), KU3,
KU5; 10g; `docs/ownership.md` 5.2 and 5.3; `docs/naming.md`, "Unsigned boundaries and external rows (M6)"; promise v4's soundness
section 5). After approved v4 and M6-T2f, a call of one of the seven K rows links by E2 when its owner is the pinned jar's platform
class: a method whose only platform calls are J and K rows is lifted with them, and its manifest lists each row with the admitted
members of its closure (`uintCompare` brings `Intrinsics.compare(II)I`; `ulongCompare`'s `compare(JJ)I` is no row). A `UByte`/`UShort`
constructor argument links only with 3.2.3's proof. Every unlisted platform call stays `UNKNOWN_EXTERNAL`: `Intrinsics.compare(JJ)I`
as a direct call, the unsigned-array accessors, `UInt.equals-impl0`/`hashCode-impl` and the other G methods with no row. No other
verdict or pin moves; J's links and every member of the independent M5 tables stay.

**How the sets were found.** builder-trusted's two `git grep` searches (the request; `docs/notes/m6-t2f-kotlin-rows.md`, "Reviewer
hand-off inventory"), the same over every pin under `tests/fixtures/review` for each K id and `UNKNOWN_EXTERNAL`, and a first run of
the K-dependent sets alone on `c58ee3fd3` (`build/rv2f-s0/sweep.sh`, the gate's form): review/M6-T2a, M6-T2c and M6-T5 failed, on
K pins only; review/M6-T6 and M3-T1a were ok. Then the sweep below over every gate set.

### The sets, by the text

1. **review/M6-T2a: six pins move, by the text; brought.** `expected/probes.txt`'s `achates plain` lines of `B2b(B)B` (the `UByte`
   constructor on the `B` parameter's boundary conversion, KU2's second producer), `addB-YVftJsw(BB)I` (three `UInt` constructors),
   `twice-WZ4Q5Ns(I)I` and `fieldRead(Lreview/F;)J` (constructors; the latter's two getters are lifted callees, as `getL`/`getS`),
   `cmpB-YVftJsw(BB)I` (`Intrinsics.compare(II)I`) and `inR-WZ4Q5Ns(I)Z` (two `uintCompare`) were `UNKNOWN_EXTERNAL` at each K row and
   are `LIFTED calls [...]` with exactly those targets: the round-3 reading's column "from v4 and M6-T2f (J and K): taken". M6-T2c's
   J re-pin (`divI`, `Rows2a`'s call-target form) and `tools/Rows2a.java` stay; `achates shadow` still stops at P2k (KU2: "when CP1
   to CP4/P2k have let the run through"). `--update` changed those six lines only; `p2k.txt`, `forms.txt`, `text.txt` (the
   text-dependent pin), `meta.txt` and `inventory4a.txt`/`texts4a.txt` hold. `expected/reading.md` has a new last table, `README.md`
   a paragraph.
2. **review/M6-T2c: the K part brought to KU2/KU5; nothing loosened.**
   - *Table.* `expected/table.txt` gains the seven K rows (36 → 43). `tools/judge2c.py table` asked "the listing's admitted roots
     less its 7 K roots ... the 7 K rows absent"; it now asks the listing's 43 admitted roots, K included, each closure the root and
     its in-G members that are rows (so `uintCompare` → `compare(II)I`, `ulongCompare` alone), and **each of the fourteen** rows
     (J and K) with `docs/naming.md`'s model, parameter and result types, no write (before: the seven J only), plus naming.md's K rows
     = the listing's admitted K roots. New plants in check 5: a table without `uintCompare`, with the `UByte` model swapped, with
     `compare(JJ)I` in `ulongCompare`'s closure: each caught at its row; the old 36-row pin fails the new judge (8 differences).
   - *Verdicts.* Nine kotlinc entries move from `REJECTED UNKNOWN_EXTERNAL` at a K row to `ACCEPTED`, each read by hand: `addU`,
     `convU` (`UInt` constructor), `widenUL` (`i2l`/`land`, `ULong` constructor), `crossDiv` (`ULong` constructor, `Long.divideUnsigned`),
     `arr`, `shortDiv`, `retOnly` (`UInt` constructor and `Integer.divideUnsigned` with its closure's `toUnsignedLong`), `narrowCmp`
     (`Intrinsics.compare(II)I` after `iand 255`), `rangeU` (`uintCompare`, its closure's `compare(II)I` in `externals`, 5.2). Flags
     are KU4's (a `UInt` parameter or return 1, `Int`/`IntArray`/`Boolean` 0). Check 3 (5.2, read independently) agrees on all 66
     kotlinc entries. The three `want` lines "... stays UNKNOWN_EXTERNAL at ... (KU5)" now want those accepted lines; two `want`
     lines keep the K side's refusal: `Meters#equals-impl0` at `UInt.equals-impl0(II)Z` and `hashCode-impl` at `UInt.hashCode-impl(I)I`
     (KU1, "One owner": in G, no row).
   - *Validator probe (10g).* The edit "a K row before v4 is V-CALL-2" (`dropI` → `uintCompare`) would now be false (10g: "an
     activated, E3-admitted exact row"). It is replaced by `dropI` → `Intrinsics.compare(JJ)I` (V-CALL-2: 7.1, "`Intrinsics.compare(JJ)I`
     as a direct call"), and four edits are added: J arguments to `uintCompare(II)I` (V-JDK-1), a `UByte` constructor on an `I`
     call result with no 3.2.3 proof (V-JDK-2), and two that must leave no line: `uintCompare` with `I` arguments, dropped (an
     activated K row), and the `UByte` constructor on a `B` parameter's `ofByte` copy with its `B` result into an `I` local (3.2.3,
     KU2, 10g "B/S call results have their ordinary boundary-to-I reading").
   Set: 84 checks ok (75 before), about 26 CPU s alone. Its `--deep` now runs the nine K methods' models against the JVM too; run
   once after the step's commit (`0d41ff4e8`, not a gate): **100 ok, 0 failed**, W318.7 s, C738.6 s. The kotlinc package (58
   accepted methods, 49 before) meets the gate's rules for the build of generated code, and its models equal the JVM under the
   heap-shape monitor on 5,909 inputs (288 `ArithmeticException` outcomes); javac, ECJ, the assembler and round 2's packages as before.
3. **review/M6-T5: `compareII` moves, by the text; brought.** `expected/calls5.tsv`'s `compareII` (one call of
   `Intrinsics.compare(II)I`) was `refused UNKNOWN_EXTERNAL:...#compare(II)I` and is `lifted assign,return`. `tools/calls5.py` read
   the class column "KU1's K row (task 2)" as refused; it now asks one call of that exact K row and nothing refused (KU2, KU5); a
   "rejected" row is still refused, so `compareJJ` keeps `UNKNOWN_EXTERNAL:...#compare(JJ)I`. Check 4's planted document adds
   `compareII` refused as before M6-T2f: caught by the pin and the catalog (6 FAIL lines, was 4). The catalog's 778 checks hold.
4. **review/M6-T6: no pin moves; its inherited-K policy brought.** `tools/reasons6.py` mapped a K row's `UNKNOWN_EXTERNAL` to
   "M6-T2f" (an activation still to come), and a J row's to "M6-T2c". On this branch the K link is in, and M6-T2c is merged in the
   base (`dae958042`): by the set's own rule ("A reason of an activation that has landed (LANDED) is final"), `LANDED` now holds
   `M6-T2c` (`dae958042`) and `M6-T2f` (`c58ee3fd3`), so a J or K row's `UNKNOWN_EXTERNAL` that remains fails. By hand on a
   synthetic manifest: a K reason and a J reason now FAIL as final, an M6-T4c reason (a node's method) is still read as M6-T4c's.
   Today's G0000 m6 methods (30 kotlinc, 29 javac/ECJ; 5 refused each) have no J or K reason: step 9 ok, step 10's 24 inherited
   entries per compiler keep their m5 verdicts.
5. **review/M3-T1a: no move.** `Intrinsics.kt`'s `ub-*` keeps `UNKNOWN_EXTERNAL:kotlin.UByteArray#getSize-impl([B)I` (KU1: "The
   unsigned arrays ... are also outside"; 7.1: "including `UByteArray.getSize-impl`"); ok.
6. **The other sets the broad search names: no move.** review/M6-T1a, M6-T1b, M6-F6 (metadata-only probes: flags, no link),
   M6-T1c (`act1c.txt`'s `UNKNOWN_EXTERNAL:review1c2.NV#constructor-impl([I)[I` is the program's own value class, not a K root: KU2's
   exact owner), M3-D2spike and M6-T2b (models and runtime: this branch changes no Lean), M6-T2d (the listing: unchanged bytes),
   M6-T3a: each ok in the sweep with its pins unchanged.

**O1 of M6-T2c, read again for the K rows (an observation for the dry run and the activation, not a finding).** The independent
tables hold M5's 29 rows and nothing of M6 (M6-T2c's J re-pin touched only review/M6-T2a): review/M1-S1's `Reemit.java` `JDK_ROWS`
(read by Reemit2, Reemit3 and Reemit4 of review/M2-T6a, M3-T4a and M4-T4a), review/M3-T3c's `Manifests3c.java` (`JDK_SCALAR`,
`JDK_CLOSURE`), review/M5-T2c's `Review2c.java` (`CLOSURE`), review/M6-F1's `scan6.py` (`E2_OWNERS`), M6-F2/F4/F5's `scan8.py`,
`scan7.py`, `scan9.py` (`e1_rows()`, 35 rows) and review/M2-T1a's `Spec2.java` (`E2_SCALAR`). No member is removed and none is
edited: `docs/naming.md` keeps M5's table apart. Each keys a row by its exact id, with no prefix or name-pattern fallback, so a
`kotlin.*` target is no row there exactly as a J target is not: Reemit2/3 throw "call of a method with no model", Reemit4 "call of a
method with no function", `Reemit.jdkModel` "no admitted JDK row"; Manifests3c leaves it out of `externals`, Review2c's want lacks it,
and the scans derive `UNKNOWN_EXTERNAL` where the product accepts. Each fails loudly; none passes. Nothing they read calls a K row
today: no IR golden or review IR has a K target (no group-U file exists), and the F scans read their own branches' files. When a K
caller lands in a golden they read (the U+K files at M6-T2f's activation), those tables need `docs/naming.md`'s seven K rows
(`Jdk.Kotlin.*`, `AchatesExec/Jdk/Kotlin.lean`) beside M5's and the J rows, with closures from `docs/jdk-model-closure.txt`
(`uintCompare` adds `Intrinsics.compare(II)I`; `ulongCompare` adds nothing; no K operation for `compare(JJ)I`). That is a reviewer
step at the activation, by the text.

**O2 (for builder-trusted; a note, not a finding).** `docs/notes/kotlin-intrinsics.md` (M6-T5's catalog) still gives
`compare(II)I` the cell "none (task 2; not linked)" in its "Standing condition relied on" column. Its KI1 paragraph anticipates the
change ("Until that task's activation links it, its ordinary-call refusal is `UNKNOWN_EXTERNAL`"), and the class column, which
review/M6-T5 reads, is unchanged; the cell is stale once this branch links the row (KU5's library externals rely on promise v4's
soundness section 5). No set reads that cell as a verdict.

No move that the text does not give: **no finding for round 1.**

### Every gate set's run.sh, once and alone, as a gate gives them

On `c58ee3fd3` plus the brought sets above (uncommitted while the sweep ran; no review file was edited during it), lane S1 (cpuset
12–15, `nproc` 4). Driver `build/rv2f-s0/sweep.sh` (not committed), M6-T2c's recipe: it sources `scripts/gate.sh` with `short_jvm`,
`ACHATES_NO_REBUILD=1` and a scratch memo directory. A set whose `reads` declares `cli loaded` runs as the gate's queue runs it
(`build/rv2f-s0/loaded1.sh`: `scripts/review-loaded-run.sh` with the scratch memo and `GATE_FRESH=1`): two runs in scratch copies,
the whole set and its traced cut. Every other set runs as `bash run.sh .` in the checkout. Order: `review_runs | sort -r`, one set at
a time. The four timed sets (`TIMED_REVIEW_SETS`: M1-T4b, M3-T2, M5-T10b, M5-cpubudget) were left out: nothing timed runs here.

**129 sets, 129 ok** (103 plain, 26 loaded); no set's check failed and no set was rerun for a check. One cap reading needs its
factor: this driver gave the loaded sets an empty probe log, so their cap was judged at factor 1.00, which no gate does, and
review/M4-T2b's whole run (every check ok, `M4-T2b review fixtures: all ok`) stopped at `OVER CAP ... C=80.5 f=1.00 judged=80.5/60.0`
before its cut. Run again alone as the gate's queue runs it, with the gate's probe sampler (`probe_ensure`, `build/rv2f-s0/probe1.sh`):
**ok**, whole `C=80.2 f=1.75 judged=45.8`, cut `C=81.1 f=1.73 judged=46.8` (the M6-T2c step's two gates judged it 31.7 and 32.0).
Wall 2,548 s; CPU 3,521 s (user + sys of each set's processes, as `time` reads them, with no probe factor: these are not cap
verdicts). 1-minute load at a set's start: 0.84 to 15.9; above 8 only for M6-F7, M6-F6 and M6-F5 (other lanes' work). Readings above
60 CPU s, raw: plain M3-T16b 81.4 and M6-S1-f2 69.9 (74.3 and 69.6 at M6-T2c's step); loaded sets (both runs together) M6-T1a 85.1,
M4-T2b 81.0 (whole run only), M3-T3c 70.0, M5-T2a 67.3, M2-T1a 66.5, M2-T1d 64.1, M3-T1a 60.8. W is wall seconds; C is CPU
seconds; `cap*` is M4-T2b's line above.

```
M6-T6              plain  ok   W   30.2  C   43.2
M6-T5              plain  ok   W    3.0  C    4.0
M6-T4b             plain  ok   W   37.4  C   57.0
M6-T4b-f1          plain  ok   W   18.7  C   27.7
M6-T4a             plain  ok   W   17.4  C   23.7
M6-T3b             plain  ok   W    9.1  C   12.7
M6-T3a             plain  ok   W   14.9  C   22.2
M6-T2h             plain  ok   W    2.9  C    4.2
M6-T2g             plain  ok   W   10.9  C   16.6
M6-T2d             plain  ok   W   21.1  C   28.3
M6-T2c             plain  ok   W   17.9  C   26.1
M6-T2b             plain  ok   W   18.2  C   19.1
M6-T2a             plain  ok   W   31.4  C   41.1
M6-T1e             plain  ok   W    8.8  C   13.6
M6-T1d             plain  ok   W   30.9  C   37.9
M6-T1c             plain  ok   W   21.2  C   29.8
M6-T1b             plain  ok   W   16.7  C   24.2
M6-T1a             loaded ok   W   52.0  C   85.1
M6-S1-f3           plain  ok   W    4.5  C    8.7
M6-S1-f2           plain  ok   W   64.9  C   69.9
M6-r12-f1          plain  ok   W    0.4  C    0.4
M6-P1-f1           plain  ok   W   26.7  C   33.2
M6-P1-f1-p7        plain  ok   W   23.0  C   27.3
M6-P1-f1-mw        plain  ok   W    0.7  C    1.0
M6-G7              plain  ok   W   16.2  C   25.5
M6-G5              plain  ok   W    6.5  C    8.8
M6-G4              plain  ok   W   20.2  C   25.9
M6-G4-r            plain  ok   W   34.6  C   40.9
M6-G3              plain  ok   W   37.1  C   46.3
M6-flake-f1        plain  ok   W    1.4  C    2.2
M6-flake8          plain  ok   W   26.2  C   32.0
M6-flake7          plain  ok   W   23.0  C   31.1
M6-flake6          plain  ok   W   13.8  C    6.6
M6-flake5          plain  ok   W   16.5  C   30.1
M6-flake3-f1       plain  ok   W   32.5  C    4.9
M6-flake2-f1       plain  ok   W   14.7  C   25.6
M6-F7              plain  ok   W   12.6  C   17.0
M6-F6              plain  ok   W   19.7  C   33.6
M6-F5              plain  ok   W   23.3  C   34.3
M6-F4              plain  ok   W   19.6  C   29.4
M6-F2              plain  ok   W   18.5  C   27.7
M6-F1              plain  ok   W   10.5  C   20.7
M5-T8-f1           plain  ok   W    2.1  C    3.3
M5-T7b             plain  ok   W    0.1  C    0.1
M5-T2-f1           plain  ok   W   23.0  C   30.0
M5-T2d             loaded ok   W   12.1  C   14.4
M5-T2c             plain  ok   W   29.9  C   43.8
M5-T2b             plain  ok   W    9.4  C    9.9
M5-T2a             loaded ok   W   55.5  C   67.3
M5-T1-f2           loaded ok   W   22.9  C   28.2
M5-T1-f1           plain  ok   W   37.5  C   46.9
M5-T1d             plain  ok   W   13.3  C   18.8
M5-T1d-d3          plain  ok   W   11.1  C   15.9
M5-T1c             plain  ok   W   16.9  C   21.9
M5-T1b             plain  ok   W    3.5  C    5.4
M5-T1a             plain  ok   W   12.1  C   14.6
M5-T10b-port       plain  ok   W   17.3  C   23.4
M5-T10a            plain  ok   W   29.6  C   21.1
M5-t0warm          plain  ok   W    6.9  C    2.2
M5-F4              loaded ok   W   38.7  C   46.7
M5-F3b             plain  ok   W   33.4  C   43.0
M5-F3b-f3          plain  ok   W   19.6  C   38.6
M5-F3b-f2          plain  ok   W   11.7  C   30.9
M5-F3b-f1          plain  ok   W    4.8  C    6.2
M5-F3a             plain  ok   W   15.9  C   22.8
M5-diffmemo        plain  ok   W   13.0  C   19.1
M5-deeprow-f1      plain  ok   W   12.7  C   16.1
M4-T8e             loaded ok   W   45.4  C   49.0
M4-T6              loaded ok   W   25.7  C   35.0
M4-T4b             plain  ok   W   36.6  C   44.1
M4-T4a             plain  ok   W   18.6  C   29.1
M4-T3b             plain  ok   W    5.5  C    6.0
M4-T3a             plain  ok   W   17.2  C   20.6
M4-T2b             loaded cap* W   75.2  C   81.0
M4-T2a             loaded ok   W   30.7  C   35.0
M4-T1e             plain  ok   W    7.0  C    8.2
M4-T1d             loaded ok   W   24.5  C   38.6
M4-T1c             loaded ok   W    8.8  C   12.2
M4-T1a             loaded ok   W    5.7  C    8.5
M4-T16d            plain  ok   W   16.2  C   23.1
M4-T16c            plain  ok   W   10.6  C   12.2
M4-T16b            loaded ok   W    9.3  C   12.1
M4-T15b            loaded ok   W   10.0  C   14.2
M4-T15a            loaded ok   W    7.9  C   10.8
M4                 loaded ok   W   20.1  C   25.7
M4-F4              loaded ok   W   20.5  C   28.7
M4-F2              loaded ok   W   11.8  C   17.4
M3-T6              plain  ok   W   26.3  C   38.5
M3-T4a             plain  ok   W   32.8  C   40.7
M3-T3c             loaded ok   W   50.0  C   70.0
M3-T3b             plain  ok   W   42.5  C   59.2
M3-T3a             loaded ok   W   27.1  C   41.0
M3-T1c             plain  ok   W    9.8  C   23.1
M3-T1a             loaded ok   W   26.6  C   60.8
M3-T18             plain  ok   W    0.3  C    0.3
M3-T16b            plain  ok   W   43.0  C   81.4
M3-T13a            plain  ok   W   53.1  C   53.9
M3-T12             plain  ok   W   33.2  C   20.2
M3-T11             plain  ok   W   14.6  C   16.7
M3-S1              plain  ok   W   10.2  C   18.3
M3-R2              plain  ok   W   18.0  C   19.2
M3-D2spike         plain  ok   W   30.7  C   42.4
M2-T6a             plain  ok   W   22.1  C   30.9
M2-T3b             plain  ok   W   19.9  C   35.5
M2-T3a             plain  ok   W   11.0  C   13.8
M2-T2b             plain  ok   W   22.3  C   39.1
M2-T2a             plain  ok   W    9.2  C   19.6
M2-T1e             loaded ok   W   26.6  C   57.0
M2-T1d             loaded ok   W   30.5  C   64.1
M2-T1c             plain  ok   W    5.1  C   11.5
M2-T1a             loaded ok   W   39.2  C   66.5
M2-S1              loaded ok   W   22.6  C   46.2
M1-T6              plain  ok   W   18.9  C   31.0
M1-T3              plain  ok   W    7.9  C   10.7
M1-T2              plain  ok   W    6.5  C   17.3
M1-T1d             loaded ok   W   27.8  C   48.7
M1-T1a             plain  ok   W   10.9  C   20.1
M1-S2              plain  ok   W    5.0  C   13.0
M1-S1              plain  ok   W   23.3  C   27.0
M0-T6              plain  ok   W   15.2  C   18.1
M0-T5              plain  ok   W   11.2  C   12.5
M0-T4              plain  ok   W    5.5  C    7.2
M0-T3b             plain  ok   W    2.9  C    2.8
C1-S5-f1           plain  ok   W   18.7  C   30.9
C1-S4              plain  ok   W    8.4  C   11.6
C1-S4-f1           plain  ok   W    9.7  C   13.4
C1-S2-f2           plain  ok   W    5.8  C    6.4
C1-N1              plain  ok   W   26.4  C   41.0
C1-codecache-f1    plain  ok   W   26.5  C   37.4
```

In the sweep, the four brought sets: review/M6-T2a ok (W31.4, C41.1), M6-T2c 84 ok (W17.9, C26.1),
M6-T5 all ok (W3.0, C4.0), M6-T6 ok (W30.2, C43.2), with M6-T6's step 9 reading `LANDED` for M6-T2c and M6-T2f (30 kotlinc and 29
javac/ECJ m6 methods, 5 refused each, no J or K reason).

**Next:** the gate on lane T (builder-trusted), then the affected deep (review/M6-T2c's `--deep` now runs the nine K methods' models
against the JVM: green once here, above), the triage dry run and round 1.
