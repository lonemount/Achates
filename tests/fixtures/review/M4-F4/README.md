# Reviewer fixtures for M4-F4 (the 13 `java-patch` entries of the checker's call sites and summaries, and of the emitter's `this`)

The reviewer step of M4-F4 (`plan/M4-tasks.md`): each patch under `mutation/patches/` against its entry in `mutation/catalog.toml`
(`bug`, `spec`, `component`, `caught_by`), by decision "M3-mutkinds" items 1, 4 and 5. Verdict: `docs/reviews/M4-F4.md`.

**The property.** Each patch plants its entry's bug, in its entry's component, and changes nothing else (`docs/ownership.md` sections 4
and 5.1; `docs/naming.md`, "Objects, calls and exceptions (M4)"):
- rule 3 of the call site: off as a whole, or one clause with the other kept; two index variables taken as two places for rule 3 only,
  rule 4's binding invalidation keeping the relation of section 4; the receiver (position 0 of a method that has one) left out, a
  static method's argument 0 kept; or too strict, an overlap of two reached arguments rejected whatever the callee writes;
- summaries: a callee's writes (all, or those at its receiver) not added to the caller's `W`, the binding invalidation kept; a
  strongly connected component analysed in one round;
- the emitter: `this'` left out of the result's tuple, in the type, every return, every call and the bridge, and well typed; the entry
  receiver returned in its place; a call's new receiver not written back, a constructor's write-back kept; a constructor's result the
  receiver it was given, an ordinary method's result kept.

| File | What it is |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Gate part about 12 CPU s; `--deep` about 10 min. |
| `reads` | The declaration (`docs/testing.md` section 7). |
| `tools/patches4.py` | Gate: what each of the 13 patches deletes and adds, by text, as the entry's bug reads; the two receiver-result patches are one change but the sense of the constructor test. `review/M3-T18/tools/patches.py` checks shape, strict apply and the pins (it reads this set's `expected/changed-lines.sha256` and `expected/patches.tsv`, `PIN_SETS`). |
| `tools/F4Own.java` | A helper program (no header): 58 methods, a probe of each place where a checker patch must change the verdict or `writes`, and of each place beside it where it must not (static argument 0, `m[i]`/`m[i]`, a constant and a variable, an expression, `staleVar` for rule 4 with two index variables, `readFirstSame` for an argument the callee does not reach, a value class, both member orders of a cycle, a self-recursion that swaps its arguments; since M5-T2c three calls of JDK rows, static targets with no method record: `fillRow` writes position 0, `copyRowsVar` copies `m[i]` into `m[j]`, `copySameArr` copies one array into itself). |
| `tools/Statics4.java` | A helper program (since M5-T2c): one hand-written IR document with two extracted constants (the lifter extracts none before M5-T1d), whose 12 methods give a frozen root to a lifted writer, to a lifted wrapper of `Arrays.fill`, to a helper that reads a static, and to `fill`, `arraycopy` (as destination, at equal paths, and two rows of a table) and `copyOf`. |
| `tools/F4Emit.java` | A helper program: methods that write `this` (a value, `void`, two returns, a loop, a return inside a loop), callers of them (static and instance, a fresh receiver after `new`, a call inside a loop), constructors (with `this(…)`, with a return inside a loop), `viaStatic` (a static callee's argument 0), a reader; `gen` is the JVM harness's hook (`docs/fixture-format.md` 9.1) and not extracted. |
| `tools/ids.py` | The method ids of a class from `javap -p -s`. |
| `tools/Plant4.java` | One JVM: for the control and each patch, the touched files copied and patched (`git apply`, no repository, strict), compiled against the install's jars, put first on a class loader of their own; the product's `OwnChecker.check` and `LeanEmitter.emit` on the probes, and with `--statics` the checker alone on `Statics4`'s document. |
| `tools/owntable.py`, `tools/probes4.py` | Gate: the own table (verdict, reasons' codes, `writes` per method and variant) against `expected/own.tsv`, and the same table of `Statics4` against `expected/stat.tsv`; the functions of `Funs.lean` and entries of `Bridge.lean` that each emit patch changes against `expected/emit.tsv`. |
| `tools/dumps4.py` | Deep: the dumps of every fixture that the product's launch, `bin/achates mutate --check-patches --with-waiting --keep --only <the 13>`, keeps, read through a `jp/` view of f2's layout (section "Read again for f2's launch and runner"); each change is the bug's (losses of `ALIAS_ARGS` only, the four narrower rule-3 mutants inside the wide one; gains only for the strict one; `writes` that shrink and `reads` that stay for the summary ones, receiver ⊂ callee; only cycle members and their callers for the component one; for emit, no document or manifest moves and each changed function is one the bug reaches). Then the methods each `caught_by` names must change (or, for emit, a callee's function must), but the notes of `expected/caught-by.txt`. |
| `tools/emitrun.py` | Deep: the five packages of `F4Emit` (product, four patches) build against `lean/` with no warning; `expected/emit-inputs.tsv` through each package's bridge entry and through `achates jvm-run` gives `expected/emit-run.tsv` (`=` is the JVM's line). |
| `tools/power4.py` | Deep: twelve wrong versions of the patches, each crossing a boundary its entry draws (receiver also static, receiver also a JDK row's position 0, index fault also in `covers`, any two index steps, clause 3a lost with 3b, any reach, static position 0 dropped, a JDK row's position 0 dropped, a component fault that plants nothing, constructor write-back lost, a method's result from the entry, a static callee's write-back dropped), each seen by the probes' tables. The constructor test of `emit-tuple-drop-this` is redundant (a constructor's receiver is never in `writes`): taking it out is an equivalent mutant and is not planted. |
| `expected/changed-lines.sha256`, `expected/patches.tsv` | The pins of the 13 patches' changed lines and counts, read by `review/M3-T18/tools/patches.py`. A refresh whose changed lines differ fails there until the reviewer re-reads it and re-pins here. |
| `expected/own.tsv` | The own table (57 methods; `ACCEPT w=<writes>` or `REJECT <codes>`), derived by the reviewer from the text before it was read off. |
| `expected/stat.tsv` | The same table of `Statics4`'s 12 methods (since M5-T2c), derived the same way from `docs/ownership.md` 5.2 and section 6, "statics (M5)". |
| `expected/emit.tsv`, `expected/emit-inputs.tsv`, `expected/emit-run.tsv` | The emit probes: changed functions per patch, inputs, and the model's lines against the JVM's. |
| `expected/caught-by.txt` | The `caught_by` methods a mutant leaves as it was: `OwnArgsSameRow.rowsDiffer` (the entry names it as the ACCEPT that stays) and `CallFinalMethod.viaNew` for `own-summary-drop-receiver-writes` (its receiver is a fresh `new`, never a shape of a summary: the entry names a method the bug cannot reach; note N1 of the review). |

