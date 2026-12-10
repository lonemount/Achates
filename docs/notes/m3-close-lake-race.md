# M3-close: the unit build that raced the first build of `AchatesExec` (architect, 2026-10-05)

What decision "M3-close" item 2 rests on. The failure is triage's ("Failures under triage" in `git show ccf3e8d6:STATUS.md`; `docs/runs/M3.md`, "M3-genrun"). In run 1 of the generator step, unit `gen/javac/s20261005/c0003`'s `lake build` failed with `no such file or directory: lean/.lake/build/ir/AchatesExec/Java/Bool.c.o.export`. `Funs` and `Funs:c.o` of the unit's own package were built. The worktree's `lean/.lake` had never been built. The run's logs went with `wt/M3-genrun`, so this note reads only the code and Lake's source.

## 1. The CLI already builds the library once, before any unit

`frontend/cli/src/main/java/achates/cli/LeanBuild.java`: `prepare(pkg, leanDir)` calls `library(leanDir)` before `lake build` in the package. `library` runs `lake build AchatesExec` in `lean/`, once per process, under `synchronized (LIBRARIES)`. The generated units call it through `DiffUnits` (lines 151 and 397). So the fix triage suggested ("`Diff` should build `AchatesExec` once before the first unit") is in place for whatever `lake build AchatesExec` builds.

## 2. `lake build AchatesExec` does not build the library's object files

Lake v4.34.1 (`lean/lean-toolchain`), source under `/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/lake/Lake/`:
- `Config/LeanLibConfig.lean` line 88: a `lean_lib`'s `defaultFacets` is `#[LeanLib.leanArtsFacet]`.
- `Build/Facets.lean` lines 249 and 250: `leanArts` is "A Lean library's Lean artifacts (e.g., `olean`, `ilean`, `c`)".
- The object files are other facets: the module's `c.o.export` (line 169) and `o.export` (line 185). The library's `static`, `static.export` (lines 253 and 263) and `shared` fetch them for every module (`Build/Library.lean`: line 89 for the static libraries, line 132 for the shared one).
- `lean/lakefile.toml` gives `AchatesExec` no `defaultFacets`.

So `library` builds `.olean`, `.ilean` and `.c` of `AchatesExec`, and not `.c.o.export`. The package's executable needs those objects when it links, so the package's `lake build` builds them. In a checkout where no package was ever linked, the first units built side by side each build the same `AchatesExec.*:c.o.export`. That fits the message: one build's `clang` output was missing for the other. This is a reading of the code, not a reproduction. The builder's test shows it or rules it out.

## 3. The gate's step has the same shape

`scripts/build-generated.sh`: `lean_build_check` runs `lake build AchatesExec AchatesProof.FixpointCheck` in `lean/`, and `build_packages` then builds the packages four at a time (`xargs -P "$JOBS"`, default 4). Whether a gate in a fresh checkout ever failed this way is not on record.

## 4. What M4's builder could try (not decided here)

- Build the objects in the once-per-process step too, for example `lake build AchatesExec:static.export` or the modules' `c.o.export` facets, and measure what that adds to a warm run.
- Or build the first package alone and then the rest in parallel.

Either way, the test is two units built at once against a copy of `lean/` with no `.lake`.

## 5. M4-T14: what the builder found (2026-10-05)

- **Reproduced, by hand.** A copy of `lean/` with no `.lake`, `lake build AchatesExec` in it, then four one-file packages that `import AchatesExec` built at once with `lake build`: 2 of 6 runs had a package fail with `error: no such file or directory (error code: 2)  file: .../lean/.lake/build/ir/AchatesExec/Java/Conv.c.o.export` after `clang -c -o` of that same file. In each run every package built some of the objects (8 to 11 `AchatesExec...:c.o` lines each), which is the shape section 2 read. So the race is real, and it is intermittent. Section 2's reading holds.
- **The target.** `lake build AchatesExec:static.export` builds every module's `c.o.export` (24 jobs, about 7 s wall on an empty `.lake`, the objects a package would have built anyway). `LeanBuild.library` now builds `AchatesExec` and `AchatesExec:static.export` in the one `lake build`; `scripts/build-generated.sh`'s `lean_build_check` the same, beside `AchatesProof.FixpointCheck`.
- **The test** (`LeanBuildTest`, tag fast, 7.8 s; it was 15.8 s as two tests that each built the library). It builds the library step on a copy of `lean/` with no `.lake`, asserts that the objects exist, then builds four packages at once through `LeanBuild.prepare`. Without the change the first assertion fails deterministically (3 of 3 runs: no `c.o.export` after the library step); the four packages passed 3 of 3 here, because they fail only when their clang runs overlap on one file, so that half guards against a return and does not show the race alone. The script's `--self-test` has a case for the argument list of the runtime step.
- **Cost.** A warm run: `lake build AchatesExec AchatesExec:static.export` 0.15 to 0.22 s against 0.15 to 0.19 s for `lake build AchatesExec`, so nothing measurable (3 runs each). A cold run moves the objects' build from the first packages to the once-per-process step.
