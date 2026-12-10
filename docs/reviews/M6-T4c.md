status: approved

diff range: main...M6-T4c

## Round 4 request: activation and changes after round 3's approval (builder-trusted, 2026-10-23)

**Round 4 is requested, limited to the activation and what followed round 3's approval.**
The approved baseline is `1cea4bcb9` (round 3, approving `8a705c137` with the gate
on `1e65ae9e7`). The exact tested incremental diff is
`1cea4bcb9..f3bdee815f04e7369c7e8d06706fbd59030dfc1b`; the request and gate records added here are also in
`1cea4bcb9..M6-T4c`. The full branch range remains `main...M6-T4c`.
The prior state was `status: approved`; all requests, gates, rounds 1 to 3,
rejections, repairs and reviewer steps are retained below.

The limited diff comprises:

- Triage's dry run (`9bb405164`): the scratch activation and affected modules'
  `deepTest`, with the two reader mismatches sent to their owner.
- The reviewer's tree readers (`7f93c20e8`, record `8c93dd90f`): check 1's
  `Reemit`, review/M3-T4a check 11 and review/M4-T2a's two class-set readings.
- F3's naming repair (`27b2ae271`) and the reviewer's check-7 step
  (`96b28544d`, record `9f6fac8a3`): the inline injection, test and projection
  spelling, typed nodes in `Reemit4`, the ten text examples, and the nine
  alternative readings. The reviewer read F3 as repaired and checked both
  the branch and a scratch activation green.
- The activation (`89dbacf30`; its own diff `9f6fac8a3..89dbacf30`): group S's
  Done line and removal of its three waiting lines; 56 new expected files
  for review/M6-T4c (7 IR, 7 manifests, 35 Lean modules, 7 evidence results).
  No existing expected file moves. Triage's committed `evidence --all`
  records 2,030 stored results equal and 12,815 methods passing, no pending
  or failed result, with the 87 recorded stops. Activation records remain
  in `docs/runs/M6.md`, “M6-T4c — activation”.
- The rule-5 audit (`f3bdee815`) and this once-only gate record. The merge
  preview is clean. Local main remains `f25a12756`, already merged at
  `d51b79f14`, so `git merge main` reports `Already up to date.` There is
  **no new merge of main** in this incremental diff. STATUS's 621 added /
  3 removed lines against main are the branch's history and group S's
  waiting-line removals; no line removed by main was restored.

`git diff 1cea4bcb9..f3bdee815 -- frontend lean generator bridges` is empty.
The implementation approved in round 3 is the baseline for this limited round.

**Implemented sections for this scope:** docs/naming.md “Closed class trees”,
including “Inline spelling”; docs/ir-spec.md 2.6.1 and 4.1; docs/ownership.md
3.1; docs/fixture-format.md 3.1 and 10 (activation and expected files);
plan/M6-tasks.md “Every task”, rule 5, “The rules”, item 2 (dry run),
and M6-T4c's group-S activation. The full implementation's sections remain
listed in the earlier requests below (PLAN 3, 6 and 7; ir-spec L30/L33/L35/L36
and independent type rows).

**Gate: GREEN on `f3bdee815f04e7369c7e8d06706fbd59030dfc1b`.** One foreground `make gate`,
2026-10-23 03:11:41–03:18:40 UTC, exit 0, `total ok`:
**158 check rows / 135 review sets all ok**, 93 fresh and 65 memoized.
W419.0/1800 s (budget 600); C1257.7/f1.00 = judged1257.7/2400 CPU s,
Q4/1. No set over its cap, failed or cancelled row, wall-limit end or rerun.
Lane T: nproc 4, cpuset `0,2,4,6`, 7 GiB; no other timed command beside it.
Start/end host load 0.24 / 5.58; completion preceded the 600 s sample.

- review/M6-T4c: **8 ok, 0 failed**, 23 judged method/compiler pairs,
  18 differential results and six controls equal; W21.9, C20.5/f1.02 =
  judged20.1 s, without `--plant` or `--update`.
- review/M3-T4a: W42.6, C25.7/f1.10 = judged23.4 s, all checks green;
  review/M4-T2a: W24.3, C22.3, green; review/M6-T6: **41 ok, 0 failed**.
- All 2,038 IR and manifest goldens and 10,485 Lean modules equal.
  Evidence: 2,030 stored results equal, 12,815 judged and passing, no pending
  or failed result, 87 recorded stops. Differential: 14,535 methods pass,
  2,862,349 rows, zero mismatches, timeouts or crashes.
- Gradle build, generated code, determinism, quick conformance, near-misses,
  model closure, coverage, licenses and role checks all green.

Item 11 before the separate audit commit passed once in the foreground
(W2.471 s); the audit's ordinary hook T0 passed (W8.1/180 s,
judged9.9/240 CPU s). No MutationNativeTraceTest stop. After the final STATUS edit, item 11
passed once in the foreground (exit 0, W0.526 s), then standalone `make t0`
passed (W6.8/180 s, judged8.4/240 CPU s); the ordinary final commit hook
still decides the commit.
Complete table, unaltered compressed log, lane/head/exit records and T1
run-entry patch: [lane-T activation gate](../notes/m6-t4c-gate5.md).
The Done line and full table are in STATUS.md. **Round 4 next.**

## Earlier requests, gates, rounds and steps (retained)

**Round 3 request: round 2's F2 repaired at `8a705c137619532b8de1a7e3022f87853f4e5ec1`.**
F1 remains repaired as read in round 2. For each ordinary class parameter
(`this` included), entry now assigns every ancestor-node local of its slot
from `load` of that parameter, after L7's narrow copies, in the separate
entry block. A back edge to offset 0 targets the first bytecode block and
cannot repeat the initialization. This is F2's stated entry injection from
ir-spec L1/L7/L30 and ownership 3.1; stores and cast/refusal rules are unchanged.

**Reading 2.5:** its creation order and sanitize/unique procedure apply to
pairs first written at entry. Its ordinary local base refers to a bytecode
store; for these entry pairs I use the parameter's name as L7's copy does,
the review's stated choice and the person's instruction. A later `astore`
does not supply the base of a pair already created at entry. I read
L1/L30/ownership 3.1 as giving this flow, so the alternative refusal route
is not taken. No specification or promise text is changed. Neither
reviewer prototype was applied or used as product code.

Scoped S1 acceptance is green: the unchanged `review/M6-T4c` alone without
`--plant` or `--update` is **8 ok, 0 failed**, all 23 judged method/compiler
pairs pass and six controls equal. Six new module cases cover parameter
and `this` slots, including loops at offset 0, two ancestor nodes, a debug
parameter name, wide-slot indexing and L7 copies before injection. The
four-module suite passes all 1,768 tests; fixtures build passes; all 2,031
IR documents, 2,031 manifests and 10,450 Lean goldens remain equal with
`--no-cache`. R6's exact one-per-path command passes all nine planting
checks. The required root Gradle command, standalone T0 and repair-commit
hook T0 pass, with no native-trace stop. No fixture or golden was edited.
[Derivation, timings and complete logs](../notes/m6-t4c-entry.md).

**The lane-T gate after this repair is GREEN on
`1e65ae9e75d5ba99b7f3b99304a3956d3f853e4b`; round 3 next.**
No gate ran on S1. Round 3 is the last before the person (PLAN 11.8).
The round-1/round-2 requests, rejections and all earlier steps follow
unchanged; there is no activation or Done claim.

## Lane-T gate after round-2 F2 repair (builder-trusted, 2026-10-22): GREEN; round 3 next

Repair `8a705c137` and this round-3 request `5b7923617` were checked
committed first. Lane T: nproc 4, cpuset `0,2,4,6`, Q4/1, 7 GiB;
no other validation beside the sequential foreground commands.

Local main is still `f25a127562625e3c622c5710f6f3dfcbd6ea46e9`, already
merged at `d51b79f14`. The required merge-tree preview exits 0, no
conflicts; `git merge main` reports `Already up to date.` The rule-5
STATUS audit is committed separately at `1e65ae9e7`: 418 additions /
0 removals against main, no union-restored line. Item 11 passes once
(W2.464 s), then standalone and ordinary hook T0 pass (W8.0 / W6.6 s),
no native-trace stop.

**Tested commit: `1e65ae9e75d5ba99b7f3b99304a3956d3f853e4b`.**
One foreground `make gate`, 23:25:06–23:37:18 UTC:
**PASS, exit 0, `total ok`; all 158 check rows / 135 review sets ok**,
134 fresh rows, 24 memoized. W731.7/1800 s,
C2305.2/f1.00 = judged2305.2/2400 CPU s, Q4/1. Wall exceeds 600 s;
CPU is within its share (CLAUDE.md / PLAN 10.3 item 8). No set over its
cap, cancellation, wall-limit end or rerun. The single Gradle client
stall diagnostic is kept; the build finished ok, W305.4 s.

`review/M6-T4c` is **8 ok, 0 failed**, all 23 judged method/compiler
pairs pass, 18 differential results read, six controls equal, without
`--plant` or `--update`: W25.0 s, CPU22.4/f1.11 = judged20.2 s.
`review/M6-T6` is **41 ok, 0 failed**, W30.0 s,
CPU27.6/f1.07 = judged25.7 s. All IR, manifest and Lean goldens equal;
14,517 differential methods pass, 0 mismatches, timeouts or crashes.

[Complete table, output, heads, audit and load samples](../notes/m6-t4c-gate4.md).
The table is also under this task's Tasks in progress line. This
request's first line and `main...M6-T4c` range are unchanged.
**Round 3 next; the dry run, activation and affected deep remain later
steps.** No implementation, fixture or rule was repaired in this session.

**Round 2 request: round 1's F1 repaired at `633f2297d953142ab1709332f233479590f13e98`.**
The translator now assigns every slot node local above the stored class,
after preserving pending reads by L3; `firstStore` names those same pairs
at the earliest store. This implements ir-spec L1/L3, 6.1's L30 injection
and L36/KS3.3, ownership 3.1, and section 7/7.3's independent cast row.
The reviewer's prototype was not applied and no fixture was edited.

S1 acceptance is green: the unchanged `review/M6-T4c` alone **without
`--plant`**, 7 ok / 0 failed, all 19 judged method/compiler pairs pass;
module regressions cover every named compiler/shape, with additional nested
node, node-to-ancestor and pending-read cases. The four-module suite passes
all 1,762 tests; fixtures build passes; all IR, manifest and Lean goldens
remain equal; R6's exact one-per-path command passes all nine planting checks.
The required root warm-up, standalone T0 and ordinary repair-commit hook T0
pass, with no native-trace stop.
[Repair derivation, timings and complete logs](../notes/m6-t4c-slot-stores.md).

**The lane-T gate after this repair is GREEN on
`fa6bf4521c9acb7c333e006fc14f5d34f5c5b13a`; round 2 next.** No gate ran
on S1. The round-1 rejection and all earlier steps follow unchanged.

## Lane-T gate after round-1 F1 repair (builder-trusted, 2026-10-22): GREEN; round 2 next

Repair `633f2297d` and this round-2 request `6927efde2` were checked
committed first. Lane T: nproc 4, cpuset `0,2,4,6`, Q4/1, 7 GiB;
no other validation beside the sequential foreground commands.

Main is still `f25a127562625e3c622c5710f6f3dfcbd6ea46e9`, already merged
at `d51b79f14`. The required merge-tree preview exits 0, no conflicts;
`git merge main` reports `Already up to date.` Rule 5's STATUS reading
is committed separately at `fa6bf4521`: 217 additions / 0 removals against
main before the audit edit, no union-restored line. Item 11 completed
silently, W2.49 s; ordinary hook T0 passed (W8.1 s, judged9.8/240 CPU s),
no native-trace stop.

**Tested commit: `fa6bf4521c9acb7c333e006fc14f5d34f5c5b13a`.**
One foreground `make gate`, 22:21:04–22:33:09 UTC:
**PASS, exit 0, `total ok`; all 158 check rows / 135 review sets ok**,
134 fresh rows and 24 memoized. W724.4/1800 s,
C2297.5/f1.00 = judged2297.5/2400 CPU s, Q4/1. Wall is over 600 s;
CPU is within its share (CLAUDE.md / PLAN 10.3 item 8). No set over
its cap, cancellation, wall-limit end or rerun.

`review/M6-T4c` is **7 ok, 0 failed**, all 19 judged method/compiler
pairs pass, without `--plant` or `--update`: W30.7 s,
CPU20.4/f1.13 = judged17.9 s. `review/M6-T6` is **41 ok, 0 failed**,
W29.8 s, CPU28.0/f1.06 = judged26.4 s. All IR, manifest and Lean
goldens equal; 14,517 differential methods pass, 0 mismatches,
timeouts or crashes. No implementation, fixture or rule is repaired
in this gate-only session.

[Complete table, output, audit and load samples](../notes/m6-t4c-gate3.md).
The table is also under this task's Tasks in progress line. This request's
first line and `main...M6-T4c` range are unchanged. **Round 2 next; dry
run, activation and affected deep remain later steps.**

## Round-1 request and gate history (retained)

The builder code, reviewer preparation, recipe/text repair and reviewer-green
handoff are committed. **The lane-T gate before round 1 is GREEN on
`063c93b02dd4abf1c818bbedde6bc3893c532b15`**, after main `f25a12756`
merged at `d51b79f14` and the separate rule-5 audit. One foreground
`make gate`, exit 0, `total ok`: all 157 check rows / 134 review sets ok,
23 rows memoized; W736.7/1800 s, C2313.6/f1.00 = judged2313.6/2400 CPU s,
Q4/1. CPU is within its share, no set over its cap, no cancellation or
limit end, no rerun. `review/M6-T6` is 41 ok, 0 failed. **Round 1 is next.**
The task stays in Tasks in progress; its dry run, activation and affected
deep remain later steps. The earlier red and all reviewer history are
kept below; the current table and raw log are in
[the lane-T record](../notes/m6-t4c-gate2.md).

Implemented scope: docs/ir-spec.md 2.6.1 (KS1, KS4), 3.2.4, 3.3, 4.1, 6.1
(L30 join, L33 delegation / Nest, L35 library constructors, L36 tests/casts)
and sections 7 / 7.3's independent type rows; docs/ownership.md 3.1 and the unchanged typed-junction rules; the
existing match rendering in docs/naming.md “Closed class trees”. No promise
vocabulary, equality rule, fixture verdict or ownership rule was changed.

The checkpoint's missing mixed-row reason is repaired. Diagnostic projection
retains test/copy facts through otherwise refused operands without emitting
a model. The new regressions check both unproved and proved casts, including
the preservation of earlier proof through an inaccessible cast. Scoped
acceptance, six intentional golden diffs and R6 logs are recorded in
[the implementation note](../notes/m6-t4c-closed-trees.md).

The reviewer preparation is complete (`c81eae684`; details below), including
Reemit.typeClasses and its dependent readers, M4/M4-T2a, M5-F4 and M6-F4.
OwnKtNothing's header/comment were rederived by the test writer (`36d8b7533`)
and its evidence regenerated by triage (`bb396f700`), verdict REJECT retained.
The recipe/text repair and review/M6-T6's green handoff follow at `b9f6a1fc6`,
`2443f2268` and `24c5466d0`. Group S's waiting lines remain for the later
activation. No reviewer or verdict fixture was edited by builder-trusted.

## Step before round 1 (reviewer, 2026-10-22, lane S1): done; no finding for round 1

