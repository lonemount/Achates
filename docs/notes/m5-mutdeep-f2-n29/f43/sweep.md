# F43's sweep: what the deep tier and C1's step 3 run that launches the runner or answers for the CLI (2026-10-16)

A helper of the architect, on the head `cbad5808` (merge base `a8f36156`). It read the worktree and changed none of its tracked files.
Probes ran on a private clone of the head, with the worktree's CLI install copied in (not built), beneath a new `/var/tmp/n29-f43.*`
directory. They ran at `nice -n 10`, never wrote `/cache/achates`, and used no Gradle or `make`.

Files:
- `deep-sets.tsv`: the 63 sets, one row each (set, class, line, note);
- `launch-probe.sh`: the probes, one part per call;
- `launch-probe.out`: their masked output.

The class is the twenty-eighth note's: "a review set that launches RunCatalog, or answers for the CLI, in a form that f2's runner refuses
or does not read".

## 1. The sets the deep tier runs with `--deep`

**The rule.** `scripts/gate.sh`:1136-1139 is review_deep's last loop. For every `tests/fixtures/review/*/run.sh` that contains `--deep`,
it runs `bash "$run" --deep .` from the checkout. Of 87 `run.sh` files, 63 qualify. `deep-sets.tsv` lists them; I checked the list
against the rule.

**How each set was read.**
- Every file of the 63 set directories was searched for: `RunCatalog`, `mutate`, `mutation/`, `catalog.toml`, `scratch/jp`,
  `mutation-*`, `planting`, `gate.sh`, `build/mutation`, and the names of the CLI classes f2 changes.
- Then each `run.sh`, and each tool its `--deep` part runs, was read. Four read-only helpers read 60 sets; I read the three members
  myself.
- Every finding that names a CLI line was checked against the file.

**Changes since `main`.** Of the 63 directories, only M3-T6's differs from `main`: f2's own change to its gate part, where root I
requires rc 2. `scripts/`, `bin/` and the `Makefile` are `main`'s.

| class | sets |
|---|---|
| (a) launches `mutation/RunCatalog.java` | 3: M3-T18, M4-F4, M5-F3a |
| (b) runs `achates mutate` | 0 |
| (c) a stand-in CLI, root or toolchain that a runner or mutate run drives | 0 |
| (d) reads the runner's lines, report, memo or scratch layout | 3: the same three |
| (e) none | 60. Six of them carry a secondary note (section 3): M3-T6, M4, M4-T3b, M4-T6, M5-F4, M5-T2c |

Stand-ins found, none of them the runner's:
- M3-T13a's gate part has a stand-in CLI (`tools/det-pack.sh`, `tools/det-tools.sh`) that drives `scripts/determinism.sh`.
- M5-T10b-port plants a repository that `reads_loaded_once` drives.
- M5-cpubudget's stand-in gate (`tools/limit.sh`:103, :109) has rows named `mutation runner self-test` (`/usr/bin/true`) and
  `mutation analysis` (skipped). `run.sh`:341, 344 and 358-360 judge them by name and form.

## 2. The members (measured)

All three launch the runner the same way:
- from the root, as `java --class-path <one new empty directory> mutation/RunCatalog.java ...`;
- with the inherited environment;
- with no `--source-digest`, `--result-store` or `--toolchains`.

How f2's runner refuses it:
- `RunCatalog.execute` passes `checkLauncherClassPath` (one empty directory) and parses the arguments.
- `checkLaunch()` then fails in `validateLaunch`, because the class path is not `<user.dir>/cp`.
- The run ends with exit 2, `RunCatalog: mutation launch must use its private directory and the source launcher's arguments only`, and
  no scratch.
- The next checks would refuse it too: the environment (`... must be E_L`), the digest, and the store and toolchains.

Measured in part i: the three launches gave exit 2, that one line, and no scratch.

**M3-T18**
- *The launch* (`run.sh`:50): `--check-patches --with-waiting --keep --scratch $tmp/scratch --root $root`, with stdout and stderr merged
  through `tee`.
