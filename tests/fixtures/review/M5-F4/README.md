# Review set M5-F4: the goldens of M4's open coverage asks

Reviewer step of M5-F4 (`plan/M5-tasks.md`): the goldens that the triage step wrote for the 20 fixture files of the test writer (26
builds: six Java files under javac and ECJ, their six Kotlin twins, eight assembler listings), under
`tests/fixtures/expected/{ir,lean,manifest,evidence}`. Verdict: `docs/reviews/M5-F4.md`.

## The property

For each of the 20 files and each compiler of its header, every golden is what the text gives for the file's class files, and every
header part's verdict and reasons are the ones the text gives: `docs/ir-spec.md` 2.2 and 2.6 (the words, a class that cannot be
written and its two refusals, the class set and its records), sections 7 and 7.1 (steps 1 to 4, R, S0, M*), L19 (d) by 3.2.3, L29,
L31 to L35; `docs/naming.md` ("Names", rules 1 and 3, which apply to a comment); `docs/fixture-format.md` 3.2, 4, 6 and 8. A golden is
checked against the text, not against the tool; a header that agrees with the tool and not with the text is a finding.

Since the reviewer step of decision "M5-F4, review round 1: F1 and F2" (item 3.2) the text is the one that decision gave (`3c619422`):
L34 step 2 and 2.6 refuse when any superclass or superinterface of a class whose selection is computed cannot be written, whether or not
the selection reads it (F1, option (b)), and a comment spells a character that rule 3 does not write in a name as `\u{<hex>}` (F2,
option (b)), in the lists of the methods refused by the lifter and rejected by the checker alike (G1's phrase, `2c4ee3f0`).

## Files

| File | What it is |
|---|---|
| `run.sh` | the gate's entry: checks 1 to 5; `--deep` adds 6 and 7 |
| `tools/Refusals5.java` | the second reading of sections 7, 7.1, 3.2.3 and 2.6 (no product code), grown from `review/M4-F2`'s `Refusals2.java`; its planted goldens (`-Dplant=1`), five other readings (`-Dalt=`), and `--probe` (a product document of given entries against the reading) |
| `tools/headers5.py` | the manifest, evidence and Lean goldens against the headers (fixture-format 3.2, 6, 8; Main's registry), six plants |
| `tools/leancomments.py` | `docs/naming.md` "Names" rules 1 and 3 on every comment line of every Lean golden (by the kind of the line), the comment block of every `Funs.lean` from its IR and manifest goldens byte for byte, eight plants, three controls (M6-T3b's reviewer step: a marker helper in S\*, which has a function, is no comment), 23 vectors of the spelling; `--probe` on one package |
| `probes/SelectReads.asm` | L34 step 2's shapes for the lifter (no marker: `run.sh` puts a header on a copy in a scratch root) |
| `probes/Comments.asm` | rule 3's comment spelling for the emitter, the checker's list (G1's shape) among it (the same scratch root) |
| `reads` | what the set reads (`scripts/review-reads.sh`): the CLI, `versions.toml`, `lean/lean-toolchain`, every Lean, IR and manifest golden, the 20 files with their evidence goldens |

No file here carries the `// achates-fixture` marker: the set judges the files of M5-F4 and adds no fixture.

## Checks

1. `Refusals5` on the 26 builds: the IR golden holds exactly the records of 7.1, each refused record exactly the reasons of section 7
   (code; detail, with U+FFFD for a control character or an unpaired surrogate; `at` from the Code attribute's bytes; `line` by L10; the
   order of V-RSN-2), a body for every other record, and exactly the class records of 2.6 (rules 1 to 4, rule 1 read from the golden's
   lifted records; a class that cannot be written closed up its superclasses; kind, super and the instance fields, byte for byte); each
   header part agrees with the reading (ACCEPT: lifted; REJECT: refused with the part's codes and details, fixture-format 3.2). The
   reading of L34 step 2 counts a class that cannot be written when it is a class whose selection is computed, or any superclass or
   superinterface of one, direct or not, whether or not its selection reads it. L19 (d) is read by 3.2.3 on the block form (a value that
   enters a block is the stack variable of its position, the T-locals the largest set).
2. Power of 1: 12 kinds of error planted in memory in the goldens (178 plants), each reported; five readings that differ in one sentence
   each must disagree with the goldens: `noTaint` and `downTaint` (2.6's upward rule; review/M4-F2's reading had it downward),
   `noFffd` (section 7's replacement), `ldcModeledOnly` (L29's text entry before any exception class's `(String)V`), `selectReads`
   (L34 step 2 as it was before the decision: only a supertype "that its selection reads" counts; it must differ on exactly F1's three
   lines, `NamesUnwritableOverrider#viaSuperIface`).
3. `headers5.py`: for every judged method, the manifest entry's status and reasons against the part (3.2), the evidence result
   (verdict, the manifest's status and reasons, one `pass` per evidence kind), the five Lean modules and Main's registry (the ACCEPTED
   entries); six plants.
4. `leancomments.py`: on every comment line of every Lean golden, a `\u{<hex>}` only in a comment that rule 3 gives that spelling (the
   two lists of `Funs`, the lifter's and the checker's; the binary-name lines of `Types` and of the formats of `Bridge`), with the code
   point in lowercase and no leading zero, of a character not written as it is; no other character than rule 3's; a `\xHH` only where
   rule 1 hides a four word; and the comment block of every `Funs.lean` regenerated from its IR and manifest goldens, byte for byte.
   Seven plants (one an escape in the header line, which rule 3 does not name), a control on the golden and one on G1's line in the
   checker's list (the reading before G1's phrase fails it). Then `probes/Comments.asm` in a scratch root through `fixtures build
   --root`, `extract`, `check` and `lean`: its `Funs.lean` against the same reading (U+00B2 and U+2160 escaped, U+0663 as it is:
   "letters and digits" read as general categories L and Nd; G1's line `--   spec.Comments#aliasDot\u{b7}([[I[I)V: ALIAS_STORE;`
   pinned), and `achates check` refuses a method whose name holds U+00B7 (rule 3 on a name). The five modules of a package are
   judged; `JdkExternal_Template.lean` (naming.md "The external template (M5)", on `main`, with a spelling of its own) is left out by
   name, and any other `.lean` file in a package fails.
5. L34 step 2 at the lifter: `probes/SelectReads.asm` in the same scratch root, `extract --closure` of its 11 entries, then
   `Refusals5 --probe`: all 21 records are the text's (among them the shapes where the selection does not read the class that cannot be
   written: an unwritable interface beside the one called, a writable interface that extends one, an abstract superclass that implements
   one, a superclass taken by 2.6's upward rule, a superclass with two fields of one name, an `invokevirtual` whose class implements
   one). With `-Dalt=selectReads` exactly 14 records differ (pinned): the probe tells the two readings apart.
6. (`--deep`) `achates fixtures golden --no-cache` on the 20 files: 26 IR documents, 26 manifests, 130 Lean modules equal.
7. (`--deep`) `achates evidence` on the 20 files with an empty memo store, `--profile deep --seed 7`: 154 methods pass, 26 results equal.

## Findings of the reviewer step of item 3.2

Closed in round 2 (`docs/reviews/M5-F4.md`): `docs/naming.md` rule 3 names both lists since `2c4ee3f0`, and check 4 reads it so.

- **G1** (check 4): rule 3's new comment sentence names "the comment that lists a refused method"; `docs/naming.md` calls the methods
  that the checker rejects *rejected*, and the emitter writes their list (`-- No model, rejected by the checker`) with the same spelling:
  `probes/Comments.asm`'s `aliasDot·`, lifted and rejected (`ALIAS_STORE`), is `--   spec.Comments#aliasDot\u{b7}([[I[I)V:
  ALIAS_STORE;`. The text gives that line no spelling (rule 3's `EmitException` is now "in a name" only).

## Findings (round 1)

Both closed by decision "M5-F4, review round 1: F1 and F2" (option (b): the texts changed, the goldens stand); the checks above read the
new texts.

- **F1** (checks 1 and 2): `NamesUnwritableOverrider#viaSuperIface` is refused with `UNRESOLVED_DISPATCH` in the IR golden, the
  manifest, the evidence result and the header. By L34 step 2 and 2.6 it is lifted with `dispatch` `cha` to `spec.UoSq3#area()I`:
  `UoSq3` can be written and declares `area()I`, so its selection reads `UoSq3` alone, and `UoIface#` is a superinterface that the
  selection does not read. Check 5 shows the same of the lifter on four shapes (OPEN, for the trusted builder).
- **F2** (check 4; also `review/M3-T4a` checks 1 and 7): `NamesDetailControl`'s `Funs.lean` writes U+FFFD of a `detail` as `\u{fffd}`
  in the comment of a refused method. Rule 3 applies to that comment; U+FFFD is no letter or digit, so the text makes it an
  `EmitException` (no package), and gives `\u{...}` only to U+0130, U+0131, U+017F and U+212A.

## Cost

About 8 CPU s alone (seven JVMs of under a second, one at a time, two CLI runs, three Python runs); `--deep` adds about 165 CPU s.

**M5-T2c reviewer step (2026-10-09).** tools/headers5.py takes a sixth file beside the five modules, naming.md's comment-only `JdkExternal_Template.lean` (the header line, `--` lines only); its entries are review/M2-T6a's and review/M5-T2c's to judge.

**What the gate reads, and what `--deep` reads (M5-t0cost-f2, 2026-10-11; `docs/reviews/M5-t0cost-f2.md`).** Check 4 (`tools/leancomments.py`)
reads every Lean golden package with its IR and manifest goldens, and the packages grow with every fixture (1,869 at M5's end, about 5 CPU
s). Since M5-t0cost-f2 the gate reads a list whose size does not grow with the corpus:
- *Check 4:* `GATE_PACKAGES` (400, in `run.sh`) packages, picked by `leancomments.pick` (`--pick 400`): the 400 whose SHA-256 of `M5-F4:`
  followed by the path under `tests/fixtures/expected/lean` (UTF-8, `/` between names) is the smallest, in unsigned byte order; all of them
  when there are no more than 400. Their comment lines and Funs comment blocks are judged as before. The guard of at least 8,000 modules and
  1,600 comment blocks with an IR and a manifest golden counts every package by its names (module files, and the two goldens' existence),
  so it holds the whole tree in both modes. The tool prints `packages listed N, picked K by the gate's rule`, and `run.sh` requires K to be the
  smaller of N and 400.
- *Unchanged:* the plants and the controls name `NamesDetailControl`, the probe package is the set's own, and checks 1 to 3 and 5 read the
  20 files of this set.

`--deep` (`make deep`, no cap) gives no `--pick`: check 4 reads every package, as before. Every check, comparison and verdict runs in both
modes, and `reads` is unchanged.

Found at the same step: `--deep`'s check 6 pinned `golden Lean: 130 module(s) in 26 package(s), 130 equal`, and `fixtures golden --no-cache`
has counted 139 since M5-T2c (`8617a7ff`) wrote a `JdkExternal_Template.lean` into nine of the 26 packages (CallNarrowExnCtorDrop and
ThrowNameGrammar under javac, ecj and kotlinc; CallNarrowExnCtorRaw, NamesDetailControl and ThrowNameGrammarRaw under the assembler), every
one equal. `make deep` failed this set on `main` on that line alone. The pin is now 139, counted by hand from the tree.

## M6-T3b's reviewer step before round 1 (2026-10-21; `docs/reviews/M6-T3b.md`, "Step before round 1")

Check 4's reading of Funs' comment block left the M6 marker helpers out of account: it listed every `REJECTED` entry, and M6-T3b's
golden of `review/M4/KRejects` does not list `KRPair#copy$default`, a marker method in S\*. By `docs/naming.md` ("Which methods",
"Default-argument markers (M6)") such a helper has a function in `Funs` and no "No model" comment; by `docs/ownership.md` 5.1 and 8 it
is the marker method whose entry's one reason is the entry-only `UNSUPPORTED_TYPE:<marked descriptor>` without `at` or `line` (any other
reason puts it outside S\*, with no function, and listed). `tools/leancomments.py` `callable_marker` leaves exactly those out; a plant
lists `copy$default` in KRejects' block and is reported, and the committed KRejects is a control (eight plants, three controls).

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/headers5.py` wants the seven files; `tools/leancomments.py`'s `MODULES` is the seven: Ir's comment line and Tv's records are judged as every other comment line (rules 1 and 3), and every golden passes (2184 packages, 15288 modules, 92519 comment lines). Run alone on the branch: exit 0.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `--deep` check 6's pin: `191 module(s) in 26 package(s)` (139). Each of the 26 packages has the five modules and `Ir.lean` and `Tv.lean` since M12-T4 (`1c894e1e0`, "activate seven-module packages"), 182, and nine have a `JdkExternal_Template.lean`: counted from `tests/fixtures/expected/lean`.
