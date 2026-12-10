# Reviewer fixtures for M5-F3a (the 21 `java-patch` entries of the IR module, the lifter, and the checker's `ALIAS_RETURN`, `NULL_ELEMENTS`, `AMBIGUOUS_PATH` and `writes`)

The reviewer step of M5-F3a (`plan/M5-tasks.md`): each patch under `mutation/patches/` against its entry in `mutation/catalog.toml`
(`bug`, `spec`, `component`, `caught_by`), by decision "M3-mutkinds" items 1, 4 and 5. Verdict: `docs/reviews/M5-F3a.md`.

**The property.** Each patch plants its entry's bug, in its entry's component, and changes nothing else (`docs/ir-spec.md` sections 3, 6,
9 and 10 to 10b; `docs/ownership.md` sections 4, 5, 5.1, 6 and 8):
- the IR module: the reader reads a `J` constant in 32 bits, a switch key without its sign, a field's `final` from `nullable`; the writer
  orders keys and cases as text; the validator's V-NN-1 looks at the statement just before only, its V-DIV-1 counts a read as a write;
  each of the other rules and members as it was;
- the lifter: L3 off for `istore`, `lstore` and `iinc` (not `astore`), L6 unsigned for a three-byte `iinc` (not `wide`), L16's operands
  exchanged for the four ordered `if_icmp` (not `eq`/`ne`, not `ifXX`), `iushr`/`lushr` as the signed shifts;
