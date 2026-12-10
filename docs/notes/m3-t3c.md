# M3-T3c: the checker in the pipeline

Builder's notes (untrusted code: `frontend/cli`, `frontend/affected`, `scripts/determinism.sh`, `docs/testing.md`).

## What was wired

- `achates check IR.JSON --out M.JSON` (`CheckCommand`): validates the file, runs `OwnChecker.check(bytes)`, writes `Checked.manifestBytes()`.
  Exit 0 written (a rejected method is an entry), 1 invalid document, 2 no manifest (`OwnException`: a name `docs/naming.md` refuses, a limit)
  or an unreadable or unwritable file.
- `achates lean` takes `--manifest` as a required option (picocli's "Missing required option", exit 2). `Manifests.require` checks, before the
  emitter runs: `schema` is `achates-manifest/0.1`; `ir_sha256` is the SHA-256 of the bytes of the IR file as read; the manifest lists the document's
  method ids in the document's order. Exit 2 with "written for another document" otherwise. It does not read any verdict: the emitter takes the
  manifest's per-method facts from M3-T4b (`docs/ownership.md` section 9).
  - Round 2 (review F1): after the emitter has run and before a file is written, `Manifests.requireLeanNames` compares the `lean` member of each
    `ACCEPTED` entry with `Emitted.methods()` (the name the emitter writes); a missing or different member, or an accepted entry the emitter wrote no
    model of, is exit 2 and no module. A `REJECTED` entry is not read.
  - Not done on purpose: `lean` does not re-run the checker and compare bytes. A hand-edited manifest with the right digest, and the right `lean`
    names, is therefore accepted by `lean`; M3-T4b decides whether the emitter should re-derive what it trusts.
- The pipeline runs the checker between the lifter and the emitter:
  - `GoldenIr.extract` (so `fixtures golden`, `fixtures ir`, `fixtures lean`, `diff`, the determinism check and the build of generated code): the
    manifest of the bytes that are written as the golden IR (after a planted `--ir-rewrite`, which is a lifter fault, so the checker judges it);
    a document the checker refuses is the error `manifest-failed`.
  - `DiffUnits.generated` (the seed set): checked per chunk; the manifest text is part of the unit's hash, as it is for a fixture unit (so a manifest
    change is a new key for every diff result of the unit; today the Lean is unchanged by it, from M3-T4b it is not).
  - `PackagePlan.mergedModules`: the pack's document is checked; a pack the checker refuses falls back to its members alone.
- Manifest goldens: `tests/fixtures/expected/manifest/<compiler>/<stem>.manifest.json`, compared, written and removed as stale by `fixtures golden`
  (`[--update]`); `fixtures ir --out` writes each manifest beside its document, so `scripts/determinism.sh`'s `diff -r` covers them.
  532 manifests written: 3,887 accepted and 263 rejected entries, the numbers of M3-T3b's run over the goldens. No IR or Lean golden changed.
- `achates affected`: `frontend/own/`, `CheckCommand` and `Manifests` are generation code; a manifest golden belongs to its fixture.

## Findings

- **Review sets that call `achates lean` without a manifest** (`tests/fixtures/review/**` is the reviewer's, not a builder's path):
  `M2-S1/tools/Live.java` (line 66), `M3-T4a/run.sh` (line 108), `M3-D2spike/run.sh` (line 182). Each needs `achates check IR --out M` first and
  `--manifest M` on the `lean` call. They are red in the gate until the reviewer step of M3-T3c does that.
- First `t0` after this change: the unit hashes of every diff unit changed (the manifest is in them), so `diff --affected --profile smoke` has no
  memoized result and needs several runs to warm up beyond the 60 s; a failed run keeps the per-method results it finished.