- *`tools/checkpatches.py`* (:51-53) reads every merged line and the exit.
  - On the refused output it gives 105 FAIL lines: "a line that is no entry's", then each of the 103 entries "no line", then the exit.
  - Launched by table L, f2 prints one stderr line before the entries, `mutation-snapshot<TAB><64 hex>`. The reader FAILs it as "a line
    that is no entry's" (part rd).
  - f2's entry lines have `main`'s form, `%-40s %s (%.0f s)`, and the reader reads them (part rd: `own-off-alias-args ... changed 39`
    and `ir-reader-long-const-wraps-32 ... changed 141` judged clean).
  - `harness()` reads `jp/<id>/dump`.
- *`tools/dumps.py`* (:55) reads `jp/control-lift/dump`, `jp/control-own/dump`, `jp/<id>/dump`, and the listing of `jp/` without
  `control-*`.
- *Deep 3* (:57-59, :68-71) runs `jp/control-own/install/bin/achates` and `jp/own-off-alias-store-*/install/bin/achates`.
- *f2's layout* (measured with `--keep`, part ii):
  - `<scratch>/shared/{tree,cli,fixtures,dump,plants/<component>/{tree,install,dump}}`;
  - `<scratch>/m/<id>/{root,tree,install,dump,store,env}`;
  - `<scratch>/control/{root,env}`;
  - no `jp/`.

**M4-F4**
- *The launch* (`run.sh`:79): the same, with `--only <the 13>`.
  - The set's `java` wrapper (`$tmp/jvm/java`, :50-51) is first on `PATH`, and `JAVA_OPTS` is exported (:39-40).
- *What it reads*:
  - only the runner's exit, which must be 0 (:80);
  - `tools/dumps4.py` (:81) reads `jp/control-own/dump`, `jp/control-emit/dump` and `jp/<id>/dump`.
- Deep 2 (:83-88: `achates check`, `tools/emitrun.py` with `jvm-run` and its own Lake builds) and deep 3 (:90, `tools/power4.py`) do
  not touch the runner.

**M5-F3a**
- *The launch* (`run.sh`:78): the same, with `--only <the 21>`.
- *What it reads*:
  - the runner's exit, which must be 0 (:79);
  - `tools/dumps5.py` and `tools/sawplants5.py` (:80-82) read `jp/control-<component>/dump` and `jp/<id>/dump`;
  - deep 2 (:91-97) runs `$jp/<id>/install/bin/achates diff ... 2>&1` for two entries and greps the anchored summary line.
- Deep 3 (:100, `tools/power5.py`) does not touch the runner.

**What f2's dumps add (measured).** f2's `fixtures dump` adds the seed set's generated parts (`gen/<compiler>/s1/c0000...`, 105 files
in each dump), and `changed` counts them.
- `ir-reader-long-const-wraps-32`: 141 changed parts, 15 of them generated.
- `own-off-alias-args`: 39 changed parts, 0 generated.

Each set's own judge, reading f2's dumps through a symlinked `jp/` view, gives 0 FAIL on these two entries (part rj):
- dumps5's whole irl rule for the first;
- dumps4's own rule for the second.

The 21 entries that M3-T18 pins as not applicable are not measured. If one of them changes a generated part, it would print
`changed n>0`, which the pin does not admit.

## 3. Secondary: `--deep` parts that run a CLI command whose exit or form f2 changes (read)

What f2 changes in these commands:
- `diff` and `evidence` exit 2 on an L2 preparation failure (`main`: 1).
- Lake and Lean lines are forwarded to stderr whenever a package or the library is built.
- `conformance` builds its runner first.
- `fixtures dump` adds a closing record and the generated parts, and uses the store.
- `PipelineFailures` treats an `IOException` as a machine failure.
- `ACHATES_CACHE_BELOW` adds a lower store. No deep step or set sets it.

No set runs `conformance`, `fixtures dump` or `mutation-tool` itself. None of the following changes a pass into a fail:

