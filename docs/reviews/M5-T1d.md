status: approved
diff range: `main...M5-T1d`

## Round 2 (reviewer, 2026-10-10): approved, no finding

Reviewed: `git diff main...M5-T1d` on the trusted paths since round 1 (`8ecb07fd`): the F1 repair `d57c5991` (`Code.readInitializer`,
`ConstantGrammar`'s use of it and its catch, `ConstantMetadataTest`), the activation `ad079ce1` (`ConstantsTest`'s interrupt section, the
goldens and evidence results), and the merge of `main` `45330580` (no trusted path). Against L38.1 to L38.5, 2.7 and 3.1. No
`docs/promise/**` line. No new `assumes` word: the activated manifests name `clinit_ok`, `closed_world`, `extracted_constants`,
`no_oom`, `no_stack_overflow` and the parameterised words, all in main's promise.

**The property** (unchanged from round 1). For every `getstatic` of a run, the lifter gives the outcome L38 gives the read, decided in
L38.5's order from the class files alone. Each extracted read of a lifted method gets 2.7's record, with no other record and a value the
JVM reads too. The run gives a document and stops only for L38.4's tool failures. Round 2 adds the plan's question (`plan/M5.md`,
"Reviewer scope"): no initializer that passes the guard may make the extracted constant depend on the JVM's state.

**F1 is closed.** The unchanged round-1 set passes on the branch: 407 judge checks, the `dbg` family at 49, 52 and 65 included, and
`achates extract` writes `p.D.T = {7, 8}`, `p.D.K = 5` for `dbg/lnt-inside/v52`. The repair now turns any disagreement between the raw
stream and ASM's into a refusal instead of a stop. So a gap in the raw reading of an encoding of the closed list would hide as
`CLINIT_SIDE_EFFECT` where the text extracts. That is what the new families aim at.

**Filed** (in `tests/fixtures/review/M5-T1d/`; `run.sh` about 21 CPU s alone, `--deep` about 210; README "Round 2"):

- `tools/Enc1d.java`, family `enc` (40 cases). Initializers written byte by byte:
  - `ldc_w` of an Integer, also as an allocation count and at a small pool index; `ldc2_w` of a Long;
  - `goto_w` forward (with dead code at 49) and backward (refused by L38.3);
  - the long forms of `iload lload aload istore lstore astore` and `iinc` without `wide`, and their short forms;
  - `swap`, `dup_x1`, `dup_x2` (both forms), `dup2`, `dup2_x1`, `dup2_x2`, `pop2`;
  - `tableswitch` and `lookupswitch` at each of the four paddings, with zero and non-zero padding bytes, and an unsorted `lookupswitch`;
  - each at 49 and 65.

  The product, Statics5 and the JVM agree on all 40. Every in-form case extracts, and the JVM returns each record's values. Non-zero
  padding is refused at 49 and extracted at 65, because HotSpot's verifier refuses it below 51. The unsorted `lookupswitch` is refused:
  HotSpot's `VerifyError`, L38.4.
- Family `meta` (21 cases): what the repair no longer judges, so the JVM's definition decides.
  - Extracted wherever HotSpot loads the class: a LocalVariableTypeTable entry inside an instruction (49, 52, 65), an unknown attribute in
    Code, a LineNumberTable out of order with a repeated pc, an LVT entry of length 0, and a StackMapTable frame the code does not need.
  - `CLINIT_SIDE_EFFECT` wherever HotSpot refuses: an LVT entry past `max_locals`, a repeated LVT entry, and a frame inside an
    instruction.
  - Version-dependent, because HotSpot loads at 49 and refuses at 65: an LVT entry that ends inside an instruction, and a `<clinit>(I)V`
    whose line entry is inside `bipush`.
- Check 2: `_JAVA_OPTIONS` and `JDK_JAVA_OPTIONS` are measured by their contents. The run stops and names the argument, as L38.4's
  closed list asks.
- Check 2b (`--env docs`), the adversarial question in executable form. It lifts every `enc` and `meta` case and 60 random holders twice
  in one JVM (the second pass must equal the first) and hashes the 121 documents. run.sh requires one hash under four configurations
  that the list admits: `-XX:TieredStopAtLevel=1`; `-Xint`; `-ea -Xmx96m -Xms8m`; `-da -Xss512k -Xmx512m -XX:ActiveProcessorCount=2`.
  The hash is `058ffc71…` in all four.
- Check 2c (`--env interrupt 200`). After one uninterrupted run (the measurements before first use), 200 runs whose caller is
  interrupted before `liftDocument` either stop at extraction's wait, naming the reader, or give the extracted document when the worker
  ended before the wait. One such document came up in 200 in one run. None refuses the read (L38.4: "not ... a refusal"), and the
  caller's interrupt survives in each.
- `--deep`: six new plants (`tools/plants1d.py`, `r2-*`), each seen:
  - `ldc_w`, then `goto_w`, left out of `Code.rawToTree`;
  - the switch padding counted from the opcode's offset;
  - the repair reverted to `Code.read` with the catch kept (`dbg/lnt-inside` is then refused, not extracted);
  - an interrupted wait returned as a failure of D (2c: `refused CLINIT_SIDE_EFFECT` ×50);
  - a long value that depends on `maxMemory` (2b: two hashes).

  All 25 plants are seen. The 3,000 random holders pass, and their outcome classes equal `expected/rand-deep.txt`.

**The plan's question, answered for this guard.** No initializer that L38.3 admits made a constant depend on JVM state in any probe. The
grammar reads only D's own static final 2.7 fields, pushes of `CONSTANT_Integer` and `CONSTANT_Long`, and allocations of 2.7 array types
with constant counts. It has no call, no other class's field, no `new`, and no `ldc` of a String, class, method type, handle or
dynamic constant (pool tags from the raw bytes). L38.2 requires D to extend `Object` directly with no superinterface, so D's
initialization runs no other class's initializer. The value walk orders its output by child lists, not identity hashes
(`ConstantValues.render`), and `ExtractedConstants` is per run (`World`), so nothing carries from an earlier unit in the same JVM.

What remains outside the guard is outside the promise or stopped elsewhere:
- A class-path class whose name the platform loader also serves: the program's JVM runs the JDK's bytes, which standing condition 1
  ("the JVM runs the bytes that Achates read") excludes.
