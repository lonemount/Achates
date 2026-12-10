# Reviewer fixtures for M3-T18 (the `java-patch` mutants)

The reviewer step of M3-T18 (`plan/M3-tasks.md`, step 3): each patch under `mutation/patches/` against its entry in `mutation/catalog.toml`
(`bug`, `spec`, `component`), by decision "M3-mutkinds" items 1, 4 and 5. Verdict: `docs/reviews/M3-T18.md`.

**The property.** Each patch plants its entry's bug, in its entry's component, and changes nothing else: it applies to the tree without
fuzz, touches only existing `.java` files of `frontend/<component>/src/main/java`, and the lines it changes are the ones the reviewer
checked. On the fixtures, a lift mutant changes exactly the parts its bug reaches (an array access, or a store into an array element), and
the two own mutants drop `ALIAS_STORE` from every method the product rejects with it at an element store, each method under exactly one of
the two; a method whose `ALIAS_STORE` is a field's alone (M4's field stores, outside both entries' bugs) is left as it was by both.

| File | What it is |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). The gate part is `tools/patches.py` alone, python3 and git, under a second. `--deep` rebuilds the mutants by the product's launch, `bin/achates mutate --check-patches --with-waiting --keep` with a new empty result store of its own, reads f2's kept layout through a `jp/` view of links, judges the runner's two streams apart (its standard error the one snapshot line), the dumps, and runs the probes (section "Read again for f2's launch and runner"). |
| `reads` | The declaration (`docs/testing.md` section 7). |
| `tools/patches.py` | Gate: entries and patches one to one; the shape of each patch; strict apply on a copy of the touched files outside any repository (`stale` otherwise); the changed lines against `expected/changed-lines.sha256` and `expected/patches.tsv`; the bug by text (the lift patches delete the `CheckIndex` statement before the L23 read and/or the L24 store and nothing else; the own patches add the same lines but one condition, and the two conditions are complements). |
| `tools/dumps.py` | Deep: the control and mutant dumps. Lift: the changed parts are exactly those with a `check.index` (resp. a `store` into an `elem` place), each a V-IDX-1 refusal of the lifter's own validation or, for the store entry, a document that lost only check.index statements with the manifest equal but for `ir_sha256`. Own: every method with an element's `ALIAS_STORE` (a reason at a line where the method's IR stores into an element) flips under exactly one mutant, which drops every element's reason and keeps every field's, the methods of `expected/flipped.tsv` among them; no other method changes (a caller that was `UNKNOWN_EXTERNAL` on a flipped callee excepted), a field's `ALIAS_STORE` alone included; every `.error` of a mutant names a flipped method. Brought to M4's field stores at M4-T2a's activation (`docs/reviews/M3-T18.md`, last section). |
| `tools/Attribution.java` | A helper program (no header): the stores where `docs/ownership.md` section 6 lets both rules speak, or one slot plays both parts. Compiled with javac, lifted with the control, checked with the control and both own mutants; the table must be `expected/attribution.tsv`. |
| `expected/changed-lines.sha256` | The pin of each patch's changed lines (the `+` and `-` lines). A refresh that moves only the context passes; one whose changed lines differ fails until the reviewer has checked it against the entry again and re-pinned (decision item 5). |
| `expected/patches.tsv` | Per patch: component, file, added and deleted lines. |
| `expected/flipped.tsv` | The methods each own mutant must stop rejecting with `ALIAS_STORE`: the entries' `caught_by` and the fixtures the dumps showed at the review. |
| `expected/attribution.tsv` | The probes' table. |

**Since M4-F4.** The catalog has 17 `java-patch` entries; the 13 of M4-F4 (the checker's call sites and summaries, the emitter's `this`)
are reviewed by `review/M4-F4`, which pins them in its own `expected/changed-lines.sha256` and `expected/patches.tsv`. `tools/patches.py`
reads those pins beside its own (`PIN_SETS`), so every entry still needs a pin somewhere, and applies every patch strictly (the emitter's
sources are in `reads` for that); `tools/dumps.py` leaves the mutants that a later set pins to that set's judge (`review/M4-F4/tools/dumps4.py`).

**Since M5-F3a.** 38 entries: the 21 of M5-F3a (the IR module's reader, writer and validator, four more of the lifter, the checker's
`ALIAS_RETURN`, `NULL_ELEMENTS`, `AMBIGUOUS_PATH` and `writes`) are pinned by `review/M5-F3a` (`PIN_SETS`), and judged by its
`tools/dumps5.py`; the strict apply reads the IR module's sources too.

**Since M5-F3b.** 103 entries: the 65 of M5-F3b (the constants D1 to D4 and the value walk, CF1 to CF4, the JDK link, the emitter's JDK
calls and constants, the checker's `statics` and JDK summaries) are pinned by `review/M5-F3b` (`PIN_SETS`) once its review approves them,
and judged there by `tools/probes6.py` (probes through each planted variant). Round 1 approved 62 of them; round 2 re-read and pinned
the other three (`lift-const-d4-all-fields-not-fixed`, `lift-jdk-arraycopy-merge-typed-linked`, `emit-jdk-copyof-writes-back-source`,
fixed at `f152a852`; `docs/reviews/M5-F3b.md`, findings F1 to F3).

**Since M5-T2-f1's reviewer step (2026-10-20).** `expected/check-patches.tsv` pins 12 entries (11 `not applicable`, the cf2 harness error):
ten `not applicable` lines went out because C1-S4's five fixtures on main (`96e7b60f`) make those mutants change a part
(`StaticTableUnreadAlias` for `lift-const-d4-all-fields-not-fixed`), as `docs/runs/C1-s4r-mutate-quick.md` records and as the product's
form printed on the branch, run on the ten alone (`docs/reviews/M5-T2-f1.md`, "After the builder's ports"). The deep record below that
reads `22 fail the check (21 not applicable, 1 other)` is the C1-S2-f3 run's, before C1-S4.

**What a failure means.** `stale`: a trusted change moved the code under a patch; a builder refreshes it (M3-T15a). "The changed lines differ":
the patch was rewritten; the reviewer checks it against the entry again. A `dumps.py` failure: the patch reaches more or less than its bug,
or a fixture added since the review carries a store the two conditions attribute differently (then the reviewer decides, and pins).

**Since M5-T1b (its reviewer step, 2026-10-09; `docs/reviews/M5-T1b.md`).** M5-T1b's `MethodAnalysis` gives `write` the statement's
line and adds the root `S(F)` of an extracted constant, so three patches went `stale` (`own-off-alias-store-params-borrowed`,
`own-off-alias-store-fresh-allocations`, `own-off-alias-args`). `tools/patches.py` now asks the accepting branch to write the slot as the
product's accepted store does (`write(ba.path().plus(PathStep.index(index)), line)`), and its complement check reads the root's kind
(`parameter()`, `allocation()`, `frozen()`) and the moved slot: on a parameter's or an allocation's path exactly one of the two
conditions accepts, as before, and on a path rooted at `S(F)` that is no moved slot neither does, since that store is the rule
`statics`' `ALIAS_STORE`, which neither entry switches off (the old fresh condition `!pt.root().parameter() || ...` would accept it).
The reviewer re-based the three patches (`../M5-T1b/mutation-rebase/`: context, `, line`, and `pt.root().allocation()` in the fresh
condition) and re-pinned the two whose changed lines moved; a builder installs them in `mutation/patches/` byte for byte
(`mutation/patches/**` is a builder's path). Both mutants leave the M5-T1b set's static verdicts as the product gives them.
`--deep` with the three installed: every entry applies, compiles and changes a part. `tools/dumps.py` had one gap from before M5-T1b.
M4-R2's `review/M4/ShareStores#nested` (`c.b.w = c.m[0] = new int[2]`) holds, on one line, a first move into an element and the field
store whose `ALIAS_STORE` both mutants keep, and the judge read that reason as the element's by its line. A reason on a line that also
holds a field store now counts as the field's when both mutants leave the method as it was; every other reason is judged as before.

**Since C1-S2-f3 (2026-10-12).** M5-mutdeep-f6 (`06cdd54b`, `docs/mutation.md`) has RunCatalog refuse any launcher class path but one
empty absolute directory, so `--deep`'s first step stopped at once ("launcher class path must name one empty directory") and the
other two found no scratch. `run.sh` now source-launches the runner with `--class-path` naming a new empty directory under its
temporary one, and step 1 fails on the runner's own exit (before, a `| tee` took tee's status, so only steps 2 and 3 could fail).
Nothing that the steps judge changed. On the set's four entries alone (`--only`, a scratch driver), every step passes: 618 and 452
parts changed, `dumps: 0 failure(s)`, the attribution table; the old launch makes step 1 fail by itself. The whole `--deep` now
compiles and dumps 103 entries, far over ten minutes, so it is run detached.

**Since C1-S2-f3, third session (2026-10-12).** The operator's whole `--deep` on `f34b849c` (1,922 s) failed only step 1 on the
runner's exit, which the second session's change had started to read. By the texts that exit is 1 on today's catalog, for two
recorded reasons. `--check-patches` exits 0 only when every entry applies, compiles and, with `--with-waiting`, changes a part
(`docs/notes/mutation.md`). A dump with an `internal-failure` part fails the check as a harness error (decision "M5-F3b", item 3;
`docs/mutation.md`). (1) 21 entries print `changed 0`. All came with M5-F3b's 65 (`ce3c3b6c`), and the record gives each
`not applicable` (`docs/runs/M5-mutation.json`), "a gap for the test writer". (2) `lift-cf2-name-only` prints `harness error:
assembler/java/spec/ArrStoreNarrow.error:1: internal-failure: ...: the JVM's check class failed for another reason than the verifier:
java.lang.IllegalStateException: the reader failed during a link`. That is the line the builder's focused preflight recorded (`docs/runs/M5.md`,
`docs/notes/m5-f3b-f2-data/repair-cf2.log`). Decision "M5-F3b-f2, round 2" (items 1 and 3) records the entry as not catchable: since
M5-T1-f1's Link(T), G0's measurement reads the image's `Object` through the planted reader, and since M5-F3b-f2 (`a994ec69`) the
CLI writes `internal-failure` and the runner reads it as a harness error. So step 1 is now judged line by line by
`tools/checkpatches.py` against `expected/check-patches.tsv`:
- every entry once;
- the 21 exactly `applies, compiles, changed 0 (no fixture part is changed)`;
- `lift-cf2-name-only` exactly in its pinned form, with the printed part's line first in its kept dump, and every `internal-failure` line
  there with the same message (the plant's one path; 1,412 of the dump's 1,733 error parts, the rest CF2's decided failure at the index);
- every other entry `applies, compiles, changed <n>`, n > 0 (an F2 note allowed);
- the exit the lines give.

Before, step 1 checked nothing but the launch. Now any other harness error, any other entry changing nothing, a pinned
entry that prints anything else, and a zero exit beside a failure are each a FAIL. `--self-test` (gate part) shows all 20 of these
plants caught. On seven entries (the set's four, `lift-cf2-name-only`, `lift-cf2-off`, and `own-statics-pass-writer-allowed` with its F2 note), `--deep` in a
scratch driver passes all three steps (145 s). The whole `--deep` stays the operator's, detached.

**Since M6-G4's reviewer step on the review sets (2026-10-20).** `expected/check-patches.tsv` pins 10 entries (9 `not applicable`, the
cf2 harness error): `own-statics-array-write-allowed` and `own-statics-array-write-local-alias-missed` went out. M6-G4's document
fixtures (`tests/fixtures/java/document/*.ir`, `docs/fixture-format.md` section 15) give the checker the stores through a static table
that the lifter refuses, and step 4's record (`docs/runs/M6.md`, "M6-G4", 1) prints `applies, compiles, changed 6` and `changed 2` for
them. The two lines are transcribed from that record; the set's whole deep part was not run (the plan's step 5: it runs at C2's deep).
`tools/dumps.py` was read on a scratch `bin/achates mutate --check-patches --with-waiting --keep --only` over its four entries and those of
`review/M4-F4` and `review/M5-F3a` (38 entries, the product's launch, a new empty store; `docs/reviews/M6-G4.md`, "Step 6"). It gave 10
failures, in three groups, and two readings were brought to the text:
- the lift judges asked a change of the 7 document units that hold a `check.index` (an element store). A document unit's IR is the
  file's (section 15), which no lift mutant reaches: the judges now ask no change of a part under `document/`, and fail on one;
- the own judge asked one of the two mutants to drop each element's `ALIAS_STORE`, but an `ALIAS_STORE` of a stored value rooted at S(F)
  is the rule `statics`' (`docs/ownership.md` section 6), which neither patch accepts (the M5-T1b paragraph below): both keep it. The
  judge now reads such a store (`static_locals`, the reading of `review/M5-F3a`'s `dumps5.py`, over outlines too) and asks both mutants
  to leave it. Three of the failures were M6-G4's `DocStaticValue`; the other five were C1-S4's `OwnStaticRowStored` (`installTwice`,
  `wrapTwice`, on `main` since `96e7b60f`, after this judge's last deep record), so the deep part was red on `main` already.

  After the change the judge gives 0 failures on the same dumps, with the flips as before (14 and 12 methods); four plants in copies of
  the kept dumps are each reported (a frozen value's `ALIAS_STORE` dropped under each mutant, a document unit changed under each lift
  mutant).

**M6-G4-r's R4 (reviewer, 2026-10-21; `docs/reviews/M6-G4-r.md`).** On `main`, after M5-T2-f1's ten and M6-G3's seven lines went out,
`expected/check-patches.tsv` pins 3 entries: `lift-cf2-name-only` (the harness error), `lift-jdk-link-interface-methodref` and
`own-jdk-arraycopy-unequal-paths-accepted` (`not applicable`), so "10 entries" above is the branch's count. The own and ir lines were
transcribed again from R3 (b)'s `--check-patches` record on M6-G4-r (`docs/runs/M6.md`, "M6-G4-r — R3 (b)", 1, on `4b4124db`, which holds
`main`'s 21 changed patches): the two statics entries print `changed 6` and `changed 2`, the arraycopy entry `changed 0 (no fixture part is
changed)`, every other own and ir entry `changed <n>` with n > 0. The lift lines are `main`'s. R4 renumbered the document fixtures'
section above (and in the set's other files) from 14 to 15, `main`'s `docs/fixture-format.md` (section 14 is M6-G3's stop fixtures).

## Read again for f2's launch and runner (2026-10-16)

The reviewer's step for F43 of M5-mutdeep-f2's implementation review, round 1: `plan/M5-tasks.md`, the twenty-ninth note of 2026-10-16
to the fourth amendment, Б4; decision "M5-mutdeep-f2, step 2, round 1's F40 to F43 by class"; `docs/notes/m5-mutdeep-f2-n29.md`,
section 4. Branch `M5-mutdeep-f2` at `a60391d9`. On `main` the set stays as it was until f2 merges, since `main`'s runner takes f6's
launch.

**Why.** f2's runner refuses the launch that `--deep` made (f6's: source-launched from the checkout with one empty class-path
directory). It exits 2 with `mutation launch must use its private directory and the source launcher's arguments only` and makes no
scratch, so step 1 gave 105 FAIL lines and steps 2 and 3 found no `jp/` (the note's `f43/launch-probe.out`, part i).

**The property.** Each check of the set holds on the runner that the branch runs, launched as the product launches it. A launch that the
runner refuses is red at deep 1.

**What changed.** Only `run.sh`, `tools/checkpatches.py` and this file.
- **Б4.1, the launch.** `bin/achates mutate --check-patches --with-waiting --keep --scratch <scratch> --root <root>`, run from the
  checkout, with `ACHATES_CACHE` a new empty directory beneath `$tmp`. `$tmp` is taken by its real path (`pwd -P`), so the scratch is too.
  MutateCommand builds table L itself: a private directory of mode 700 with the runner's copy and one empty class path, `PATH` and the
  locale only, the JDK's `java` with no option, the source digest, the result store (the set's own: it reads nothing of the tier's store
  and writes nothing to it) and the toolchains. No runner argument is needed that MutateCommand does not pass. It also passes
  `--targets all --tier quick --jobs 1`, which are the runner's defaults, and `--check-patches` writes no report. So nothing is launched
  by table L by hand.
- **Б4.2, the layout.** After the run, `$tmp/jp/` is a view of links: `jp/control-<component>` to `scratch/shared/plants/<component>`,
  and `jp/<id>` to `scratch/m/<id>` (with `--check-patches`, f2 makes `m/<id>` for the java-patch entries only: `main`'s `jp/` ids). The
  readers keep their paths and their rules: `tools/checkpatches.py`'s kept dump of the pinned harness error, `tools/dumps.py`, and
  step 3's three CLIs.
- **Б4.3, the streams.** MutateCommand forwards the runner's standard output and standard error on two threads, so their merged order
  is not the runner's. `run.sh` keeps them apart: standard output through `tee`, and standard error to a file of its own, printed after
  it. `tools/checkpatches.py <standard output> <standard error> <exit> <root> <set dir> <jp dir>` reads:
  - standard output by its rule of C1-S2-f3's third session, unchanged;
  - standard error: exactly one `mutation-snapshot<TAB><64 hex>` line, which the runner prints after its snapshot. Any other line there
    is "a line that is no entry's" (FAIL). No approved reading gives another line on a passing run, so none is admitted.

  `--self-test` gains three plants (23 now): no snapshot line, two, and one on standard output. The old five-argument form gets the
  usage and exit 2.
- **Б4.4, cleanup.** The kept snapshot is read-only, so the exit trap runs `chmod -R u+w` before `rm -rf`. A failed `mktemp` now stops
  the step before any trap is set. In bash 5.2, `cd ""` succeeds and stays in the current directory, so the old form would have named
  the checkout as `$tmp`.
- **Б4.5, what stays.**
  - the gate part;
  - each check, exit, entry, id and pin. `expected/` is unchanged;
  - the readers' rules, and `reads`;
  - the `--deep` word, and no `gradlew` (the kind stays plain).

  No `.java`, `.kt` or `.asm` file was added or changed.

**The runs** (on `d8026c3b`; the container's four cores, nothing else running beside them but the reviewer's disk sampler, a `du` every
15 s at nice 19). Each ran by the set's own command with a new empty scratch store, `ACHATES_CACHE=<new dir> bash
tests/fixtures/review/M3-T18/run.sh --deep .`, and the gate form likewise without `--deep`. CPU is bash's `times` of the run's children
(user and system). The disk peak is the largest `du` sample of what the run made in `/tmp`: the set's `$tmp`, with the runner's kept
scratch, and MutateCommand's launch directory.
- **`--deep`:** exit 0, `M3-T18 review set: all ok`, no FAIL. W 2,591.3 s, CPU 3,855.4 s (user 3,469.6, sys 385.8), disk peak 16.86 GB
  (at 2,562 s, before the exit trap), 1-minute load 3.8 to 6.7. `main`'s C1-deep-3 took 1,877 s for this part. f2's adds the cold builds of the
  new store and the generated parts of its dump.
  - Deep 1: the runner exits 1. The reader gives `103 of 103 entries printed, 22 fail the check (21 not applicable, 1 other), exit 1, 1
    snapshot line(s) on standard error; 0 failure(s)`. All 21 not-applicable entries still print `changed 0`, so no generated part of
    f2's dump changes for any of them. No `expected/` line changes, and the stop that Б4.5 names for such a pin does not arise. The 81
    others change a part. `lift-cf2-name-only` prints its pinned line. In its kept dump, 1,412 of 1,748 error parts hold the pinned
    message (`main`'s record: 1,412 of 1,733).
  - Deep 2: `dumps: 0 failure(s)`. `lift-drop-check-index` has 1,899 parts, 633 changed, all with a check.index (633 V-IDX-1).
    `-store` has 467 changed, all with an element store (447 V-IDX-1, 20 valid). The own mutants flip 14 and 12 methods. The control
    manifests hold 9,613 methods.
  - Deep 3: the ten rows of `expected/attribution.tsv`.
  - The scratch store held no file afterwards, and nothing was left in `/tmp`.
- **Gate form:** exit 0, all ok, W 0.2 s, CPU 0.2 s. `checkpatches --self-test`: 23 of 23 plants caught.

**Plants.** Each ran in a scratch copy of the whole review tree with one change, by the set's own command with a new store. None is
committed.

| plant | what it changes | result |
|---|---|---|
| (б1) | f6's launch line (`java --class-path <empty dir> mutation/RunCatalog.java ...` from the checkout) in place of the product's | red, 109 FAIL lines. The runner exits 2 with `mutation launch must use its private directory and the source launcher's arguments only` on standard error, which the reader shows as a line that is no entry's. Then: no snapshot line, 103 entries with no line, the exit, no `jp/`, and no CLIs for step 3 |
| (б2) | table L by hand (Ц1's form, MutateCommand's arguments) with `-XX:TieredStopAtLevel=1` before `--class-path` | red, the same 109 lines, with `... private directory and the source launcher's arguments only` |
| (б2) | table L by hand with `ACHATES_CACHE` inherited into `env -i` | red, 109 lines, with `mutation launch environment must be E_L` |
| control | table L by hand, unplanted, stopped at its snapshot line | it passes the launch check and phase A in 14 s, with the runs' own snapshot digest (`0f5b74c2...`). So each (б2) refusal is the one changed input's |
| (б4) | the reader on the real run's two streams (rebuilt from its log), with no snapshot line | red: `standard error holds 0 ... line(s), not one` |
| (б4) | the same, with two snapshot lines | red: `holds 2` |
| (б4) | the same, with the snapshot line on standard output | red: `holds 0`, and on standard output a line that is no entry's |
| extra | the same, with another line on standard error (`RunCatalog: cleaning scratch: ...`) | red: a line that is no entry's, on standard error |

The (б4) plants pass `--only` with every id but `lift-cf2-name-only`, and leave that entry's line out, because its kept dump went with
the run's `$tmp`. The unplanted streams give 0 FAIL. `--self-test` holds the same three plants on lines made from the pins.

**The set's recorded plants that read the runner's output or layout.** "The old launch makes step 1 fail by itself" (C1-S2-f3) is
(б1): red, at step 1 and then at steps 2 and 3, which find no scratch. `checkpatches.py`'s 20 recorded plants are still caught
(gate form).

**Note N1** (not this step's: Б4 names three sets). `review/M5-F3b-f2/run.sh`, read again at Ц, takes `$tmp` in two lines
(`tmp="$(mktemp -d)"`, then `tmp="$(cd "$tmp" && pwd -P)"`). If `mktemp` fails, the second line gives the current directory, and that
set's exit trap then runs `chmod -R u+w` and `rm -rf` on it. Under the gate, that is the checkout. This set and its two siblings now
stop before any trap. That set is left for the reviewer's next session on it.

## M6-T1e, reviewer step before round 1 (2026-10-20; `docs/reviews/M6-T1e.md`)

KN4's checker (copy groups, the universal write `write(q)` before every store's own effect) made 20 own patches stale (B1); a builder
re-based them (`c12d4ad6`), and each was read again against its entry (the record, "Step before round 1"). Here: the two
`own-off-alias-store` patches. The product now writes the slot before it judges the value, also for a value it refuses, so the
accepting branch is one line, `if (<condition>) return out;`, returning that written state; the value's path is `p`. `tools/patches.py`
check 5 reads that form on a patched copy of `MethodAnalysis.java` (the line stands just before storeElem's refusal, `out` there is the
universal write alone, storeField has none, move() and storeField's conditional move record the slot) and keeps the complement check
over the root's kind and the moved slot; five plants of it, each caught. Re-pinned here and, for the other ports, in `review/M4-F4`,
`review/M5-F3a` and `review/M5-F3b` (`expected/changed-lines.sha256`, `expected/patches.tsv`). `own-off-null-elements-maybe-null-use`
was not ported: KN4 admits its example (B1-M), so its patch was stale and this set red on it until its entry was derived again.

**Part 4 (2026-10-20; the record, section 9).** B1-M's entry derived again on the branch (decision "M6-T1e-B1M", item 5) and its patch
written from it (item 7, `19daa1a3`): read against the entry and re-pinned in `review/M5-F3a`, which pins it. The three patches that the
merge of `main` staled (`own-statics-array-write-local-alias-missed`, `own-summary-writes-store-readonly`, `own-summary-writes-move-readonly`)
were re-based by context alone: their changed lines are the ones read at part 3, so their pins hold as they are; the local-alias one is
still `not applicable` (`expected/check-patches.tsv`).

**Since M6-F6 (2026-10-21; `docs/reviews/M6-F6.md`, round 1).** 116 entries; M6-F6 adds 13 `java-patch` entries and eight patches
(five of the Kotlin reader, three of the checker). `review/M6-F6` (`PIN_SETS`, and `tools/dumps.py`'s later sets) plants each and reads
it against its entry, and pins the six that round 1 approves. The strict apply reads the Kotlin reader's sources too (`reads`). Check 1
fails on this branch for the five entries that have no patch, and check 4 fails for the two rejected patches.

**Since M6-F6's round 2 (2026-10-21; `docs/reviews/M6-F6.md`, round 2).** 112 entries: the four `lift` entries are held for M6-F6b
(decision "M6-F6-order", `tests/fixtures/CATALOG.md`, "Held for M6-F6b"), so check 1 finds a patch for each. Round 2 approves the
three Kotlin patches round 1 left (`kotlin-nullable-fact-dropped-param`, `kotlin-unsigned-classifier-as-signed`,
`kotlin-fact-wrong-overload`) and pins them in `review/M6-F6`: nine patches pinned there, and check 4 passes.

**Since M6-F6b (2026-10-23; `docs/reviews/M6-F6b.md`).** 116 entries: the four `lift` entries held for M6-F6b are back (KD2, KD3,
KS1, KS3) with their patches. `review/M6-F6b` (`PIN_SETS`, and `tools/dumps.py`'s later sets) plants each, reads it against its entry
on its own probes and pins the four. `expected/check-patches.tsv` gains three `not applicable` lines, for
`lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed` and `lift-ks1-final-check-dropped`: no fixture, waiting
ones included, holds a companion whose constructors' code breaks L38.3, a marker method that names its slot, or a tree that (d) alone
leaves open (M6-F4's part 2 plans them); `lift-ks3-cast-without-must-analysis` changes 3 parts (review/M6-T4c's `SlotStale`, three
compilers) and has no line. The lines were read from the product's `--check-patches --with-waiting` on the four at the review; the
whole `--deep` was not run there.

## At M6-T4b-f1's merge (2026-10-20; `docs/reviews/M6-T4b-f1.md`, "review/M3-T18 at the merge")

M6-T4b-f1's merge with M6-T1e (`f76607823`) wrote the move as TJ2 surrounds it: `move()` is one statement,
`return tj2(rewriteMove(slot, moved, a, st, indexOk), st, slot, moved);`, and `rewriteMove()` is M6-T1e's `move()` body byte for byte
("Keep the move's mutation sites intact"). The port (`21410fa25`) moved only the two own patches' context: their `move` hunk now records
the slot at the top of `rewriteMove()`, and their changed lines are the pinned ones. So check 5 failed with "move() does not record its
slot in movedSlots", in the task's affected deep and its merge gate. Read against the entries: `rewriteMove()` is called only there, once
per `move()` and with its slot, before `tj2` (which does not read the set), so the slots recorded are the ones `move()` recorded. TJ1's
`untypedStore` moves into no slot: in scope it gives `⊥`, outside it leaves the root out, and its read gives no path. So the same defect.
`tools/patches.py` check 5 now reads `move()` in either form. It takes the old one as before (the line on `move()`'s own lines). In TJ2's
form it needs all of these:
- `move()` is exactly that one statement;
- `rewriteMove(Path slot, …)` is called once in the patched file, there;
- it records the slot at its top level, before its return.

In both forms, no line of the patched file names `movedSlots` but the patch's added ones. This is a new requirement.

Six plants on scratch copies are each caught:
- the line inside `rewriteMove`'s lambda, with the same changed lines;
- the hunk dropped;
- a second `rewriteMove` call in `untypedStore`;
- a conditional `move()`;
- `tj2` removing the slot from `movedSlots`;
- `move()` calling a helper of another name.

`main`'s tree, in the old form, passes.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** (1) `expected/check-patches.tsv`, each line read on a kept run of the five entries (its comment): `lift-cf2-name-only` is a dump stop, a third kind of pin that `tools/checkpatches.py` judges by running the kept mutant's dump again (the stop is the class-path index's, `e3deb8831`, on a stdlib class whose methods of one name differ by descriptor); the two `not applicable` lines of `lift-jdk-link-interface-methodref` and `own-jdk-arraycopy-unequal-paths-accepted` go out (fixtures `97524545f` and `6cb434259` change them, as their entries say); `kotlin-fact-wrong-overload` and `kotlin-arity-guard-dropped` come in as `not applicable` (the record of their planting, M6-F6). The self-test keeps its 23 plants (those of the harness-error kind on a stand-in pin, since no entry has that kind now) and has ten of the dump stop: 33 of 33 caught. (2) The pins of the builder's two repaired patches are in review/M5-F3a and review/M5-F3b (`tools/patches.py`: 116 patches, 0 failures). **Round 2's step (reviewer, 2026-11-12, after the builder's `f81188b29`, round 1's F1 repaired: `ir-reader-switch-key-sign-dropped` is the reader alone, 15 added and 3 deleted lines of `IrReader.java`).** No file of this set changes: check 4 of `tools/patches.py` reads this entry's pins from review/M5-F3a (`PIN_SETS`), which are re-pinned there (its README, the same paragraph, has the reading against the entry's new `bug`); the entry has no line in `expected/check-patches.tsv` and needs none (`applies, compiles, changed 2`, where `a299d3e00`'s patch changed 26, 24 of them the refusal it planted). Before the re-pin, as F1's step 4 said, two lines: `the changed lines differ from the reviewed ones (f2ef70b17fab vs 85a411449bc0)` and `files and counts ... are not the pinned`, `patches: 116 java-patch entries, 116 patches parsed, 2 failure(s)`, `M3-T18 review set: 1 FAIL`. Proved, each alone, on the branch at `f81188b29` with review/M5-F3a's new pins: `bash tests/fixtures/review/M3-T18/run.sh .`: exit 0, under 1 s, `patches: 116 java-patch entries, 116 patches parsed, 0 failure(s)`, the self-test's `33 of 33 plants caught`, `M3-T18 review set: all ok`; `bash tests/fixtures/review/M3-T18/run.sh --deep .`: exit 0, 4,272 s, `ir-reader-switch-key-sign-dropped        applies, compiles, changed 2 (33 s)`, `checkpatches: 116 of 116 entries printed, 6 fail the check (5 not applicable, 1 other), exit 1, 1 snapshot line(s) on standard error; 0 failure(s)`, `dumps: 0 failure(s)`, `M3-T18 review set: all ok`.

**C2-T2c (reviewer, 2026-11-17; the entry under "Failures under triage", (c)).** Deep 1 names no `--targets`, and the launch's default `all` holds the component `tvcheck` since C2-T2b: with C2-T2c's 19 patches the runner also applies each `lean-patch` entry's patch, builds the validation check with it (a cold build of `AchatesProof` in its scratch first) and prints `<id> applies, builds`. The judge now reads those lines (`tools/checkpatches.py`: a `lean-patch` entry passes with `applies, builds` alone, anything else fails and counts toward the exit; one line each; a `java-patch` entry in that form fails; nine plants of it in `--self-test`, and three of the exit the `lean-patch` lines give alone), so the launch is not narrowed to the eight Java components and a later component is not skipped. `run.sh`'s view `jp/` leaves the kept roots of those entries out (`m/<id>` is a copy of `lean/` with no dump; `tools/dumps.py` reads the `java-patch` entries). What each of the 19 plants is `review/C2-T2c`'s. (a) and (b) of that entry were repaired by M12-S4 (the pin of `lift-jdk-link-interface-methodref` taken out; `tools/dumps.py` reads an element store of a value rooted at `S(F)` as kept by both own mutants): nothing of them is left to do.