| set, line | command | what the set reads | can it meet f2's change? |
|---|---|---|---|
| M4 :82 | `evidence --with-waiting` on the ACCEPT fixtures (Lean built) | exit 0; the log is only shown | L2 gives 2, not 1: red either way. The Lake lines are only shown. |
| M4-T6 :151, :157, :175 | `evidence` on root K (monitor only), on the ownership fixtures, and planted through `achates.cli.Main` | exit not read; `grep -F`/`-c` patterns | No. The patterns cannot match a Lake line, and the plants are in `frontend/evidence`, which f2 does not change. |
| M5-F4 :221 | `evidence --cache <empty> --profile deep` | rc 0 and two anchored `grep`s | Red either way on L2. The Lake lines are not matched. |
| M5-T2c :310, :323 | `diff`, `evidence` | exit not read; one totals line; the last `^evidence: ` line | No. |
| M3-T6 :213-218, :229-233, :236-239 | `evidence` on root K (no Lean); `diff`, then `evidence`, on Arith with a private store; ownership `evidence` | rc 0; 8 stored diff files; pattern counts | Red either way on L2. f2 writes no trace without `--mutation-rows` (`MutationHits.trace` returns null), so the 8 files stay 8. |
| M4-T3b :100, :106 | `evidence`, then `diff`, on an empty store | rc 0; anchored lines; the count of lines whose first field is `pass` | Red either way on L2. No Lake line form (`✔/⚠/✖ [n/m]`, `info:`, `warning:`, `error:`, `Build completed`) has `pass` as its first field. |
| M5-F3a :93 (a member) | a kept mutant CLI's `diff` | the anchored summary; exit not read | No. Only its path moves (section 2). |
| M5-T1d-d3 :121, :124, :128 (the gate part, which also runs under `--deep`) | `evidence` on root R | rc 0 or 1 | This is the shape the brief names: a root with no `lean/` but the pin. But all 14 probes and `Fat.java` are REJECT with static-read evidence: no diff unit is made and no Lake build runs, so exit 2 cannot arise. |
| M3-T6 :144 (the gate part) | `evidence` on root I | rc 2 | This is f2's own change to the set; it passes on the branch. |
| M5-deeprow-f1 :184-188 (deep-only) | plants of `frontend/cli`'s `DiffUnits.java`, a file f2 changes | each substitution must change the file and compile | Measured (part du): each of the five changes one line of f2's file and compiles. |

## 4. Everything else that `make deep` or C1's step 3 runs that launches the runner or answers for the CLI

**`tier_deep`** (`scripts/gate.sh`:1257) first runs `GATE_FRESH=1 tier_gate` (:1269).
- *`mutation runner self-test`* (:1178) is `bin/achates mutate --self-test`. MutateCommand launches by table L:
  - `D=/tmp/achates-mutate-launch-*` (0700), `--class-path D/cp D/RunCatalog.java`, cwd `D`, E_L;
  - `--root <checkout> --self-test --result-store <ACHATES_CACHE>`;
  - RunCatalog's `checkLaunch(true)` needs no digest.
  - It is f2's own step; its gate ran it.
- *The review sets' gate form* (`review_begin`): only M5-F3b-f2's check 3 launches the runner. It uses table L (Ц), recorded all ok in
  its README.

**`review_deep`** (:1119):
- *`install_scratch`, `prove_gradle_lock`, `prove-deep-verdict.sh` and `prove_keys`* launch no runner.
- *`gradle_scratch`* runs f2's own CLI tests in a `scratch_make` copy. Their runner launches are model-level, and none takes a review
  set's form. Not run here (no Gradle):
  - `MutateCommandTest` uses a stub runner in a temporary repository;
  - `MutationPathSettingsTest`:79 is a refusal test (`--root is required`);
  - `MutationSelectionTest` reads `CliModel` over the install;
  - `MutationCommandListingTest`, `SnapshotFifoTest`, `MutationKDriverTest` and `MutationKLinesTest` compile and load `mutation/*.java`
    in-process.
