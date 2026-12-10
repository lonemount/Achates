# M8-T5u — witness bindings over verified declarations

Base: `8110adfb8` (`Merge M8-T5s`), checked on the first-parent history.
Scope: decision "M8-T5b", round 10, items 97, 98 (i), 99 and 104, and
`M8-T5:plan/M8-tasks.md`, M8-T5u. The round-10 section of
`M8-T5:docs/notes/m8-t5b-binding.md` supplies the design.

Inspected Lean v4.34.1's installed source before implementing module lookup:
`src/lean/Lean/Environment.lean`, `EnvironmentHeader.moduleNames` (lines
178–183), `Environment.mainModule` and `Environment.getModuleIdxFor?` (lines
1192–1198). The module-name array's index is the imported module's `ModuleIdx`.
The lookup reads `const2ModIdx`; current-module declarations have no imported
index. `env.mainModule` is the current module's name. Thus `moduleOf` can use
the indexed name for imports and `env.mainModule` for local declarations,
independently of declaration namespaces or their printed spellings.

`checkBindings` receives only declarations accepted by `verify` in the same
environment. It compares their stored `Name` values and declaring modules;
name rendering is used only for failure explanations. Per-declaration
verification, commands, schemas and fingerprints stay as specified before this
task. Tests use actual verified declarations, including imported witnesses,
local witnesses, and names containing tabs and newlines; their only effects are
Lean messages or a failed build.

Runs (foreground, lane T, cores 0,2,4,6):

- Cold root command before the claim commit:
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0;
  `build/m8-t5u-cold-gradle.log` is empty. No M6-flake3 occurrence.
- Claim `make t0`: exit 0, wall 7.3 s, judged CPU 8.5 of 240 s; the
  claim commit's hook also passed.
- `scripts/lake.sh build AchatesProof`: exit 0, 68 jobs. Both new test
  modules built with their guarded messages checked. They cover an empty
  array, a paired statement, a missing witness, two witnesses, an absent
  target, exact target identity, imported and local module lookup, and both
  orders of cross-module failures. Plain, tab-containing and newline-containing
  names follow the same matrix. The cross-module test deliberately uses the
  statement's namespace in the importing module.

| Command | Exit | Wall seconds | Deciding output |
|---|---:|---:|---|
| `make proofs` (branch) | 0 | 5.263 | `check-proof-statements: ok (0 statements, 0 witnesses, 0 templates in the doc)`; `proofs: ok` |
| `bash docs/notes/m8-t5m/snapshot.sh "$PWD/build/m8-t5u-snapshot"` | 0 | 0.221 | 47 files copied from the three prover branches |
| `ACHATES_CLI="$PWD/bin/achates" make -C build/m8-t5u-snapshot proofs` | 0 | 19.627 | 39 files admitted; 24 verified, 0 refused; 12 statements, 12 witnesses, 4 templates; axiom audit and proofs ok |
| `scripts/lake.sh --root build/m8-t5u-snapshot env lean "$PWD/docs/notes/m8-t5u/SnapshotBindings.lean"` | 0 | — | `snapshot bindings: 12 statements, 12 witnesses, 0 failures` |

The branch, like its main base, has only the suite root docstring; its listing
has zero statements. The snapshot supplies the twelve statements and witnesses.
The listing program is unchanged by this task. The additional snapshot probe
imports the suite, calls `verify` on each tagged suite declaration, and passes
exactly those names to `checkBindings` in that environment. Its only effect is
the message above (or a build error). The exploratory invocation first used a
path relative to the package rather than an absolute path, then needed explicit
`Nat` annotations on its counters; both were probe setup errors, corrected in
the retained source.

Snapshot revisions (read with git, without touching another worktree):

- M8-T3a: `9d034924e2aa27c42c7060fa11442cb1ad0b16d6`.
- M8-T3b: `132a3b71ee58fefa2b816ed46a0d8db642d8441d`.
- M8-T3c: `c8f261e6e0f015c04062986ab9e5f57be85f9889`.
- M8-T5 (template document and task design): `055cd0ab65a60ae50b36fbba0664680d1f10ca99`.

Raw logs stay under `build/`:

| Log | Bytes | SHA-256 |
|---|---:|---|
| `m8-t5u-library.log` | 36278 | `9746e6c28f6adc1c4f2d18e3396f99befe9097c1adaaa78386134be9cd866d05` |
| `m8-t5u-branch-proofs.log` | 39551 | `c9e3392c4f4f7a2c124a0c4fc6237e64a6ce5cbf72d4b61aab8f7bb740484da9` |
| `m8-t5u-snapshot-proofs.log` | 44192 | `4509e14bc26259c36df034ab165219e3c400a412a170d4d80a2c8ab1bcdd586c` |

