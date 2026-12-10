# verified/

**C2 (step 2, C2-T2d, triage, 2026-12-09): the deep-run record per component** (decision "C2-plan", item 7 (b) and (c)), by step 2's final deep table (`docs/runs/C2-mutate-deep.md`, the rerun's report, `docs/runs/C2.md`, "C2-T2d"), measured at `dcab186f8b73ac93622e6ace8bb70ce205c0e504` (`Merge C2-T4`), whose 17 trees equal `trusted.toml`'s (the file is not rewritten: the run's `trusted` line read exit 0). The condition is C1's (decision "C1-S5, second pass", item 5) read per component: every harness error among the component's own entries is a mutant's `internal-failure` or F3 line. Survivors and `not applicable` entries are open gaps with owners in the run record; they are not the condition.

| Component (`trusted.toml`) | Entries | Harness errors | Record |
|---|---:|---|---|
| runtime (file), runtime, IR semantics (`lean/AchatesExec.lean`, `AchatesExec`, `Sem`; entries `runtime`) | 131 | 0 | **written**: 129 caught, 2 survived (M12-F2's `sem-abstract-array-short`, `sem-word-inrange-unchecked`, open) |
| JDK models (`jdk`) | 28 | 0 | **written**: 28 caught |
| structurer (`structure`) | 6 | 0 | **written**: 6 caught |
| emitter (`emit`) | 14 | 0 | **written**: 14 caught |
| lifter (`lift`) | 52 | 1, `lift-cf2-name-only` (F3) | **written**: 48 caught, 3 `not applicable` (the test writer's, M6-F6b), 1 F3 |
| validation check (`tvcheck`) | 19 | 0 | **written**: 15 caught, 4 survived (open, new entry) |
| checker (`own`) | 40 | 4: three (c2) rows and `own-off-alias-return-params-borrowed` (a part's refusal under the plant, not an `internal-failure` line) | **waits** (decision "C2-plan", item 7 (c): the (c2) rows recur, the person's answer (A) holds) |
| IR (`ir`) | 6 | 1, a (c2) row | **waits** (the same) |
| Kotlin reader (`kotlin`) | 6 | 2, (c2)-shaped | **waits** |

The proof suite, its file and its build configuration have no mutation entries; their record is `make proofs` (C2-T3). Step 1's deep run is its own record (C2-T1l). A component's record is void when `git rev-parse HEAD:<path>` differs from the `tree` in `trusted.toml`.

**C2 (step 1, fourth run, C2-T1l, triage, 2026-12-08).** `trusted.toml` is rewritten at run 4's head `0718d91e0643dcf804faf0a16904c4ee709b8a81`
(Merge C2-T1l; tag `c2-trusted`, made by the operator after the merge), the same 17 paths. **No tree moved** since run 3's head `f90f509fc`: the 17
`git rev-parse` values equal run 3's (only the commit line and the header comment changed). **The run was red in one row** (line 1's
`review fixtures --deep: M6-F6`, a stale pin of the corpus's totals that C2-T1zw repairs; line 3 and every other row green; `docs/runs/C2.md`,
"C2-T1l", "Run 4"), so this file records the trees the run was measured on and **no deep-run record per component is written** (decision
"C2-plan", item 7 (b)). Run 3's text follows, unchanged.

**C2 (step 1, third run, C2-T1l, triage, 2026-12-05).** `trusted.toml` is rewritten at run 3's head `f90f509fc26212ae3d2e7b20d61b6a3f76f983e2`
(Merge C2-T1zv; tag `c2-trusted`, made by the operator after the merge), the same 17 paths. One tree moved since run 2's head `d5fbea74e`:
`lean/AchatesProof` (class D's repair, C2-T1zv). **The run was red** (line 1 at `lake build`, line 3 at the covering plan; `docs/runs/C2.md`,
"C2-T1l", "Run 3"), so this file records the trees the run was measured on and **no deep-run record per component is written** (decision
"C2-plan", item 7 (b)). Run 2's text follows, unchanged.

**C2 (step 1 again, C2-T1l, triage, 2026-12-04).** `trusted.toml` is rewritten at run 2's head `d5fbea74e6de606521a99c4c8bf7cc68fa091d31`
(Merge C2-T1zr; tag `c2-trusted`, made by the operator after the merge), the same 17 paths as C2-T1d's list. Nine trees moved since
C2-T1d's head `73716d37c`: `frontend/ir` (tree and `src_main`), `frontend/lift` (tree), `frontend/own` and `frontend/emit` (both),
`lean/AchatesProof` and `lean/AchatesProof/TvCheck` (tree). **The run was red** (one review-set row, the generator step's 60 row
timeouts, and one generated-`tv` document per compiler; `docs/runs/C2.md`, "C2-T1l"), so this file records the trees the run was
measured on and **no deep-run record per component is written** (decision "C2-plan", item 7 (b)). The repair of the red `tv`
document moves `lean/AchatesProof/Tv/Walk.lean` (inside the proof suite tree), so the next whole run's triage rewrites this file at its own head.
C2-T1d's text follows, unchanged.

**C2 (step 1, C2-T1d, triage).** `trusted.toml` is rewritten at step 1's head `73716d37324cf54bca50a45ad1600b37a4d19b95`
(Merge C2-T2c; tag `c2-trusted`, made by the operator after the merge): the 17 paths of PLAN section 13's list that have one
(the six `frontend/` components, `lean/AchatesExec.lean`, `lean/AchatesExec`, `Jdk`, `Sem`, `lean/AchatesProof.lean`,
`lean/AchatesProof`, `TvCheck`, and the proof suite's build configuration: `BuildConfig/`, `lakefile.toml`, `lake-manifest.json`,
`lean-toolchain`), each as `path = "..."` then `tree = "..."` (the form C2-T2d's check line reads). **The run was red** (its `tv`
step failed, four packages; the rows after it did not run), so this file records the tree the run was measured on and **no
deep-run record per component is written**: that is C2-T2d's, by decision "C2-plan", item 7 (b), and a whole deep run that passes
on the repaired tree rewrites this file at its own head if a repair moved a path above. `c1-trusted` and `c1-trusted-b` stay.
The C1 text follows, unchanged.

`trusted.toml` (C1 step 1, triage): the trusted components and their git trees at
main's head `bb6e4c85` (Merge M5-F3b-f3; tag `c1-trusted-b`, C1-S1b). Read with
`git rev-parse <commit>:<path>`. Step 1's first record was main `7e38beba` (tag
`c1-trusted`, which stays). Since `7e38beba`, Merge M5-F3b-f3 moved the IR (census test
only: `src_main` equal), lifter, structurer, checker and emitter; the runtime and JDK
models are unchanged. No other trusted path moved.

Key: the record keys on the **module tree** (`tree`); `src_main` is recorded beside it.
The reason: tests and build files can change a component's checks, so a tree change
should re-verify; a `src_main`-only comparison tells which changes touched running code.

Re-check: `scripts` need not exist; for each component, `git rev-parse HEAD:<path>` equal
to `tree` means unchanged. The deep-run record is added here after a passing deep run.