**What a failure means.** `patches4.py`: a patch was rewritten; read it against its entry again, then re-pin (`expected/` here). `probes4.py`:
a trusted change moved what a patch does on the probes (or the probes' product verdicts); read the table's change against the entry.
`dumps4.py`: a patch reaches a method its bug does not, or a fixture added since the review carries a shape the readings above do not cover
(then the reviewer decides, and pins). `emitrun.py`: a planted emitter no longer builds (a type error is not the entry's bug), or a value moved.

Scratch: `run.sh` works in `mktemp -d` (git apply must find no repository; RunCatalog refuses a scratch under the checkout).

**Re-pin at M5-T2c, round 2 (reviewer, 2026-10-09).** M5-T2c changed `MethodAnalysis.independence` to take the parameter types (a
lifted callee's, or a JDK row's) and the `arraycopy` flag of 5.2's equal-path exception, and the builder re-based four own patches
(`24a73a22`). Read against their entries again: `own-off-alias-args` still deletes the one call of both clauses, rule 4's effects after
it stay; `own-off-alias-args-both-written` changed only context (its pin is unchanged); `own-alias-args-receiver-skipped` now removes
position 0 from a copy of the refs that `independence` gets, for a lifted callee with a receiver: both loops (3b, and 3a's `alias()`
inside them) iterate the copy, as the M4-F4 patch's two `k == 0` / `j == 0` skips did, the effects keep the original refs, and a JDK row
(static, no record) keeps every ref; `own-alias-args-read-only-rejected` reads the types from `params`, and its planted loop runs before
the arraycopy exception, so it also rejects `arraycopy(a, i, a, j, n)` (more strict, the entry's direction). `plant4` (14 variants) and
`probes4` (the own table) pass unchanged with the re-based patches; `patches4.py`'s readings and `expected/changed-lines.sha256`,
`expected/patches.tsv` (receiver-skipped: 4 added, 1 deleted) are re-pinned. Two wrong re-bases (position 0 removed from the refs the
effects read; position 1 removed) are each seen by `patches4.py`.

**Re-pin at M5-T2c's merge of `main` (reviewer, 2026-10-10).** The merge (`e7e8bd61`) put M5-T1b's frozen-argument loop (a summary write
to a static-rooted argument is `STATIC_ARRAY_WRITE`; a callee whose closure reads a reference-valued static is `ALIAS_ARGS`) before this
branch's `independence(params, summary, refs, arraycopy, line)`. The builder re-based three patches (`431200ab`). Read against their
entries on the merged `MethodAnalysis`:
- `own-off-alias-args` deletes only the `independence` call (its changed lines and pin are unchanged); the frozen loop above it and rule
  4's effects after it stay, so it plants rule 3 off and nothing of section 6's `statics`.
- `own-alias-args-receiver-skipped` changed context only (pin unchanged); the frozen loop reads the original refs.
- `own-summary-drop-receiver-writes` now reads `!(callee != null && callee.hasReceiver() && w.param() == 0)`. A call linked to a JDK
  row has no callee record (5.2), and the unguarded line threw a `NullPointerException` on the first JDK row that writes its position 0
  (`Arrays.fill`). A JDK row is a static target, so its position 0 is no receiver and its write is still added, as for a static lifted
  callee: the entry's bug, no more. `patches4.py`'s reading and `expected/changed-lines.sha256` are re-pinned (`358d9f28...`).

New, since no probe reached the merged lines: three JDK calls in `F4Own` (own table, 57 rows) and `Statics4`'s static-table document
(`expected/stat.tsv`, 12 rows), both derived from the text before they were read off; `power4.py`'s two receiver plants re-based on the
current added lines (they had been stale since round 2) and two new ones, a JDK row's position 0 dropped from the writes and from
independence, each seen only by the new probes. Planted in a scratch copy, the unguarded line makes `Plant4` fail ("the variant throws").
Record: `docs/reviews/M5-T2c.md`, "The merged tree before its gate".

**Since C1-S2-f3 (2026-10-12).** M5-mutdeep-f6 (`06cdd54b`, `docs/mutation.md`) has RunCatalog refuse any launcher class path but one
empty absolute directory, so `--deep 1` stopped at once ("launcher class path must name one empty directory") and found no scratch.
`run.sh` now source-launches the runner with `--class-path` naming a new empty directory under its temporary one, and step 1 fails on
the runner's own exit (before, a `| tee` took tee's status, so only the missing scratch could fail it). Nothing that the steps judge
changed: the 13 entries apply, compile and change 7 to 338 parts; `dumps4.py` finds every change the bug's (11 to 519 methods per
entry, the two notes of `expected/caught-by.txt`), steps 2 and 3 as before. `--deep` alone took 411 s wall; the old launch, planted in a
scratch copy, makes step 1 fail by itself.

## Read again for f2's launch and runner (2026-10-16)

The reviewer's step for F43 of M5-mutdeep-f2's implementation review, round 1: `plan/M5-tasks.md`, the twenty-ninth note of 2026-10-16
to the fourth amendment, Б4; decision "M5-mutdeep-f2, step 2, round 1's F40 to F43 by class"; `docs/notes/m5-mutdeep-f2-n29.md`,
section 4. Branch `M5-mutdeep-f2` at `a60391d9`. On `main` the set stays as it was until f2 merges, since `main`'s runner takes f6's
launch.

**Why.** f2's runner refuses the launch that `--deep 1` made (f6's: source-launched from the checkout with one empty class-path
directory). It exits 2 with `mutation launch must use its private directory and the source launcher's arguments only` and makes no
scratch, so deep 1 failed on the exit and on the missing `jp/` (the note's `f43/launch-probe.out`, part i).

**The property.** Each check of the set holds on the runner that the branch runs, launched as the product launches it. A launch that the
runner refuses is red at deep 1.

**What changed.** Only `run.sh` and this file.
- **Б4.1, the launch.** `bin/achates mutate --check-patches --with-waiting --keep --only <the 13> --scratch <scratch> --root <root>`,
  run from the checkout, with `ACHATES_CACHE` a new empty directory beneath `$tmp`. `$tmp` is taken by its real path (`pwd -P`), so the
  scratch is too. MutateCommand builds table L itself: a private directory of mode 700 with the runner's copy and one empty class path,
  `PATH` and the locale only, the JDK's `java` with no option, the source digest, the result store (the set's own: it reads nothing of
  the tier's store and writes nothing to it) and the toolchains. The set's `JAVA_OPTS` reach the CLI's own JVM, never the runner's. No
  runner argument is needed that MutateCommand does not pass. It also passes `--targets all --tier quick --jobs 1`, which are the
  runner's defaults, and `--check-patches` writes no report. So nothing is launched by table L by hand.
- **Б4.2, the layout.** After the run, `$tmp/jp/` is a view of links: `jp/control-<component>` to `scratch/shared/plants/<component>`,
  and `jp/<id>` to `scratch/m/<id>` (with `--check-patches`, f2 makes `m/<id>` for the java-patch entries only: `main`'s `jp/` ids).
  `tools/dumps4.py` keeps its paths and its rules.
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
tests/fixtures/review/M4-F4/run.sh --deep .`, and the gate form likewise without `--deep`. CPU is bash's `times` of the run's children
(user and system). The disk peak is the largest `du` sample of what the run made in `/tmp`: the set's `$tmp`, with the runner's kept
scratch, and MutateCommand's launch directory.
- **`--deep`:** exit 0, `M4-F4 review set: all ok`, 43 ok lines and no FAIL. W 516.6 s, CPU 689.1 s (user 622.8, sys 66.3), disk peak
  3.64 GB (at 506 s), 1-minute load 1.1 at the start and 4.4 at the end. `main`'s C1-deep-3 took 394 s for this part. f2's adds the cold builds of the new store.
  - Deep 1: the runner exits 0, and its standard error holds the one snapshot line. Each of the 13 entries applies, compiles and changes
    7 to 353 parts. `dumps4.py` finds every change the bug's (11 to 1,115 methods per entry; `main`'s record had 11 to 519), with the
    two notes of `expected/caught-by.txt`.
  - Deep 2: 23 lines, as `expected/emit-run.tsv`. Deep 3: 12 plants, 0 failure.
  - The scratch store held no file afterwards, and nothing was left in `/tmp`.
- **Gate form:** exit 0, all ok, W 3.9 s, CPU 5.9 s.

**Plants.** Each ran in a scratch copy of the whole review tree with one change, by the set's own command with a new store. None is
committed.

| plant | what it changes | result |
|---|---|---|
| (б1) | f6's launch line in place of the product's | red, 2 FAIL lines, both at deep 1: the runner exits 2 with `mutation launch must use its private directory and the source launcher's arguments only` and makes no scratch, so there is no `jp/`. Deeps 2 and 3 pass |
| (б3) | after the view is made, `jp/own-summary-scc-single-round` re-pointed at `scratch/m/own-summary-drop-callee-writes` | red. `dumps4.py` gives 1,089 FAIL lines, all on that entry: `... not on a cycle of the call graph and no caller of one`. It now reads the other entry's 1,115 changed methods, and `dumps4: 1089 failure(s)` fails the step. Every other entry, and deeps 2 and 3, pass (note N1) |

**The set's recorded plants that read the runner's output or layout.** "The old launch, planted in a scratch copy, makes step 1 fail by
itself" (C1-S2-f3) is (б1): red at deep 1 alone, as recorded. `power4.py`'s 12 wrong patches run inside deep 3 and are each seen.

**Note N1** (no change: Б4.5 keeps the readers' rules). `tools/dumps4.py` prints its summary line for each own entry as `ok ... each as
the bug says` whatever that entry's FAIL lines (`:205`). Under (б3) the line stands right after the entry's 1,089 FAIL lines. The verdict
is the failure count and the exit, which are right. Only the line's word misleads a reader of the log.

## M6-T1e, reviewer step before round 1 (2026-10-20; `docs/reviews/M6-T1e.md`)

KN4 routes every callee write through the product's `write(q)` (the static-write report for an `S(F)` root, the shape into `W`, the
binding invalidation). The builder's re-base of the two summary patches (`c12d4ad6`) replaces the call by its first and third parts:
`own-summary-drop-callee-writes` for every shape, `own-summary-drop-receiver-writes` for position 0 of a lifted callee with a receiver.
`tools/patches4.py` reads that (the one added report is `write(q)`'s own, guarded by the frozen root, `KEPT_REPORT`), and checks that the
product's `write(q)` is still the body the two readings were made against (`WRITE_BODY`); `power4.py`'s two receiver plants changed the
port's added test. All 57 own, 12 static-table and 49 emit probe rows unchanged. Re-pinned.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `--deep` failed on `main` with `dumps4: 54 failure(s)`. (1) 51 `belongs to no method` under `emit-ctor-result-zero-object`: the functions of marker constructors (`...DefaultConstructorMarker;_V`, since `c2963f941`, M6). docs/naming.md: "A marker method in S* has a function and a rejected manifest entry", which has no `lean`. `dumps4.marker_functions` finds such a method from the manifest and the ids alone (not ACCEPTED, no `lean`, among an ACCEPTED entry's `callees`, an id of docs/ir-spec.md L40's two forms) and derives its function's name by naming.md's rule; the function then counts as that method's and is judged as every other (a constructor: reached by that entry only). (2) 3 `OwnJdkStaticFill#clearViaWrapper` (M6-F5) under `own-summary-drop-callee-writes`: `R STATIC_ARRAY_WRITE -> A`. docs/ownership.md, rule statics: "At a call, any summary write to an actual argument rooted at S(F) is the same code at the call": the reason is the callee's write, which the entry drops. `static_write_through_callee` admits the loss only where every lost reason's line holds, in the control's document, a call of a method the control accepts with a non-empty `writes`, and no store. On the kept dumps of the 13 entries: 0 failures, the 51 functions counted among the constructors (1,466 to 1,517 methods).
