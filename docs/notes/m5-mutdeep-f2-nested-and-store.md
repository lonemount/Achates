# M5-mutdeep-f2: the nested traces, the store, and T1's other reads (architect, 2026-10-14)

Evidence for `plan/M5-tasks.md`, the consolidated section's "Amended 2026-10-14 (fourth)" (J0 to J10), and for the decision "M5-mutdeep-f2, step 1, the nested traces, the store and T1's other reads". It answers the builder's two stops at `c9d54118` (`STATUS.md`, "Needs a human", 2026-10-14).

All the data is the builder's T1 record, committed under `docs/notes/m5-mutdeep-f2-domain-data/`: `stage14-T1-opens.tsv.gz` (the raw trace) and `stage14-T1-final-classification.log.gz` (T's rows). The architect added no trace, Gradle run or gate. There were two kinds of probe of seconds beneath `build/`: the cost probe (section 4) and one `fixtures lint` reading (section 3).

## 1. The sweep: every red row has a class

`classify.py` (in `m5-mutdeep-f2-r4a/`) reads only the two files above and prints `classify.out`. It masks the toolchain's home (`$ELAN_HOME`) as `<toolchain-home>` and the worktree as `<checkout>`. Run it from the worktree's root:

```
python3 -B docs/notes/m5-mutdeep-f2-r4a/classify.py
```

It exits 0: all 10,030 red rows fall in one class of J4, and none is left over.

| class (J4) | rows |
|---|---|
| Q1: beneath `mutation/`, `conformance/cases/` or the install (bound by R1) | 4,420 |
| the real store | 2,528 |
| Q4: a directory opened (1,286 in the checkout, 35 outside) | 1,321 |
| Q3: an `O_PATH` handle | 1,055 |
| Q7: exec probes along PATH outside the checkout | 292 |
| Q8: exec probes along PATH in the checkout's `bin/` | 164 |
| Q7: the toolchain's home (its proxies 36, `settings.toml` 36, `known-projects` 44, its other toolchains 38) | 154 |
| Q5: a checkout file beyond the key | 41 |
| Q7: HOME's git configuration | 33 |
| Q2: a test resource at its source path | 19 |
| Q8: a relative probe against the working directory | 2 |
| T1's plant | 1 |

## 2. Nested traces