- the checker: `ALIAS_RETURN` off for what is borrowed, or for what was definitely moved, so that no return loses it under both and a
  join of a borrowed and a moved binding at one path keeps it under both; `NULL_ELEMENTS` off at a return, at a row store, and for a
  maybe-null use of one path (a field store's `NULLABLE_FIELD` kept); `AMBIGUOUS_PATH` off for a merge (the nullable flag kept) and for
  each event of `stale` (W kept); `writes` without the scalar stores, without the last of two or more written parameters (the call-site
  summary kept), or without the move and the copy (with the paths they would end).

| File | What it is |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Gate part about 22 CPU s; `--deep` about an hour on a loaded host. |
| `reads` | The declaration (`docs/testing.md` section 7). |
| `tools/patches5.py` | Gate: what each of the 21 patches deletes and adds, by text, as its entry's bug reads. `review/M3-T18/tools/patches.py` checks shape, strict apply and the pins (it reads this set's `expected/changed-lines.sha256` and `expected/patches.tsv`, `PIN_SETS`). |
| `tools/F3aProbes.java` | A helper program (no header): 61 checker probes (`F3aOwn` and the classes `Box3`, `Pt3`, `Seg3`, `Holder3`) and 42 lifter and IR probes (`F3aLift`), each at a boundary an entry draws, and the method beside it that the entry leaves alone. |
| `tools/Plant5.java` | One JVM: for the control and each patch, the touched files copied and patched (`git apply`, no repository, strict), compiled against the install's jars, put first on a class loader of their own; then the pipeline of `achates fixtures` (`Lifting.document`, `IrWriter.write`, `OwnChecker.check` on the bytes, `LeanEmitter.emit` on the lifted document), the checker alone, the reader and writer, and the validator, on the probes., and the checker alone on `tools/Statics5.java`'s document (`--statics`). |
| `tools/Statics5.java` | A helper program (no header): one hand-written IR document (2.7 constants, `static` places; the lifter extracts no constant before M5-T1d) of eleven methods at the `S(F)` boundary of the four patches re-based on M5-T1b after its merge of main (`docs/reviews/M5-T1b.md`, "The M5-F3a patch rebases"): a table and a row returned, a fresh row moved into the table and returned, scalar stores into the table (direct, through a row's copy, beside a parameter's), the table given to a callee that writes by a scalar store or by a move, a read. Its verdicts are the text's (`docs/ownership.md` section 6 "statics"): `ALIAS_RETURN`, `STATIC_ARRAY_WRITE` at the store and at the call. |
| `tools/probes5.py` | Gate: the table of what each variant changes against the control (and the control's own verdicts whole) against `expected/plant.tsv`. |
| `tools/dumps5.py` | Deep: the dumps of every fixture that the product's launch, `bin/achates mutate --check-patches --with-waiting --keep --only <the 21>`, keeps, read through a `jp/` view of f2's layout (section "Read again for f2's launch and runner"); each change in the bug's direction (a code lost and nothing but `UNKNOWN_EXTERNAL` or an `ALIAS_*` behind a binding made usable gained; `writes` that shrink, `reads` that grow for the scalar-store entry; the last name gone; no ALIAS_RETURN lost under both entries), each changed ir or lift part holding the construct the bug reads (and an error of the rule for the writer and validator), and the fixtures and methods each `caught_by` names changed, but the notes of `expected/caught-by.txt`. |
| `tools/power5.py` | Deep: twenty-two wrong versions (eighteen before M6-T1e part 4, twenty-one before M12-S4's round 2) of the patches, each crossing a boundary its entry draws, each seen by the probes' table; two are the builder's own first versions (the fresh-moved flag joined by `\|\|`, the switch keys through `Integer.parseInt`), two the re-bases of the `ALIAS_RETURN` patches that would gate the frozen clause too (seen by the static document alone). |
| `tools/signplants5.py` | Deep (M12-S4, round 2's step): the plants of `dumps5.py`'s rule for `ir-reader-switch-key-sign-dropped` on six kept parts: as they are (K1), and eight wrong-direction changes of the mutant's copy (the rejected patch's planted refusal on two parts, the two changed parts as the control's, a sign dropped where the order breaks in `Funs.lean` and in `Ir.lean`, a part with no negative key changed, a part missing), each a FAIL of the judge. |
| `expected/changed-lines.sha256`, `expected/patches.tsv` | The pins of the 21 patches' changed lines and counts, read by `review/M3-T18/tools/patches.py`. A refresh whose changed lines differ fails there until the reviewer re-reads it and re-pins here. |
| `expected/plant.tsv` | The probes' table: every row derived from the entry and the text before it was read off; the `stat` rows (the static document) likewise, at the M5-T1b re-base. |
| `expected/caught-by.txt` | The `caught_by` names a mutant leaves as they were: four the entries name as staying (`OwnJoinIndexOnly`, `OwnSamePathJoin`, `OwnPathStillValid`, `OwnParamWriteInPlace`), seven that the bug cannot reach (notes N2 and N3 of the review). |

**The re-base on M5-T1b** (`docs/reviews/M5-T1b.md`, "The M5-F3a patch rebases"). M5-T1b's checker reports `STATIC_ARRAY_WRITE` in
`write(p, line)` for a frozen root and adds the frozen clause to the return's `ALIAS_RETURN` condition. Four patches changed bytes to keep
those as they are: the two `ALIAS_RETURN` patches gate the parameter clause alone on `moved`; the two `writes` patches keep `write(q, line)`
for a frozen root and plant the bug for every other root (a parameter is never frozen, so the entry's bug is whole). `patches5.py` reads
the new lines, the pins here were re-pinned, and the `stat` rows of `expected/plant.tsv` hold the four mutants at the `S(F)` boundary.

**What a failure means.** `patches5.py`: a patch was rewritten; read it against its entry again, then re-pin (`expected/` here).
`probes5.py`: a trusted change moved what a patch does on the probes (or a probe's product verdict); read the table's change against the
entry. `dumps5.py`: a patch reaches a method or part its bug does not, or a fixture added since the review carries a shape the readings
above do not cover (then the reviewer decides, and pins). Deep 2: a mutant's CLI no longer shows the model and the JVM apart on the named
method. `power5.py`: a probe that drew a boundary was lost.

Scratch: `run.sh` works in `mktemp -d` (git apply must find no repository; RunCatalog refuses a scratch under the checkout; the deep
differential gets a root of its own, as RunCatalog's `patchRoot`, so no mutant's package lands in the checkout's `build/`).

## M5-T1-f1, step 1a4 (2026-10-11)

`tools/Plant5.java` lifts in its own JVM, so `run.sh` (and `--deep`'s `tools/power5.py`) compiles it with `javac` and starts it
with `java -cp`. The source-file launcher adds `--add-modules=ALL-DEFAULT`, which is outside L38.4's closed list, and since M5-T1-f1
every link reads that list (L12's G0; L38.4: "A JVM that lifts starts with `java -cp` on compiled classes, never with the
source-file launcher"). The probes' table, `expected/plant.tsv`, is unchanged.

**Since C1-S2-f3 (2026-10-12).** M5-mutdeep-f6 (`06cdd54b`, `docs/mutation.md`) has RunCatalog refuse any launcher class path but one
empty absolute directory, so `--deep 1` stopped at once and `--deep 2` found no mutant CLI. `run.sh` now source-launches the runner with
`--class-path` naming a new empty directory under its temporary one, and step 1 fails on the runner's own exit (before, a `| tee` took
tee's status). Nothing that the steps judge changed. A scratch copy restricted by `--only` to deep 2's two entries ran the controls of
`ir` and `lift` and both mutants (126 and 57 parts changed) and kept them where deep 2 reads them; deep 2 passed (`cPow32` 1 row,
1 mismatch; `selfInc` 8 rows, 8 mismatches), and so did deep 3. `dumps5.py` judges all 21 entries, so only the whole `--deep` runs it,
and that takes far over ten minutes: run detached, from the checkout's root, `bash tests/fixtures/review/M5-F3a/run.sh --deep .`

**Since C1-S2-f3, third session (2026-10-12).** The operator's whole `--deep` on `f34b849c` (566 s) failed only in `dumps5.py`, with six
rows of `own-summary-writes-store-readonly`. Under ecj, javac and kotlinc, `OwnStaticTablePassed#passWrite()V` and `#passRowWrite(I)V`
go from `R STATIC_ARRAY_WRITE` to `A w=`, "not the bug's direction". The fixture was written at M5-F2b (`e3fb255a`). It was activated
by M5-T1d's activation commit (`ad079ce1`, merged at `0eab4e85`, 2026-10-10), after the judge's last revision (M5-T1b's rebase,
`e54820ef`), and no whole `--deep` of this set ran between. The flip is the bug's, by the texts:
- `fill(int[] a, int v)` writes `a` only by a scalar element store. The bug puts that store's shape in R, not W, so `fill` is `A w=a`
  -> `A w=` (judged the bug's).
- `passWrite` gives it the table `T`, and `passRowWrite` a row of `M`.
- docs/ownership.md section 6: "At a call, any summary write to an actual argument rooted at S(F) is the same code **at the call**"
  (section 5.1 rule 4: the callee's W at the argument's path). With `a` no longer in W, the call writes nothing through `S(T)`, and
  the method is accepted.

That is the entry's bug ("the manifest marks a written argument read-only"), and so the wrong answer that the suites must catch.
`expected/plant.tsv` already pinned the same flip on `tools/Statics5.java`'s probes (`p.S#callFill()V REJECT STATIC_ARRAY_WRITE ->
ACCEPT w=` under this entry, `p.S#callPutRow()V` under -move-readonly). Only the deep judge's rule lacked the reason.

It is extended by the rule, for both entries that take a write of a summary for a read. A method may lose `STATIC_ARRAY_WRITE` at a
line, and may then be accepted, only when all of these hold:
- the line holds a call whose callee, accepted in both, loses from `writes` the parameter that an argument rooted at S(F) fills. That
  argument is a `load` of a reference local assigned a `load static`, a row or a copy of one, never a call's result
  (`static_locals`);
- the line has no store into a place rooted at S(F) of its own (both patches keep that write: the frozen clause);
- the method's document does not refuse it (the lifter's L38).

Gaining `STATIC_ARRAY_WRITE` at a line is never the bug's. `tools/sawplants5.py` (`--deep 1`, after `dumps5.py`) runs the judge's entry
on the kept dumps of `OwnStaticTablePassed` (three compilers) and javac's `OwnStaticArrayWrite`:
- as they are: no failure under either entry, and the six flips are judged the bug's;
- seven plants: the callee kept (under both entries); the table given as `v`; a new array in place of the table; a store into the
  table on the call's line; `REJECT ALIAS_ARGS`; a refused direct store accepted. Each is caught on the planted method for its own reason.

Verified on a scratch run of the runner on the 11 own entries (284 s; `changed` as in the operator's run). On those dumps the old judge
gives exactly the six FAILs, and the new one none (1,566 changes of this entry, all others' counts unchanged). The own notes equal
`expected/caught-by.txt`'s, and `sawplants5.py` passes. The `ir`/`lift` half of `dumps5.py`, deep 2 and deep 3 are not touched, and only the
whole `--deep` runs them with this judge (the operator, detached).

## Read again for f2's launch and runner (2026-10-16)

The reviewer's step for F43 of M5-mutdeep-f2's implementation review, round 1: `plan/M5-tasks.md`, the twenty-ninth note of 2026-10-16
to the fourth amendment, Б4; decision "M5-mutdeep-f2, step 2, round 1's F40 to F43 by class"; `docs/notes/m5-mutdeep-f2-n29.md`,
section 4. Branch `M5-mutdeep-f2` at `a60391d9`. On `main` the set stays as it was until f2 merges, since `main`'s runner takes f6's
launch.

**Why.** f2's runner refuses the launch that `--deep 1` made (f6's: source-launched from the checkout with one empty class-path
directory). It exits 2 with `mutation launch must use its private directory and the source launcher's arguments only` and makes no
scratch, so deep 1 failed on the exit and on the missing `jp/` (the note's `f43/launch-probe.out`, part i), and deep 2 found no mutant
CLI.

**The property.** Each check of the set holds on the runner that the branch runs, launched as the product launches it. A launch that the
runner refuses is red at deep 1.

**What changed.** Only `run.sh` and this file.
- **Б4.1, the launch.** `bin/achates mutate --check-patches --with-waiting --keep --only <the 21> --scratch <scratch> --root <root>`,
  run from the checkout, with `ACHATES_CACHE` a new empty directory beneath `$tmp`. `$tmp` is taken by its real path (`pwd -P`), so the
  scratch is too. MutateCommand builds table L itself: a private directory of mode 700 with the runner's copy and one empty class path,
  `PATH` and the locale only, the JDK's `java` with no option, the source digest, the result store (the set's own: it reads nothing of
  the tier's store and writes nothing to it) and the toolchains. The set's `JAVA_OPTS` reach the CLI's own JVM, never the runner's. No
  runner argument is needed that MutateCommand does not pass. It also passes `--targets all --tier quick --jobs 1`, which are the
  runner's defaults, and `--check-patches` writes no report. So nothing is launched by table L by hand.
- **Б4.2, the layout.** After the run, `$tmp/jp/` is a view of links: `jp/control-<component>` to `scratch/shared/plants/<component>`,
  and `jp/<id>` to `scratch/m/<id>` (with `--check-patches`, f2 makes `m/<id>` for the java-patch entries only: `main`'s `jp/` ids).
  `tools/dumps5.py`, `tools/sawplants5.py` and deep 2's two mutant CLIs keep their paths and their rules.
- **The streams.** Deep 1 judges the runner's exit only, as before, so its two streams stay merged in the log. The runner's standard
  error now holds one `mutation-snapshot<TAB><64 hex>` line; no check reads it.
- **Б4.4, cleanup.** The kept snapshot is read-only, so the exit trap runs `chmod -R u+w` before `rm -rf`. A failed `mktemp` now stops
  the set before any trap is set. In bash 5.2, `cd ""` succeeds and stays in the current directory, so the old form would have named
  the checkout as `$tmp`.
- **Б4.5, what stays.**
  - the gate part;
  - each check, exit, entry, id and pin. `expected/` is unchanged;
  - the readers' rules, and `reads`;
  - the `--deep` word, and no `gradlew` (the kind stays plain).

  No `.java`, `.kt` or `.asm` file was added or changed.

**The runs** (on `d8026c3b`; the container's four cores, nothing else running beside them but the reviewer's disk sampler, a `du` every
15 s at nice 19). Each ran by the set's own command with a new empty scratch store, `ACHATES_CACHE=<new dir> bash
tests/fixtures/review/M5-F3a/run.sh --deep .`, and the gate form likewise without `--deep`. CPU is bash's `times` of the run's children
(user and system). The disk peak is the largest `du` sample of what the run made in `/tmp`: the set's `$tmp`, with the runner's kept
scratch, and MutateCommand's launch directory.
- **`--deep`:** exit 0, `M5-F3a review set: all ok`, 94 ok lines and no FAIL. W 540.1 s, CPU 944.9 s (user 847.9, sys 97.0), disk peak
  5.01 GB (at 527 s), 1-minute load 3.7 at the start and 4.5 at the end. `main`'s C1-deep-3 took 589 s for this part. f2's adds the cold builds of the new store.
  - Deep 1: the runner exits 0, and its standard error holds the one snapshot line. Each of the 21 entries applies, compiles and changes
    10 to 645 parts. `dumps5.py` gives 0 failures, with the 11 notes of `expected/caught-by.txt`.
    `ir-reader-long-const-wraps-32` changes 141 parts, each with the construct the bug reads. That is the count of the note's part rj,
    where 15 of the 141 were the generated parts that f2's dump adds. `sawplants5.py`: K1, K2 and seven plants, 0 failures.
  - Deep 2: `cPow32` 1 row, 1 mismatch; `selfInc` 8 rows, 8 mismatches, each through the mutant's CLI in the view. Deep 3: 18 wrong
    versions, 0 failure.
  - The scratch store held no file afterwards, and nothing was left in `/tmp`.
- **Gate form:** exit 0, all ok, W 7.3 s, CPU 10.9 s.

**Plants.** Each ran in a scratch copy of the whole review tree with one change, by the set's own command with a new store. None is
committed.

| plant | what it changes | result |
|---|---|---|
| (б1) | f6's launch line in place of the product's | red, 4 FAIL lines: at deep 1, the runner exits 2 with `mutation launch must use its private directory and the source launcher's arguments only` and makes no scratch, so there is no `jp/`; at deep 2, no mutant CLI for its two entries. Deep 3 passes |
| recorded | `tools/dumps5.py` as before C1-S2-f3's third session (`git show 6199521e^:...`) | red. It gives exactly the six recorded FAIL lines, `OwnStaticTablePassed`'s `passWrite()V` and `passRowWrite(I)V` under ecj, javac and kotlinc, each `R STATIC_ARRAY_WRITE -> A w=: not the bug's direction`, and no other. `sawplants5.py` then stops, since the old judge has no `own_entry` |

**The set's recorded plants that read the runner's output or layout.** "On those dumps the old judge gives exactly the six FAILs"
(C1-S2-f3, third session) holds on f2's dumps through the view (the table's last row). `sawplants5.py`'s seven plants read the kept
dumps through the view, and each is caught for its own reason inside deep 1. `power5.py`'s 18 run inside deep 3.

## M6-T1e, reviewer step before round 1 (2026-10-20; `docs/reviews/M6-T1e.md`)

Eight own patches re-based by a builder on KN4's checker (`c12d4ad6`), each read again against its entry: `tools/patches5.py`'s readings
(the `ALIAS_RETURN` flag also crosses KN4's refinement and conditional move in `State.java`; the return's patch reads every return as a
flagged one; the row store's patch narrows `storeValue`'s two reports to the field store's code, the one form of an added `rep(` the tool
admits; the two `stale` events and the two `writes` entries against `write(q)`, whose body and three call sites the tool checks).
`expected/plant.tsv`: the control's and the variants' rows that KN4 moves, each derived from the text first (header of the table), and a
new probe, `rereadMoved` (on `copyMoved`'s line, so no line moves): a re-read of the moved slot joins the moved local's copy group, so
the fresh-moved patch accepts it and params-borrowed does not (before KN4 the other way round). `run.sh` now judges the table when a
variant cannot be planted. `power5.py`'s three plants of ported lines changed (a `(text, k, n)` form picks the k-th of n equal lines).
`own-off-null-elements-maybe-null-use` is unchanged and stale (B1-M): this set is red on it (Plant5's FAIL, its six rows expected and
not seen; `--deep`'s planting and `power5.py`'s `w-mnu-field` too) until its entry is derived again (M6-F6, decision "M6-T1a-r1").

## M6-T1e, reviewer step before round 1, part 4 (2026-10-20; `docs/reviews/M6-T1e.md`, section 9)

`own-off-null-elements-maybe-null-use`'s patch written by a builder (`19daa1a3`) from its entry derived again (item 5), read against it:
one added line in `use()`, after the V-USE-2 throw and before the binding is classified: a use that permits no null and whose code is
`NULL_ELEMENTS` takes an `M(p)` (`Binding.isMaybe`: nullable, one path, not stale) as `Ref(p)`. `tools/patches5.py` reads it and checks its
place and `isMaybe`'s body (two plants, each caught). `expected/plant.tsv`: its rows derived from the entry first (the three unflagged uses
accepted; the null tests unchanged, so `useMaybe` and `useMaybeTested` have no row; `retMaybeParam` keeps `ALIAS_RETURN`), and three probes on
`len`'s line (no line moves): `twoGroups` (the entry's `first(u)` for a `u` outside the tested group), `staleMaybe` (a stale `M` stays
refused) and `fieldAfterCheck` (a `check.nonnull` still refines, so a later field store is a move); the adjacent-only validator's count
51 -> 53. `tools/power5.py`: `w-mnu-field` re-written on the new line and three more (`w-mnu-tests`, `w-mnu-stale`, `w-mnu-paths`), each
seen (21 of 21). `tools/dumps5.py`: a caught_by's `... stay accepted` / `stay rejected` segments are controls that must not change (a FAIL
if one does; two plants caught), `Java `/`Kotlin ` before an item and `with`/`and` in parentheses no longer hide a method; so
`own-off-ambiguous-path-merge`'s two notes (`OwnJoinIndexOnly`, `OwnSamePathJoin`, which its entry says stay accepted) left
`expected/caught-by.txt`, checked on that entry's dumps. On the product's `mutate --check-patches --keep` dumps of the item-7 patches: 27
methods change under this entry, all in its direction, every catch named changes and every control stays.

## Since M6-G4's reviewer step on the review sets (2026-10-20)

`tools/dumps5.py` was read on a scratch `mutate --check-patches --keep --only` that holds the 21 entries (`docs/reviews/M6-G4.md`,
"Step 6"). It gave 4 failures, all under `own-off-ambiguous-path-merge` on M6-G4's document fixture `DocStaticJoin`:
`R AMBIGUOUS_PATH -> R STATIC_ARRAY_WRITE: not the bug's direction`. With the join's ambiguity gone, the base is usable, and its path
rooted at S(F) meets section 4's write rule and section 6's `statics`. No lifted document has such a store (L38). The three
AMBIGUOUS_PATH entries and `-maybe-null-use` may now gain `STATIC_ARRAY_WRITE`, only at a line that stores into an element of an array
local that may be rooted at S(F) (`saw_gain_problems`). The summary entries still never gain it. `tools/sawplants5.py` gains K3 (the
four joins, judged the bug's) and W8, W9 (the code at the line of a `check.nonnull`; the tables replaced by new arrays), each caught.
Of the 21 mutants, three change a document unit, and `dumps5.py` judges each of them the bug's:
- `ir-validator-nn1-adjacent-only`: 7 units, each now an `.error` with V-NN-1's message (a `manifest-failed` unit, read as every
  failed part);
- `own-off-ambiguous-path-merge`: `DocStaticJoin`;
- `own-off-null-elements-store`: `DocStaticValue`.

No ir mutant writes a `document-mismatch` on these documents. Their `[J` constants are within the range of `I`, so
`ir-reader-long-const-wraps-32` does not reach them.


**M12-T5a (reviewer, 2026-10-31): sets before the gate, theorems in Tv.lean.** M12-T5a writes, after each `tv-covered: yes` record of
`Tv.lean`, the method's theorem (`docs/notes/m12-t1.md` section 7: `<lean>.tv : Sem.tv Ir.doc "<id>" <lean> [writes] [words] := by
achates_tv`). `tools/probes5.py`'s `blocks` cuts `Tv.lean` at each method's record (`-- tv-method: "<id>"`, keyed `tv "<id>"`; a `.tv` theorem
stays in its record's block), so a record's change is the method's and not the preceding theorem's; `expected/plant.tsv`: lift-iushr-as-ishr's
one file-level Tv row is two rows, lushr's and ushr's, derived from the patch (its comment says how). Alone on `b62cef529`: ok, 16.9 s wall.

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `expected/plant.tsv`: 20 `Ir.lean` rows and one `Tv.lean` row (each plant's Ir rows name exactly the methods of its other rows; the four `lift-*` plants also change `Ir.lean`'s `sha256`, a planted reader does not: since round 1 F2, option B, the digest is the IR file's bytes as read, which a reader plant leaves unchanged; the round-2 step deleted the `ir-reader-long-const-wraps-32` `Ir.lean:sha256` row the lane-T gate found stale), and `ir-reader-switch-key-sign-dropped`'s two Funs rows are one lift row: the emitter writing `Ir.lean` meets the planted reader's descending keys (V-SWITCH-1) and refuses the document, so the plant is caught at emit and no longer as a wrong model. The table's comment says the same. Run alone on the branch: exit 0.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** (1) The builder's repair of `ir-reader-switch-key-sign-dropped` (`a299d3e00`) adds a hunk in `IrValidator.java`: V-SWITCH-1 converts a key's text as the planted reader does. `tools/patches5.py` reads both hunks' lines; `expected/patches.tsv` and `expected/changed-lines.sha256` are re-pinned (the comment there has the reading against the entry). The probes' rows of that plant are four (`expected/plant.tsv`, its comment): the whole document is now V-SWITCH-1's at lift and at reread, so `tools/Plant5.java` also reads the control's document less the methods the variant's validator names (`reread-rest`), where the reader's dropped sign still shows (`swNeg`: "-3" read as 3). The power plant `w-sign-parseint` is the reader's line again (the first of the two added lines that hold the conversion) and is seen through `reread-rest` (swMin's key does not parse). (2) `tools/dumps5.py`, 38 failures on `main` (24 of them from the plant's internal error, now ordinary errors): an error part of that entry is the bug's exactly when the control's document has a switch whose keys, the sign dropped, break V-SWITCH-1's order, and a part without one must be no error (`sign_error_problem`, `sign_disorder`); `ir-reader-field-final-from-nullable`'s construct is a field whose `final` is not its `nullable` (the seven Kotlin parts with a nullable field that is not final; a field with both flags is no construct any more); an own mutant's part may be the naming refusal of a method that the entry's rule alone rejected (`UnsupNelDetail`'s `g<U+0085>` under `own-off-alias-return-params-borrowed`, `own_error_problem`). `expected/caught-by.txt` loses `LookupSwitch.viaShift`: its part is V-SWITCH-1's error under the re-cut plant (negKeysScaled), and an error part counts for each method named, as before. **Round 2's step (reviewer, 2026-11-12, after the builder's `f81188b29`, round 1's F1 repaired: the patch is the reader alone, 15 added and 3 deleted lines of `IrReader.java`, the proposal of review/M12-S4's `repair/`; the entry's `bug` and `caught_by` changed).** What (1) above says of this entry was of `a299d3e00`'s patch, which round 1 rejected; the pins of it are replaced, each difference by that commit and no other: `expected/patches.tsv` has one line again (`IrReader.java` 15 3; the `IrValidator.java` line goes); `expected/changed-lines.sha256` is `f2ef70b1...` (its comment has the reading against the new `bug`); `tools/patches5.py` reads the eighteen changed lines (the sign dropped as before; the keys so read kept only where no key is twice, the keys of a case ascend and the cases ascend by their first key, else the switch as written; the validator not touched); `expected/plant.tsv`, four rows out and three in, derived before they were read off (214 lines): `swNeg`'s keys -3, 5 keep the order, so its function tests 3#32, its document in `Ir.lean` holds 3 and reread says "-3" -> "3"; `swNegs`'s -30, -2, -1 would not, so it is read as written and has no row (it had the refusals); no stage is an error. `reread-rest` has no row now and its step stays (it still runs for the two validator entries). `tools/power5.py`: `w-sign-parseint` is the plain text again (one added line holds the conversion) and keeps its subject (swMin's stripped -2147483648 does not parse: `NumberFormatException: For input string: "2147483648"` at check and at reread); `w-sign-unordered` is new with the entry's new clause (the order test dropped: swNegs read as 30, 2, 1, the emitter's `invalid IR: V-SWITCH-1`); twenty-two wrong versions, none dropped. `tools/dumps5.py`: `sign_error_problem` goes with the patch it judged, so an error part of this entry is a failure again, as before `a299d3e00`; the construct is narrower than before either patch (a switch with a key in -2147483647..-1 whose keys, the sign dropped, keep V-SWITCH-1's order, `has_sign_kept_switch`, where it was any such key) and is now judged both ways: a part that holds one must change. On the kept dumps: 26 parts with a negative key, 2 with the construct, exactly those 2 change (`assembler/review/M2-T1d/Switches2`, `longUnder`; `assembler/review/M2-T2a/SwitchThreads`, `lookupMerges`), the two fixtures the new `caught_by` names; both names resolve and change, so `expected/caught-by.txt` is as it was (8 lines). `tools/signplants5.py` is new (the table above). No check is weaker: every row of the table is still exact, each wrong version still has to be seen, and the dump judge refuses more than it did. Each plant alone, 10 runs of 10: `w-sign-parseint` and `w-sign-unordered` (`power5` on those two, ten times: 10 and 10 `ok`, exit 0 each), `signplants5` on a kept run of the entry (ten times: `K1 and 8 plants, 0 failure(s)` each). Proved, each alone, on the branch at `f81188b29` with these files: `bash tests/fixtures/review/M5-F3a/run.sh .`: exit 0, 17 s, `patches5: 21 patches read, 0 failure(s)`, `plant5: 22 variants, 0 failure(s)`, `ok   the probes' table: 214 lines, as expected/plant.tsv`, `M5-F3a review set: all ok`; `bash tests/fixtures/review/M5-F3a/run.sh --deep .`: exit 0, 1,082 s, `ir-reader-switch-key-sign-dropped        applies, compiles, changed 2 (32 s)`, `dumps5: 0 failure(s)` (8 notes, `expected/caught-by.txt` as it was), `sawplants5: K1, K2, K3 and 9 plants, 0 failure(s)`, `signplants5: K1 and 8 plants, 0 failure(s)`, deep 2's two rows ok, `power5: 22 wrong versions, 0 failure(s)`, `M5-F3a review set: all ok`. (Before the re-pin, as F1's step 4 said: `patches5: 21 patches read, 1 failure(s)` and seven rows of the probes' table, four `expected, not seen` and three `seen, not expected`, `M5-F3a review set: 2 FAIL`.)
