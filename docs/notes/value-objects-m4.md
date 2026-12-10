# Objects in the value format (M4-T15a)

Written by the builder on 2026-10-06 (branch `M4-T15a`) for decision "M4-T15a" in `docs/decisions.md`. The text is `docs/value-format.md` section 5; this note says what was inspected and what the build ran into.

## 1. What was read

- `docs/ir-spec.md` 2.6 (the class record: `name`, `kind`, `super`, `fields` with `name` and descriptor `type`) and section 1 (object types `L<class>;`, no array of objects), for what a class table holds.
- `docs/fixture-format.md` 9.1 and `docs/promise/same-behavior.md` 2 and 3.4, for the constructor's result and for the equality of objects; `docs/promise/soundness.md` section 7 and `assumptions.md` section 5, which already say that the value format writes no class (so section 5 writes none).
- `frontend/value` as M3-T16a left it, and its consumers.

## 2. What the build found

- **A sealed interface that grows breaks every exhaustive `switch` over it.** `ValueType` and `Datum` are sealed. Their consumers in `frontend/conformance` and `frontend/jvmrun` (builder paths) got a case that ends the run with an error naming M4-T15b. `frontend/emit/src/test/java/achates/emit/ArrayHarness.java` has three more (`javaClass`, `toJava`, `fromJava`) and is a trusted path, so the builder cannot change it; `make t0` compiles it. No other consumer fails to compile (`./gradlew compileJava compileTestJava`).
- **The fix is three `default` branches**, which compile before and after the change. The builder-trusted session committed them first at `b1a38404`; the builder continuation applied the saved codec patch after merging main at `96ec83dd`, then deleted both patch files.
- **The change of `frontend/value` makes every method affected** (`achates diff --affected`: 8,169 of 8,169 in the original run), because the JVM runner reads the codec. Before M4-t0cost, the fully memoized smoke step still exceeded T0's remaining budget under host load 12 to 25. M4-t0cost now keeps extractions and hashes each distinct big-file content once per process (`docs/notes/t0-cost.md`); the continuation's checks and timings are in `docs/runs/M4.md`.

## 3. Checks

`./gradlew :frontend:value:test`: 46 tests, among them `ObjectCodecTest` (round trips, the table, the writer's depth, the errors with their paths, 500 random trees) and the 66 vectors of `tests/values/achates-value-0.1-m4.ndjson` through `VectorTest`.