- The kernel lets a process have only one tracer. Under T, every descendant of the Gradle worker is traced by T's tracer, so the inner helper's `PTRACE_TRACEME` returns `EPERM`. T1's log shows this (`stage14-T1-gradle.log`).
- A seccomp filter is inherited across fork and kept across exec, and `PTRACE_O_TRACEFORK`, `VFORK` and `CLONE` attach every new process to the same tracer. So an owner above already sees every open of the check's processes. This is why delegation (J1 (a)) needs no second filter and leaves no gap.
- In owner mode, today's helper starts untraced: it loads its own classes, then asks to be traced, installs the filter and execs the check's command. So an owner's record starts at that exec. A delegated record must start at the same exec (J1, D3), or else it would also hold the helper's own start-up opens (the JDK and the helper's class path), which an owner's record never has.
- Today's record has no end row. An owner knows its trace is complete when no traced process is left. A delegating tracer cannot see that, so D4 gives both modes an end row.

## 3. Who reads beyond the key

### The real store

- All 2,528 opens are made by the fast task's JVM (`Gradle Test Executor 2`): 2,431 under `compile/`, 83 under `extract/` and 14 top-level entries, on 910 distinct paths. None is made in `gateTest`, and none by a child process.
- The call paths, from the code (file and line in J3's table): the in-process commands `fixtures build`, `fixtures golden`, `gen`, `fixtures dump`, `affected` and `diff`, each run with no `--cache`. They take the store root from `ACHATES_CACHE`, through `MemoCache.fromEnvironment` (`frontend/verify`) or `CommandStore.create` (the CLI). `--root` moves the store only when the variable is unset (`MemoCache.java`:33 to 35).
- `ops/image/Dockerfile` sets `ACHATES_CACHE=/cache/achates`, and no build script sets or removes it for a test JVM. The only `environment(...)` lines for tests in build scripts are `ACHATES_DEEP_RECORD` and `ACHATES_CATCH_SOURCES`.
- On `main`:
  - `fixtures build` and `fixtures golden` already took the root from the environment.
  - `fixtures dump`'s store use (`6ad82d4f`) and its generated set (`39fbc689`) are new with f2. So `FixturesCommandTest`'s two dump tests, unchanged from `main`, read nothing from the store on `main`, and most of the store reads on this branch.
  - The share from `fixtures dump` is estimated from the counts, not attributed row by row: 50 programs, each compiled by javac, ecj and kotlinc, gives about 150 compile entries of the 206.
- No CLI test asserts on what the store holds. `GenCommandTest`'s "(memoized)" (`:55`) holds because the same test writes the entry first.

### The checkout beyond the key (`main`'s tests)

- **`CommandLoadingTest`** (fast) runs, among its argument vectors, `fixtures lint -- --help` with no `--root`, once eagerly and once lazily.
  - `fixtures lint` takes its root from the working directory. `FixtureSet.load` walks every fixture directory (`Files.walk`) before it filters by the paths given. So the walk lists the whole tree even though the filter `--help` matches nothing.
  - Probe: from a directory beneath the worktree's `build/`, `bin/achates fixtures lint -- --help` printed `0 fixture file(s), 0 valid, 0 error(s), milestone M5`, with the milestone read from the checkout's `STATUS.md`. `-- fixtures lint` and `fixtures -- lint --help` stop at picocli.
  - T1's rows match this: 1,094 directory opens beneath `tests/fixtures/` and 4 reads of `STATUS.md`, all in the fast task's JVM.
- **`LeanBuildTest`** (gate) has a helper, `freshLean`, that copies every file of `lean/` except its build directory. That reads `AchatesProof/`, `AchatesProof.lean` and `Spikes/` (37 rows), which `main`'s build file does not declare.
- The gate's left-out list (`gradle_left_out`, from a sourced `scripts/gate.sh`) holds `tests/fixtures/CATALOG.md`. So declaring `tests/fixtures/` whole would make G2 red, and a stand-in is the route (J6). It holds nothing under `bin/`.

### The domain's listings

- `NativeDomain` and `DomainProbe` list `/`, `/home/`, the directories above the main checkout, the worktree's root and its `build/`. They then open each entry with `O_PATH`, to make the domain's rules: 1,055 handles, including five on the main checkout's `.git`.
- The cause is that the module tests' roots lie beneath the worktree's `build/` (`build/domain-module-*`), so every ancestor of a denied path is listed (J7).

### The environment

- The container's PATH begins with the worktree's `bin/`. During the builder's session it also began with that harness's own temporary directory. So a child started by name probes those directories first: refused `execve`s of `bin/git`, `bin/sh`, `bin/bash` and the Lean build tool's name in `bin/`.
- The toolchain's proxies resolve the pin through their home's `settings.toml` and `known-projects`, which they also write.
- `git add -A` in `AffectedCommandTest`'s private repository probes `~/.config/git/attributes`.
- The in-process Kotlin compiler probes `some/non/existent/path/early-access-registry.txt` against the working directory, `frontend/cli/`.
- Child JVMs (`achates.jvmrun.WorkerMain`, `achates.cli.Main`, `achates.conformance.JvmBatch`, `GeneratedMemoryTest`'s child) open their working directory, `frontend/cli/`. The trace cannot tell whether they list it (J5).

## 4. The cost of a private store (probe)

- **Method.** A root like `FixturesCommandTest`'s (its `STATUS.md` and its one fixture, `spec/Arith.java`), beneath `build/arch-f2-4/dump/`. `ACHATES_CACHE` named a new empty directory. The install's `bin/achates` ran each command as its own process, with `nice -n 10` and a 90 s limit. CPU was taken from the children's rusage.
- **Host.** NEW, 4 cores, 1-minute load about 0.4 before and 2.5 after.

| command, empty store | exit | wall | CPU |
|---|---|---|---|
| `fixtures build --root R --out R/build/fixtures` | 0 | 0.7 s | (not measured) |
| `fixtures dump --root R --built … --out …` (first) | 0 | 33.8 s | (not measured) |
| `fixtures dump` again, a second new empty store | 0 | 32.7 s | 109.1 s (107.4 user, 1.8 system) |

- The dump's closing line was `mutation-close	fixtures dump	dumped	0	16	16	0	0`: one fixture unit and 15 generated units (5 chunks × 3 compilers). The first store held 137 entries in `compile/`, `extract/` and one top-level fan-out directory, 8.0 MB in all.
- On record, warm against the real store, the test that runs two dumps takes 1.4 s (`TEST-achates.cli.FixturesCommandTest.xml`, 2026-10-14T00:10).

## 5. Other modules (I8)

- One test of another module reaches the real store: `frontend/structure`'s `FixtureTreeTest` (`@Tag("deep")`). It reads the root with its own `System.getenv("ACHATES_CACHE")` (`:297`) and builds into it the compile memo of about 400 variants (`FixtureBuild` and `CompileCache`).
- Every other module's tests that make a store make it beneath `@TempDir`.
- `frontend/cli`'s `ExtractionMemoTreeTest` (deep) reads the checkout's `build/fixtures`.
- None of these is in T's run (`test` and `gateTest`).
