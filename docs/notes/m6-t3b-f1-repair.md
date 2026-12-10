# M6-T3b: F1's class-path-loader patch repair

Date: 2026-10-21. Lane L1 (cores 8,10).

The repair changes only
`mutation/patches/lift-const-d4-loader-defines-classpath.patch`. The catalog
entry, trusted sources, fixtures, review sets and their pins are unchanged.
No gate runs in this step.

## Repair

The previous plant eagerly added `World.analysedClasses()` to N(D)'s closed
definitions map. That excludes `World.Origin.LIBRARY`, including the pinned
Kotlin standard library, so it did not plant the entry's "any class of the
class path" defect.

The repaired plant passes `World` only through the extraction call that reads
N(D). D and its companion still take precedence from the closed definitions
map. When that loader is asked for any other name, it lazily calls
`World.classFile`, defines the returned class-path bytes, and otherwise keeps
the platform-parent delegation/failure. Thus an `ANALYSED` or `LIBRARY` class
is defined exactly when the verifier asks for it; unrelated extraction callers
pass no `World` and keep the product's behavior.

The changed-line shape is one added and one deleted line in
`ExtractedConstants.java`, and 26 added and three deleted lines in
`ConstantExtraction.java`. The changed-lines hash is
`31d873cba5aa94f566cb641c8b4711dc1c9923d73feb34a26192451ab0c72ad2`.

## Checks

- Root-level `git apply --check` of every `mutation/patches/*.patch`: 103
  pass, zero fail.
- `bin/achates mutate --check-planting --tier quick --only
  lift-const-d4-loader-defines-classpath`: pass; snapshot
  `6cb3118595a4330f11f82defe1163b978ce3fb632cbafa1592319383ba4c1337`;
  the entry applies, compiles and changes four results (17.4 s).
- `tests/fixtures/review/M5-F3b/run.sh` alone: pass; Plant6 reports 66
  variants and zero failures, Probes6 reports 423 lines and zero differences
  from `expected/plant.tsv`. This gives both `d4std` rows: `BStd#at(I)I`
  moves from `LIFT CLINIT_SIDE_EFFECT` to `ACCEPT`, and `BStd.T:[I` moves
  from absent to `[I root=0 0:[I[1,2,3]`.
- `tests/fixtures/review/M3-T18/run.sh` alone: its self-test is green (23 of
  23 plants caught), and the set has exactly one expected red: this patch's
  changed-lines hash is `31d873cba5aa`, not the reviewed `aeb088eed6d8`.
  No other patch or check differs.
- Required foreground `./gradlew -q -Pachates.t0=true test
  :frontend:cli:installDist`: pass, exit 0, no output, about 173 s; no
  `MutationNativeTraceTest`/M6-flake3 stop.

## Next

The reviewer reads the repaired transformation against the unchanged catalog
entry and re-pins the changed-lines hash consumed by `review/M3-T18`. Its
existing shape pins already match 1/1 and 26/3. The reviewer then runs the two
sets again; the builder changes no review set or pin.
