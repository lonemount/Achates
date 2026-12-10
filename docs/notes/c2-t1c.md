# C2-T1c: generated packages in `tv` and `sem-diff`

Builder, 2026-11-16 to 2026-11-17, branch `C2-T1c`, lane S1 (cores 12 to 15), 16 GB. The lane-T `make gate` is deliberately left to the task's later gate session. No cost was measured; it did not decide quality or coverage.

## The row

`scripts/gen-step.sh` records its seed, count and chunk. Each generated differential package now carries three exact artifacts beside its Lean sources:

- `.achates-generated-unit`: unit/compiler, the compared method ids and their input ranges, document-method count and largest recursive SCC;
- `.achates-ir.json`: the exact IR used to emit the package;
- `.achates-manifest.json`: the exact manifest used by the comparison and validation check.

The reload path does not generate, compile or lift again. It verifies the IR/manifest pair, reconstructs the compiler's complete entry list from the run's `gen-manifest.json`, rejects an omitted/reordered method, checks that every compared entry is accepted, and recomputes both capacity fields. Hidden `diff` inputs select one artifact or every artifact under a run; they require `--sem --method all --no-fixtures --generated 0` and reject affected mode.

The deep row is exactly `generated programs: tv and sem-diff (the generator step's programs)`, immediately after near-miss. It runs in the whole route and only in the affected route that ran the generator. `DEEP_GENERATOR=later` skips both generator and this row as `LATER`; otherwise an affected route that omitted the generator skips it as `AFFECTED`.

The row builds and replays the two Lean libraries once. A worker then builds `Types Consts Funs Ir Tv`, runs `tv-check.sh` with that package's exact IR and manifest, lists statements, runs the axiom and proof-statement audits, and runs exact-artifact `diff --sem --profile quick`. A memo is installed only after every phase passes and the library digest is unchanged. The key holds the package inputs, compiler class tree, both Lean libraries, tools, comparison code and tool versions. A failed unit has no memo; SIGINT/SIGTERM stops the worker process group but leaves earlier pass memos. The final output has `tv-build`'s package/method/theorem/failure/uncovered tables and the ordinary semantic-diff summary.

## Acceptance run and classification

The command named by the task was:

```text
bash scripts/gen-step.sh --count 50 --seed 20261116
bash scripts/generated-tv-sem.sh
```

The generator step exited 0: six packages, 8,639/8,639 methods passing, 1,734,978 rows, zero mismatches, timeouts, crashes, errors or stopped batches. The row's semantic comparison of the saved artifacts produced the same counts and exited cleanly; the row itself exited 1 because `tv` failed in all six packages.

| Package | Document methods | Phase | Classification |
|---|---:|---|---|
| `gen/ecj/s20261116/c0000` | 1,511 | `lake build Types Consts Funs Ir Tv` | validation-automation capacity |
| `gen/ecj/s20261116/c0001` | 1,502 | same | validation-automation capacity |
| `gen/javac/s20261116/c0000` | 1,511 | same | validation-automation capacity |
| `gen/javac/s20261116/c0001` | 1,502 | same | validation-automation capacity |
| `gen/kotlinc/s20261116/c0000` | 1,561 | same | validation-automation capacity |
| `gen/kotlinc/s20261116/c0001` | 1,552 | same | validation-automation capacity |

Every package log reports deterministic `timeout at whnf`, maximum heartbeats 200,000; Lake stops after the unchanged 100-error cap. No failure is memoized. This is the capacity item planned by C2-T1c, not a Java/IR semantic discrepancy; owner: builder-trusted if the operator wants capacity restored. No limit, count, chunk, timeout or comparison changed.

## Count-9,999 capacity

The capacity-only command generated the deterministic source and manifest, not the long differential:

```text
bin/achates gen --seed 20261116 --count 9999 --lang both --features m6 --strict --out build/C2-T1c-capacity/s20261116-n9999
```

It exited 0 with 581,949 methods, 20,003 files and no zero histogram bin. For each of the 400 chunks, the exact document size is the compiler-selected manifest entries plus the fixed closure documented in `docs/generator.md` section 14: three methods per Java program, four per Kotlin program. The maxima are 1,519 for javac/ECJ and 1,569 for kotlinc, both at `c0008`. Generated source contains 1,708 programs with `pa`/`pb`; the emitted pair calls each other, so the maximum recursive SCC is 2. Section 7.1's only recursive templates are direct recursion and this mutual pair. The later count-9,999 deep row also emits and reports these fields from every lifted IR document.

## Tests and impact

- `bash scripts/generated-tv-sem.sh --self-test`: pass memo installed and reused, failure retried, stopped run retains its earlier pass.
- `bash scripts/gen-step.sh --self-test` and `bash -n scripts/gate.sh scripts/gen-step.sh scripts/generated-tv-sem.sh`: pass.
- `GeneratedDumpTest`: pass, including exact reload and refusal of a changed capacity field.
- `./gradlew :frontend:cli:test -x :frontend:cli:gateTest`: pass.
- `bash scripts/gate.sh --self-test`: every C2-T1c assertion passes (row name/order, whole and affected routes, `LATER`/`AFFECTED`, invalid setting, per-unit memo/failure/stop). The complete self-test exits 1 on two unchanged `proofs.sh` exact-diagnostic assertions for `run_cmd` and string interpolation; in both cases its adjacent checks show refusal before build and no elaboration. Neither file nor route is in this diff.

Impact command:

```text
rg -l 'tier_deep|gen-step|tv-build|diff --sem' tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools
```

It selected `M12-S7`, `M12-T6a`, `M12-T7c`, `M12-T7e`, `M12-T7g`, `M3-T13a` and `M6-S1-f4`. All seven `run.sh .` commands passed. Every set with `--deep` also passed: all except `M12-T6a`.

