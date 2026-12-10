# M6-T1c — extraction-key companion

Builder, 2026-10-21, lane S1 (cores 12–15). This is the authorized untrusted
companion to the trusted lifter change. It implements R12's rule that every
input of a memoized step is in its content key; the full planted proof remains
the next lane-T step.

## Gap and change

The lifter now executes `achates.kotlin.MetadataFacts`. That reader in turn
executes `kotlin.metadata.jvm.KotlinClassMetadata` and reads the annotation
model from the Kotlin runtime. None of those three code sources was named by
`ExtractionMemo.CODE_ANCHORS`, so a later reader- or library-only change could
reuse an extraction made by old code. The prepared patch in
`docs/notes/m6-t1c-key-anchors.patch` adds exactly those anchors; no unrelated
hunk was applied.

`Affected.GENERATION` also lacked `frontend/kotlin/`. Such a change could
therefore select no generated or fixture product even though the extraction
key moved. The prepared patch adds that prefix and nothing else.

`ExtractionMemoTest` pins the complete ordered anchor list and resolves every
anchor to a code location. Its existing byte plant then checks each distinct
location moves the identity. `AffectedTest` models the Kotlin module and its
real dependency direction, then checks a reader change is a generation change
and selects Kotlin plus lift, emit and CLI.

The exact lists in `docs/testing.md` and `docs/notes/t0-cost.md` now name the
reader and both libraries. `scripts/gate.sh --self-test` is the standalone
self-test that covers `--prove-keys`' report readers and hashes every helper in
the proof block; `--prove-keys` itself is deliberately left for lane T, as R12
requires.

## Validation

- `./gradlew -q -Pachates.t0=true :frontend:affected:test
  :frontend:cli:test`: exit 0; affected 53 tests and CLI 535 tests, zero
  failures or errors. The first run found only the scratch repository's old
  all-modules expectation after the Kotlin module was added to that model; the
  complete list was updated, and the unchanged command then passed.
- `scripts/gate.sh --self-test`: every `--prove-keys` self-test assertion
  passed, including the report readers, stale-result checks, affected-name
  checks, and the K6 proof-block hash over every helper. The full self-test
  later exited 1 on its two CPU-mask assertions because it asks `taskset` for
  an unavailable CPU (`Invalid argument`); this container's allowed list is
  12–15. That unrelated lane-specific result was not hidden or worked around.
- Required foreground root run before the first commit:
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0; no
  `MutationNativeTraceTest` stop.

The full `scripts/gate.sh --prove-keys` command and the gate do not run on this
lane. R12 and the planned gate remain lane T's next checks.