**Precondition met.** The test writer's line 'M6-T4c test writer, OwnKtNothing's header done; the reviewer step before round 1 next'
is committed (`36d8b7533`), after builder-trusted's code (`f3f332cb2`). Head at the start: `36d8b7533`, clean. Lane S1 (cores 12-15,
nproc 4, checked). Nothing timed runs here and no gate. The root Gradle command (decision 'M4-S3', item 11) ran once in the
foreground before the first commit: exit 0, W4.4 s (up to date), no M6-flake3 stop.

**The property.** Every review set that reads what this change moves pins what the texts give: M6-T4a's text (`docs/ir-spec.md`
2.6.1, KS1 and KS4; 6.1, L33's delegation case (KS2.5), L35's library constructors and L36's test and cast (KS3.2, KS3.3);
`docs/ownership.md` 3.1; `docs/naming.md` "Closed class trees") and M6-T4b-f1's (`docs/ownership.md` 4, "Typed junctions", and TB).
Each moved line was derived from the text before the product's line was read. Nothing a set checks was loosened. A move the text does
not give would be a finding for round 1 (recorded, not pinned): there is none.

**What moves in the gate's inputs.** The builder's six golden changes, read against the text: kotlinc `review/M4/KRejects` (KS1
marks `KRSeal` and lists `KRSeal$A`; rule 5 adds `KRSeal$A`'s record; the manifest's `ir_sha256` only) and kotlinc
`kotlin/ownership/OwnKtNothing` (KS4: `UNSUPPORTED_INSN:new` and the constructor's `UNKNOWN_EXTERNAL` gone from `viaNothing`, the
Funs comment, and the `JdkExternal_Template.lean` whose one entry was that constructor). Group S's files still wait, so no golden
holds a test, a narrowing or a closed node that is a type yet.

### 1. The sets brought to the text

- **`review/M4`**, `expected/KRejects.kotlinc.txt`, two lines (KS2.5). `javap` of the fixture build: kotlinc writes `private KRSeal()V`
  as `aload_0; invokespecial Object.<init>()V; return` (no store for `var n = 0`), `KRSeal(DefaultConstructorMarker)V` as `aload_0;
  invokespecial KRSeal.<init>()V; return` and `KRSeal$A()V` as `aload_0; aconst_null; invokespecial KRSeal.<init>(Marker)V; return`.
  The two constructors that the calls name are delegations by 6.1's shape (`KRSeal()V` ends the chain at `Object.<init>()V`), and
  both `invokespecial`s of a node's `<init>` on `this` are linked delegation calls
  (a `Methodref`; D is C or its direct superclass and declares the descriptor; D accessible; the constructor private from its own class,
  or public). Both calls are dropped, and "the closure's step 4 does not demand a method model for an omitted delegation call". So:
  - `KRSeal#<init>(Marker)V` loses the closure's `UNKNOWN_EXTERNAL:review.KRSeal#<init>()V`. Its node-typed `this` reason ("A node
    constructor requested as an entry still has node-typed `this` and is rejected by ownership 3.1") and the marker's reason stay.
  - `KRSeal$A#<init>()V` loses the class flow `UNSUPPORTED_TYPE:Lreview/KRSeal;@44` with the call. `UNSUPPORTED_TYPE:Lreview/KRSeal$A;`
    stays: `KRSeal` declares `n`, so by 3.1 ("No node on its chain may declare an instance field") `KRSeal$A` is no type.

  Nothing else in the set moved (48 methods, 210 header parts, `evidence` 127 methods pass). The README has a section on it.