- *`reads_prove`* (:1127) and *`review_scratch`* (:1128) run every set's gate form in a copy. Only M5-F3b-f2's launches the runner.
  - Measured (part rp): `reads_prove tests/fixtures/review/M5-F3b-f2/run.sh` gives exit 0, `M5-F3b-f2 review set: all ok`, 151 ok and
    0 FAIL, in 46.5 s wall.
  - Its three runs exited 2, 0 and 2, as Ц5 requires.
- *`reads_loaded_compare`* (the `cli loaded` sets, M4-F4 among them) runs the gate form and no runner.
- *`--deep`* runs the three members.

**After `review_deep`.**
- *The tests and generators*: no deep-tagged test names the runner. `deepTest`, `conformance --profile deep`, `diff --profile deep`,
  `gen-step.sh` and `near-miss` are the product's steps, judged by exit 0.
- *`mutation analysis`* (:1299) is `bin/achates mutate --targets all --tier deep --report build/mutation-deep.md`, through
  MutateCommand's launch (below).

**C1's step 3** (`plan/C1.md`:273-278) is `mutate --check-planting --one-per-path --tier quick`, then `--targets all --tier quick`,
then `--tier deep`. All three go through MutateCommand. They differ only in the runner's arguments (`--report` on the last two).

**Part iii, the first line, from the clone.** `ACHATES_CACHE` was beneath the scratch and `ACHATES_NO_REBUILD=1`.
- RunCatalog's launch, as `/proc` showed it:
  - cwd `<D>`, mode 700;
  - `/opt/java/openjdk/bin/java --class-path <D>/cp <D>/RunCatalog.java --root <clone> --targets all --tier quick --jobs 1
    --check-planting --one-per-path --source-digest 1e3e7f8d... --result-store <scratch>/iii/store --toolchains
    <toolchains-home>/toolchains`;
  - environment names `LANG LC_ALL PATH`.
- That is table L: no JVM option, and `checkInstall` passed.
- Phase A passed: `mutation-snapshot`, then the fixtures build, the base dump and the controls.
- Its first lines, at 190 s, were then stopped:
  - `planting rt-ishl-mask6 (replace-def, runtime)`;
  - `planting rt-ishl-mask6 ok: step=apply/build/suite:smoke status=caught:  (5.6 s)`;
  - `planting ir-break-outer (ir-rewrite, structure)`.
- I recorded the 5.6 s for a replace-def build and did not judge it.

## 5. The probes (`launch-probe.out`)

| part | what | result |
|---|---|---|
| i | the three launches word for word (`deeplaunch2.sh`; it passes `--only lift-icmp-operands-swapped` for M4-F4 and M5-F3a, which does not matter before the launch check) | each: exit 2, the refusal line, no scratch, no store; 7.1 s for three. M3-T18's reader: 105 FAIL. M4-F4 and M5-F3a: no `<scratch>/jp`, so their `FAIL "no ... jp"` |
| ii M3-T18 | table L, `--check-patches --with-waiting --keep`, absent store | stopped at 300 s with only `mutation-snapshot` printed. It had built 4 controls (emit, ir, lift, own) and started its first entry (`m/lift-drop-check-index`). No `jp/`; every path the set reads is absent |
| ii M4-F4 | table L, `--only <13>` | at 180 s: `own-off-alias-args applies, compiles, changed 39 (41 s)`. Controls own and emit. No `jp/` |
| ii M5-F3a | table L, `--only <21>` | at 278 s: `ir-reader-long-const-wraps-32 applies, compiles, changed 141 (10 s)`. Controls ir, lift and own. No `jp/`; `m/<id>/install/bin/achates` present |
| iii | `mutate --check-planting --one-per-path --tier quick` | section 4 |
| rp | `reads_prove` M5-F3b-f2 | all ok, 46.5 s |
| rj | dumps5's irl rule and dumps4's own rule on f2's dumps through a `jp/` view | 0 FAIL each; 15 of 141 and 0 of 39 changed parts generated |
| du | M5-deeprow-f1's five `DiffUnits.java` plants | each changes one line and compiles |
| rd | M3-T18's `checkpatches.py` on part ii's lines | entry lines read; the only FAIL is the `mutation-snapshot` line |