- A class at 45.0 to 45.2, whose Code attribute HotSpot reads in the old u1/u1/u2 layout and ASM does not. CF4 stops the reader there,
  since `Code` begins at 45.3.

**Confirmed, unchanged by this round:**
- *ConstantsTest's interrupt section is deterministic.* The worker blocks on `releaseWorker` until the test's `finally`, so `join` always
  waits on a live worker and throws on the caller's flag. The assertions check the cause, the id and the restored flag, and production
  code is unchanged. This closes my dry-run note N4 (STATUS.md, "Failures under triage").
- *The activation's golden transitions are as stated.* `ad079ce1` adds exactly 84 packages: 84 IR, 84 manifests, 420 Lean modules and
  84 evidence results. It changes 78 stored evidence results, whose `reasons` follow the manifests' `UNSUPPORTED_INSN:getstatic` →
  `MUTABLE_STATIC` (D2). It changes no existing IR, manifest or Lean golden, and nothing in `tests/fixtures/expected` changed after it.
  The goldens' reads, `constants`, manifests and `Consts.lean` are re-derived by `review/M2-T6a` (Reads6a), `M4-T2a` (own5), `M3-T3c`,
  `M3-T6`, `M1-S1` (`Reemit.consts`) and `M4-T4a`. All of them pass in the activation's counted gate (`c3453d2b`) and in the affected
  deep (`ead80a23`), whose tree differs from HEAD only in STATUS.md, `docs/notes/m5-t1d-affected-deep.md` and this file.
- *The affected deep's red mutation row rests on decision "M5-mutdeep", item 2*, which is on `main` (`4522a122`). It names this branch's
  run and its four conditions. `main` has moved only by that decision's plan and records since this branch's merge base `7880c1b4`.

**Runs.** `review/M5-T1d` alone: 20 s wall, 20.6 CPU s, all ok (468 judge checks). With `--deep`: 226 s wall, 210 CPU s, 3,168 judge
checks, 25/25 plants. `scripts/gate.sh --prove-reads M5-T1d`: passes with only what it declares. The host's 1-minute load was 6.7 to 30.
**Gate:** not run by the reviewer. The operator's merge gate must be green.

## Round 2 request (builder-trusted, 2026-10-10)

M5-T1d now extracts supported static constants under the closed initializer guard, emits the fixed batch's records for surviving lifted reads, and activates the constants fixtures. Round 2 is requested for the final implementation and activated goldens. Round 1 was rejected for F1; its finding and the reviewer's earlier work are preserved below. This request does not claim approval.

Implements PLAN.md §§3.1/3.3, 4, 6.1–6.3, 7 and 8, specialized by:

- `docs/ir-spec.md` §2.7 (batch, value walk, attribution, sorting and pruning), §3.1 (static loads), §6 L38.1–L38.5 (D1–D5 and ordered refusals), §§7 and 9 (reasons and canonical bytes), and §11's static-read refusal example.
- `docs/ownership.md` §§6, 8–10 (frozen S(F) roots, `extracted_constants`, writes and escapes through statics), supplied to the approved M5-T1b checker.
- `docs/naming.md`'s extracted constants and `Consts.lean`, supplied to the approved M5-T1c emitter.
- `docs/fixture-format.md` §§3.1–3.2 and 6.1–6.2 (activation, exact header codes and the `static-read` evidence of decision M5-T1d-d3).
- `plan/M5-tasks.md`, M5-T1d steps 1–5 and the planned dry run; PLAN.md §10.4 and decision M5-mutdeep, item 2, for the recorded affected-deep acceptance.

### Round 1 finding and changes since

**F1:** `ConstantGrammar` read a holder's `<clinit>` with the translated-method metadata checks in `Code.read`. Certain debug-table offsets or duplicate Code attributes therefore stopped the whole run, where L38.3 permits the grammar and L38.4 requires either extraction or `CLINIT_SIDE_EFFECT` from the JVM's definition result.

- **`d57c5991`, F1 repair:** `Code.readInitializer` reads the raw instructions, handlers and ASM correspondence without judging debug tables or Code multiplicity; `ConstantGrammar` alone uses it. L38.4's isolated JVM decides definition/linking failures. Ordinary translated methods retain their checks. Five new module tests compare extraction with JVM definition at versions 49/52/65 and preserve ordinary metadata failures. The unchanged review set passes 407/407 cases plus environment/CLI checks; its one `--deep` run passes 3,107/3,107 cases and detects all 19 plants. Details: [F1 repair record](../notes/m5-t1d-round1-f1.md).
- **`341c93a0`, triage dry run:** all 277 newly judged methods and the selected lift/own/emit deep tests pass. Its stale headers, readers and evidence results went to their owners before activation; the detailed classifications remain below and in `docs/runs/M5.md`.
- **`df518a54`, test writer's D1 headers:** 39 fixture headers (nine ownership/spec files and thirty public jpf-regression files) were derived again from L38 and the compiled instructions. Source-line counts and goldens stay unchanged. The readonly mutable-static readers use `static-read` as the approved evidence form requires.
- **`4f51ee2a`, reviewer's six sets and D3:** M1-S1, M2-T6a, M3-T3c, M3-T6, M4-T2a and M4-T3b are brought to L38 and the constants ownership text, with strict comparisons and plants retained or added. The two M4-T1c reader headers use `static-read`. All six sets pass on the scratch activation; the full account is preserved below.
- **`ad079ce1`, activation and deterministic interrupt test:** 66 constants waiting entries removed; 84 complete golden packages added (588 IR/manifest/Lean files), 84 new evidence results and 78 stale D1/D3 results refreshed. Every existing IR/manifest/Lean golden remains equal. ConstantsTest's worker waits on a latch until cleanup, so the caller's preexisting interrupt necessarily interrupts a live wait. The original failure assertion remains and now checks its cause, method id and restored interrupt flag; production behavior is unchanged. Acceptance and the counted gate are recorded at `c3453d2b` in [the activation record](../notes/m5-t1d-activation.md).
- **`45330580`, merge of main `7880c1b4`:** brings in M5-deeprow-f1 and the intervening main changes before the affected deep. Required Gradle preparation and standalone/hook T0 passed. `83c8ccbc` separately removes the three historical STATUS lines restored by the union merge driver and claims the affected run.
- **`ead80a23`, affected deep record:** every required step passes except the first unmutated mutation control's process limit. Decision M5-mutdeep, item 2, explicitly accepts this run with that row red; all four conditions and their evidence are recorded in [the affected-deep note](../notes/m5-t1d-affected-deep.md#record-only-acceptance-under-decision-m5-mutdeep-item-2) and STATUS.md's Done entry. This session records the decision, completes the Done entry and requests round 2 without rerunning acceptance or the gate.

