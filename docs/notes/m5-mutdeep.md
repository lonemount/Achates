# M5-mutdeep: the evidence for decision "M5-mutdeep"

Architect, 2026-10-10, branch `M5-mutdeep` from `main` at `7880c1b4`. The code was read on `main` at `7880c1b4`. The record was read on branch `M5-T1d` at `ead80a23` and in its log. The measurements in section 4 ran in this worktree's container: 2 CPUs (`cpu.max = 200000 100000`), and the host's 1-minute load is given with each. This note holds what the decision's items rest on, with line numbers, so that the builders of M5-mutdeep-f1 and f2 start from it.

## 1. What the step did in M5-T1d's affected deep

The record: `git show M5-T1d:docs/notes/m5-t1d-affected-deep.md`. The log: `wt/M5-T1d/build/m5-t1d-affected-deep-20261010/deep.log`, read in place and not copied.
- Lines 7833 to 7837 of the log:
  ```
  == mutation analysis
  0 of 151 entries come from the memo, 151 to run
  timeout after 1800 s: .../bin/achates conformance --root /tmp/achates-mutants-.../control --cases .../conformance/cases --cache /tmp/achates-mutants-.../cache --ops all --profile deep --jobs 1 --mutation-rows
  the unmutated copy fails the conformance suite: it proves nothing, stopping
  RunCatalog: unmutated control failed: conformance
  ```
- The row: `mutation analysis FAILED (2) 1810.7 s, 1876.8 CPU s`. Every other step of the tier passed. The near-miss passed (seed 1791630525). `conformance --profile deep --affected` was `ok` in 1.4 s, with 0 of 125 operations selected. The generator at scale was NOT RUN, by the task's exclusion.
- Before the limit, the control's JVM had 1,663 s elapsed and 21 min 27 s of CPU. A snapshot of its scratch store held **46 stored PASS results of 125**, all six `jdk_arraycopy_*` among them. No mutant ran, and no report was written.
- Resources: 4 CPUs, CPU weight 532, 10 GiB. The host was kept free of other long runs and merge gates. Sampled 1-minute load 6.08 to 29.36 over the whole tier (`host-load.log`), 10.3 to 16.3 while the step ran (11:10 to 11:40 UTC).

## 2. The code: why the control recomputes, and its limits

`mutation/RunCatalog.java` at `7880c1b4`:
- `execute`, lines 240 to 277. The verdict memo is read first ("0 of 151 entries come from the memo"). Then `fixtures build` runs if a differential or java-patch control is needed (line 267, limit 1800 s). Then `control(...)` runs before any mutant's future is made (lines 276 and 281 onwards).
- `control`, lines 715 to 790. Its kinds are a `TreeSet`, so `conformance` runs before `diff:<profile>`, `jp:…` and `proofs`. `copyLean(dir)` copies `lean/` with its build, and `tests/values` (lines 921 to 933). The kinds run as follows:
  - `conformance`: `conformance(dir, "all", profile, 1)`, line 746. The profile is `deep` at `--tier deep`, else `quick`;
  - `diff:<profile>`: `diff(dir, profile, 1)`, line 772;
  - `jp:<component>:<suite>`: `patchControlRun`, lines 1332 to 1336, which calls `patchSuite(…, 1, false)`. That is the whole suite, with no stop.
  
  A control that does not exit 0 stops the run: "the unmutated copy fails the … suite: it proves nothing, stopping" (lines 778 to 782).
- **Every command gets a scratch store:**
  - `conformance(…)`, lines 874 to 877: `--cache <scratch>/cache`;
  - `diff(…)`, lines 806 to 831: `--cache <scratch>/cache`. Its comment, line 801, gives the reason: "the memo store is the scratch one, so a mutant's results never meet the checkout's";
  - `patchSuite`, lines 1127 to 1139: `--cache <scratch>/jp-cache`. Its comment, line 1125: "the results are keyed by the Lean, the manifest and the inputs of a unit, so a result a mutant reads is one it would compute". So java-patch mutants already read the results that the control computed, under the same keys.
- **The limits.** `run(cwd, cmd, env, timeoutSeconds)`, lines 2553 to 2575, waits `timeoutSeconds` from the command's start (`p.waitFor`). It then kills the process tree and returns exit 124 with `timeout after <n> s: <command>`. The constants are:
  - 1800 s: conformance (line 877), `fixtures build` (line 267), `fixtures dump` (line 1177), a proof module's build (line 796);
  - 3600 s: a differential (line 830) and a java-patch suite (line 1139);
  - 900 s: a mutant's `lake build` (line 591);
  - 300 and 60 s: `cp` (lines 923 and 929);
  - 600 s: `achates --version` (line 237).

  A mutant's command that ends at its limit is a harness error (lines 604 to 605, 612 to 613, and the differential's after line 622), never a catch. A mutant's build that ends at its limit is "does not compile" (lines 592 to 593).