**Cost against the sets' own estimates.**
- *Per entry*: 41 s for an own entry, 10 s for an ir entry, on 4 cores at load 4 to 5.
- *Before the first entry*: 3 to 4.6 min on an empty store. That covers:
  - the snapshot of 34,728 listed files (1.4 GB);
  - a cold fixtures build;
  - the base dump;
  - one control per component.
- *Disk*: a kept scratch is 2.2 GB shared, plus about 195 MB per kept entry. So a whole M3-T18 run (103 entries) would keep about
  22 GB.
- *The sets' estimates*: M3-T18's header says about 5 min per four entries (about 75 s an entry), M4-F4's about 10 min for the whole
  `--deep`, and M5-F3a's about an hour on a loaded host.

## 6. The smallest change to each member

The aim is to bring each member to table L and f2's forms while keeping each of its checks, as Ц did.

**Common to all three.**
- *The real scratch path.* `tmp="$(cd "$(mktemp -d)" && pwd -P)"`, as in Ц's `run.sh`:56. Table L compares the class path with the
  working directory that the JVM reads as a real path.
- *Cleanup.* `trap 'chmod -R u+w "$tmp" 2>/dev/null; rm -rf "$tmp"' EXIT`.
  - f2 makes the kept snapshot read-only: 16,557 directories of mode 555 in one kept scratch.
  - `rm -rf` cannot unlink beneath them; measured: unlink in a 555 directory gives `EACCES`.
  - Without the `chmod`, each `--deep` leaves 2.2 to 22 GB in `/tmp`.
- *The launch.* Table L, built as Ц1 builds it:
  - `D` (0700) beneath `$tmp`;
  - a copy of `$root/mutation/RunCatalog.java`, and `D/cp`;
  - `cd "$D" && env -i PATH=/usr/local/bin:/usr/bin:/bin <LANG and LC_*> "$java_real" --class-path "$D/cp" "$D/RunCatalog.java" --root
    "$root" <the set's arguments> --scratch "$tmp/scratch" --source-digest <sha256 of the copy> --result-store <S> --toolchains <T>`;
  - T is MutateCommand's choice: `$ELAN_HOME/toolchains`, else the toolchain manager's default beneath `$HOME`;
  - S is either MutateCommand's (`${ACHATES_CACHE:-$root/.achates-cache}`: warm, as the CLI's own launch) or Ц's (a new absent path
    beneath `$tmp`: cold, 3 to 4.6 min more). The architect picks.
- *The layout.* A `jp` view keeps every reader's paths:
  `mkdir "$tmp/jp"; for c in "$tmp"/scratch/shared/plants/*; do ln -s "$c" "$tmp/jp/control-${c##*/}"; done; for m in "$tmp"/scratch/m/*; do ln -s "$m" "$tmp/jp/${m##*/}"; done`.
  - Then `jp="$tmp/jp"`. The readers are unchanged, and part rj read f2's dumps through such a view.
  - With `--check-patches`, f2 makes `m/<id>` for java-patch entries only, so the view lists the same ids as `main`'s `jp/`.
- *The words.* The `run.sh` header and the README say table L and f2's layout, and a dated "Read again for f2's launch and runner"
  section holds the record (as Ц6). `reads` does not change: the copy is of `mutation/RunCatalog.java`, which is declared, and the
  store and toolchains are outside the checkout.

**M3-T18.** Its checks, and what each reads:
- Check 1 (both modes): `tools/patches.py` reads the catalog, the patches and the sources; `checkpatches.py --self-test` reads the
  catalog and the pins.
