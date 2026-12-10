# M5-T4: final differential seed selection

2026-10-10, builder, branch M5-T4. Main `bf7b6392` merged at `8ab5963a`.

The required foreground `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed after the merge. `git diff main -- STATUS.md` showed only this branch's checkpoint, task claim and gate-diagnostic request; no removed waiting line was restored by the union driver. Both pipeline activations are now present.

`DiffUnits.SEED_SET_FEATURES` selects `Generator.FEATURES_M5`. The entry-selection API enumerates static methods of the owner class separately from the object's constructor and instance methods. Its object branch must include m5 as well as m4, or selecting the extended feature set would silently lose inherited object entries. The incidental owner constructor and initializer remain outside the entry list.

`GeneratedObjectsTest` retains its four-program recipe rotation and now runs it for both m4 and m5 under javac, ECJ and kotlinc. It compares the selected IDs with the generator's complete declared IDs for each owner/object pair, then requires every document entry to be lifted and the ownership manifest to contain no rejection. Thus all eleven added entries are tested without filtering refusals. `M5CompiledTest` retains the ten-program bytecode/JVM check covering all six primitive leaves and all scheduled rotation distances for both widths.

`SeedSetTest` pins m5. `docs/testing.md` section 2 and its gate row, and `docs/generator.md` sections 1, 10 and 12, name the final selection. The differential retains seed 1, 50 programs, chunks of 10, three compilers and the existing input profiles. Generation still uses its complete code/options key; extraction, build and differential still hash their classpath/package/runtime inputs. No key exception, comparison, budget, cap, fixture or trusted path changed.

Acceptance passed: generator Gradle build 25 s (73 ordinary tests plus the compiled-recipe test); strict generation seed 20261009, 50 programs, both languages, 1,403 methods, 105 files, no zero bins (memoized). The focused CLI build passed in 29 s: two seed-selection tests and two generated-acceptance cases, with the latter taking 24.807 s. The single final gate and final T0 are recorded in `docs/runs/M5.md`.

The prior m4 checkpoint and limit-cleanup diagnosis remain historical in `docs/notes/m5-t4-generator.md`, `docs/notes/m5-t4-gate-limit.md` and the earlier run record. This continuation changes only builder paths; no trusted review request or affected deep is required. The 9,999-program scale run is not a task check and was not run.