- **The tiers.** `suitesOf`, lines 473 to 483: at `--tier deep`, every `diff:smoke` or `diff:quick` token becomes one `diff:deep`. `conformanceProfiles()`, line 486, gives `deep` alone at `--tier deep`.
- **The verdict key** holds the whole code. `CODE_ROOTS`, line 1403: `frontend`, `generator`, `lean`, `conformance`, `tests`, `bin`, `build-logic`, `gradle`, `scripts`, `docs/promise`, the root build files, `versions.toml` and `mutation/RunCatalog.java`. So any change under these roots runs every entry again.
- **A crash is a catch.** In `one`, lines 601 to 602, conformance exit 1 is `caught`. `achates conformance` exits 1 for any operation that does not pass (`ConformanceCommand.report`, line 207: `return ok ? 0 : 1`): a row whose model process dies, a timeout, or an operation that ends in an error, such as a model that cannot be run. `MutationRows.detection` (`frontend/cli/.../MutationRows.java`) labels it `error`, not `oracle`. So a copy or root that is broken in a way that makes the model crash, or fail to run, would count every runtime mutant as caught by an error. The control on the copy is what rules that out today.

`frontend/conformance/src/main/java/achates/conformance/Harness.java` at `7880c1b4`, `runOperation`:
- lines 183 to 188: the rows are generated (`Rows.of`) and hashed **before** the key is made;
- lines 189 to 191: the key is the operation, the case file's bytes, the rows' hash, the profile, the seed, the JDK's `release` file, the toolchain with `lake --version`, `leanSources`, and the harness's code;
- `Hashes.leanSources` (`Hashes.java`, lines 23 to 40) is `RuntimeKey.of(lean/)` and every `lean/Conformance/*.lean`, by path relative to `lean/`. No absolute path enters the key;
- line 199: a result is stored only when it has no timeout, no crash and no error.

So a copy of `lean/` has the checkout's keys, and a read at a profile still costs the generation of that profile's rows.

