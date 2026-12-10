status: approved

# M6-F6b patch review

## Item 5 (reviewer, 2026-10-23, lane L1, on `6cf70551b`): approved

Measured in the container: nproc 2, cpuset `8,10`. No gate ran before this step or in it (plan item 4), and nothing timed. The request is committed with first line `status: requested` (`6cf70551b`). Each of the four patches plants exactly its entry's bug in `lift`, and nothing else. All four are pinned. review/M3-T18 alone is green, and every set alone exits 0. No finding. No Done line: the builder's item 6 follows.

**The property** (decision "M3-mutkinds", items 1, 4 and 5). Each `java-patch` of the four entries plants that entry's `bug`, in `lift`, and changes nothing else. Each plant is judged method by method against the text with the entry's one defect (`tests/fixtures/review/M6-F6b`, README.md).

**The entries.** `f084a01f6` restored the four blocks. Their `id`, `component`, `kind`, `bug` and `spec` lines are byte-equal to `27c242e6c`'s. The `caught_by` lines of KD2 and KD3 differ, derived again as `tests/fixtures/CATALOG.md`, "Restored at M6-F6b", says (the request's "byte-equal" means the rest). KS1's and KS3's blocks are byte-equal whole. No patch reads `caught_by`. `mutation/RunCatalog.java:1551`'s `dump` 122 is its rule's count: 1 + 5 components (emit, ir, kotlin, lift, own) + 116 `java-patch` entries (`patches.py` parses 116). It is the only line of that file that changed. No trusted source, golden or `docs/promise/**` file changed.