The foreground lane-T gate on implementation `8a506a294` failed, exit 2,
wall 231.2 s, judged CPU 888.8 of 2400 s. This was a real failure, not a
budget failure. `M8-T5n`'s review census found the two new library test modules
outside the import closure of `AchatesProof.ScanTest`. Gradle, the M3-T13a
review step and the generated-code build were cancelled. The table is retained
in `docs/notes/m8-t5u/gate-first-table.txt`; raw log
`build/m8-t5u-gate.log`, 284748 bytes, SHA-256
`6af3da67281d66c231b19548e56d2d20934d01767f399862f96ece4aea44a210`.

Repair: import both new test modules in `ScanTest.lean`, so its existing
census measures their constants as required. No census comparison or fixture
changes. The full unchanged reviewer set,
`tests/fixtures/review/M8-T5n/run.sh .`, then exited 0: Leaf, Census, collide,
BuildConfig and overall ok (`build/m8-t5u-census-repair.log`). Repair committed
as `2f17d7651`. On 2026-10-28 the person explicitly resumed the task: a gate
after a real failure and its repair is required; the no-rerun rule applies to
a gate that failed only over budget.

## Resumed acceptance and gate (2026-10-28)

On the repaired tree (`fe49d48ba`, including `2f17d7651`), in the foreground
on lane T, cores 0,2,4,6, rechecked the acceptance commands:

- `scripts/lake.sh build AchatesProof`: exit 0, 68 jobs, guarded tests passed.
- `make proofs`: exit 0, empty branch suite as before; axiom audit and statement
  check passed.
- `bash docs/notes/m8-t5m/snapshot.sh "$PWD/build/m8-t5u-resumed-snapshot"`:
  exit 0, the same three prover revisions above, 47 files copied.
- `ACHATES_CLI="$PWD/bin/achates" make -C build/m8-t5u-resumed-snapshot proofs`:
  exit 0, 39 files admitted, 12 statements, 12 witnesses, 24 verified, 0 refused.
- `scripts/lake.sh --root build/m8-t5u-resumed-snapshot env lean
  "$PWD/docs/notes/m8-t5u/SnapshotBindings.lean"`: exit 0,
  `snapshot bindings: 12 statements, 12 witnesses, 0 failures`. The retained
  probe still has no file or process IO.

Then `make gate`, once on this repaired tree, in the foreground: exit 2 from
make, **over budget only, counted**. All 178 step rows are `ok`, 72 memoized;
all 152 review sets passed. No cap, cancellation or wall-limit stop.
`proofs` passed (3.4 s), the previously failing M8-T5n census passed (70.4 s),
Gradle passed (791.9 s), and the generated-code build passed (1350.8 s).
Host 1-minute load was 1.62 before the gate and 3.79 after it.

```
total FAILED, over budget wall=1577.4 budget=600 limit=1800.0 C=5838.3 f=1.00 judged=5838.3 Q=4/1 S=2400.0 (wall over the budget)
```

The full table is `docs/notes/m8-t5u/gate-resumed-table.txt`. This result meets
the task's gate rule and is not rerun. The raw gate log stays out of git:
`build/m8-t5u-resumed-gate.log`, 1,622,159 bytes, SHA-256
`0615573c0b3e268270d25383c4a2e73cac69c5152904f38cbde943eaea14b010`.
The post-gate root Gradle warm-up,
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exited 0
(empty log). No M6-flake3 occurrence in this resumed validation.
Standalone `make t0` before the completion commit passed: wall 5.7 s,
judged CPU 7.0 of 240 s (`build/m8-t5u-resumed-t0.log`).

Resumed raw acceptance logs, also under `build/`:

| Log | Bytes | SHA-256 |
|---|---:|---|
| `m8-t5u-resumed-library.log` | 34044 | `bcf466dc0d18a1fecba8b329f9bc6da77f4d085a9813a24188401ea68282d75d` |
| `m8-t5u-resumed-proofs.log` | 39511 | `88de15c0eba9248670c5177221c568c389de9eb68febd30d84d469f766815a64` |
| `m8-t5u-resumed-snapshot-proofs.log` | 44397 | `158f162d502193c60df188a31b31aae1f5e12194bf2178501c77f81adef95f4e` |
| `m8-t5u-resumed-snapshot-bindings.log` | 59 | `57a8b4bc9695c8ce1d8421d564e6248468f65d0e002a892df7e7f0b80b7ab026` |