- Deep 1, `checkpatches.py`:
  - every line is an entry's, and each entry appears once;
  - an entry that is not pinned prints `applies, compiles, changed n>0`;
  - a not-applicable pin prints its exact text;
  - the pinned harness error matches its form, and the kept `jp/<id>/dump` holds that line first, with no other internal-failure
    message;
  - the exit is the one the lines give.
- Deep 2, `dumps.py`: the control dumps of lift and own, and four mutants' dumps, against `expected/flipped.tsv` and the later sets'
  changed-lines pins.
- Deep 3: `Attribution.java` through the kept control and own mutants' CLIs (`extract`, `check`), against `expected/attribution.tsv`.

Changes, beyond the common ones:
- *The reader.* f2 adds one stderr line, which the reader must read. Either:
  - `checkpatches.py` accepts exactly one `^mutation-snapshot\t[0-9a-f]{64}$` line before the first entry line, and FAILs on none or
    two, with two new `--self-test` plants (none, two). Every other line keeps today's rule; a `RunCatalog: ...` stop line still FAILs;
  - or `run.sh` splits the streams: stdout (the entry lines) goes to the reader unchanged, and stderr must be exactly that one line.
- *The pins.* `expected/check-patches.tsv` changes only by Ц4's rule. The candidate: a not-applicable pin whose entry changes one of
  the generated parts. Unmeasured; it needs the whole run.

**M4-F4.** Its checks, and what each reads:
- Checks 1 and 2 (both modes) do not touch the runner.
- Deep 1: the runner's exit 0, then dumps4 over the own and emit controls and the 13 mutants, against `expected/caught-by.txt`.
- Deep 2 and deep 3 do not touch the runner.

Changes, beyond the common ones: resolve `java_real="$(readlink -f "$(command -v java)")"` before :50-51 puts `$tmp/jvm/java` first on
`PATH`. After that line, `command -v java` names the wrapper, a script that `readlink -f` leaves as it is, and table L needs the JDK's
`java` by its real path. No reader change: the set reads only the exit and the view.

**M5-F3a.** Its checks, and what each reads:
- Checks 1 and 2 do not touch the runner.
- Deep 1: exit 0, then dumps5 (the ir, lift and own controls and the 21 mutants; caught_by) and sawplants5 (the own control and
  `own-summary-writes-store-readonly`).
- Deep 2: two kept mutant CLIs. Through the view, `$jp/<id>/install/bin/achates` is `m/<id>/install/bin/achates`, which part ii
  measured present.
- Deep 3 does not touch the runner.

Changes: the common ones only. No reader change.

## 7. Commands and durations

Each part ran as `LIMIT=300 timeout 360 nice -n 10 bash docs/notes/m5-mutdeep-f2-n29/f43/launch-probe.sh <clone> <scratch>/probe <part>
[<set>]`, from the worktree, in the foreground. Wall times:

| part | wall | how it ended |
|---|---|---|
| i | 27.2 s | its own end |
| ii M3-T18 | 308.1 s | the script's LIMIT, not the timeout |
| ii M4-F4 | 221.0 s | at its first entry line |
| ii M5-F3a | 288.4 s | at its first entry line |
| iii | 195.7 s | at its first outcome line |
| rp | 46.6 s | its own end |
| rj | 0.8 s | its own end |
| du | 2.5 s | its own end; the first run of du stopped on an unbound variable in the probe and was run again |
| rd | 0.1 s | its own end |

Before the probes:
- `git clone --no-hardlinks -q <worktree> <scratch>/clone; git checkout -q cbad5808` (6.2 s);
- `cp -a` of the worktree's install into the clone;
- an ad hoc first run of `deeplaunch2.sh` on the clone (7.9 s).

Part iii's stop left `/tmp/achates-mutants-<n>` (2.3 GB) and `/tmp/achates-mutate-launch-<n>`. They were removed with python's
`shutil.rmtree`, and the script now does that itself.

Part rj's import of `dumps5.py` wrote an untracked `tests/fixtures/review/M5-F3a/tools/__pycache__/` into the worktree. It was
removed the same way, and the script now writes no bytecode.