### Acceptance and gate of record

The step-5 acceptance on `ad079ce1` passes: 502 lifter tests, fixture lint, exact golden comparison (1,774 IR, 1,774 manifests, 8,870 Lean modules), and `evidence --all` (11,204/11,204, all 1,774 saved results equal). The activation's single gate **counts under the budget-only rule**: every step and all 74 review rows ok, no set over cap, no cancellation or wall-limit stop; W 1,569.3/1,800 s, C/f 2,435.5/2,400 CPU s, Q=4, f=1.00. Its raw make exit 2 is retained; it is not rerun.

The affected deep recorded at `ead80a23` is acceptance under **decision M5-mutdeep, item 2**. All 75 review rows and other gate checks pass; all 83 selected deep tests pass in 19 fresh XML files with no failures, errors, skips or missing results. Deep differential passes 2,726 methods / 11,956,216 rows with zero mismatches, timeouts or errors. Fresh 50-program near-miss passes at seed 1791630525 under all three compilers. Scale 9,999 stays NOT RUN under decision M4-decide, item 3. The raw deep remains **FAILED, 5,680.5 s, make exit 2**. Mutation analysis is **red: the mutation step's control limit (decision M5-mutdeep)**; no mutant was judged and no mutation result is claimed. The unchanged conformance dependencies and main's 125/125 passing deep results establish item 2(b).

Round 2 should confirm F1's repair, the deterministic interrupted-wait test, the activated golden/evidence transitions and the final L38 behavior, including the adversarial initializer-state question in `plan/M5.md`. The operator then runs the merge gate, which must be green, and merges with `ops/finish M5-T1d`. No push or merge is requested of this session. Full tables and API notes remain in the linked notes; triage can transfer them to `docs/runs/M5.md`.

## Earlier review and request records

## Dry run (step 4): the reviewer's six sets brought to the text (reviewer, 2026-10-10)