- **`review/M1-S1`'s `Reemit.typeClasses`**, which `review/M3-T4a` check 10 (b) reads on KRejects (`Reemit3` through `Reemit.types`),
  and which M2-T6a, M3-D2spike, M3-S1, M4-T4a, M4-T4b and M5-T1c compile. M6-T4b's stop at every marked record is replaced by 3.1 on
  the records. The marked records are the nodes (2.6.1, "The rule"). A variant is a name of a node's list whose record is of kind
  `final`. It is plain by section 3's final-class rule with its `super` a node, when no node on its chain declares an instance field.
  A record outside every tree keeps M4's reading. A node is a type only when every variant of its tree is one, and then its form and
  its variants' order are naming's inductive, which this reader does not write: it stops loud at a variant that is a type, so that a
  golden that reaches one (the activation's dry run) is read there, never by M4's structures. On KRejects both classes are open, so
  Types, the formats and the `No model` lines are M4's open classes': the goldens' bytes. Check 10 (b) is green: `goldens same 3,
  different 0, skipped 0, partial 3`, and in full, `same 3, different 0`. *Plant* (scratch, restored): the chain read without the
  node's field makes `KRSeal$A` a value class, and check 10 (b) stops there (red).
- **`review/M6-F4`'s `tools/scan7.py`** (KS4). It reads the sentence on the pinned jar (`World.library_exception`), never by the five
  names the text lists. The conditions:
  - a class of the jar, with 2.6's name rule;
  - a superclass chain through the jar to a predefined class;
  - L35's trivial code, with (b)'s link, for each constructor of `()V` and `(Ljava/lang/String;)V` of the chain;
  - no `fillInStackTrace` on the chain.

  Over the jar's 15 throwables it models exactly the text's five and refuses its ten (2.6.1's list). A modeled class gives L31's
  `new` (not abstract, accessible), L35's constructor (those two descriptors, declared, a `Methodref`, accessible; any other is
  `UNKNOWN_EXTERNAL` at the call) and the `ldc` of its text. kotlinc's `pop; new KotlinNothingValueException; dup; <init>()V;
  athrow` after `fail` then gives no reason. The derivation equals the IR and manifest goldens: 54 records, 28 accepted records
  pinned, 3 checker pins. Two counts move with the input and are re-pinned in `run.sh`, with their reasons there and in the README:
  - check 2's plants, 91 to 90: "the two reasons of a record swapped" no longer applies to OwnKtNothing, whose refused record has one
    reason. The other plants apply as before (on OwnKtNothing, seven of the eight that applied on `main`'s goldens).
  - `--deep` check 5's Lean modules, 62 to 61: OwnKtNothing's template is gone (the builder's golden change 4), and six of the eleven
    packages have one.

### 2. The readers the builder named, each read and run alone

- `review/M2-T6a`, `M3-D2spike`, `M3-S1`, `M4-T4a`, `M4-T4b`, `M5-T1c` compile `Reemit.java`: all ok, and with `--deep` too, except
  M3-D2spike, whose deep part reads no golden.
- `review/M3-T4a` is ok, and with `--deep` (checks 1 and 7 on every golden, KRejects among them). Its two power checks on KRejects
  ("the reading before M6-T3b differs on KRejects", by check 1's and check 7's readers) were vacuous on `f3f332cb2` and `36d8b7533`:
  the sentinel's `EXC` made KRejects differ under any reading. With KRejects read again they say what they claim.
- `review/M4` and `review/M4-T2a`: KRejects' inputs. M4 is brought (above). M4-T2a has nothing that moves: all ok (99 checks). Its
  readings judge every manifest golden, KRejects' among them, and its three KRejects plants are reported. `KRSeal` is open both by
  M4's reading (an abstract class that a record extends) and by 3.1 (its node declares `n`), so its two entries do not move.
- `review/M5-F4`, the generated-comment reader, reads OwnKtNothing's new `No model` line: ok, and with `--deep`.
- `review/M6-F4`'s header checks (check 1): they wait for triage (section 3). Its checks 2 to 4 are ok.
- Group S: `review/M6-T4a`, `review/M6-T4b` and `review/M6-T4b-f1` are ok; `tests/fixtures/review/M6-T4c/` has no directory yet. The
  three waiting lines (`review/M6-T4a/` to `M6-T4c/`) are unchanged. `--prove-reads M1-S1 M4 M3-T4a` passes.

### 3. Waiting for triage (no finding)

`tests/fixtures/expected/evidence/kotlinc/kotlin/ownership/OwnKtNothing.evidence.json` still records `viaNothing`'s old three reasons.
The test writer named it for triage's regeneration, and it is not the reviewer's path. Until it is regenerated these stay red:
`review/M3-T6` check 1 (and its plant 1b, which wants exactly its own two reports), `review/M6-F4` check 1, and, by the test writer's
record, the gate's `achates evidence --all`. A scratch root that differs from the branch only by that file rewritten to the manifest's
one reason gives `review/M6-F4` all ok (26 and 90 plants) and `review/M3-T6` all ok. With `--deep`, M6-F4's check 6 says "11 equal to
tests/fixtures/expected/evidence", so the rewritten file is byte for byte what `achates evidence` writes. **The gate on lane T is red
until triage's regeneration.**

### 4. Every gate set alone

`build/rv4c-s0/sweep.sh` (not committed) runs each set as the gate does, one after another. A plain or Gradle set is `bash run.sh .`
from the root with `ACHATES_NO_REBUILD=1` and the gate's `short_jvm`. A `cli loaded` set goes through `reads_loaded_gate` with
`GATE_FRESH=1`, so both worlds (whole, then cut) run, on a scratch memo store. The timed sets are left out (`M1-T4b`, `M3-T2`,
`M5-T10b`, `M5-cpubudget`), as are the two directories without a `run.sh` (`M3-T4b`, `M5-mutdeep-f2`). The run is on the brought
tree, 16:27:56 to 17:11:18 UTC: 126 sets, **124 ok, 2 red**: `M3-T6` and `M6-F4`, both on triage's one file alone (section 3).
`review/M6-F4` ran once more alone after its `--deep` count changed (18:11:32): the same, check 1 alone red. Wall 2,563.2 s, CPU
3,445.1 s (user + sys of the set's processes; a loaded set's two runs added; not divided by a probe factor). The host's 1-minute load
was 1.5 to 17.1 during the sweep (other lanes), 21.3 at M6-F4's second run. No set started Gradle beside another.

| set | result | kind | W s | CPU s | load |
|---|---|---|---|---|---|
| `C1-codecache-f1` | ok | plain | 26.8 | 37.7 | 1.76 |
| `C1-N1` | ok | plain | 26.5 | 41.1 | 1.69 |
| `C1-S2-f2` | ok | plain | 5.9 | 6.5 | 1.79 |
| `C1-S4-f1` | ok | plain | 9.7 | 13.4 | 1.67 |
| `C1-S4` | ok | plain | 8.4 | 11.6 | 1.57 |
| `C1-S5-f1` | ok | plain | 18.6 | 30.9 | 1.69 |
| `M0-T3b` | ok | plain | 2.8 | 2.8 | 1.69 |
| `M0-T4` | ok | plain | 5.4 | 7.2 | 1.73 |
| `M0-T5` | ok | plain | 11.2 | 12.6 | 1.62 |
| `M0-T6` | ok | plain | 15.1 | 18.0 | 1.55 |
| `M1-S1` | ok | plain | 23.3 | 27.0 | 1.49 |
| `M1-S2` | ok | plain | 5.1 | 13.1 | 1.69 |
| `M1-T1a` | ok | plain | 10.9 | 20.0 | 1.66 |
| `M1-T1d` | ok | plain+loaded | 28.6 | 49.0 | 2.33 |
| `M1-T2` | ok | gradle | 8.6 | 17.9 | 2.39 |
| `M1-T3` | ok | plain | 8.0 | 10.8 | 2.48 |
| `M1-T6` | ok | gradle | 20.0 | 31.8 | 3.74 |
| `M2-S1` | ok | plain+loaded | 22.0 | 45.1 | 4.44 |
| `M2-T1a` | ok | gradle+loaded | 39.7 | 66.5 | 3.73 |
| `M2-T1c` | ok | gradle | 4.9 | 11.4 | 3.83 |
| `M2-T1d` | ok | plain+loaded | 31.1 | 64.3 | 6.53 |
| `M2-T1e` | ok | plain+loaded | 27.1 | 57.5 | 5.81 |
| `M2-T2a` | ok | gradle | 9.3 | 19.6 | 5.37 |
| `M2-T2b` | ok | gradle | 22.9 | 39.5 | 4.20 |
| `M2-T3a` | ok | plain | 11.0 | 13.7 | 3.76 |
| `M2-T3b` | ok | plain | 19.8 | 35.6 | 3.04 |
| `M2-T6a` | ok | plain | 22.4 | 30.8 | 3.30 |
| `M3-D2spike` | ok | plain | 31.2 | 43.3 | 6.59 |
| `M3-R2` | ok | gradle | 18.5 | 19.7 | 6.29 |
| `M3-S1` | ok | plain | 10.4 | 18.7 | 7.44 |
| `M3-T11` | ok | plain | 14.7 | 16.8 | 6.24 |
| `M3-T12` | ok | gradle | 42.2 | 20.4 | 4.59 |
| `M3-T13a` | ok | plain | 51.3 | 51.8 | 6.84 |
| `M3-T16b` | ok | plain | 17.5 | 24.2 | 10.39 |
| `M3-T18` | ok | plain | 0.3 | 0.3 | 10.39 |
| `M3-T1a` | ok | gradle+loaded | 27.5 | 61.4 | 14.72 |
| `M3-T1c` | ok | gradle | 10.0 | 23.5 | 14.30 |
| `M3-T3a` | ok | gradle+loaded | 28.2 | 41.8 | 12.97 |
| `M3-T3b` | ok | gradle | 42.6 | 59.4 | 10.94 |
| `M3-T3c` | ok | plain+loaded | 51.6 | 71.0 | 10.07 |
| `M3-T4a` | ok | plain | 33.5 | 41.3 | 10.18 |
| `M3-T6` | FAIL (rc 1) | plain | 25.8 | 38.1 | 10.11 |
| `M4-F2` | ok | plain+loaded | 10.9 | 16.0 | 10.48 |
| `M4-F4` | ok | plain+loaded | 21.6 | 29.4 | 9.72 |
| `M4` | ok | plain+loaded | 19.8 | 24.2 | 8.66 |
| `M4-T15a` | ok | plain+loaded | 8.6 | 11.0 | 8.53 |
| `M4-T15b` | ok | plain+loaded | 10.8 | 14.4 | 7.42 |
| `M4-T16b` | ok | plain+loaded | 9.9 | 12.3 | 6.43 |
| `M4-T16c` | ok | plain | 10.6 | 12.2 | 5.60 |
| `M4-T16d` | ok | plain | 16.3 | 23.2 | 4.71 |
| `M4-T1a` | ok | plain+loaded | 6.2 | 8.5 | 4.22 |
| `M4-T1c` | ok | plain+loaded | 9.2 | 12.2 | 4.04 |
| `M4-T1d` | ok | plain+loaded | 24.9 | 38.7 | 3.05 |
| `M4-T1e` | ok | plain | 7.1 | 8.2 | 2.89 |
| `M4-T2a` | ok | plain+loaded | 31.2 | 35.0 | 2.29 |
| `M4-T2b` | ok | plain+loaded | 151.2 | 162.4 | 2.34 |
| `M4-T3a` | ok | plain | 17.3 | 20.7 | 2.35 |
| `M4-T3b` | ok | plain | 5.6 | 6.1 | 2.40 |
| `M4-T4a` | ok | plain | 18.5 | 29.1 | 2.87 |
| `M4-T4b` | ok | plain | 36.2 | 43.8 | 3.24 |
| `M4-T6` | ok | plain+loaded | 24.5 | 33.1 | 3.71 |
| `M4-T8e` | ok | plain+loaded | 46.0 | 49.1 | 2.35 |
| `M5-deeprow-f1` | ok | plain | 13.3 | 16.7 | 2.05 |
| `M5-diffmemo` | ok | plain | 13.0 | 19.1 | 1.89 |
| `M5-F3a` | ok | plain | 16.0 | 22.9 | 1.84 |
| `M5-F3b-f1` | ok | plain | 4.7 | 6.2 | 1.85 |
| `M5-F3b-f2` | ok | plain | 11.9 | 31.4 | 2.41 |
| `M5-F3b-f3` | ok | plain | 19.6 | 38.4 | 3.11 |
| `M5-F3b` | ok | plain | 33.1 | 42.9 | 2.93 |
| `M5-F4` | ok | plain+loaded | 36.9 | 46.9 | 2.50 |
| `M5-t0warm` | ok | gradle | 4.8 | 2.2 | 2.62 |
| `M5-T10a` | ok | plain | 25.6 | 17.0 | 2.66 |
| `M5-T10b-port` | ok | plain | 17.1 | 23.4 | 2.53 |
| `M5-T1a` | ok | plain | 11.3 | 13.9 | 2.62 |
| `M5-T1b` | ok | plain | 3.5 | 5.4 | 2.62 |
| `M5-T1c` | ok | plain | 16.9 | 21.9 | 2.61 |
| `M5-T1d-d3` | ok | plain | 11.2 | 16.0 | 2.36 |
| `M5-T1d` | ok | plain | 12.3 | 17.5 | 2.44 |
| `M5-T1-f1` | ok | plain | 36.5 | 45.9 | 3.25 |
| `M5-T1-f2` | ok | plain+loaded | 23.9 | 28.7 | 2.56 |
| `M5-T2a` | ok | plain+loaded | 56.7 | 68.1 | 1.76 |
| `M5-T2b` | ok | plain | 9.5 | 10.0 | 3.19 |
| `M5-T2c` | ok | plain | 30.4 | 44.3 | 2.54 |
| `M5-T2d` | ok | plain+loaded | 10.6 | 12.4 | 2.46 |
| `M5-T2-f1` | ok | plain | 23.5 | 30.6 | 3.04 |
| `M5-T7b` | ok | plain | 0.1 | 0.1 | 3.04 |
| `M5-T8-f1` | ok | plain | 2.2 | 3.4 | 3.04 |
| `M6-F1` | ok | plain | 10.7 | 20.9 | 3.73 |
| `M6-F2` | ok | plain | 18.7 | 28.0 | 5.48 |
| `M6-F4` | FAIL (rc 1) | plain | 20.9 | 31.3 | 5.85 |
| `M6-F5` | ok | plain | 23.8 | 34.9 | 6.34 |
| `M6-F7` | ok | plain | 12.8 | 17.1 | 6.06 |
| `M6-flake2-f1` | ok | plain | 14.4 | 25.0 | 8.64 |
| `M6-flake3-f1` | ok | plain | 32.3 | 4.4 | 5.28 |
| `M6-flake5` | ok | plain | 16.7 | 30.6 | 4.64 |
| `M6-flake6` | ok | gradle | 13.2 | 5.2 | 4.42 |
| `M6-flake7` | ok | plain | 23.9 | 32.2 | 4.44 |
| `M6-flake8` | ok | gradle | 26.3 | 32.1 | 3.69 |
| `M6-flake-f1` | ok | plain | 1.4 | 2.2 | 3.55 |
| `M6-G3` | ok | plain | 37.2 | 46.5 | 3.13 |
| `M6-G4-r` | ok | plain | 34.9 | 41.3 | 3.15 |
| `M6-G4` | ok | plain | 20.3 | 26.1 | 3.09 |
| `M6-G5` | ok | plain | 6.6 | 8.9 | 3.08 |
| `M6-G7` | ok | plain | 19.7 | 26.0 | 4.31 |
| `M6-P1-f1-mw` | ok | plain | 0.7 | 1.0 | 4.31 |
| `M6-P1-f1-p7` | ok | plain | 28.0 | 27.5 | 5.02 |
| `M6-P1-f1` | ok | plain | 24.8 | 31.2 | 4.45 |
| `M6-r12-f1` | ok | plain | 0.3 | 0.4 | 4.45 |
| `M6-S1-f2` | ok | plain | 66.4 | 64.0 | 17.12 |
| `M6-S1-f3` | ok | plain | 4.5 | 8.7 | 16.39 |
| `M6-T1a` | ok | plain+loaded | 52.2 | 85.1 | 9.09 |
| `M6-T1b` | ok | plain | 19.0 | 26.6 | 7.65 |
| `M6-T1c` | ok | plain | 21.5 | 30.1 | 6.33 |
| `M6-T1d` | ok | plain | 30.9 | 38.0 | 5.27 |
| `M6-T1e` | ok | plain | 9.1 | 14.1 | 5.95 |
| `M6-T2a` | ok | plain | 32.4 | 42.3 | 7.20 |
| `M6-T2b` | ok | plain | 18.5 | 19.5 | 6.38 |
| `M6-T2d` | ok | plain | 21.5 | 28.5 | 5.77 |
| `M6-T2g` | ok | plain | 11.2 | 17.0 | 5.58 |
| `M6-T2h` | ok | plain | 3.0 | 4.3 | 5.69 |
| `M6-T3a` | ok | plain | 15.2 | 22.5 | 5.23 |
| `M6-T3b` | ok | plain | 9.3 | 13.0 | 4.90 |
| `M6-T4a` | ok | plain | 17.7 | 24.0 | 6.47 |
| `M6-T4b-f1` | ok | plain | 19.6 | 29.2 | 9.12 |
| `M6-T4b` | ok | plain | 39.1 | 59.2 | 11.09 |
| `M6-T5` | ok | plain | 3.1 | 4.2 | 11.09 |

Raw CPU above 60 s, not judged (the gate divides by the probe's factor, and a loaded set's two runs are capped one by one): M2-T1a
66.5, M2-T1d 64.3, M3-T1a 61.4, M3-T3c 71.0, M4-T2b 162.4, M5-T2a 68.1 and M6-T1a 85.1 (all loaded, two runs each), and M6-S1-f2
64.0 (plain, at load 17.1).

### 5. The deep parts of the moved sets, alone (`bash run.sh --deep .`)

- ok: M3-T4a (204 s W), M4 (9 s), M4-T4a (42 s), M4-T4b (242 s), M5-T1c (192 s), M2-T6a (76 s), M5-F4 (177 s), M3-S1 (12 s).
- ok on the scratch root of section 3: M6-F4 (55 s, 61 Lean modules) and M3-T6 (67 s).
- Red, and `main`'s, not this change's. These are observations, not findings, and nothing was changed for them:
  - **O1.** `review/M3-T3c --deep` check 5 (b) compares `achates lean` with a Lean golden for each of the eight document fixtures.
    `docs/fixture-format.md` 15 says "There is no Lean golden or evidence result" for those, and check 1 already holds them to it.
    It is red on the eight `document/java/document/Doc*` (2,273 s W). Their goldens came with M6-G4-r (`4b4124dba`).
  - **O2.** `review/M1-S1 --deep` (Goldens over every javac fixture) is red on C1-S4's `java/spec/JdkArraycopyObjectOperand`
    (`fromMerge`, `intoMerge`: "M1 refuses it for ifeq, goto, invokestatic alone, so M2 must model it or refuse it with reasons of
    section 7 that the M1 scan cannot give"). The same two lines come with `HEAD`'s `Reemit.java`, and no javac golden moves here.
  - **O3.** `review/M4-T2a --deep` (the prototype's runs) is red on four kotlinc files whose null a model value cannot hold:
    OwnKtNullableField, OwnNullReturn, FieldDefaults and KRejects' `KRHold#<init>` (`model=UNSET` against `heap=None`; "NOT IN MODEL
    (null returned)"). This is the red recorded at M6-T1c's merge after M6-F5. No KRSeal line is among them.

  The affected deep of this task meets O1 and O3 if it selects those sets.

### 6. What I tried that did not break it

- The marked records read three ways: as M4's (a variant with a node `super` is open), by 3.1 (as brought), and by 3.1 without the
  chain's field clause (the plant). Only the third would write a structure for `KRSeal$A`, and the text forbids it.
- KS2.5 on KRejects' constructors from `javap`, D1 to D12 by hand. The delegation needs `KRSeal()V` to write nothing, and kotlinc's
  bytes give that. A `var n = 1` would add a `putfield`, and the chain would not be a delegation. That is a program for round 1, not a
  move here.
- KS4 on all 15 throwables of the jar, which gives the text's five and ten. The template's deletion was read against naming's
  template rule: the one entry was a platform callee with no model, and it now has one.
- The six goldens: no other golden, no promise file and no `assumes` word moves (`git diff main...HEAD --stat`).

No finding for round 1. The branch is ready for the gate on lane T after triage's regeneration of OwnKtNothing's evidence result.

## Lane-T gate before round 1 (builder-trusted, 2026-10-22): RED; stopped

Tested commit: `94481de23b81363ad6600f6e2d11111a07099c11`.
Diff range remains `main...M6-T4c`. The first line remains `status: requested`.
The reviewer's required pre-round-1 handoff `c81eae684` and triage's
OwnKtNothing evidence regeneration `bb396f700` are committed. Main
`dae958042` merged cleanly at `35ec2080b` (automatic tree exactly the
merge-tree preview), then rule 5's separate STATUS audit was committed at
the tested head. No main line was lost or union-restored.

One foreground `make gate`, lane T (nproc 4, cores 0,2,4,6, Q4/1, 7 GiB),
nothing else timed beside it: **FAILED**, `make` exit 2, set exit 1,
W369.8/1800 s, C1096.5 / f1.00 = judged1096.5/2400 CPU s.
35 check rows passed, one failed, three cancelled; remaining sets not reached.
The failing row is:

```text
review fixtures: M6-T6                       FAILED (1)         37.1   1473.1     28.0
```

**Owner: reviewer**, `tests/fixtures/review/M6-T6/run.sh` step 9 (F6/F8).
For each of kotlinc, javac and ECJ, `gen.G0000#sealedIf(I)I` and
`gen.G0000#sealedWhen(I)I` report `AMBIGUOUS_PATH (no M6 activation removes it)`.
The set ends `37 ok, 3 failed`. R11 and F7 pass. This is an assertion failure
within the unchanged tier budget and set cap. The person's stop rule ends
this session's validation: nothing is repaired or rerun. No round-1-ready,
activation or Done claim.

The [gate note](../notes/m6-t4c-gate.md) contains the full table and rule-5
reading; [exact set output](../notes/m6-t4c-gate/review-fixture-failure.txt),
[table](../notes/m6-t4c-gate/gate-table.txt), complete raw log `gate.log.gz`,
preflight, result and host-load readings are beside it. Item-11 root commands
and both pre-gate hook T0s passed; no native-trace stop. After the final
STATUS edit the required foreground root command passed once (exit 0,
W0.468 s); the ordinary pre-commit T0 decides the record's commit.

## Round 1: waits for a green lane-T gate; no verdict (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed)

**The precondition does not hold.** I checked on `b7a749ce2` (clean; nproc 4, cpuset `16-19`, measured).
- The request is committed: first line `status: requested`, range `main...M6-T4c`. The step before round 1 (`c81eae684`) and
  triage's OwnKtNothing evidence (`bb396f700`) follow it.
- The branch's last lane-T gate, the only one after the request, is **red**: `94481de23` (main `dae958042` merged at `35ec2080b`),
  `make` exit 2. `review fixtures: M6-T6` fails at step 9 (F6/F8) under kotlinc, javac and ECJ, with `gen.G0000#sealedIf(I)I` and
  `gen.G0000#sealedWhen(I)I` `AMBIGUOUS_PATH (no M6 activation removes it)` ("Lane-T gate before round 1" above). No later gate is
  recorded, and `main` is still `dae958042`.

So round 1 waits. There is no verdict and no fixture filed (`tests/fixtures/review/M6-T4c/` is not created), and the first line stays
as it is. The step before round 1 had no finding, so there is no earlier repair to read.

**Whose the red is (read, not repaired).** The gate record names the reviewer owner of review/M6-T6's step 9. By the texts, both the
set and this branch's checker are right. The red comes from `main`'s m6 generator recipe, and this branch's lifter is only what lets
the checker reach it:
- *Measured on this head* (`build/rv4c-r1/`, not committed). Steps: `achates gen --seed 1 --count 50 --features m6 --lang both
  --strict`, then `G0000.java` under javac, then `achates extract --closure` of the two entries, then `achates check`. Both methods are
  `REJECTED [AMBIGUOUS_PATH]` with no other reason. The variants' constructors and methods are accepted. The generated source (section
  14's recipe, as M6-T6's F3 (a) and F7 repairs left it):
  `G0000Shape x = k > 0 ? (G0000Shape) (Object) new G0000Point(k) : k < 0 ? (G0000Shape) (Object) new G0000Pair(k, -k) : (G0000Shape)
  (Object) new G0000Empty(); if (x instanceof G0000Point p) return p.value(); …`.
- *The text.* `docs/ownership.md` 4, "Join": "`Ref(p) ⊔ Ref(q)` with `p ≠ q` is unusable: two paths". `x` joins three allocation roots
  `(A(s))`. "Uses" names "each reference argument of a `call`, the receiver included", and a binding "with two or more paths" there is
  "rejected with **`AMBIGUOUS_PATH`**". The narrowing is an `assign` of a local, which "copies the binding … unusable or not". 3.1, "Flow
  and narrowing", says: "the binding retains its original root and path … All rules for alias arguments, stores, returns and
  ambiguous paths continue." The test is no use, and the only refinements are KN4 (b)'s null ones. So the receiver of `p.value()`
  (`q.left()`, …) is `AMBIGUOUS_PATH` at every activation. The builder's note says the same: "Merging two fresh variant paths still
  reports AMBIGUOUS_PATH; no ownership rule was changed" (`docs/notes/m6-t4c-closed-trees.md`).
- *Why `main` is green.* Without this branch's lifter, both methods stop at a type reason, so the checker's join is never reached.
  M6-T6's F7 record measured "`sealedIf` and `sealedWhen` keep only `UNSUPPORTED_INSN:instanceof` (M6-T4c)", and `tools/reasons6.py`
  maps that reason to M6-T4c. With KS1 to KS3 lifted, the checker reaches the join. That review/M6-T6 is green on `main` is inferred
  from M6-T2c's merge after M6-T6's (`dae958042` after `5294adc29`); I did not rerun it there.
- *So it is no finding against M6-T4c:* the product follows ownership 4. Step 9's property (F6: every m6 method can be modeled at the
  activations that `docs/generator.md` 14 names) is false for these two methods, by the texts, as soon as M6-T4c's code lands. It is
  a defect of `main`'s generator (M6-T6, `M6Programs`' hierarchy methods), and M6-T6's round-1 F3 (a) proposed this shape ("it reads
  clean" was Must6's must-analysis reading, not the checker's). No change to the set or to this branch's code makes the gate green
  without loosening a rule or a check.
- *Repair, for the generator's owner (routed under "Needs a human" in `STATUS.md`):* at every use, a hierarchy method's node local
  holds one allocation. For example, each arm declares, tests and uses its own local. The repair keeps F1's proved narrowings, F7's
  kotlinc cast form on each arm, KS5's `instanceof` chain and R11. Only a tree with M6-T4c's lifter shows the reason, so review/M6-T6's
  step 9 can judge the repair only on this branch after `main` is merged again. Another route is a text from the architect that
  refines a multi-path binding at a type test, as KN4 (b) refines nullness. That would change ownership 4's rules and is not this task.