`scripts/gate.sh` at `7880c1b4`: line 1183 (the affected route) and line 1197 (the whole route) both run `bin/achates mutate --targets all --tier deep --report build/mutation-deep.md`. In the affected route, the step follows the near-miss. In the whole route, it follows the deep conformance, the deep differential, the generator at scale and the near-miss. `docs/testing.md` line 261 says "(also in affected deep; no mutation-analysis step is skipped)". `docs/mutation.md` line 16 says "`make deep`, including affected deep, runs every catalog entry at deep". Before M5-T5, both routes had the row `mutation analysis skipped (M5)` (the shared deep's table, `docs/runs/M5.md`).

## 3. What the deep control would cost at M5's scale, from the records

- **Deep conformance, all 125 entries:**
  - `docs/notes/m5-t1c-shared-deep.md`: 12,896,947 rows, 2,508.9 s wall and 3,391.7 CPU s at four workers;
  - the shared rerun (`docs/runs/M5.md`, its table): 710.1 s wall and 2,316.5 CPU s, again 125 entries at four workers.
  
  At `--jobs 1`, M5-T1d's control stored 46 of 125 in 1,800 s. In proportion that is about 4,900 s for the 125. Operations differ, so this is an estimate, not a measurement.
- **The deep differential, all 11,509 methods:** the shared rerun's `diff --profile deep --affected` covered every method, since the runtime had changed since its base. It took 3,827.6 s wall and 10,330.2 CPU s at the default jobs. A control at `--jobs 1` runs that work in one worker, against a 3,600 s limit. The java-patch controls run it again, in the second scratch store (`jp-cache`).
- **M4-T9a's quick run** (`docs/runs/M4.md`, lines 5085 and 5151): 130 entries took about 1 h 41 min at `--jobs 2`. Its control line reads:
  - `--ops all --profile quick`: 3,008,279 rows;
  - `achates diff --method all --profile quick` and `--profile smoke`: each "0 memoized", run twice, once in `cache` and once in `jp-cache`;
  - the java-patch controls of `lift` and `own`: 11,414 memoized, read from `jp-cache`.

  That is work the gate had just kept.
- **Mutants at deep.** Two runtime entries name a differential, so at `--tier deep` they run `diff:deep` over every method with a changed runtime. Every key misses there. An entry that survives, or is caught late, runs about the whole deep differential in one worker, against 3,600 s. 47 entries run `diff:deep` in all: 37 java patches (the 38th names `evidence:all` alone), 8 rewrites and those 2. The other 104 run one operation's deep conformance, proofs, or evidence. The catalog at `7880c1b4` has 151 entries: 105 `replace-def` (runtime), 38 `java-patch` (own 22, ir 6, lift 6, emit 4), 6 `ir-rewrite` (structure) and 2 `lean-rewrite` (emit).

So `--tier deep` cannot complete as built on any host. The conformance control needs more than 1,800 s at one worker. Its next control, the differential, needs more than 3,600 s. A late catch or a survivor among the 47 differential entries ends as a harness error. No run reached this before M5-T1d's.

## 4. Measurements in this session

Tree: this worktree at `7880c1b4` plus the claim commit. The CLI was installed by the claim's `make t0`, and `lake build AchatesExec conformance` took 7.7 s wall. A copy was made as `copyLean` makes it: `cp -a lean /tmp/mutdeep-m/control/lean` (130 MB) and `cp -a tests/values …/control/tests/values`. Every command below ran in the foreground, except (d). `ACHATES_NO_REBUILD=1`. The cases are this worktree's `conformance/cases`.

| | Command (on the copy: `--root /tmp/mutdeep-m/control --jobs 1 --mutation-rows`) | Store | Result | Wall | CPU (user + sys) | Load at start |
|---|---|---|---|---:|---:|---:|
| (a) | `conformance --ops all --profile quick`: the control's exact command at `--tier quick` | empty (`/tmp/mutdeep-m/cache`) | 125 ops pass, 3,119,509 rows, 0 memoized | 158.4 s | 188.3 + 36.0 s | 2.46 |
| (b) | the same | the shared store (`/cache/achates`) | 125 ops pass, 3,119,509 rows, **125 memoized** | **4.8 s** | 8.1 + 0.4 s | 6.06 |
| (c) | `conformance --ops iadd,ishl,jdk_arraycopy_b --profile deep` | the shared store | 3 pass (169,714, 121,123 and 107,535 rows), **3 memoized** | 32.8 s | 32.6 + 0.3 s | 6.11 |
| (d) | `conformance --ops all --profile deep`: the control's exact command at `--tier deep` (background; nothing else of this session ran beside it) | the shared store | 125 ops pass, 12,896,947 rows, **125 memoized**, 0 failed | **2,588.7 s** | 1,980.1 + 6.0 s | 5.49 |

(a) and (b) print the same operations, results, row counts, mismatch and timeout counts. Their 125 `mutation-result` lines (`--mutation-rows`, on standard error) are byte for byte equal. So the control's keys on a copy are the checkout's, and a read gives the result that the computation gives.

In (c) and (d), no model or JVM process ran. The command's JVM had no child process at any sample, and two thread snapshots (at about 30 and 42 minutes) showed the working thread in `ArrayList.indexOf` under `Rows.randomGeneral` (`Rows.java`, line 142), called from `Harness.runOperation` (line 184). So the time is the generation and hashing of the deep rows for the keys (`Harness.java`, lines 183 to 188). Each random array is looked up in its operand's pool by a scan, which is quadratic in an operation's rows. Triage named it at the shared deep's timeout classification ("Runner slowness of itself", `docs/runs/M5.md`).

**So a read of the 125 deep results at one worker takes 2,588.7 s, longer than the 1,800 s limit, with every result already kept.** The 1-minute load was 5.49 at the start, 13 to 27 during the run (other sessions), and 2.86 at the end. The container had 2 CPUs.

The shared store is `$ACHATES_CACHE = /cache/achates`, which every worktree's container mounts. The quick results in it were made by the gates on this runtime. The deep results were made by the last full deep conformance on it. That is the shared rerun on `087f380e`: 125 entries pass, zero timeouts. `git diff --stat 087f380e main -- lean conformance frontend/conformance versions.toml gradle` is empty, and `087f380e` is an ancestor of `main`.

## 5. The two tasks' trees and the control's inputs

- `git merge-base main M5-T1d` and `git merge-base main M5-T2c` are both `7880c1b4`. The heads are `ead80a23` and `431200ab`.
- `git diff --stat main...M5-T1d -- lean conformance frontend/conformance frontend/verify versions.toml gradle`: empty.
- `git diff --stat main...M5-T2c -- lean conformance frontend/conformance frontend/verify versions.toml gradle`: empty. The branch changes five files under `mutation/patches/` (the ownership patches, rebased on its `frontend/own`). `CODE_ROOTS` does not hold them, and the verdict key holds a patch's bytes for its own entry only.

So on both trees, the conformance control's result at any profile is `main`'s. On `main`, deep conformance passes 125 of 125 (section 4).