**Each patch against its entry** (the request's four points first).

| Entry | Patch (6cf70551b) | Plants exactly its bug | Outcome |
|---|---|---|---|
| `lift-kd2-marker-ctor-body-unchecked` | `ConstantGrammar.companion`, 2 / 10 | yes: C's two constructors are told apart by descriptor alone; their code is not read. Every clause on C's class stays, and so do the two descriptors. | **approved**, pinned `6d39e35b656b` |
| `lift-kd3-marker-slot-read-allowed` | `Markers.method`, 0 / 9 | yes: L40's whole "never loaded" bullet goes, s and s−1 alike. The synthetic flag, the name or constructor form and the last parameter's type stay. | **approved**, pinned `ef924b7d572c` |
| `lift-ks1-final-check-dropped` | `ClosedTrees`, 1 / 1 | yes: clause (d) alone. (a) and (b) (`candidate`, the root's super), (c) (analysed object class, super, access, Link) and (e) stay. | **approved**, pinned `7bed6c5602f4` |
| `lift-ks3-cast-without-must-analysis` | `TypeRows`, the `narrowing` block, 0 / 1 | yes: the one call of `TreeNarrowings.reasons` goes. That method is the whole must-analysis of KS3.3 and has no other caller. `treeNarrowing` (same tree, strictly below, accessible) and the translation stay. | **approved**, pinned `2739149a0e11` |

- *KD2's handler test.* The entry's `bug` lists what is still tested: final, extends `Object`, no interface, no field, no `<clinit>`, exactly two `<init>`. The handler is not on that list. The exception table is a member of the Code attribute (JVMS §4.7.3), and L38.3's "Neither has an exception handler" sits in the bullet on the constructors' code. So the handler test is part of "the code of the two constructors", and dropping it is the bug. The patch keeps the two descriptors. They are not code, and the `bug`'s "the two constructors" are those two. The probe `K10`, whose constructors are `(Marker)V` and `(I)V`, shows them kept.
- *KD3's whole clause.* The `bug` names the clause, "the 'never loaded' clause", and gives "an `aload s`, `astore s` or `iinc`" as its examples. Its `spec` quotes L40's whole sentence, the twelve opcodes and "Read all instructions ... including their short and `wide` forms". The `bug` also lists what the recogniser still tests, and only those four tests remain. The s−1 two-slot rule is a sentence of the same bullet. So the whole bullet is the bug. A patch narrower than that is red in the set (plant 2 below).
- *KS1:* the patch turns `} else if ((cn.access & ACC_FINAL) == 0) closed = false;` into `}`. That is clause (d), and only (d).
- *KS3:* `candidate` is still computed, so the translation's failures are the control's.

**The set filed: `tests/fixtures/review/M6-F6b`** (README.md has the probes and what each line reads).
- `run.sh` applies each patch strictly, outside any repository, to a copy of its one file. It compiles the four against the install's jars. `tools/variant.py` then makes one CLI install per patch: the lift jar with that file's classes replaced. The top class's bytes must differ, and the class names must be the same.
- `tools/Gen6b.java` writes 44 probe classes. Each variant runs `extract --closure` and `check` on three documents. A document that a variant cannot write gives its validation rule, and then each entry is lifted alone.
- `expected/reading.txt` holds the reading from the texts. It was written before the product ran on the probes, and the first run equalled it in every line:
  - the control's 95 lines;
  - kd2's 15 changed lines: K2 to K6 extracted, K2's T `42,2,3` after C's write; K7 (C throws) and K8 to K13 unchanged;
  - kd3's 18 changed lines:
    - the writers (`st`, `ii`, `lw`, `B(I,I,I,Marker)`) become marker methods, and their callers are accepted;
    - the readers (`rd`, `fw`, `B(J,Marker)`) are refused by step 3's `aload` row instead of the `UNSUPPORTED_TYPE` row;
  - ks1's 8 changed lines:
    - `ti` keeps `IDENTITY` only;
    - the trees T, U and W each fail the lifter's own V-SEAL-4, alone or together;
    - X (clause (c)) is unchanged;
  - ks3's 6 changed lines: `c2` keeps `IDENTITY` only; `bare`, `one` and `sib` each fail V-NARROW-1.
- About 25 CPU s on a quiet host. In the sweep: 33.8 CPU s and 19 s wall at a 1-minute load of 19. `scripts/gate.sh --prove-reads M6-F6b` passes with only what the set declares.
- `--deep` runs the product's `mutate --check-patches --with-waiting --keep --only <the four>` with a new store, then `tools/dumps6b.py`.
  - On this tree it is ok (7 CPU min). The runner exits 1, as `--with-waiting` gives for an entry that changes nothing. KD2, KD3 and KS1 print `changed 0`, and their dumps equal the control's in all 14,666 files.
  - KS3's 3 changed parts are review/M6-T4c's `SlotStale` (javac, ECJ) and `SlotStaleK` (kotlinc). Each is the lifter's own V-NARROW-1 at `staleCast`, which the control refuses with `UNSUPPORTED_INSN:checkcast`.
- **Plants**, each in a scratch root or copy, none committed. Each one is red:
  1. a KD2 patch that also drops "C is ACC_FINAL": K8 accepted, 5 FAIL lines;
  2. a KD3 patch that keeps a test of slot s itself: st, ii and the constructor writer stay refused, 30 FAIL;
  3. a KS1 patch that also drops (c)'s superclass test: `xl` fails V-SEAL-3, 3 FAIL;
  4. a KS3 patch that refuses every tree cast: `c1` refused, 18 FAIL;
  5. two wrong reading lines: 12 FAIL;
  6. `tools/dumps6b.py`, on copies of a kept run:
     - a changed file under a not-applicable entry: red;
     - another validation rule: red;
     - a refused method that loses another reason as well: red;
     - the runner's exit 0: red;
     - a written document whose refused method loses only its cast's reason: passes, as it should.

**The pins** (review/M3-T18's rules).
- `review/M6-F6b/expected/changed-lines.sha256` and `expected/patches.tsv` hold the four hashes above and the counts 2/10, 0/9, 1/1 and 0/1. The hash is the set's rule, computed both through `patches.py`'s `changed_lines` and by the `grep … | sha256sum` form, and the two agree.
- `M6-F6b` was added to `PIN_SETS` in `tools/patches.py` and to `tools/dumps.py`'s later sets, which leaves the four mutants to this set's judge.
- review/M3-T18's `expected/check-patches.tsv` gains three lines, `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed` and `lift-ks1-final-check-dropped`, each `not applicable`, until a fixture changes them (ask 2).
- Before: 8 FAIL, all check 4 for the four. After: `patches: 116 java-patch entries, 116 patches parsed, 0 failure(s)`. `checkpatches --self-test` catches 23 of 23 plants and reads 6 pins (5 not applicable, 1 harness error). "all ok", 0.2 s. Its whole `--deep` was not run: the three lines are transcribed from the `--only` run above, as M6-G4's lines were.

**The builder's measurements, run again.** `mutate --check-patches --with-waiting --keep --only <the four>` (3 min 36 s, `ACHATES_CACHE` new) prints 0, 0, 0 and 3, as `docs/runs/M6-F6b-planting.log` does. No fixture of the tree, waiting ones included, reaches KD2, KD3 or KS1. The near-misses are M6-F4's part 2 (STATUS "Failures under triage"). Each of the three plants is seen at work on this set's probes, so none is unplantable.

**Every set alone** (`build/rv6b/sweep.sh`: `bash run.sh .` from the root, one at a time, after `bin/achates fixtures build --out build/fixtures`, `ACHATES_NO_REBUILD=1`). All 136 sets exit 0: 1,556 s wall, 1,959 CPU s, 1-minute load 1.9 to 23. No set used more than 49.3 CPU s (C1-N1). The timed sets (`M1-T4b`, `M3-T2`, `M5-T10b`, `M5-cpubudget`) ran alone like every other set, at loads 1.9 to 5.4, and passed.

**Notes** (no finding: none moves a patch, and each needs a test writer's text, not a repair).
- **N1 (test writer, KD3's catcher).**
  - kotlinc writes KD3's near-miss itself, so no assembler listing is needed. For `open class O { open fun f(x: Int = 7): Int = x }` the pinned kotlinc writes `f$default(LO;IILjava/lang/Object;)I` starting `aload_3; ifnull`.
  - The control rejects it `UNSUPPORTED_TYPE:Ljava/lang/Object;`; the KD3 plant rejects it `UNSUPPORTED_INSN:aload` (`build/rv6b/kt`, probed by hand, not filed).
  - A fixture with that member and its header would catch KD3 by its reason.
- **N2 (test writer, KS3's `caught_by`).** "a document that the patched lifter writes fails validation" holds for each lifted method with an unproved cast. A method refused for another reason as well is a refused record, which carries no narrowing. The patched lifter writes it in a valid document with the cast's reason gone (`c2`: `IDENTITY` only). The validator does not see that. A header's reasons do.
- **N3 (test writer, KS1's `caught_by`):** likewise. The validator refuses every document whose class set holds the tree, but a refused method keeps no class in it. Under the plant `ti` is valid with `IDENTITY` only, where the control has `UNSUPPORTED_INSN:instanceof`.
- **N4.** KS3's only catcher in the fixture tree today is the reviewer's `review/M6-T4c/SlotStale` (its `staleCast`). The planned near-miss of M6-F4's part 2 is still the test writer's.

**Tried, and it did not break:**
- every constructor-code change of C under the control (K2 to K7) and under the three other plants;
- a handler that the JVM verifies (around `return`); a handler around `invokespecial` or on the closed three instructions alone cannot verify (the stack heights at the merge differ);
- the marker's slot read by forwarding (`fw`);
- an open listed class one list down (W);
- the KS1 plant on clause (c)'s tree (X);
- a dominated cast under the KS3 plant (`c1`);
- the four plants on one another's probes: each moves only its own lines.

### Fixtures filed
- `tests/fixtures/review/M6-F6b/`: `run.sh`, `reads`, `README.md`, `tools/{Gen6b.java,variant.py,lines.py,dumps6b.py}`, `expected/{reading.txt,changed-lines.sha256,patches.tsv}`. No file carries the fixture marker.
- `tests/fixtures/review/M3-T18/`: `tools/patches.py` (`PIN_SETS`), `tools/dumps.py` (its later sets), `expected/check-patches.tsv` (three lines), `README.md` ("Since M6-F6b").

**Next:** the builder's item 6, on lane T: `main` merged if it moved, R6 again if it did, one gate, the Done line, then `ops/finish M6-F6b`.

## The request (builder, 2026-10-23, lane L1): the four `lift` patches

Diff range: `main...M6-F6b`. The entries are the test writer's restore `f084a01f6` (byte-equal to `27c242e6c`'s, two `caught_by` texts derived again); the patches are this request's commit. Decision "M3-mutkinds", item 5: check each patch against its entry, pinned by review/M3-T18's rules; every set alone. No gate has run (plan/M6-tasks.md, M6-F6b, item 4).

The four entries, in `mutation/catalog.toml` under `# ---- lift: M6's rules of the lifter (KD2, KD3, KS1, KS3)`, and their patches:

| Entry | Patch | File | Changed lines (added/deleted) |
|---|---|---|---|
| `lift-kd2-marker-ctor-body-unchecked` | `mutation/patches/lift-kd2-marker-ctor-body-unchecked.patch` | `ConstantGrammar.java`, `companion` | 2 / 10 |
| `lift-kd3-marker-slot-read-allowed` | `mutation/patches/lift-kd3-marker-slot-read-allowed.patch` | `Markers.java`, `method` | 0 / 9 |
| `lift-ks1-final-check-dropped` | `mutation/patches/lift-ks1-final-check-dropped.patch` | `ClosedTrees.java`, constructor | 1 / 1 |
| `lift-ks3-cast-without-must-analysis` | `mutation/patches/lift-ks3-cast-without-must-analysis.patch` | `TypeRows.java`, the `narrowing` block | 0 / 1 |

All files are under `frontend/lift/src/main/java/achates/lift/`. No entry was edited and no trusted source was changed; the patches were cut from scratch copies.

**What the builder measured** (record: `docs/notes/m6-f6b-builder.md`; logs: `docs/runs/M6-F6b-planting.log`).
- `git apply --check` of each: ok. review/M3-T18 `patches.py`: checks 1 to 3 ok; check 4 fails for these four only ("no pin ... the patch has not been reviewed"), which is this review's to settle (`PIN_SETS` needs this branch's set).
- The root Gradle command: exit 0. R6 (`--check-planting --one-per-path --tier quick`): exit 0, nine paths ok. `--check-planting --tier quick --only <the four>`: exit 0; `lift-ks3-cast-without-must-analysis` changed 3, and `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed`, `lift-ks1-final-check-dropped` are **`not applicable`** (changed 0, also with `--check-patches --with-waiting`): no fixture reaches them yet (the near-misses of M6-F4's part 2 are planned). `--self-test`: exit 0.
- Each plant, run outside the repository on the reviewer's own probe classes (`review/M6-T3b`'s `Gen3b`) and a 12-line sealed program: KD2 flips `r3b.G7` and `r3b.G8` (a longer or different constructor body) from `REJECTED CLINIT_SIDE_EFFECT` to `ACCEPTED` and nothing else; KD3 makes the marker methods that read the marker's slot marker methods (`callLs`, `callLw`, `callSt` accepted; `rd$default` and `Box.<init>` refused for the `aload`); KS1 and KS3 each make `extract` write a document that the validator refuses (V-SEAL-4; V-NARROW-1).

**Asks of the reviewer.**
1. For each patch: it plants its entry's `bug` in `lift` and nothing else. Points to read closely:
   - KD2 drops the handler test too ("Neither has an exception handler" of L38.3 is a clause on the constructors' code; the entry's `bug` lists what is still tested, and the handler is not on that list);
   - KD3 drops the whole "never loaded" clause (loads, stores, `iinc`, the two-slot forms), not only the three opcodes that the `bug` names as examples;
   - KS1 removes clause (d)'s test and nothing of (a) to (c) or (e);
   - KS3 keeps `treeNarrowing` and the translation, and removes the call of the must-analysis (`TreeNarrowings.reasons`) only.
2. Pin each (`expected/changed-lines.sha256`, `expected/patches.tsv`), and the three `not applicable` lines in review/M3-T18's `expected/check-patches.tsv` for its `--deep` step, until M6-F4's part 2 gives a fixture that changes the dump.
3. Every set alone, as in M6-F6.

First line: `status: approved` or `status: rejected (round 1)`. No Done line (item 6 is the builder's, on lane T).