Not a round: the status line stays. The dry run (`341c93a0`; `docs/runs/M5.md`, "M5-T1d — step 4"; STATUS.md, "Failures under
triage") found six of my sets red on its scratch activation, only on the new reason codes and document kinds: M1-S1 (R1), M2-T6a (R2),
M3-T3c (R3), M3-T6 (R4), M4-T2a (R5), M4-T3b (R6). Each is brought to the text with every comparison at least as strict as before, and
each was decided from the text before the product was looked at. **No finding:** every set was stale, and every golden it now reads
is the one the text gives. Four of the dry run's 81 evidence failures were mine too, outside its list: the two parts of `review/M4-T1c`
that D3 held at the pre-M5 code (below).

**The scratch activation**, as the dry run's record says: `build/rv1d6/mkroot.sh` (scratch, not committed) unpacks `git archive` of
`df518a54` (D1's headers in), writes the candidate STATUS.md (the 66 constants waiting lines removed: the record's "67" counts the M5-plan
comment that names the three tasks; a Done line added), copies the installed CLI and runs `git init`. Then `fixtures build` (1,774 built),
`fixtures golden --update` (252 new files for the 55 activated fixtures; `diff -rq` against HEAD's goldens shows no existing file changed)
and `evidence --all --update` (11,204 judged, 11,200 pass, 4 fail: the D3 parts). After those headers were derived again,
`evidence --update` on their two files (16 pass) and `evidence --all`: 11,204 judged, 11,204 pass, 1,774 results equal. Every set ran as
the gate runs it (`bash tests/fixtures/review/<set>/run.sh .` from the root), alone, in the foreground, one after another.

### What each set had wrong, and the reading now

- **R1, review/M1-S1** (2 FAIL): `java/spec/UnsupEnum` `first()` and `second()` read `Dir.UP` and `Dir.DOWN`, static finals of type
  `Lspec/Dir;`, outside 2.7. L38.2's descriptor clause gives `UNSUPPORTED_TYPE:Lspec/Dir;` at the read, and `Dir` is an object class
  (2.6: analysed, writable, not throwable), so the result type gives no row: the golden's one row is the text's. Statics5 already gave it
  (`staticRows` passed; the dry run's "lacks the enum case" was not the cause). `withStaticReading` turned Relift's generic row into that
  stage's row, and `Goldens.laterReason` then took it for M4's type row of an analysed class (same code and detail), so the method had
  no M1 reason and `m2Refusal` failed it. Now `laterReason(x, reader)` first asks whether the row is a stage's row at a static read: it
  is an M1 reason, compared with the golden's by code, detail, offset and line, as `m3Row` already read it. New plant, in a copy:
  `MUTABLE_STATIC` at `first()`'s read is reported by `staticRows` and by the M1 reasons; `second()` beside it passes (it waits for the
  golden before the activation). 6,044 checks ok.
- **R2, review/M2-T6a** (21 FAIL): the second reading (M2's text: every `getstatic` is the generic row) met records of M5. A lifted
  record with an extracted read stopped Spec2's writer (`unknown kind static`, through `Linked.compareScoped`), and
  `CLINIT_SIDE_EFFECT` is not one of M2's eight codes. New `review/M2-T1a/tools/M5Scope.java`, from which `Linked.m3Ids` starts: a
  record is M5's when it holds a `static` place, has a `CLINIT_SIDE_EFFECT` row, or has a `getstatic` at which the trusted record
  lacks the generic row (L38 links that read). Every other record is still compared byte for byte (an unlinked read has the generic
  row on both sides). M5's records get `compareScoped`'s rule for records out of scope: the second reading's other reasons must be in
  the trusted record. Spec2 keeps its eight codes: the M2 part of a document never holds another. The scope is decided on the trusted
  record's rows, so a new check 7 reads those rows from the text. `tools/l38/Reads6a.java`, compiled with M1-S1's `Statics5`, covers
  every golden of the judged fixtures (java, kotlin, review) under every compiler:
  - at each `getstatic` the rows are Statics5's outcome;
  - `CLINIT_SIDE_EFFECT` stands only at a `getstatic`;
  - `constants` is exactly 2.7's: the keys that the lifted records' `static` places name, sorted by the UTF-8 bytes of the triple, each
    the extraction's record.

  On the activation: 1,566 goldens, 370 reads (1 unlinked, 95 refused by a stage, 274 extracted), 45 documents with 95 records, 0
  failures. Seven plants are each reported (four wait for the activation's goldens). Before this step, no reader of L38 looked at the
  kotlinc or assembler goldens' reads, or at any document's `constants`; M1-S1 reads javac's java and review goldens, M2-S1 ECJ's, and
  M4-F2 the public ones. `reads` lists the 55 activated files as a block of their own (the proof's copy needs their class files).
- **R3, review/M3-T3c** (42 documents, not 12: the gate part prints the first 12): the prototype of `docs/notes/ownership-v1` stops on
  a `static` place. `Manifests3c.m4Ids` takes such an entry as it stands, and its callers' too, as it takes M4's. Their reader is
  review/M4-T2a (R5). Every other entry is still written again byte for byte. A new plant drops `OwnStaticArrayRead#sumTo`'s entry and
  is reported, against an unplanted control. With D1's headers only my D3 parts failed check 3; now 11,204 entries, 0 failures.
- **R4, review/M3-T6**: unchanged. It was red on D1 and D2 only. With D1's headers, my D3 headers and the scratch's results:
  1,774 files, 11,204 methods (8 `static-read`), all pass.
- **R5, review/M4-T2a** (171 FAIL): the M4-T3a prototype (`docs/notes/ownership-m4/own.py`) left a local loaded from a static unbound.
  So it wrote no `extracted_constants`, and accepted `OwnStaticTablePassed#passWrite`/`passRowWrite` and
  `OwnStaticTableReturned#row`/`rowViaLocal`/`table`. New `tools/own5.py`, written from `docs/ownership.md`, installs the M5 words on
  the prototype's module:
  - section 6's roots: `S(F)` is a read-only root of no parameter, so it is in no `reads` or `writes`;
  - `statics`: a store through any descendant of `S(F)` is `STATIC_ARRAY_WRITE`, and so is a callee's summary write to an argument
    rooted there, at the call; a static-derived reference stored is `ALIAS_STORE`, returned is `ALIAS_RETURN`; a table passed to a
    callee whose closure reads a reference static is `ALIAS_ARGS`;
  - section 8 item 6: `extracted_constants` exactly when a `load static` is in the method's transitive closure, after `clinit_ok`.

  A method whose closure reads no static goes through the prototype unchanged. On the activation every manifest is the layer's line.
  All 45 documents with a static read are read: 156 accepted entries with `extracted_constants`, 9 `ALIAS_RETURN`, 6
  `STATIC_ARRAY_WRITE`. Four new plants are reported; before the activation they are notes.
- **R6, review/M4-T3b** (3 FAIL): the Kotlin `OwnStaticArrayWrite*` are cited as `statics` rejects, and they now have
  `CLINIT_SIDE_EFFECT` (the `object`'s initializer constructs `INSTANCE`, L38.3) beside `STATIC_ARRAY_WRITE`. `docs/ownership.md`
  section 10 gives a static read's codes "as L38 decides" and says "`CLINIT_SIDE_EFFECT` is the existing cautious extraction refusal
  passed through from L38". So that code joins `UNSUPPORTED_INSN:getstatic` among the `statics` companions, and nothing else does: a
  descriptor's `UNSUPPORTED_TYPE` or `FLOAT`, or the walk's `NULL_ELEMENTS`, is in no cited part, so a part that gains one is reported.
- **D3, review/M4-T1c** (4 of `evidence --all`'s failures): `Statics#notDerived` and `FieldRules#viaStatic` each read a non-final
  static (`S.arr`, `Plain.count`: L38.2, `MUTABLE_STATIC`) and hold no `putstatic`. Fixture-format 6.1 and 6.2 since M5-T1d-d3 give
  them `evidence: static-read` (SR1 (a), SR2); decision "M5-T1d-d3" counts both among its judged readers. Their headers now say so.
  No class or method line moved: FieldRules's header gained a line and its comment lost one. Lint is ok, every golden is unchanged
  (1,774 IR, 1,774 manifests, 8,870 modules equal), and both pass on the scratch. **Triage writes their stored results**
  (`evidence --update`, D2).

### Runs

Each set alone, against the scratch activation, CPU = user + sys of the run; `nr_throttled` stayed 0 throughout.

| set | before (exit, wall s, CPU s) | after (exit, wall s, CPU s) | load 1 min |
|---|---|---|---|
| M1-S1 | 1, 36.0, 31.4 | 0, 33.4, 32.5 | 15.0 |
| M2-T6a | 1, 31.0, 26.7 | 0, 27.8, 29.2 | 15.8 |
| M3-T3c | 1, 57.4, 33.4 | 0, 44.8, 35.4 | 16.1 |
| M3-T6 | 0, 40.0, 25.7 (with my D3 headers) | 0, 23.8, 25.7 | 14.8 |
| M4-T2a | 1, 19.2, 15.6 | 0, 19.8, 17.8 | 15.9 |
| M4-T3b | 1, 10.8, 9.9 | 0, 8.8, 9.1 | 16.8 |

The sets that read what this step changed, each alone on the same scratch: M1-S2 and M2-S1 (`Goldens`); M2-T1a, M2-T1d, M2-T1e, M2-T2a,
M2-T2b, M3-S1, M3-D2spike, M4-T4b and M5-T1c (`M5Scope`, `Linked`); M4-T1c, M5-T1d-d3, M4-T1a and M3-T1c (M4-T1c's headers). All are
ok, between 4.1 and 45.2 CPU s. M3-S1's first run read 83.9 CPU s because it runs `lake build` when `lean/` is stale, which a fresh
scratch is; it read 20.4 once the build was there. Before the activation (a second scratch with HEAD's STATUS.md and these changes),
M1-S1, M2-T6a, M3-T3c and M4-T2a are ok, with the activation's plants as notes. M3-T6 and M4-T3b read the stored evidence results,
which stay stale in the tree until triage writes them (D2), so they were not run there.

**The merge with M5-T2c** (asked: keep the edits easy to merge). `git merge-tree --write-tree` of a temporary commit of these changes
against `M5-T2c` (`8564e76e`) conflicts in exactly the files that HEAD alone conflicts in against it. Among them are the READMEs of
review/M1-S1 and M2-T6a, where both branches already append a paragraph at the end. None of this step's lines is inside a conflict
hunk. `Linked.java`, `Manifests3c.java`, M2-T6a's `run.sh` and `reads`, and M3-T3c's `run.sh` merge cleanly. M5-T2c lists every
fixture in M2-T6a's `reads`, the 55 among them, so after both merges the block here repeats those lines. That is harmless, and it may
be dropped then.

### Notes (no finding)

- N1 (test writer): `java/spec/UnsupEnum.java`'s comment says each method's result type gives "the same code with the same
  descriptor". It gives none (`Dir` is an object class); the one row is the read's. The header is the text's (`UNSUPPORTED_TYPE`).
- N2: no golden holds `statics`' `ALIAS_ARGS` clause (a table passed to a callee whose closure reads a reference static). own5 reads it
  from the text; the product is pinned on it by review/M5-T1b's probes.
- N3 (triage, for the rerun): on a fresh scratch, build `lean/` first (or copy its `.lake`): M3-S1 builds it inside its own CPU count.
- N4 (builder-trusted): the commit hook's `make t0` failed once in `achates.lift.ConstantsTest.theFreshThreadDoesNotReuseCallerStateAndVmErrorsCannotBecomeReasons`
  ("Expected LiftFailure"). The test sets the caller's interrupt flag and expects `ConstantExtraction.thread` to fail. `worker.start();
  worker.join()` throws `InterruptedException` only if `join` waits, and when the empty worker has already ended it does not. A probe
  that makes the same call 2,000 times got 2 normal returns, 3 times out of 3. No wait was interrupted in those runs, so L38.4's tool
  failure does not apply, and the product is not wrong. The test races; STATUS.md, "Failures under triage".
- N5: M2Goldens prints "a record of M3" for M5's records too (wording only).

## Steps 1 and 2 request (builder-trusted, 2026-10-09; historical)

diff range: `main...M5-T1d`

Scope: the user's authorized M5-T1d **steps 1 and 2 only**. Implementation/golden commit: `823a46c6`, local implementation range `ab45b45e..823a46c6`. Approved M5-T1b and M5-T1c heads were merged in order at `b0a442ee` and `ab45b45e`; their existing reviews remain in this range because they are not yet on main. Their affected deep acceptance is separate.

The next action is the **planned reviewer step before round 1**, bringing the historical readers to L38, followed by round 1 of the trusted implementation. This request does not activate the waiting constants fixtures. The scoped Done entry records steps 1 and 2 for this handoff; step 5's activation result, waiting-line removal, triage dry run and affected deep are still pending.

Implements:

- PLAN.md §§3.1/3.3, 4, 6.1, 7 and 8, as specialized by the approved M5 texts below.
- docs/ir-spec.md §2.7 (fixed batch, identity/null attribution, bounded iterative flat records, sorting and pruning), §3.1 (`static` whole-assignment loads and access widths), §6 L38.1–L38.5 (D1–D5, ordered reasons, raw opcode/tag grammar, allocation bounds, isolated loader/fresh thread, before-use measurements and tool failures), §§7 and 9 (read-site reasons and canonical records).
- docs/ownership.md §6: supply frozen S(F) roots and the existing extracted_constants checker rule; the checker implementation is the approved M5-T1b dependency.
- docs/naming.md constants generation: supply the existing M5-T1c emitter's records. No new promise word or runtime rule.
- plan/M5-tasks.md M5-T1d steps 1 and 2. The §11 m4-refused example and its four module resources receive the same L38.2 refusal update as the fixture goldens.

The lifter links only the exact declared field, checks the closed initializer form, reads the fixed supported-field batch in one fresh platform-parent loader/thread, attributes nulls and repeated identities across that batch, and translates each successful getstatic at its instruction. Only reads surviving the final lifted bodies/outlines contribute records. New module tests include all six design-review rounds' relevant programs, actual JVM option/environment failures, the original hierarchy chains interpreted/compiled, and the largest frame at two caller depths. Class-reader CF1/CF2/CF4 cases remain M5-T1-f2's tests.

Goldens: **86 units / 258 files** (IR, manifest, Funs.lean); all 93 changed methods remain refused. Every delta is a planned getstatic reason transition or its copy; independent reasons and offsets remain. All executable Lean text and accepted method/class/constant records are unchanged. The complete unit list and inspection are in `docs/notes/m5-t1d-constants.md`. No verdict fixture was edited.

Validation:

- `./gradlew :frontend:lift:test :frontend:cli:installDist --console=plain`: PASS, 497 tests (489 fast, 8 gate), zero failures/errors/skips, 2m 22s.
- Spec example regeneration and normal comparisons: PASS (IR 159, structure 306); normal full fast-module preparation PASS.
- Fixture lint PASS (1209 files, 417 waiting parts); fixture build PASS (1690 units); updated goldens and subsequent exact comparison PASS (1690 IR, 1690 manifests, 8450 Lean modules).
- Implementation foreground T0 PASS; hook T0 PASS. Final handoff foreground T0 PASS (54.8 s, C/f 13.9/240 CPU s). Exact tables are in the notes.
- **Single foreground gate FAILED at review/M1-S1:** 11 stale getstatic reason/scope checks. W 1203.2 s, L 1800 s, C/f 2006.8/2400 CPU s, Q 4, no set over cap. Full Gradle/Lean builds, generated packages, determinism and quick differential (11509 pass / 2368665 rows, zero mismatches/errors) passed. Cancelled and unreported checks and exact failures are in the notes. No whole-gate rerun.

Reviewer step: update the text readings in `review/M2-T1c`, `M3-T3a`, `M4`, `M4-T1c`, and the gate-added `M1-S1`/its `M1-T1a` Canon dependency. M1-S1's Goldens/Relift still treat getstatic as an M1 generic refusal; Canon still uses eight M1 reason codes. Confirm these transitions against L38 and retain strict comparisons and planted-fault checks. Run changed sets individually and include any further stale consumer the gate reveals. The builder did not change these reviewer-owned files.

After round 1 approval, continue with the planned triage scratch dry run and only then activation, confirmation round 2 and affected deep. The 9999-program scale step is NOT RUN. API references, measurements and full run tables: `docs/notes/m5-t1d-constants.md`; triage should copy the T1/T2 timings to `docs/runs/M5.md`, which is outside this builder's allowlist.

## Reviewer step before round 1 (reviewer, 2026-10-09): the historical readers brought to L38

Not a round: the sets that pinned `getstatic` as the generic row `UNSUPPORTED_INSN:getstatic` (M1 to M4) are brought to the text, and the
diff's golden transitions are confirmed against it. Round 1 of the implementation follows under `ops/finish -r M5-T1d`.

**The property the readers now hold.** For every `getstatic` of a method in a golden, the record's rows at that instruction are exactly what
L38 gives the read, decided in L38.5's order from the class files alone: `UNSUPPORTED_INSN:getstatic` when L38.1 does not link it (the owner
is not analysed, declares no field of the name and descriptor, or L19 (b) and (c) refuse the access); `MUTABLE_STATIC` when the field is not
both static and final, or a method of D not named `<clinit>` holds a `putstatic` of its name and descriptor (L38.2); `FLOAT:<descriptor>` or
`UNSUPPORTED_TYPE:<descriptor>` for a type outside 2.7; `CLINIT_SIDE_EFFECT` for the class clauses, a name the IR cannot write, an initializer
outside L38.3's closed list or over N = 1024, major version 50, or a failure to define, link, initialize or read D in a loader that holds D
alone (L38.4); and, for an extracted read, the walk's `NULL_ELEMENTS` and `CLINIT_SIDE_EFFECT` (2.7's attribution) or no row at all. Every other
row of the record is as before: the stages suppress no independent reason.

**The reading.** `tests/fixtures/review/M1-S1/tools/Statics5.java` is the reviewer's second reading of L38.1 to L38.5 and 2.7, written from the
text: D1's link and L19's access on the parsed names; D2 on the flags, the descriptor, the class clauses and a raw walk of every other method's
code for a `putstatic` of F; the names by 2.2; D3 on the raw bytes of every `<clinit>` (the pool tag of each `ldc`, `wide`, the forward
targets, the closed list, the allocation counts summed as naturals); D4's version, then D alone in a fresh platform-parent loader on a fresh
8 MiB thread, every static final field of a 2.7 type read by `findStaticGetter` in key order; D5's walk by identity over the whole batch
with the attribution of nulls and sharing to every field that reaches them, and 2.7's record in postorder for a success. A
`VirtualMachineError` is thrown on, never an outcome.

**Sets changed** (each run alone on the branch after the change, and `--prove-reads` of the two that compile the reading):

- `review/M1-S1` (`Goldens.java`): each static read of a method gets Statics5's outcome; `staticRows` requires the golden's rows at the
  instruction to be exactly the outcome's, whatever the method's scope (one `ok` line a method with static reads: 20 on the tree); Relift's
  generic row is read as the outcome says (`withStaticReading`: a refused stage's row is an M1 reason compared as the others; an extracted read
  is an instruction of M5, the method a later lifter's, its walk rows M5's). `run.sh` plants two rows at static reads in a copy
  (`FieldRules#viaStatic`'s `MUTABLE_STATIC` as `CLINIT_SIDE_EFFECT`; `UnsupAssert#check`'s `CLINIT_SIDE_EFFECT` deleted) and requires both
  `FAIL` lines. 5686 checks ok, 0 failed, 36.9 s wall / 28.6 CPU s alone (the 11 failures of the builder's gate were these readings).
- `review/M1-T1a` (`Canon.java`): V-RSN-3's codes are section 7's current list of fourteen (the eight of M1 and M2, `NULL_ELEMENTS`, the four
  of M4, `CLINIT_SIDE_EFFECT`), the detail required for the first four and absent for the rest, as section 7 says. The set passes; its
  violation patches still report V-RSN-3 (a code with a forbidden detail).
- `review/M4-T1c`: the pins `expected/{javac,ecj}/{Statics,FieldRules}.ir.json` carry `MUTABLE_STATIC` at the seven reads of the non-final
  statics of `S` and `FieldRules.count` (my reading gives the same: static, not final, L38.2's first clause); the headers of `Statics#writes`
  and `#viaCast` say `MUTABLE_STATIC, STATIC_ARRAY_WRITE`. The headers of `Statics#notDerived` and `FieldRules#viaStatic` keep the pre-M5 code:
  see D3 below. 126 ok.
- `review/M4` (M4-R2): the pin `expected/KAccepts.kotlinc.txt` says `UNSUPPORTED_TYPE:Lreview/KAHold$Companion;` and
  `UNSUPPORTED_TYPE:Lreview/KAPt$Companion;` for the `@JvmStatic` forwarders' reads of the companion fields (static final, a type outside 2.7:
  L38.2's descriptor clause after the flags). The product writes the same. All ok.
- `review/M4-F2` (`Refusals2.java`): the `GETSTATIC` row is Statics5's outcome; the public goldens hold 118 `MUTABLE_STATIC` reads and 744
  unlinked ones (fields of the JDK), no extracted read. All ok, the 1,648 in-memory plants and the three alternative readings as before.

**Confirmed, unchanged:** `review/M2-T1c` (its property, that linking initializes nothing, stands: L38.4 initializes only a D whose every
`<clinit>` is in L38.3's list, which has no call, and NoInit's markers are calls); `review/M3-T3a` (its three `getstatic` rows are `System.out`,
an owner that is not analysed: unlinked by L38.1, and its judge is the author's kit); `review/M5-F4` (none of its 20 files reads a static;
`Refusals5` keeps the pre-M5 row and takes the reading when a file of the set gets a read); `review/M1-S2`, `review/M2-S1`.

**The transitions of the diff, confirmed.** 307 `UNSUPPORTED_INSN:getstatic` rows of the javac, ECJ and kotlinc goldens (and the spec's
`m4-refused` example) became 273 `MUTABLE_STATIC` (a non-final static), 14 `CLINIT_SIDE_EFFECT` (javac's and ECJ's `UnsupAssert`: the
initializer of `$assertionsDisabled` calls `Class.desiredAssertionStatus`; kotlinc's `OwnStaticArrayWrite*`: the `object`'s initializer
constructs `INSTANCE`), and 20 rows are gone (javac's and ECJ's `OwnStaticArrayWrite*` read a `static final int[]` of a class in the form: the
read is extracted and the method stays refused by `STATIC_ARRAY_WRITE`); every other row, offset and line is unchanged. Statics5 gives each.

**For the dry run (step 4, triage), not this step's to fix:**

- D1. The headers of ten test-writer fixtures still list `UNSUPPORTED_INSN:getstatic` (`tests/fixtures/{java,kotlin}/ownership/OwnMutableStaticCounter`,
  `OwnStaticArrayWrite`, `OwnStaticArrayWriteLocal`, `OwnStaticArrayWriteNested`, `tests/fixtures/{java,kotlin}/spec/UnsupAssert`); the 104
  public headers list a bare `UNSUPPORTED_INSN`, which a method loses when its only such row was the read. Fixture-format 3.2 wants the header's
  code set equal to the manifest's.
- D2. The stored evidence results of the 86 changed units carry the old reasons: `review/M3-T6` fails 78 results against the manifest goldens,
  and the gate's `evidence --all` fails the same way; `evidence --update` is the dry run's (plan rule 2 (b)).
- D3. **A gap in `docs/fixture-format.md` 6.1** (the text's; "Needs a human"): the table gives `MUTABLE_STATIC` the evidence kind `static-write`
  ("hidden state"), written when the code came from a `putstatic` (M4). L38.2 gives the same code to a read of a non-final static, and a method
  that only reads one writes no static: `static-write` cannot pass for it, and `fixtures lint` refuses `evidence: none` for the code
  (`evidence-mismatch`). `review/M4-T1c`'s `Statics#notDerived` and `FieldRules#viaStatic` are such parts: their headers keep
  `UNSUPPORTED_INSN:getstatic` and `evidence: none` until the text says what a read of a mutable static shows (a row for the read with `none`, or
  a kind of its own); `evidence --all` fails them with D2 meanwhile. The test writer's ten files are not affected (each writes a static too, or
  reads a constant that `CLINIT_SIDE_EFFECT` refuses).

**Remarks on the text (no fixture):** R1. Section 10's V-RSN-3 row still says "one of the thirteen of section 7" while section 7 lists fourteen
since M5 (`CLINIT_SIDE_EFFECT`).

**Runs.** M1-S1 36.9 s / 28.6 CPU s; M4-T1c 9.3 s / 5.7; M4 10.5 s / 7.5; M4-F2 7.9 s / 6.0; M2-T1c 44.4 s / 14.3; M3-T3a 49.2 s / 21.9;
M1-T1a 27.4 s / 22.3; M1-S2 11.2 s / 14.8; M2-S1 13.1 s / 15.7; M3-T6 30.5 s / 22.2 (FAILED: D2). `scripts/gate.sh --prove-reads M1-S1 M4-F2`:
both pass with only what they declare (M4-F2's `reads` names the shared tool).

**Gate (reviewer step, on `70215bc3`).** One foreground `make gate`, **FAILED at `review fixtures: M3-T3c`**, exit 2: W 379.1 s, L 1800 s,
C/f 415.7/2400 CPU s, Q 4, f 1.01; no set over its cap. M3-T3c's check 3 (`tools/headers.py`, every header against its manifests) fails
78 parts: D1's headers (the ten test-writer files, each compiler) against the regenerated manifests; its checks 1 and 2 (every manifest written
again from its IR golden and the text) pass. Cancelled at the failure: review/M3-D2spike, M4-T2b, build of generated code; no row for the
other sets, goldens, check-roles, conformance, determinism, differential, evidence, near-miss. Not rerun. Table:

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.5        -        -
install the achates command                  ok                  0.9   1793.4      0.4
achates fixtures lint                        ok                  1.4   1790.1      0.9
achates fixtures build                       ok                  4.8   1788.7      3.7
achates fixtures list                        ok                  1.7   1783.8      1.2
no forbidden keyword in AchatesExec          ok                  0.0   1782.0      0.0
mutation runner self-test                    ok                  4.8   1782.0      5.0
make check-promise                           ok                  0.2   1777.1      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1794.6      0.0
review fixtures: M3-T3c                      FAILED (1)         84.5   1513.1     35.1
gradle build                                 ok                  2.0   1790.1      0.8
review fixtures: M3-D2spike                  cancelled             -        -        -
review fixtures: M4-T2b                      cancelled             -        -        -
review fixtures: M5-T2a                      ok                 68.5   1512.9     30.2     1.01     29.7         0/0ms
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  3.0   1782.1      1.7
licenses of the public fixtures (achates licenses check) ok                  6.6   1782.0      4.3
total FAILED wall=379.1 budget=600 limit=1800.0 C=415.7 f=1.01 judged=411.2 Q=4/1 S=2400.0
```

**Every set alone on the branch, after the gate** (the ones a gate on this branch has not reported, and every golden walker): ok for M2-T6a,
M3-S1, M3-R2, M3-D2spike (39.7 s / 33.2 CPU s), M3-T4a (53.5 / 47.1), M3-T12 (7m20 wall under load / 25.8), M4-F4, M4-T2a, M4-T3b, M4-T2b,
M4-T4a, M5-F4, M5-T1a, M5-T1b, M5-T1c, M4-T8e, M4-T16d, M3-T13a. **Red, not this step's:** M3-T3c (D1, above); M3-T6 (D2); M3-T18 and M5-F3a
(the same five `own-*` java-patch entries of M5-F3a do not apply to this branch's `MethodAnalysis.java`: M5-T1b's branch rebased them at
`684e314d`, after the head this branch merged; they arrive with `main`). So, besides the dry run's D1 to D3 and M5-T1b's rebase, nothing the
gates of this branch reached is stale: the readers named in the request and the two the gates revealed (M1-S1 at the builder's, M3-T3c at
this one: D1, no reader change) are at L38.

## Round 1 (reviewer, 2026-10-10): rejected, finding F1

Reviewed: `git diff main...M5-T1d` on the lifter (`ab45b45e..823a46c6`: `Code`, `ConstantGrammar`, `ConstantExtraction`, `ConstantValues`,
`ExtractedConstants`, `Lifter`, `Refusal`, `Statics`, `Translator`, `World`), the `m4-refused` example and its resources, against L38.1 to
L38.5, 2.7, 3.1 and section 7. No `docs/promise/**` line, no new `assumes` word; the golden transitions were confirmed at the reviewer step.

**The property.** For every `getstatic` of a run, the lifter gives the outcome L38 gives the read, decided in L38.5's order from the class
files alone (`UNSUPPORTED_INSN:getstatic`; `MUTABLE_STATIC`, `FLOAT`/`UNSUPPORTED_TYPE:<descriptor>`; `CLINIT_SIDE_EFFECT`; or the
extraction with the walk's reasons), 2.7's record for each extracted read of a lifted method and no other record, a value the JVM reads
too, and a document: the run stops only for L38.4's tool failures.

**Filed:** `tests/fixtures/review/M5-T1d/` (`run.sh [--deep]`, `reads`, `README.md`; about 11 CPU s alone, `--deep` about 160).
`tools/Review1d.java` judges the product's whole run (`Lifter.liftDocument` with `Structurer::structure`) against review/M1-S1's
`Statics5` (rows at each read; records byte for byte; the document's records against what the lifted methods read) and against the JVM
(each lifted reader's value along its path against the record). Families `dbg`, `narrow`, `edge` (outcomes pinned in
`expected/outcomes.txt`, 107 cases) and `rand` (300 seeded holders, `--deep` 3000, outcome classes pinned); child JVMs for L38.4's
closed list; `achates extract` on a `dbg` holder; `--deep`: `tools/plants1d.py`, nineteen plants in copies of `ExtractedConstants`,
`ConstantGrammar`, `ConstantValues` and `ConstantExtraction`, each seen. `scripts/gate.sh --prove-reads M5-T1d` gives the same result
in the declared-only copy as in the tree (the finding's failures only).

**On the branch: FAILED (3 checks):** the judge (395 ok, 12 FAIL: every `dbg` case but the controls), its count, and the CLI.

### F1. A debug table of a holder's `<clinit>` stops the whole run

`ConstantGrammar.permits` reads each `<clinit>` through `Code.read`, which cross-checks the LineNumberTable and LocalVariableTable entries
against the instruction starts and wants exactly one Code attribute; any disagreement is a `LiftFailure`. So when a read reaches the
grammar (past D1, D2 and the names), the run stops for every entry, with the reading method's id and the holder's table in the message
("p.R#r0()I: the LineNumberTable has an entry at offset 2, which is not the start of an instruction"); `achates extract` exits 2 and writes
no document. The index parses these holders (CF1 to CF4 pass); without a read that reaches D's grammar the run is fine.

- `dbg/lnt-inside/v49`, `v52`, `v65`: a LineNumberTable entry at offset 2, inside `newarray` (JVMS 4.7.12 asks only `start_pc <
  code_length`). HotSpot loads the holder and the reader returns 8 for `T[1]`. L38.3: "Labels, lines and frames are not opcodes", so the
  grammar passes and the reads are extracted (`T = {7, 8}`, `K = 5`). The product stops.
- `dbg/lvt-inside/v49` (extracted: HotSpot loads it), `v52` and `v65` (`CLINIT_SIDE_EFFECT`: HotSpot refuses the class); `dbg/lnt-at-end`
  (an entry at `code_length`) and `dbg/two-code` (two Code attributes) at every version: HotSpot's `ClassFormatError` at definition, so
  `CLINIT_SIDE_EFFECT` by L38.4 ("a failure to define ... D is `CLINIT_SIDE_EFFECT` ..., including a `LinkageError` such as
  `ClassFormatError` during definition"). The product stops.
- L38.5: "Tool failures stop the run instead of giving a refused record"; L38.4 names them (a `VirtualMachineError`, an interrupted wait,
  a failed measurement). L12's "if the two disagree, that is a failure of the tool" is about a method being translated; a holder's
  initializer is never translated.
- Repair: the grammar reads the initializer's code without the debug-table and Code-count checks of a lifted method (the offsets, raw
  opcodes, pool tags and targets are all it needs; ASM takes the last Code attribute, and definition then refuses the class). A sketch
  (a copy of `Code.java` first on the class path that skips the entries inside instructions and takes the last Code attribute; not filed)
  passes all 407 cases with the pinned outcomes, so the fixtures ask for nothing more than the text.

### What did not break it

- Random holders (300, and 3000 with `--deep`) from the closed grammar with one mutation in three outside it: the product's rows, records
  and pruning equal `Statics5`'s on every read, and every lifted reader's JVM value equals its record.
- `Z B S C` past their ranges from `ConstantValue` (`Z = 2, 3, -1, 256`, `B = 200`, `C = -1`, ...), `putstatic` and the array stores
  (HotSpot masks booleans and truncates the narrow types at the store; reflection and `getstatic` read the same bytes); the `I` and `J`
  ends.
- D1: private, package, protected access across packages, a class that is not public, a reference through a subclass, a JDK owner, a
  missing field or descriptor. D2's order (flags before the descriptor before the class clauses, including an interface's `F`, `[[D` and
  `String` fields), the class clauses, the writer scan (dead code, another owner, another descriptor of the same name, a `<clinit>(I)V`
  in and out of the grammar). The names (a space, `<x>` in the batch, a Latin letter). Versions 49, 50.0, 50.3, 51, 65. The bound N for
  each initializer, counted on every allocation instruction (an array nothing keeps, a dead allocation, another `<clinit>`, zero prefixes,
  products; 1024 and 1025). Sharing and nulls attributed to every field that reaches them (`share-and-null`).
- Lifted reads in a loop, a switch, an outline (34 nested ifs), a callee under `--closure`; no record for a read whose method an unknown
  callee, a refused callee or `IRREDUCIBLE_CFG` refuses.
- L38.4's measurement: every form of the closed list extracts; `-Dfoo=1`, `-Dachates.spec` without `=`, `-XX:+UseParallelGC`, `-ea:p...`, an
  `@argfile` and `JAVA_TOOL_OPTIONS` stop a run whose read reaches extraction, naming the argument; a run whose only read is unlinked
  measures nothing.
- A probe, not filed (the files are the test writer's and wait for step 5): `achates fixtures build --with-waiting` and `achates evidence
  --with-waiting` on the 55 waiting constants files of M5-F2a/F2b (84 units under javac, ECJ and kotlinc, in scratch): 277 methods
  judged, 277 pass, 153 differential results read.

**Gate.** Not run for this verdict: the last gate on this branch (`70215bc3`) stopped at review/M3-T3c on the dry run's D1, which this
round does not change, so a gate would end there before the sets; the new set ran alone and under `--prove-reads`.

**Runs.** `review/M5-T1d` alone: 13.5 s wall, 10.8 CPU s (FAILED: F1); `--deep` 345 s wall under load 17 to 19, 160 CPU s; prove-reads
20.3 s. `nr_throttled` 0 before and after.