The root Gradle command (decision 'M4-S3', item 11) ran first, in the foreground: rc 0, no output, no M6-flake3 stop. Nothing timed
ran.

**Next:** the person's or the operator's route for the generator's repair on `main`. Then `main` is merged here and a green lane-T gate
is recorded after it. Then round 1.

## review/M6-T6 after the m6 recipe repair (reviewer, 2026-10-22, lane L2 (cores 9,11); a step, no verdict): F1 and F2 for the builder; stopped

**Checked first.** On `b9f6a1fc6` (clean), the first line `status: requested` is committed (`git show HEAD:docs/reviews/M6-T4c.md`).
It stays as it is. Nothing timed ran.

**The route is answered.** The operator took my stated repair on this branch, by `docs/notes/person-standing-answers.md` (`8f20f80f`),
and not the text route. The "Needs a human" item is marked answered and kept.

**The repair read** (`b9f6a1fc6`: `M6Programs`' two hierarchy methods, section 14's hierarchy sentences, the note
`docs/notes/m6-t4c-hierarchy-recipe.md`). I read it against my stated repair ("Round 1: waits …" above) and against the texts.
The node is still F7's conditional of three allocations, and the tests are still on it. Each arm returns a value of `k`, and a narrowed
copy (Kotlin `val p: P = x`, Java's pattern binding) is left unused. On the code, no finding:
- *At every use, the node local holds one allocation:* there is no use. Ownership 4's "Uses" lists no test. `assign y (load x)` "is
  not a use". 3.1's narrowing "copies the same reference". So neither the three-path local nor a narrowed copy of it is ever
  judged. This branch's product agrees: the builder measured both methods `ACCEPTED` under the three compilers.
- *F1's proved narrowings kept.* Measured (seed 1, G0000, review/M6-T6's flags; `docs/reviews/M6-T4c/recipe-g0000.txt`). Under
  kotlinc, javac and ECJ, each `checkcast` to a variant is `aload 1; checkcast P; astore` on the fall-through of `ifeq` after
  `instanceof P` of the same local. `sealedIf` has 2 narrowings and `sealedWhen` has 3. None is dropped for being unused.
- *F7's cast form kept.* `nodes()` is unchanged: `checkcast <P>Shape` follows each constructor under each compiler.
- *KS5 kept.* kotlinc's `sealedWhen` is the `instanceof` chain (four tests, the guard `iflt` after the first), with no
  `invokedynamic`.
- *R11.* The m1 to m5 recipes are untouched (the diff is in `m6`'s methods only). I did not run step 6 (stopped below). The builder
  recorded 441 requests equal.
- *The departure from my example* ("each arm declares, tests and uses its own local") is right, and the note's measurement holds.
  kotlinc 2.4.20 folds the test of a local that holds one allocation (`docs/reviews/M6-T4c/fold/fold.out`: no `instanceof` in
  `FoldKt`). So kotlinc's class files would carry none of the task's "instanceof forms of KS5". By the texts, a live test of a
  variant needs two variants in the binding: two paths, and then no use through it (ownership 4). The other way, a helper that
  returns the node, puts a node at the boundary, which is KS7's form and waits for M6-T4e. My example was wrong for kotlinc, and the
  builder's shape is the one the texts leave.

**F1 (section 14 as brought, and the note): a false reason, by KS3.2.** Section 14 now says: "A local that holds one allocation could
not carry a live test: kotlinc folds a test it can prove, and the cast after it is then a narrowing that no test proves (KS3.2)."
The first half is true. The second half is false by the text it cites:
- KS3.2 (`plan/M6-tasks.md`, "KS3. The test and the cast"): "`checkcast P` of an operand whose analysis type is a class C of a tree:
  P is C, or above C in the tree: L36 as today, no statement".
- L36 (`docs/ir-spec.md`) keeps the entry across a cast that cannot throw: "The entry stays as it is, with the type that the
  analysis gave it". So after kotlinc's `new Pt; …; checkcast Sh; astore`, the local's analysis class is `Pt`. The later
  `checkcast Pt` is "P is C": no statement and no narrowing, with nothing to prove.
- *Measured on this branch* (`docs/reviews/M6-T4c/fold/`, `fold.sh` on `Fold.kt`, output `fold.out`). The three folded forms are
  `armLocal`, `oneLocal` and `oneLocalNarrow`, the last being the note's `val p: Pt = a`. `achates extract --closure` types `a`
  (and `p`) `Lfold/Pt;` and writes no `narrow` member. `achates check` gives `ACCEPTED`, no reason.

The note repeats the claim: "a narrowing that no test proves (ir-spec L36, KS3.2 …), so review/M6-T6 step 4b's F1 would fail". The
step-4b half is true of my tool, not of the texts (O1).
*Repair (text only):* give the measured reason. kotlinc folds the test, so its class file has no `instanceof` for that local. The
hierarchy is then inspected by no test in kotlinc's output, which loses the task's KS5 forms and `M6GeneratorTest`'s count. The cast
it leaves is L36's "P is C", not a narrowing. Correct the note's sentence the same way. No code moves.

**F2 (section 14 as brought): the arms' values name `sealedIf`'s only.** Section 14 says: "each arm returns a value of `k` that its
variant fixes (`k` for a `Point`, `-k` for a `Pair`, 0 for an `Empty`)". `sealedWhen`, as written and as the note and the STATUS
line state it, returns `k + k` for a `Pair`, `k` or `-k` for a `Point` (its guarded arm and its second arm), and `-1` on `else`.
*Repair (text only):* name each method's values, or say that the parenthesis is `sealedIf`'s.

**O1 (mine, for the next step): review/M6-T6's `tools/Must6.java` reads the folded cast against L36.** On `Fold.kt` it reports
`checkcast#2 fold/Pt on fold/Sh: unproved narrowing (KS3.2)` (`fold.out`). It types a cast's operand by the type of an earlier
upcast, where L36 keeps the entry's own class. It changes no reading of the repaired recipe: there, every variant cast follows a test
on the three-variant join, whose analysis class is the node (L30), and the readings agree. In the next step I bring Must6 to L36 and
add a hand probe of the folded form (expected `clean`, derived from KS3.2's first case). The unproved probes stay unproved. This is
not a loosening: it is the text's reading.

**Not done (stopped at F1 and F2, as the person's instruction says).** All of the following wait for the builder's text repair and
the next step:
- review/M6-T6 brought to this branch (`tools/reasons6.py`'s M6-T4c reasons read as landed, as M6-T1c's are);
- its planted forms, among them the shared node local, run against step 9;
- the set plain and `--deep` under the three compilers;
- the gate sets that read generator output.

I ran no set.

Item 11's root Gradle command ran in the foreground before the commit: rc 0, W2.8 s (up to date), no M6-flake3 stop.

**Next:** the builder repairs F1 and F2 in section 14 and in the note, as text only. Then the reviewer's step on review/M6-T6 again.
Then the lane-T gate, then round 1.

## Round 1: waits again for a green lane-T gate; no verdict (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed)

**The precondition does not hold.** I checked on `ef29ef71c` (clean; nproc 4, cpuset `16-19`, measured):
- The request is committed: first line `status: requested`, range `main...M6-T4c` (`git show HEAD:docs/reviews/M6-T4c.md`).
- The branch's last lane-T gate is still the red one on `94481de23` ("Lane-T gate before round 1" above). No gate is recorded after
  it: nothing under `docs/notes/m6-t4c-gate*` changed after `b7a749ce2`, and builder-trusted's last line (`ef29ef71c`) says that its
  lane-T continuation stopped before any merge or gate, because the reviewer's green handoff on review/M6-T6 is not committed.
- The steps before that gate are still open. Section 14 of `docs/generator.md` still has F1's sentence ("the cast after it is then a
  narrowing that no test proves (KS3.2)") and F2's parenthesis ("`k` for a `Point`, `-k` for a `Pair`, 0 for an `Empty`"). The note
  `docs/notes/m6-t4c-hierarchy-recipe.md` still has F1's sentence. So the reviewer's step on review/M6-T6 has not run again.
- `main` has moved since the red gate: it was `dae958042` then and is now `f25a12756` (Merge M6-S1-f4, 44 commits after it). Any later
  lane-T gate must come after `main` is merged again.

So round 1 waits. There is no verdict and no fixture filed: `tests/fixtures/review/M6-T4c/` is still not created. The first line stays
`status: requested`. No earlier round had a finding, so there is no repair of a round's finding to read. F1 and F2 belong to the step on
review/M6-T6, and they are still open.

The root Gradle command (decision 'M4-S3', item 11) ran first, in the foreground: rc 0, W4.0 s (up to date), no M6-flake3 stop. Nothing timed
ran.

**Next, unchanged:** the builder repairs F1 and F2 in section 14 and in the note, as text only. Then the reviewer's step on review/M6-T6
again (reasons6's M6-T4c as landed, the shared-node-local plant at step 9, plain and `--deep`, the gate sets that read generator
output). Then `main` is merged here, a green lane-T gate is recorded after it, and then round 1.

## review/M6-T6 after the text repair (reviewer, 2026-10-22, lane L2 (cores 9,11); a step, no verdict): review/M6-T6 green on the repaired recipe

**Checked first.** On `2443f2268` (clean; nproc 2, cpuset `9,11`, measured), the first line `status: requested` is committed
(`git show HEAD:docs/reviews/M6-T4c.md`). It stays as it is. Nothing timed ran; no gate.

**F1 and F2, read against their statements: both repaired as stated, no defect by the texts.**
- *F1* (section 14 and the note). Section 14 no longer says that the cast is a narrowing that no test proves. It says: "kotlinc folds
  a test it can prove, so its class file has no `instanceof` for that local. The hierarchy would then be inspected by no test in
  kotlinc's output, which loses KS5's `instanceof` forms and `M6GeneratorTest`'s count of them. The cast that kotlinc leaves is L36's
  "P is C" (the entry keeps the class the analysis gave it), not a narrowing." That is the stated repair. It is true by the texts:
  ir-spec L36 ("The entry stays as it is, with the type that the analysis gave it"); the tree addition of L36 (ir-spec, "L36's test
  and cast (KS3)": "P equal to C, or above it, writes no statement"); KS3.2's first case; "the `instanceof` forms of KS5"
  (`plan/M6-tasks.md`); `M6GeneratorTest` lines 154-156 (`instanceofCount(...) >= 2` for both methods). The note's bullet says the
  same, cites the measurement (`fold/`), and drops "so review/M6-T6 step 4b's F1 would fail". No other text on the branch keeps the old
  claim (`git grep 'no test proves'` outside `docs/reviews`: none).
- *F2* (section 14). It now names each method's values: `sealedIf` `k`/`-k`/0, `sealedWhen` `k` (guarded, `k >= 0`), `-k`, `k + k`, 0,
  `-1`. I read them against `M6Programs.java`'s Java twin (lines 199-221) and Kotlin program (lines 325-364): each arm's value is as
  stated, under both languages.

**The steps of my record at `79b0b63ac`, run.** The set's changes are in `tests/fixtures/review/M6-T6/` only. Scratch in
`build/rv4c-s3/` (not committed).

1. *`tools/reasons6.py`: M6-T4c landed.* `LANDED` adds M6-T4c (the branch's lifter, which merges with this set). It also adds
   M6-T2c: it is merged in this branch's base (`dae958042`, the merge base with `main`). Leaving its J rows as removable later would
   be looser than the texts (round 3's lesson, F8: a merged activation is landed). That is a tightening, not a loosening.
   The header and run.sh's step 9 comment say so. A by-hand check of the reading (`landed.txt`) injects one reason into copies of
   this head's real manifests and reads them with the old and the new `reasons6.py`:
   - `UNSUPPORTED_INSN:instanceof` (javac `sealedIf`), `UNSUPPORTED_TYPE:Lgen/G0000Shape;` (kotlinc `sealedWhen`) and
     `UNKNOWN_EXTERNAL:java.lang.Integer#divideUnsigned(II)I` (ECJ `uintDivide`): `ok` before, `FAIL ... has landed` now;
   - a K row (`kotlin.UInt#constructor-impl(I)I`, M6-T2f, not merged, named in section 14): `ok` in both, as it must be.
2. *O1, brought to L36: it bears on this branch.* This branch's lifter is the product of L36's tree reading (KS3.2), and step 4b's F1
   is the reviewer's reading of the same rule in the gate. Before, `Must6` typed a cast's result by the cast's type, as ASM's
   SimpleVerifier does. Now it follows L36: a `checkcast T` that cannot throw keeps the entry and its class. The operand must be an
   object class C read in the run (not an interface). T must be C, a superclass of C or an interface that C implements, by the run's
   class files. T must be accessible (public or in the caller's package; `java/lang/Object` always). Being no statement, such a cast
   also keeps the entry for KS3.3, so its store is `assign(y, load x)`. Any other cast is as before. Two further readings come with
   it, so that the change loosens nothing:
   - *a cast across the tree* (P and C classes of one tree, neither above the other) is a new fact, and step 4b's F1 fails on it
     (KS3.2: "Any other cast in a tree is `UNSUPPORTED_INSN:checkcast`"). The old typing could not see such a cast: it read
     `foldedOther` and `upAcross` below as `clean`.
   - *KS5's count*: step 4b now counts the `instanceof` instructions of each `kotlin:sealed-*` method of the program, at least 2 under
     each compiler (section 14 as repaired; `M6GeneratorTest`'s count). Under L36, kotlinc's folded form is no unproved narrowing.
     Without the count, the set would pass the shape that section 14 says loses the test (see `fold-kt` below). The number of
     method-compiler pairs is read from the manifest, not fixed (round 1's F5).

   Five hand probes, each line derived by hand (the set's README, "`expected/must-probes.txt`, derived by hand"):
   - kotlinc `folded`: `clean`;
   - kotlinc `foldedOther`: `checkcast#2 probe/B on probe/A: across the tree`;
   - javac and ECJ `copyCast`: `clean` (the copy through `(JS) (Object) s` shares s's class);
   - javac and ECJ `upKept`: `clean`;
   - javac and ECJ `upAcross`: `across the tree`.

   Measured on this branch's product, outside the set (`achates extract --closure`, `achates check`):
   - `folded` and `upKept`: `ACCEPTED`, local typed as the variant, no `narrow`;
   - `foldedOther` and `upAcross`: `REJECTED [UNSUPPORTED_INSN:checkcast]`;
   - `copyCast`: two `narrow` members, so both narrowings are proved; its only reason is `mk`'s node return (KS7).

   The 17 earlier probe lines are unchanged. On the generated G0000 to G0004 the readings are unchanged: the same five K-row facts,
   F1 ok. `fold/fold.sh` now prints `clean` for the three folded methods (`fold/fold-after-o1.out`; `fold.out` keeps the old reading).
3. *The old shared node local, planted* (`tools/plant4c.sh`, by hand, in `plant78.sh`'s form: a planted generator jar in a stand-in
   root). 5 ok, 0 failed, W100 s:
   - `none`: 41 ok;
   - `shared-node` (`b9f6a1fc6` taken back, both languages): step 9a FAILs under kotlinc, javac and ECJ, each with
     `gen.G0000#sealedIf(I)I: AMBIGUOUS_PATH (no M6 activation removes it)` and the same for `sealedWhen`, and nothing else (38 ok,
     3 failed);
   - `shared-node-kt` and `shared-node-java`: step 9a under the planted half's compilers alone, plus step 5's twins (the old arms
     return `q.left() + q.right()`, 0, for a `Pair`, where the head returns `-k`);
   - `fold-kt` (Kotlin's `sealedIf` with one allocation per node local, the note's `oneLocalNarrow` form on both arms): step 4b's KS5
     count alone (`kotlinc gen/G0000#sealedIf(I)I: instanceof 0`). F1 holds under L36, the twins agree, and step 9a takes it.
4. *review/M6-T6 alone, under all three compilers, on this head with the changes:*
   - plain: **41 ok, 0 failed** (W18.6 s, 25.3 CPU s, load 4.5 to 5.5). Step 9: kotlinc 30 m6 methods, 4 refused (the K rows,
     M6-T2f); javac and ECJ 29, 0 refused; `sealedIf` and `sealedWhen` `ACCEPTED` under the three.
   - `--deep`: **117 ok, 0 failed** (W65.0 s, 92.2 CPU s, load 4.7 to 5.1).

   The earlier rounds' plants on the changed set:
   - `tools/plant78.sh`: 7 ok, 0 failed (W140 s).
   - `tools/plant6.sh`: 6 ok after one text fix. Its `alias-back` row still named step 9a's round-2 prefix `FAIL F6 G0000 kotlinc`;
     the line reads `F6/F8` since round 3 (`9649f59cb`), so that row was stale since then, not by this step. The plant was caught
     all along (9a `ALIAS_RETURN`, 9b).
5. *Each gate set that reads generator output, alone.* By `git grep` over `tests/fixtures/review/*` for `achates gen`, `diff`,
   `affected`, `mutate`, `reduce`, `--generated`, `GenRun`/`achates.gen`, then by what each plain `run.sh` (the gate's form) runs:
   - **review/M6-T6** (above).
   - **review/M3-T4a** (`achates gen --count 30 --seed 7`, gen's default `m2`; its `reads` has `cli`, not `cli loaded`): alone,
     **all checks pass** (W18.9 s, 23.0 CPU s, load 0.9 to 1.1).
   - Not in the gate's plain runs: `mutate --check-patches` is `--deep` only (M3-T18, M4-F4, M5-F3a); `diff`/`fixtures dump` with
     `--generated 0` (M3-T6, M4-T3b, M5-T2c, M5-F3a's mutant diff, M6-G4, M6-G4-r); by-hand probes (M5-mutdeep-f2's `probes*.sh`,
     M6-G3 `step0/`, C1-S4-f1 `step0/`, C1-S5-f1 `step0/`).

   The differential's seed set (`DiffUnits.SEED_SET_FEATURES`, m5) and gen's default (m2) are under R11, and step 6 has 441 requests
   equal, so only m6 output moved on this branch.

**What I tried that did not break it** (beyond the plants):
- the F1/F2 sentences against the code and both languages' bytecode;
- `upKept`/`copyCast`-style copies through a non-throwing cast under javac and ECJ;
- reasons that the landed activations would have removed, injected;
- folded forms under kotlinc (`fold/`).

Item 11's root Gradle command ran in the foreground before the first commit: rc 0, W2.9 s (up to date), no M6-flake3 stop.

**Next:** `main` merged here, then a green lane-T gate recorded after it, then round 1.

## Lane-T gate after the repaired recipe (builder-trusted, 2026-10-22): GREEN; round 1 next

The required committed handoff is `24c5466d0`: “M6-T4c reviewer,
review/M6-T6 green on the repaired recipe; the gate on lane T next”.
The stop in `ef29ef71c` is marked answered in STATUS.md with its words kept.
Lane T checks passed: nproc 4, cpuset `0,2,4,6`, cpu.max `400000 100000`,
7 GiB. No other validation ran beside the sequential foreground commands.

Main `f25a127562625e3c622c5710f6f3dfcbd6ea46e9` merged without conflict
at `d51b79f14`, exactly the merge-tree preview. The rule-5 STATUS reading
is committed separately at `063c93b02`: 19 added lines, none deleted,
only this branch's history; no line removed by main was restored.
Item 11 ran once before each commit (exit 0, W167.01 s / W162.91 s),
then both ordinary hook T0s passed; no M6-flake3 stop.

**Tested commit: `063c93b02dd4abf1c818bbedde6bc3893c532b15`.**
One foreground `make gate`: **PASS, exit 0, `total ok`**,
2026-10-22 21:04:11–21:16:28 UTC. **157 check rows / 134 review sets all ok**
(134 fresh rows, 23 memoized), W736.7/1800 s, C2313.6/f1.00 =
judged2313.6/2400 CPU s, Q4/1. Wall exceeds 600 s; CPU stays within its
share under CLAUDE.md / PLAN §10.3 item 8. No set over its cap,
cancellation, limit end, reader refusal or rerun.

`review/M6-T6` is **41 ok, 0 failed**, W22.3 s, CPU26.6/f1.06 =
judged24.9 s. This answers the old gate's step-9 red on the repaired
recipe. No repair was made in this gate-only session.

[Complete table, logs, heads, rule-5 audit and load samples](../notes/m6-t4c-gate2.md).
The table is also under this task's Tasks in progress line. The request
first line and `main...M6-T4c` range are unchanged. **Round 1 next; no Done
line, dry run, activation or affected-deep claim.**

## Round 1 (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed): REJECTED, F1

**Precondition met.** The request is committed with its first line `status: requested`, and the lane-T gate after it is recorded
green: builder-trusted's `make gate` on `063c93b02` (`total ok`, 157 rows / 134 sets, `review/M6-T6` 41 ok), recorded at `0a8d4f132`.
Head at the start: `0a8d4f132`, clean. Lane S2 as measured (nproc 4, cpuset 16-19); no gate and nothing timed here.

**Earlier findings.** None was carried into round 1. The step's F1 and F2 (`docs/generator.md` 14 and the recipe note) were repaired at
`2443f2268` and read green at `24c5466d0`; `git diff 24c5466d0 HEAD` is empty on `docs/generator.md`, the note, `generator/`,
`frontend/`, `review/M6-T6` and the texts, so that reading stands. The golden changes are the six that the request names, each with
its stated reason (KS4 for OwnKtNothing; KS1, rule 5 and KS2.5 for KRejects); `docs/promise/**` and the manifest's words are untouched.

**The property.** A lifted closed-tree method means what its bytecode does (`docs/ir-spec.md` 4.1, and section 6: "These rules are
sufficient for the lifter's output to represent its input"). L30's join makes a node of two variants of one tree, and it "causes
ordinary flows to use the injection of ownership 3.1" (6.1); a `test` reads the tag of the value that the place holds (3.2.4); a
narrowing is marked only where 6.1's must-analysis proves it on those values (KS3.3); and the run stops only where 7.3 says (CF, Nest),
never for a program of this form.

### F1: a local slot joined to a node is read from a local that no store on the path wrote

`TypeAnalysis`' new join gives a slot that holds V1 on one path and V2 on another the node N at the join (L30). The translator's
`storeReference` writes the IR local of the stored value's own class, (slot, V1) or (slot, V2) (L1: one local per pair (slot, type);
kotlinc's `checkcast N` after each `new` cannot throw, so the value keeps its variant, L36). Its `loadReference` reads (slot, N), the
slot's type at the load. No store writes (slot, N) on a path that stored a variant, and nothing injects there: L15's `flush` does it
for a stack position (it writes each successor's type), but no rule of the translator does it for a local. On `main` the same join was
`java/lang/Object` and the load a type row (`UNSUPPORTED_INSN:aload`), so this is the branch's. Three symptoms, under javac, ECJ and
kotlinc alike:

1. **The run stops** when no store of the slot has the node's type: `N x; if (k > 0) x = new V1(k); else x = new V2(k); return x
   instanceof V1 ? 1 : 0;` (and `N x = new V1(k); if (k > 5) x = new V2(k); …`, and a loop whose back edge stores V2): `achates extract:
   … at offset 25 (aload): a load of slot 1 as Lreview/SlotJoin$N;, which no parameter or store gave that type`, exit 2, no document for
   any entry of the run. 7.3's stops are CF and Nest only; the texts give these methods lifted, with the injection, and accepted.
2. **The lifter's own validator stops the run** when another path stores the node: a loop whose back edge stores a joined value
   (`x = i >= 0 ? new V2(i) : x;`) and whose first pass comes through the V1 store: `the lifted document is invalid (a bug of the lifter):
   V-USE-2 … "l1" is not assigned on every path that reaches this use`.
3. **A wrong model is accepted** when an earlier store had the node's type: `N x = k > 0 ? new V1(k) : new V2(k); if (k > 5) x = new
   V2(k); return x instanceof V1 ? 1 : 0;`. The arm writes `l1_1` (V2) and the test reads `l1` (N), which still holds the V1 of the first assignment.
   ACCEPTED, and the tool's own differential: k = 6, 7, 8 give 1 in the model and 0 on the JVM. With `V1 v = (V1) x;` after the arm, the
   cast is marked `narrow` (its fact survives on the stale `l1`, which the arm's store did not kill) and the method is ACCEPTED, while the
   JVM throws `ClassCastException` for k > 5: KS3.3 ("Any other assignment to y removes y from its old class … and gives it no fact")
   gives `UNSUPPORTED_INSN:checkcast`. In a method that another row refuses, the type-row projection (same translator) drops that cast's
   row: `UNSUPPORTED_INSN:astore, :aload` only, where section 7's independent rows and 7.3 give `:checkcast` too.

**Repair.** The injection at the store, as the text says the join causes and as `flush` already does for the stack: when `astore`
stores a value of class C into slot s, it also assigns every IR local (s, D) of the method's slot types whose D is a node above C in
C's tree (`l_D := load l_C`, after L3's materialization of pending reads of `l_D`), and the constructor's `firstStore` names those pairs
at that store. Then each load at the node's type reads the slot's current value, and KS3.3's transfer kills the old facts at each store.
The reviewer's prototype of this is `tests/fixtures/review/M6-T4c/tools/f1-prototype.patch` (not product code; its `LiftFailure` from
`trees()` in the constructor is wrapped crudely). With it given by `run.sh --plant`, the set is green: the 19 judged methods pass with
their differentials, and the controls are unchanged. (If the builder reads L1/L30 as not saying where a local's injection is written,
that is the architect's text to settle. Until then a method of this form is a refusal, never a stop or a stale read, and the fixtures'
ACCEPT verdicts would then be read again against that text.)

### Fixtures filed: `tests/fixtures/review/M6-T4c/` (README.md)

| Fixture | Compilers | Judged | On the branch |
|---|---|---|---|
| `SlotJoin.java` | javac, ecj | `ifElse`, `varThenIf`, `loopBack`, `loopFirst`: ACCEPT, `diff+monitor` | the run stops (symptoms 1, 2), each of the four alone |
| `SlotJoinK.kt` | kotlinc | `varThenIf`, `loopBack`, `loopFirst`: ACCEPT | the run stops (1, 2) |
| `SlotStale.java` | javac, ecj | `stale` ACCEPT; `staleCast` REJECT `UNSUPPORTED_INSN:checkcast`; `staleCastMixed` REJECT `UNSUPPORTED_INSN:astore, :aload, :checkcast` | differential 3 mismatches in 17 rows; ACCEPTED; the cast's row missing (3) |
| `SlotStaleK.kt` | kotlinc | `stale` ACCEPT; `staleCast` REJECT `UNSUPPORTED_INSN:checkcast` | as SlotStale.java |

`run.sh` (no wall-clock limit, one JVM at a time): lint and build; `achates evidence --with-waiting` on each fixture (with each method
extracted alone when a unit stops); the controls, `tools/probes/Controls4c.java`, the same methods with every store of the node's type
(a stack join before the `astore`), pinned in `expected/controls.txt`: accepted, or refused with exactly the fixtures' reasons. They pass
on the branch and show that the checker gives the fixtures' verdicts on documents that inject. On `0a8d4f132`: **3 ok, 15 failed**
(W21.8 s, U26.0 + S3.5 CPU s); with the prototype: 7 ok, 0 failed (W22.8 s, about 30 CPU s, six Lean packages). The gate runs the set
from this commit, and it stays red on this branch until F1 is repaired.

### What I tried that did not break it

- **KS1's closure** with ASM-built trees: a listed non-public class in another package (no mark), the same class public (marked; the
  JVM permits it in one module), a listed class that cannot be written (no tree; the variant's `super()` is then `UNKNOWN_EXTERNAL`).
  Rule 5's records and the marks of nested trees (javac, kotlinc) are in the attribute's order.
- **KS3.3 on structured shapes** (javac): labelled `continue`/`break` out of nested loops, `do`-`while`, `while (true)` left by a
  `break` on the test, a `switch` with fall-through after the test, short-circuit `&&`/`||` and a ternary condition, a nested node's test
  then a variant's, a test of a variant then a cast to its node: each lifted with its narrowings and accepted, each proof true on its
  paths, and no disagreement between the block analysis and the validator's structured one. Stored test results (`boolean b = x
  instanceof V1`) prove nothing.
- **The type-row projection** in methods refused at step 3 by another row, with an `Object` local (the int[]/long[] join) passed to a
  static, a virtual and a JDK call, to `equals`, and with a guarded cast: no stop, and the unproved cast's row is reported (the guarded one
  not). With String operands the methods are refused at steps 1, 2 or 4 first, so no projection runs (L12).
- **Delegations**: `linkedMember` refuses a protected constructor from another package (D5) and a private one from another class
  except by `Delegations`' nest path; kotlinc's nested marker chains (`WB(I)V` through `WM`'s and `WN`'s markers) are dropped and
  accepted; `thisReceivers` counts words, so a `long` argument does not move the receiver.
- **KS4 and kotlinc's `when`**: kotlinc 2.4 compiles even a two-arm exhaustive `when` over a sealed subject to `typeSwitch`, which is
  `INVOKEDYNAMIC` as 6.1 says; the nested `is` chain is accepted.
- **Observations (no finding):** kotlinc's `val x: N` assigned on two arms stores `null` into the slot first, and that null store into
  a slot of several class types is L22's refusal (`UNSUPPORTED_INSN:astore`), a coverage limit that the join now meets more often.

**Next:** builder-trusted repairs F1; a green lane-T gate after the repair; then round 2.

## Round 2 (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed): REJECTED, F2

**Precondition met.** The round-2 request is committed with its first line `status: requested (round 2)` (`6927efde2`), and the
lane-T gate after it is recorded green: builder-trusted's `make gate` on `fa6bf4521` (`total ok`, 158 rows / 135 sets, `review/M6-T4c`
7 ok), recorded at `7da10896b`. Between `fa6bf4521` and the head only `STATUS.md`, `docs/notes/m6-t4c-gate3*` and this file
changed. Head at the start: `7da10896b`, clean. Lane S2 as measured (nproc 4, cpuset 16-19); no gate and nothing timed here.

**F1 read against its statement: repaired as stated.** `Translator.referenceStoreTypes` gives, for an `astore` of class C into slot
s, C and every slot type of s that is a node above C in C's tree; `storeReference` writes the stored local and then `l_D := load l_C`
for each such D, after L3's materialization of the pending readers of `l_D`; the constructor's `firstStore` names those pairs at the
lowest-offset such store. That is the repair round 1 stated. `review/M6-T4c` unchanged, without `--plant`, on the head: **7 ok, 0
failed** (W15.8 s, U18.7 + S1.8 CPU s), the 19 judged method/compiler pairs with their differentials, the six controls equal.
`git diff 9ae98303c HEAD` touches only `Translator.java` and the new `ClosedTreeSlotsTest` among code, texts and fixtures: no golden,
no rule text, no fixture verdict, nothing under `docs/promise/`, no new `assumes` word.

**The property** (round 1's): a lifted closed-tree method means what its bytecode does (ir-spec 4.1, 6); L30's join makes a node of
two variants, and every flow into the node-typed place is an ordinary flow with the injection (6.1, ownership 3.1); a test reads the
tag of the value the place holds; a narrowing is marked only where KS3.3 proves it; the run stops only where 7.3 says (CF, Nest).

### F2: a parameter's slot joined to a node reads a local that the entry did not write

A JVM local slot gets its value from a store or, for a parameter, from the method's entry (JVMS §2.6.1; L1: "the parameter slots
start with the arguments", and "a parameter of an array or class type is the local of its slot and its type, and so is the
receiver"). Round 1's repair writes the injection where a store writes the slot; nothing writes it where the entry does. So when a
parameter's slot (`this` included) holds the argument, a variant V1, on one path and a V2 that an `astore` wrote on another, L30's
join makes the slot N, the load reads `(s, N)`, and on the entry path no statement assigned it. `firstStore` has the pair from the
V2 store's injection, so the translator names it, and the lifter's own validator stops the run: `achates extract: …: the lifted
document is invalid (a bug of the lifter): V-USE-2 … "l0_1" is not assigned on every path that reaches this use`, exit 2, no document
for any entry of the run. 7.3's stops are CF and Nest only, and the texts give the method lifted: the flow of the argument into the
node's local at the join is an ordinary flow with ownership 3.1's injection, and the tests read the tag alone. With the entry's
injection (below) each method is ACCEPTED and its differential equal. On `main` the same join was `java/lang/Object` and the load
the type row `UNSUPPORTED_INSN:aload`, so this stop is the branch's. It is the entry case of F1's defect, which round 1's statement
of the repair named only for the store; the builder implemented that statement exactly.

javac, ECJ and kotlinc never store another class into a parameter's slot: javac's and ECJ's `N x = p; if (k > 0) x = new V2(k);`
and `N x = this; …` copy into a new slot, an `astore` that round 1's repair covers (both accepted, differentials equal, tried below).
Bytecode that gives a later local the slot of a parameter that is dead after the copy has the shape, and the JVM verifies it: a
version-65 twin with frames written by hand (ASM, scratch) and the listing's version-49 classes stop the same way.

**Repair.** The injection at the entry, as round 1's at the store: for each class-typed parameter (`this` included) of class C in
slot s, the method's entry (L7's entry block, after its copies, so a loop header at offset 0 does not run it again) assigns every IR
local (s, D) of the method's slot types whose D is a node above C (`l_D := load p`), and 2.5 names the pair there (the text gives no
base for a pair first written at the entry; the parameter's name, as L7's copy has, is one choice; if the builder reads 2.5 as
silent, that is the architect's text). If the texts are read as not giving this flow, the method is a refusal (the type row that the
earlier join gave), never a stop; the fixture's ACCEPT verdicts would then be read again against that text. The reviewer's prototype
is `tests/fixtures/review/M6-T4c/tools/f2-prototype.patch` (against the branch's `Translator.java`, not product code): compiled into
a scratch class directory and given with `run.sh --plant`, the set is **8 ok, 0 failed** (W17.2 s, U20.2 + S2.1 CPU s), and
`fixtures golden --no-cache` with it planted gives all 2,031 IR documents, 2,031 manifests and 10,450 Lean modules equal (no
compiler-built fixture stores into a parameter's slot).

### Fixtures filed: `tests/fixtures/review/M6-T4c/` (README.md)

| Fixture | Compiler | Judged | On the branch |
|---|---|---|---|
| `ParamJoin.asm` (new) | assembler | `ifStore`, `loopStore` (a parameter's slot), `PJV1#thisStore` (`this`): ACCEPT, `diff+monitor` | the run stops (V-USE-2), each of the three alone |
| | | `ifStoreCopied`, the control (the argument first copied by an `astore` into another slot): ACCEPT | extracted alone; with the unit when the others pass |

The node `PJN` is a raw block (`PermittedSubclasses` has no directive, fixture-format 7.1); the assembler computes frames from the
ordinary blocks alone and cannot merge the two variants, so the classes holding the merges are at version 49 (no frames; HotSpot's
type-inferring verifier merges them at `PJN`). `run.sh` adds the listing to its evidence loop and the per-method extraction (a
`Class#method` entry for `thisStore`). On the head: **7 ok, 4 failed** (W18.3 s, U21.8 + S2.2 CPU s): the listing's evidence and its
three stopping methods; F1's four fixtures and the controls stay green. The gate runs the set from this commit, and it stays red on
this branch until F2 is repaired.

### What I tried that did not break it

Each a scratch fixture under javac and ECJ (and its kotlinc twin), `achates evidence` with the differential; none filed:

- **Slots reused by unrelated variables** (`{ V1 a = …; } { N b; if … b = new V1(k) else b = new V2(k); … }`, three scoped
  variables over an intermediate node and the root, kotlinc's scoped blocks): accepted, equal. The earlier variable's store now
  also assigns the later variable's node local, which on the JVM is the same slot: right by construction.
- **Nested trees and control flow**: an intermediate node and the root in one slot; a store of the other subtree's variant; loops
  over nested nodes; labelled `continue`/`break` with stores on both; `switch` fall-through; `do`-`while` with a joined back edge;
  a narrowing stored back into its own slot (`x = (V1) x`); a local declared `Object` (`Any`) that the analysis joins to the node:
  accepted, equal.
- **L3 across the injection**: the node read into an argument before an assignment in the next argument (javac, ECJ): accepted,
  equal. kotlinc's `run { x = … }` form is L22's null-store refusal (`UNSUPPORTED_INSN:astore`).
- **Uses of a joined node's value** (a field read through a narrowing, `x == null`): `AMBIGUOUS_PATH` by ownership 4's merge-paths
  (two roots meet at the join), the same as for the stack-joined forms; a test or a copy is no use. So a node local is read only by
  tests, copies and narrowings, and no accepted model can read a field through a copy taken before a write. Not a finding.
- **The type-row projection**: its refused `astore` (an opaque value, or `null` into a slot of several types) writes every
  representation of the slot, so no proof survives it.
- kotlinc 2.4 compiled an `if (x is KM) … else if (x is KV1) … else …` chain over a joined `var` into `typeSwitch`:
  `INVOKEDYNAMIC` (6.1), as round 1 found for a two-arm `when`.
- **Observation (no finding):** the injected pair is named after the lowest-offset store that writes it, so in the slot-reuse form
  the later variable's node local is `a_1` (the earlier variable's LocalVariableTable entry). 2.5 does not say whether an injection is
  a store "of the pair", nor the order between several pairs that one store needs (the code takes descriptor order). Names change no
  meaning, and no golden has the shape.

**Next:** builder-trusted repairs F2 (or the architect settles the entry flow); a green lane-T gate after the repair; then round 3,
the last before `rejected (three rounds)`.

## Round 3 (reviewer, 2026-10-22, lane S2 (cores 16–19); nothing timed): APPROVED

**Precondition met.** The round-3 request is committed with its first line `status: requested (round 3)` (`5b7923617`), and the
lane-T gate after it is recorded green: builder-trusted's `make gate` on `1e65ae9e7` (`total ok`, 158 rows / 135 sets, `review/M6-T4c`
8 ok, `review/M6-T6` 41 ok), recorded at `1256fdb6f`. Between `1e65ae9e7` and the head only `STATUS.md`, `docs/notes/m6-t4c-gate4*`
and this file changed. Head at the start: `1256fdb6f`, clean. Lane S2 as measured (nproc 4, cpuset 16-19); no gate and nothing timed
here. Item 11 (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`) ran once in the foreground before the first commit: exit 0.

**F2 read against its statement: repaired as stated.** `8a705c137` changes `Translator.signature()` alone among code, texts and fixtures
(plus the new `ClosedTreeEntryTest`): after L7's copies, for the receiver and each class-typed parameter (L7's narrow parameters and
the Kotlin marker excluded), every node type of its slot above its class (`referenceStoreTypes`, the destinations round 1's repair
uses at a store) gets the local `l_D := load p`, named by 2.5's unique rule from the parameter's name, in `out`, so in the separate
entry block that `runBlocks` makes whenever `out` is non-empty: a back edge to offset 0 reaches the first bytecode block and does not
run it again. That is the repair round 2 stated, and it is the same code as the reviewer's prototype. `review/M6-T4c` unchanged,
without `--plant`, on the head: **8 ok, 0 failed** (W17.3 s, U20.3 + S2.1 CPU s): the 23 judged method/compiler pairs with their
18 differential results, `ParamJoin.asm`'s three methods among them, and the six controls equal. F1 stays repaired as round 2 read it
(`git diff c2bba63cb HEAD` does not touch `storeReference`, `firstStore` or the flush). Since round 2 no golden, fixture, rule text or
`docs/promise/**` file changed; the six golden changes against `main` are the ones round 1 read with their stated reasons; no new
`assumes` word.

**2.5's base for an entry pair.** The request names the parameter's name as the base of a pair first assigned at the entry, the choice
round 2 offered; names change no meaning, no golden has the shape, and the request records the reading. Not a finding.

**The property** (rounds 1 and 2): a lifted closed-tree method means what its bytecode does (ir-spec 4.1, 6); L30's join makes a node
of two variants, and every flow into the node-typed place, from a store or from the entry's argument, is an ordinary flow with
ownership 3.1's injection; a test reads the tag of the value the place holds; a narrowing is marked only where KS3.3 proves it; the run
stops only where 7.3 says (CF, Nest).

### Fixtures filed

None: nothing I built breaks the diff. `review/M6-T4c` stays as filed in rounds 1 and 2 (`run.sh` and `README.md` now say F2 is repaired
at `8a705c137` and that `tools/f2-prototype.patch` no longer applies; the checks are unchanged).

### What I tried that did not break it

Scratch listings and sources under `build/rv4c-r3/` (assembler, javac, ECJ), each through `fixtures build` and `achates evidence` with
the differential, plus `extract --closure` and `check` to read the documents; none filed:

- **The entry injection in a constructor**: a variant's `<init>` that keeps `this` in slot 2 after the delegation, stores a new other
  variant into slot 0 on one arm, and writes `slot0 instanceof V1` into its own field through slot 2 (version 49, so HotSpot merges at
  the node). Lifted with `this_1 := load this` first, the delegation dropped (KS2.5), ACCEPTED; `new V1(k).t` from a static entry equals
  the JVM on -3..6. `Constructors.thisReceivers` still proves the delegation's receiver with the slot-0 store present.
- **Two parameters swapped through their own slots** (static, and `this` with a parameter in an instance method of the variant): one
  injection per slot at the entry, the stores' injections on the arm, both tests read the right values; ACCEPTED, equal.
- **A use of the argument before the join** (a field read through the parameter, then the join, then a test): ACCEPTED, equal; the
  entry copy is not a use and does not stale the parameter's binding.
- **L3 across a store into a joined parameter slot**: the node-typed load pending on the stack, a store of a new variant into the slot
  (its injection materializes the pending read first), then the test of the pending value and of the slot: ACCEPTED, equal.
- **L34 and KS7 through a variant**: a variant's own method (accepted, equal); a concrete method declared on the node called on a
  variant receiver: `UNKNOWN_EXTERNAL:review.R3Calls$N#g()I` (ownership 3.1, KS7); an abstract node method overridden by two variants,
  on a joined node receiver: `UNRESOLVED_DISPATCH` (6.1's L34: more than one target), as the text gives (javac, ECJ).
- **Read, no program**: `TreeNarrowings` (meets per edge, two arms to one block both met; the group relabelling keeps each group's id a
  member; `assign` and `AssignCall` are the only statements that assign a local; the proof's two-value reading), the flush's injected
  destinations against `endsWithDisagreeingNull`, the StackMapTable cross-check against a tree join (a frame may name the node, an
  ancestor or `Object`), and `ClosedTrees.join` (unreachable throw).
- **Compilers and parameter slots**: kotlinc 2.4's `tailrec fun walk(x: V1, k: Int)` does store into the parameter's own slot (measured:
  `aload_2; astore_0` before the `goto` to offset 6), but a value of the parameter's declared class, a final variant, so the slot never
  joins to a node; a node-typed parameter is KS7's `UNSUPPORTED_TYPE`. No compiler of the three stores another class into a
  parameter's slot, so the entry injection matters for bytecode that reuses a parameter's slot, as `ParamJoin.asm` does.

**Next:** the affected deep on lane T (builder-trusted), as a trusted task's approval requires; the triage dry run and the activation
remain later steps. The approval is of `8a705c137` with the gate on `1e65ae9e7`.

## Sets after the dry run (reviewer, 2026-10-23, lane S2 (cores 16–19); a step, no verdict): check 1 and review/M4-T2a read the closed trees; F3 for builder-trusted; stopped

Not round 4: no verdict, and the first line stays `status: approved`. Triage's record is committed (`9bb405164`, "dry run done; 2
mismatches to the reviewer"; `docs/runs/M6.md`, "M6-T4c — dry run"; raw `docs/runs/M6-T4c-dry/`), checked first. Lane S2 measured:
nproc 4, cpuset `16-19`. Nothing timed, no gate. Item 11 ran once in the foreground before the first commit (exit 0). Scratch:
`build/rv4c-dr/` (tools, logs, `plantset.sh`), `build/rv4c-act/` (the scratch activation).

**The property.** Each set's second reading reads M6-T4c's closed trees as the texts give them, from the texts alone: docs/ir-spec.md
2.6.1's rule on the records (KS1), docs/ownership.md 3.1's types (a variant by the final-class rule with a node as its superclass and no
field on its chain of nodes; a node when no node of its tree declares a field and every variant of its tree is a type; KS7; the flow into
a node; the narrowing; the test) and section 8's match trigger of `closed_world`, and docs/naming.md "Closed class trees"; a wrong form
(a `Types` order other than the text's, a closed tree read as open, an open one read as closed) turns the set red.

### 1. review/M3-T4a, check 1: brought (`7f93c20e8`)

Check 1's reader is review/M1-S1's `Reemit` (`Types` and the formats of `Bridge`, for Reemit3). It stopped at a variant that is a type,
as the step before round 1 left it. It now reads the trees: `closedTrees` (2.6.1's right column: candidate records, the tree of a root,
(c) to (e); a document whose marked records are not exactly the nodes of its closed trees is refused), `typeClasses` (3.1, the node's
whole tree; section 3's name guard on a node too), `structureOrder`/`types`/`formats` (naming: the search visits a node's variants in the
traversal through `permitted` after its field types and writes the inductive after their structures; an open node visits them and writes
nothing; `inductive N.«#T» where` with `  | «#v<i>» (value : _root_.V.«#T»)` per variant; no zero object and no format for a node). One
more correction from section 3: the scalars are Z, B, S, C, I and J (the reader took any one-letter descriptor, `F` and `D` included, as a
scalar; no golden had a final class with such a field). The readings agree with the goldens: every Lean golden of the scratch activation
by check 1's reader, no pick: "goldens same 2030, different 0, partial 1218" (the branch: 2023, 0, 1211).

New check 11 (`documents/m6t/Trees.ir.json`, lifted from `src/Trees.java`, 9 entries, 8 methods accepted; six trees: AaNode's list
[Zq2, Zq1] against the names' order, an intermediate node NestM under NestR, Fv's variants with fields of a final class and of another
tree's variant, OaNode open by a `float` variant, FaR open by its node FdM's field, SbM beside an open sibling SbF): Reemit3 block by
block against the product in-process, `Types` whole: "objects judged 1, same 1, … formats 14"; the product writes 4 inductives with 9
cases there. Seven readings the text rules out (`Reemit.TREE_ALT`, set per `Flow multi` group) each differ there: `treeNameOrder`,
`treeInductiveFirst`, `treeNested`, `treeOpen` (the marks not read), `treeNodeField` and `treeBelow` (open read as closed),
`treeOpenNoVisit`. (b) the goldens with a marked record by check 1's reader in every gate (branch: KRejects; activation: 8, 7 typed);
`treeNodeField` differs on KRejects, `treeOpen` and `treeInductiveFirst` on each of the 7 typed ones (a note on the branch). (d) five
sentences of naming pinned. `--deep` lifts the document again (checked by hand: the same bytes).

### 2. review/M4-T2a, the goldens part: brought (`7f93c20e8`)

`tools/trees6.py` installs the texts above on both readings of `goldens4.py` (the leaf reading and the M4-T3a prototype): the trees from
the records with the rule checked, the variant and node type classes, KS7 at a parameter or result, the flow of a class into a node above
it, the narrowing exempt from the class-flow check, the test reading nothing, and the match trigger over the activation (body and outlines,
any depth). Beside the goldens it reads `documents/Trees6.ir.json` (lifted from `src/Trees6.java`, 11 entries; three trees: TN typed with
a value and an owned variant, FN open by its field, GN/GM open by GF's `float` beside GA and GB), with the manifest the product checker
writes for it in each run (`achates check` in run.sh). 25 plants, each reported on its method (the shapes no golden holds before the
activation come from the document; after it the plants take review/M6-T4c's goldens first): `closed_world` dropped at a match and added at
an injection alone (each reading), a typed node local and a variant parameter reported open, an injection reported as a class flow
(each), a node parameter accepted (each), a variant below a node with a field and a node of a tree with an open variant accepted; and the
readings `trees6.ALT` names, each on the unplanted manifests: `marks` (each reading), `nodefield` (each), `below` (each), `nomatch`
(each), `noks7` (each), and in the prototype `noflow`, `nonarrow`, `testuse`. `want` 99 → 125, the same before and after the activation.
The manifests are the texts' on every document: 0 FAIL (the 116 FAIL lines of the dry run are gone).

### 3. The whole sets planted (`build/rv4c-dr/plantset.sh`: the reading taken as the text in a copy of `tests/fixtures/review`)

| Set | Reading taken as the text | Branch (`7f93c20e8`) | Scratch activation |
|---|---|---|---|
| M4-T2a | none (control) | exit 0, 125 ok | exit 0, 125 ok |
| M4-T2a | `marks` (a closed tree read as open) | exit 1, 52 FAIL | exit 1, 150 FAIL |
| M4-T2a | `nodefield` (an open tree read as closed) | exit 1, 24 FAIL | exit 1, 18 FAIL |
| M4-T2a | `below` (an open tree read as closed) | exit 1, 14 FAIL | exit 1, 8 FAIL |
| M4-T2a | `nomatch` (`closed_world`'s match trigger not read) | exit 1, 18 FAIL | exit 1, 54 FAIL |
| M3-T4a | none (control) | exit 0, all checks pass | — (red on F3 alone, below) |
| M3-T4a | `treeNameOrder` (a `Types` order other than the text's) | exit 1, 1 FAIL (check 11 (a)) | — |
| M3-T4a | `treeInductiveFirst` (the same) | exit 1, 1 FAIL (11 (a)) | — |
| M3-T4a | `treeOpen` (a closed tree read as open) | exit 1, 2 FAIL (11 (a), 11 (c)) | — |
| M3-T4a | `treeNodeField` (an open tree read as closed) | exit 1, 3 FAIL (10 (b), 11 (a), 11 (b)) | — |
| M3-T4a | `treeBelow` (an open tree read as closed) | exit 1, 1 FAIL (11 (a)) | — |

On the activation check 11's own power lines show `treeOpen` and `treeInductiveFirst` on each of the 7 typed goldens (ok lines, below).

### 4. Each set alone (`build/rv4c-s0/sweep.sh`: a plain set as `bash run.sh .`, a `cli loaded` set in both worlds as the gate runs it)

The scratch activation (`build/rv4c-act/`) was made as the dry run's (b): `git archive HEAD` (`7f93c20e8`) into build/, a one-commit
git repository, STATUS.md with a Done line for M6-T4c and the three waiting lines `review/M6-T4a/` to `review/M6-T4c/` removed,
`installDist`, `fixtures build --out=build/fixtures` (2125 built, 0 errors), `fixtures golden --update` (2038 documents, 10485 modules,
49 changed), `evidence --all --update` (12815 judged, 12815 pass, 87 stops, 10314 differential results). Its `tests/fixtures/expected`
equals the dry run's byte for byte (`diff -rq`): 56 files added under `*/review/M6-T4c/` (7 IR, 7 manifests, 35 Lean modules: triage's
49, and 7 evidence results), none changed or removed.

| Set | Branch: rc, W s, CPU s | Activation: rc, W s, CPU s |
|---|---|---|
| review/M3-T4a | 0, 32.6, 40.3 | **1**, 32.8, 40.6: check 7 alone (F3) |
| review/M4-T2a (both worlds) | 0, 34.6, 39.0 (whole 16.9, trace 16.4; 125 ok each) | 0, 32.4, 36.8 (whole 16.8, trace 14.3; 125 ok each) |
| review/M6-T4c | — | 0, 25.6, 35.5 (8 ok, 0 failed) |
| review/M1-S1, M2-T6a, M3-D2spike, M3-S1, M4-T4a, M4-T4b, M5-T1c, M6-T1c (they compile `Reemit.java`) | all 0 (13.6 to 35.9 W, 21.2 to 43.3 CPU) | all 0 (14.0 to 35.5 W, 21.3 to 43.0 CPU) |

On the activation review/M3-T4a's check 1 is "goldens same 500, different 0, skipped 0, partial 304" and check 11 all ok (the
activation's 8 marked goldens, 7 typed, "goldens same 8, different 0"). Loads 0.3 to 2.8; CPU by the shell's count, untimed.

### F3 (for builder-trusted): docs/naming.md does not give the Lean of the injection, the test and the projection that the goldens hold

Triage's raw output of the dry run (`docs/runs/M6-T4c-dry/set-M3-T4a.txt`) has a second red check that its summary does not name:
check 7, whose reader (review/M4-T4a's `Reemit4`, every picked golden in full) stops at a tag test on two of its 500 picked goldens,
`assembler/review/M6-T4c/ParamJoin` and `kotlinc/review/M6-T4c/SlotJoinK` ("goldens in full same 498, different 2"); the scratch
activation gives the same, and `--deep` (every golden) would stop on all seven. The M6-T4b reviewer step left that stop for this step
("The Lean form of a tree … is the activation's step to read a second time", `docs/reviews/M6-T4b.md`).

Written from the text, that reader cannot give the goldens' bytes. docs/naming.md "Closed class trees" gives each form only as a
multi-line example: **Injection** ("The emitter writes this as an inline, explicitly typed match at the flow … For A into S:")

```lean
let s : _root_.Option _root_.r.S.«#T» :=
  match a with
  | _root_.Option.none => _root_.Option.none
  | _root_.Option.some value =>
    _root_.Option.some (_root_.r.S.«#T».«#v0» value)
```

**The test** (a bare multi-line `match s with … | _root_.Option.some value => match value with …`, no type written) and **Projection**
(`let x : _root_.Option _root_.r.A.«#T» :=` and a nested multi-line match). The goldens write each on one line, the type as an
ascription of a parenthesized match, the inner match parenthesized, and a test as an argument in a further pair:

- `tests/fixtures/expected/lean/javac/review/M6-T4c/SlotJoin/Funs.lean` (the activation's), line 43:
  `let x_1 := ((match x_2 with | _root_.Option.none => _root_.Option.none | _root_.Option.some value => _root_.Option.some (_root_.review.«SlotJoin$N».«#T».«#v1» value)) : _root_.Option _root_.review.«SlotJoin$N».«#T»)  -- line 39`;
  line 31: `if _root_.Java.icmpeq (((match x_1 with | _root_.Option.none => 0#32 | _root_.Option.some value => (match value with | _root_.review.«SlotJoin$N».«#T».«#v0» _ => 1#32 | _root_.review.«SlotJoin$N».«#T».«#v1» _ => 0#32)) : _root_.JInt)) 0#32 then  -- line 40`;
- `…/assembler/review/M6-T4c/ParamJoin/Funs.lean` line 20 (the entry's injection, no line comment) and line 22
  `.ok (((match this_1 with | … ) : _root_.JInt))`.

The text says nothing of one line, of where the type goes (on the `let` in its examples; the goldens put it in the expression, also for
the test, whose text gives no type), or of the parentheses; the statement table's `let x := e'` and `.ok e'` do not decide them, and a
reader that wrote the examples' layout differs from every one of these lines. A reader that gave the goldens' bytes would have them from
the goldens, not the text. No golden holds a projection, so the projection's one-line form is not even shown. The product's Lean is not
claimed wrong (the M6-T4b set runs it and gets the text's meaning); the text that a second emitter is written from does not say what
`achates lean` writes.

**Repair (the text, builder-trusted's):** naming "Closed class trees" gives the bytes the emitter writes: the one-line injection of a
variant and of a node into an ancestor, the test of a variant operand and of a node operand, and the projection to a variant and to a
node, each with its parentheses and its type, as a statement's value, a condition's operand and an argument (`.ok`), and where the
trailing `-- line N` goes; or, if the examples' layout is the text, the emitter writes that. Then the reviewer brings review/M3-T4a's
check 7 (`Reemit4`: the test in `renderInto`, the injection and the projection in the assign) from the repaired text, with plants, and
the set runs alone on a new scratch activation. **Stopped here, as the step's instruction says for such a disagreement**: no `Reemit4`
change is made, and the activation waits for F3. No fixture is filed for F3: the set's check 7 is red on the activation's goldens as it
stands, and a red check on the branch would wait for the reviewer's reader as well as the builder's text.

### What I tried that did not break it (the product against the readings)

- **An open node's variants** (naming: "A node that the checker makes open has no inductive, and its other closed variants still have
  their structures"): the product visits them from the node in the traversal (FaR: FdX before FdV; OaNode: OpC before OpA, both named after
  the node), as `structureOrder` reads "when it visits a node" for every marked record; the other reading (`treeOpenNoVisit`) differs.
- **"every variant of its tree"**: SbM, whose only variant SbA is a type, is open in the product because its sibling SbF is not (no
  inductive; `openTreeMiddle` rejected with `UNSUPPORTED_TYPE:Lreview2a6/GM;`), not typed by the variants below it.
- **A list against the names' order and an intermediate node**: AaNode's cases Zq2, Zq1; NestR's NestC, NestA, NestB (flattened), NestM its
  own inductive; the structures before the inductive.
- **KS7, a node local by one allocation, the trigger**: a node parameter is `UNSUPPORTED_TYPE` with no line; a one-allocation `GN n = new
  GA(k)` keeps GA's type (L36), so the open trees are reached through joins (`fieldNode`, `openTreeMiddle`); `inject` lists no
  `closed_world`, `callsTest` lists it through its callee, `narrowJoin`'s narrowed read is `AMBIGUOUS_PATH`.
- **Typed node kinds**: TN (TA value, TB owned) owned, PJN/SlotJoin$N value; nothing in the manifests reads the difference here.

### Observations (no finding)

- O4: review/M4-T2a `--deep`'s goldens part on the activation's goldens (on the dry run's clone, whose `tests/fixtures/expected` is the
  scratch activation's; `build/rv4c-dr/g4-clone-deep.txt`): 149
  FAIL lines, all in the heap check on kotlinc `OwnKtNullableField`, `OwnNullReturn`, `spec/FieldDefaults` and `review/M4/KRejects`, the
  standing O3 of the step before round 1 (HEAD's `goldens4.py` on the branch: 147, the same four documents; the inputs are random);
  none on a document with a tree.
- review/M3-T4a `--deep` was not run: check 7 would stop on all seven tree goldens (F3).

**Next:** builder-trusted's repair of F3 (the text); then the reviewer's step on review/M3-T4a's check 7 and the sets alone on a new
scratch activation; then the activation.

## F3 after the text repair (reviewer, 2026-10-23, lane S2 (cores 16–19); a step, no verdict): F3 repaired as stated; check 7 reads the text; the activation next

Not round 4: no verdict, and the first line stays `status: approved` (committed at the head `27b2ae271`, the tree clean, checked
first). Builder-trusted's text is committed (`27b2ae271`, "state closed-tree expression spelling for F3"; `docs/notes/m6-t4c-f3.md`),
checked. Lane S2 measured: nproc 4, cpuset `16-19`, cpu.max `400000 100000`. Nothing timed, no gate. Item 11 ran once in the foreground
before the first commit (exit 0, W4.0 s); the hook's `make t0` passed on it. Scratch: `build/rv4c-f3/` (probes, `plantf3.sh`, logs),
`build/rv4c-act3.OZxm/` (the new scratch activation).

**The property.** Check 7's reader (review/M4-T4a's `Reemit4`, over the product checker's facts) writes M6-T4c's closed class trees from
docs/naming.md "Closed class trees" alone and gives the product's bytes on every golden and on documents that hold each form; each of
the injection, the test and the projection written another way (the layout, the parentheses, the type's place) turns check 7 red.

### 1. F3's repair against its statement: repaired as stated

F3 asked naming for the bytes the emitter writes: the one-line injection of a variant and of a node into an ancestor, the test of a
variant and of a node operand, the projection to a variant and to a node, each with its parentheses and its type, as a statement's
value, a condition's operand and an argument (`.ok`), and the place of `-- line N`. "Inline spelling" now gives the form
`((match e with | …) : T)` on one physical line, the nested match in a pair of its own, the type in the expression and not on the
binder, the arms in the source node's constructor order, the destination's constructor number on a rewrap, the binders `value`,
`payload` and `_`; "The test" adds one further pair around a test as an argument; a closing paragraph puts the comment after the whole
line (after `then` on a condition head) and none on an entry injection. Ten example lines over the example tree `m6-tree` give each
case F3 named: A into S and M into S; A and S tested as A, as a value, as the left operand of `icmpeq` and as `.ok`'s argument; S to A
and S to M. Each of the ten is a line that the product writes (check 7 (d) below: a document by hand over that tree, locals `a`, `m`,
`s`, `t`, `x`), and the text agrees with `ObjectTypes.convert`/`test`, `Translator.assign` and `MethodReturn`. No defect by the texts.

Two places the text does not show, read and not needed (no finding):
- A test as one component of a tuple result (a method that writes a parameter) has no further pair: a component is no argument (M4's
  `.ok (a, b)`), and the product writes `value.s()` there. `documents/m6f`'s `testComponent` holds one (inside `toBool`); both readers agree.
- The emitter's other conversion sites (a field read, a call's result or a typed `null` into a node local; a path view through a narrowed
  reference) are written by no lifted method: the lifter reads a field or a call's result into a local of its own class and injects it
  by an `assign` (probes `k > 0 ? h.a : h.b` and `k > 0 ? mkA(k) : mkB(k)`, javac), refuses a `null` store into a slot that joins variants
  (`UNSUPPORTED_INSN:astore`) and an array of a node (`NULL_ELEMENTS`), and a narrowed reference's use is `AMBIGUOUS_PATH` (round 3).
  `Reemit4` stops at each rather than guess a spelling.

### 2. Check 7 brought (`96b28544d`)

`Reemit4`, from the text: a typed node (a marked record) gets its inductive in `Types` after its variants' structures, the search
visiting them from the node in the traversal through `permitted` (as review/M1-S1's `Reemit` does for check 1), and no format in
`Bridge`; `test` wherever a test is an expression (a further pair as an argument); `inject` at an `assign` of a class local into a local
of an ancestor node; `project` at an `assign` with `narrow: true` (replacing the M6-T4b step's two stops). Nine readings the text rules
out: `-Dalt=f3<Form><Way>`, Form `Inj`, `Test`, `Proj`; Way `Layout` (each arm on a line of its own), `Parens` (no pair around the
injection's match, no further pair around a test as an argument, no pair around the projection's nested match), `Type` (on the `let`
binder; none on a test as an argument). Each clause is exercised (`-Dtrace` on Forms: both injections, both tests, both projections, the
inductive).

review/M3-T4a check 7 keeps (a) and (b) and adds: (c) `documents/m6f/Forms.ir.json`, lifted from `documents/m6f/src/Forms.java` (javac,
`extract --closure`, 9 entries, 12 methods all accepted: one tree whose cases Bb, Zq2, Zq1 follow neither the names nor the intermediate
node's numbering; each form at a local's value, a condition's operand, `toBool`'s argument and a result's component; a variant tested
against a class above it and beside it; projections to a variant, to a node and from the intermediate node), and `Example.ir.json` by
hand (the text's tree, valid by `achates validate-ir`, accepted), through the product in-process against `Reemit4` in full (and Reemit3
block by block); (d) the ten example lines of the section are lines of both emitters' `Funs` for Example (`Flow examples`); (e) the
nine readings each differ on Forms; (f) check 11's goldens with a marked record in full in every gate, and on them each reading of a
form differs on exactly the goldens that hold the form (counted from the product's Lean; until a golden holds it, the reading is
wanted to change none); (g) seven sentences of "Inline spelling" pinned. `--deep` lifts Forms again (the same bytes).

### 3. The whole set planted (`build/rv4c-f3/plantf3.sh`: the reading taken as the text in a copy of `tests/fixtures/review`)

| Reading taken as the text | Branch (`96b28544d`) | Scratch activation |
|---|---|---|
| none (control) | exit 0, all checks pass | exit 0, all checks pass |
| `f3InjLayout`, `f3InjParens`, `f3InjType` (the injection) | exit 1, 2 FAIL each: (c), (d) | exit 1, 7 FAIL each: the gate's 500 ("same 498, different 2": ParamJoin, SlotJoinK), (c), (d), (f) ("same 1, different 7" and the three projection lines) |
| `f3TestLayout`, `f3TestParens`, `f3TestType` (the test) | exit 1, 2 FAIL each: (c), (d) | exit 1, 7 FAIL each, as the injection's |
| `f3ProjLayout`, `f3ProjParens`, `f3ProjType` (the projection) | exit 1, 2 FAIL each: (c), (d) | exit 1, 2 FAIL each: (c), (d) (no golden holds a projection) |

### 4. Each set alone (`build/rv4c-s0/sweep.sh`, a plain set as `bash run.sh .`; CPU by the shell's count, untimed)

The scratch activation was made as the last step's: `git archive HEAD` (`96b28544d`), STATUS.md with a Done line for M6-T4c and the three
waiting lines `review/M6-T4a/` to `review/M6-T4c/` removed, a one-commit repository, `lean/.lake` copied, `installDist` (W53.0 s),
`fixtures build --out=build/fixtures` (2125 built, 0 errors), `fixtures golden --update` (2038 documents, 10485 modules, 49 changed),
`evidence --all --update` (12815 judged, 12815 pass, 87 stops, 10314 differential results). Its `tests/fixtures/expected` equals the
previous scratch activation's (and so the dry run's) byte for byte: 56 files added under `*/review/M6-T4c/`, none changed or removed.

| Set | Branch: rc, W s, CPU s | Activation: rc, W s, CPU s |
|---|---|---|
| review/M3-T4a | 0, 33.3, 41.1 | 0, 34.2, 42.2 |
| review/M3-T4a `--deep` | 0, 196.4, 310.9 (every golden in full, 2023) | 0, 196.0, 307.7 (every golden in full, 2030) |
| review/M4-T4a | 0, 18.2, 28.5 | 0, 18.5, 28.9 |
| review/M6-T4c | — | 0, 26.4, 36.1 (8 ok, 0 failed) |
| review/M4-T4b, M5-T1c, M6-T1c (they compile `Reemit4.java`) | 0 (36.0, 16.3, 21.0 W; 43.4, 21.3, 29.5 CPU) | 0 (36.1, 16.3, 21.0 W; 43.6, 21.3, 29.5 CPU) |

On the activation check 7 is "goldens in full same 500, different 0" in the gate's pick and (f) "same 8, different 0" (7 typed), each
injection and test reading "same 1, different 7"; check 1 and check 11 as before. Loads 1.0 to 2.9. A first branch `--deep` (also
green) is not counted: I edited the set's run.sh header while bash was reading it, so it ran again with the file unchanged.

### What I tried that did not break it

- The product's other conversion sites against the lifter (above): none reached; arrays of a node refused (`NULL_ELEMENTS`).
- A test materialized into a `switch` selector (javac's `switch (s instanceof A ? 1 : 0)`): the selector is a stack local, no test in it.
- Three probe documents (`build/rv4c-f3/p1`, `p2`, `p3`: field and call joins, a node of three variants with an intermediate node, the
  array and the switch) through the product against the committed `Reemit4`: the same, all three.

**Next:** the activation; `Reemit4` and check 7 need no change for it (the scratch activation above is green).

## Round 4 (reviewer, 2026-10-23, lane S2 (cores 16–19); nothing timed): APPROVED

Limited to group S's activation and what followed round 3's approval (`1cea4bcb9..f3bdee815`), as the request says; a rejection here
would go to the person (PLAN 11.8).

**Precondition met.** The round-4 request is committed with its first line `status: requested` (`54264244c`), and the lane-T gate after
the activation is recorded green there: builder-trusted's one `make gate` on `f3bdee815` (`total ok`, 158 rows / 135 sets, `review/M6-T4c`
8 ok, `review/M3-T4a` and `review/M4-T2a` green, `review/M6-T6` 41 ok). `54264244c` changes only `STATUS.md`, `docs/notes/m6-t4c-gate5*`
and this file. Head at the start: `54264244c`, clean. Lane S2 as measured (nproc 4, cpuset `16-19`); no gate and nothing timed here.
Item 11 (`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`) ran once in the foreground before the first commit: exit 0,
W4.0 s. Scratch: `build/rv4c-r4/` (probes `p1` to `p3`, `run.sh`, logs).

**The property** (this round): the activation makes judged exactly group S's parts, with the goldens and evidence results that the code
approved in round 3 gives them, and moves nothing else; and the one-line spelling that F3's repair put in docs/naming.md ("Inline
spelling", "Injection", "The test", "Projection") is the bytes the emitter writes, so a reader from the text judges those goldens.

### 1. The earlier findings against their statements

`git diff 1cea4bcb9..f3bdee815 -- frontend lean generator bridges scripts ops agents` is empty: the code is the one round 3 approved.

- **F1** (round 1; repaired at `633f2297d`: the injection at the store). Stays repaired. The activated goldens hold it: in
  `lean/javac/review/M6-T4c/SlotJoin/Funs.lean` each arm's `astore` writes the variant's local and then the node's
  (`let x_2 := t2` then `let x_1 := ((match x_2 with … «#v1» value …) : … SlotJoin$N …)`), and every test reads the node local;
  `SlotStale`'s `stale` is ACCEPTED with its differential, `staleCast` and `staleCastMixed` REJECTED with exactly their headers' reasons.
- **F2** (round 2; repaired at `8a705c137`: the injection at the entry). Stays repaired. `ParamJoin/Funs.lean` starts `ifStore`'s and
  `loopStore`'s node locals at the entry (`let p0_1 := ((match p0 …) : _root_.Option _root_.review.PJN.«#T»)`, before the first block;
  `this_1` in `PJV1#thisStore`) and passes them into the join point and the loop function; the control `ifStoreCopied` injects at the
  copy's store (F1's place). All four ACCEPTED, `diff+monitor` pass.
- **F3** (the step after the dry run; repaired at `27b2ae271`, read as repaired in the step "F3 after the text repair"). Stays repaired:
  the seven activated packages are read in full by check 7's reader in every gate (review/M3-T4a check 7 (f): 8 goldens with a marked
  record, 7 with a typed tree, `same 8`), and the probes of section 3 give the product's bytes from the text in contexts the text's
  examples do not show.

### 2. The activation (`89dbacf30`) read

- **The lines.** `STATUS.md`'s "Waiting fixtures" loses exactly group S's three lines (`review/M6-T4a/` to `review/M6-T4c/`, naming
  M6-T4b, M6-T4c); no other line names either task. Group S has no other file: every catalog row of KS7's first form (`ObjInstanceofSealed`,
  `KtSealedInductive`, `KtSealedWhen`, `KtSealedWhenElse`, `KtObjectSingleton`) is `planned`, so the dry run's (a) had no input, and
  `review/M6-T4a/` and `M6-T4b/` hold no file with the marker. M6-T4c is group S's last activation (M6-T4b has none), so its commit writes
  the Done line. The order holds: M6-T1c, M6-T3b and M6-T2c (their activations), M6-T4b and M6-T4b-f1 are merged on `main` `f25a12756`,
  merged here at `d51b79f14`; no other activation ran beside it.
- **Done.** `54264244c` moved triage's Done line under builder-trusted's own top-level line `- M6-T4c · gate green on lane T after the
  activation; round 4 next · …` (O2 below). fixture-format 3.1 reads a task as done when a line of "Done this milestone" begins with
  `- M6-T4c · `, which that line does: `bin/achates fixtures list --json` on the head gives the five parts `active`, and no part of the
  1,436 waits.
- **The 56 files** (7 IR, 7 manifests, 35 Lean modules, 7 evidence results, all under `*/review/M6-T4c/`): read. Each part's verdict and
  reasons are its header's (of the 23 judged method/compiler pairs, 18 ACCEPT, each with `diff+monitor` pass, and 5 REJECT with
  exactly the headers' reasons; the variant constructors, 13 entries over the seven manifests, are ACCEPTED callees); `closed_world` is listed for every method with a test and for none of the variant constructors; no `assumes` word is new
  against `main`'s goldens (the words are `clinit_ok`, `closed_world`, `no_oom`, `no_stack_overflow`, `nonnull(p0|this)`,
  `unshared(p0|this)`). They are byte for byte the files of my two scratch activations, made from the texts' sets and not from triage's
  tree (`build/rv4c-act` from `7f93c20e8`, `build/rv4c-act3.OZxm` from `96b28544d`): 56 of 56 equal, and the whole expected tree of the
  head equals the second's (16,591 files, `diff -rq` empty), so no existing golden or stored result moved. `git diff main...HEAD --
  tests/fixtures/expected` otherwise holds only the files the earlier rounds read with their reasons: six changed and one removed,
  of `OwnKtNothing` and `KRejects` (kotlinc).
- **The set on the head**, unchanged, without `--plant`: `review/M6-T4c` **8 ok, 0 failed** (W16.9 s): 23 judged method/compiler pairs,
  18 differential results, the six controls equal.
- **The rule-5 audit** (`f3bdee815`) adds two lines to `STATUS.md` and removes none; `main` has not moved (`f25a12756`).

### 3. What I tried that did not break it

Probes under `build/rv4c-r4/` (javac `-g` and ASM), each through `extract --closure`, `check`, `lean`, and review/M3-T4a's `Flow m6`
(the product in-process against `Reemit4` in full and Reemit3 block by block); none filed, all the same:

- **The test as an argument other than `.ok`'s and a condition's** (`p1`, tree S [Bb, Mm [Zq2, Zq1]]): the value of a `putfieldZ`, of a
  `zastore`, and both operands of `iand` under `toBool`. Each is `(((match …) : _root_.JInt))`, the further pair of "The test", with
  the source line after the statement's last `)`.
- **A node tested as itself and an intermediate node as its ancestor** (`p1`, `s instanceof S`, `m instanceof S`, `m instanceof Mm`):
  every arm of the inner match is written, each `1#32` ("For a node operand, match the inductive constructor"), not a shortened
  `some _ => 1#32`.
- **An entry injection under a LineNumberTable whose first entry is at offset 0** (`p3`, ASM version 65 with frames, `ParamJoin`'s
  `ifStore` and `loopStore` with lines 10 and 20 at offset 0): the entry's `let p0_1 := ((match p0 …))` has no `-- line` comment, as
  the closing paragraph says, while the first block's statements carry line 10 (20).
- **The test passed to a `boolean` parameter** (`p2`: `g(s instanceof Bb)`, and through `boolean t = s instanceof Bb; g(t)`, for an
  analysed `static int g(boolean)`): the lifter refuses the caller `UNKNOWN_EXTERNAL:…#g(Z)I` at the call, while `g(k > 0)` and a tested
  value passed to `g2(int)` are accepted. That is L19's (d) as 3.2.3 words it: a `test` is none of 3.2.3's seven in-range forms, and
  "No other form is in range". Sound, by the text; O1 below.

### Fixtures filed

None: nothing I built breaks the diff. A judged fixture added to `review/M6-T4c/` now would be active at once and need goldens; none is
needed. `review/M6-T4c/README.md`'s first paragraph now says the directory is active since `89dbacf30` (its checks and `run.sh` are
unchanged).

### Observations (no finding)

- **O1 (ir-spec 3.2.3; a coverage limit, by the text).** M6 adds the expression `test` (3.2.4), whose value is 0 or 1, but 3.2.3's list
  of in-range forms was not amended, so a test (or a local assigned only tests) passed to a `Z`, `B`, `S` or `C` parameter of an
  analysed method is not linked (L19 (d)) and the caller is refused `UNKNOWN_EXTERNAL` (`build/rv4c-r4/p2`, javac). Kotlin's `f(x is A)`
  has the same shape. A text that adds "`e` is a `test`: in range of every T" to 3.2.3 (and `CallRanges.inRange` with it) would take it;
  that is a new item for the architect, not this task's.
- **O2 (records).** The request commit `54264244c` moved triage's Done line ("group S's activation") from the top level to a sub-bullet
  under builder-trusted's top-level line. Both begin with the task's id; what 3.1 reads is unchanged, and so is every judged part.

**Next:** the affected deep on lane T (builder-trusted, `AFFECTED=1 make deep` at 12 GB), as a trusted task's approval requires, then
`ops/finish`. The approval is of the activation `89dbacf30` and the audit `f3bdee815`, with the gate on `f3bdee815`, on the code that
round 3 approved (`8a705c137`).
