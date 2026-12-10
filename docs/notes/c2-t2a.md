# C2-T2a: mutation jobs and report evidence

The measured tree was branch `C2-T2a` at claim head `66e2c1e455770e9c13de567579a856265432e283` plus this task's final diff, on lane L (cores 8 to 11) in the 16 GB container. The product diff was unchanged between the final module/self-tests and the final review-impact runs.

## Implementation

- `mutate` now defaults to two jobs in both the CLI option and `RunCatalog`; the whole deep tier spells `--jobs 2` in its mutation-analysis command and route self-test.
- Every non-proof control gets a fresh private upper store over the shared result store. An independent strict reader applies `KReads`' bracket, sub-store, digest and consumption rule to the control's `mutation-read`, `mutation-hit` and `mutation-unit` records. The run output, Markdown and structured JSON report read/computed counts per sub-store. A passing control publishes computed immutable entries to the shared store with first-writer-wins file creation only after counting.
- An expected evidence result left behind because its active fixture method failed now has wording distinct from a result with no active fixture and wired compiler.
- Harness-error verdicts retain all error `mutation-unit` records and evidence's matching `mutation-judged` records. JSON shows the first 20 structured units followed by a `remaining` object; Markdown keeps the count and first record. Harness errors remain deliberately outside the mutation verdict memo because they may be machine failures.
- Failing suites emit `mutation-check` metadata. JSON names the caught check, and Markdown counts all five planned categories: heap-shape finding, verdict comparison, golden, monitor violation and evidence result. No result, exit, detection, kind or verdict rule changed.

## Acceptance evidence

Final module commands:

```text
./gradlew -q :frontend:cli:test --rerun-tasks
  exit 0; wall 435.173 s

bin/achates mutate --self-test
  RunCatalog self-test: all checks pass
  exit 0; wall 23.749 s; user 63.327 s; sys 3.059 s
```

The review-set impact query was:

```text
rg -l 'mutate|mutation-(quick|deep)|achates-mutation|mutation-hit' \
  tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools
```

It selected 18 sets. `M5-mutdeep-f2` has no `run.sh`; every other selected set passed `run.sh .` on the final tree:

```text
C1-S5-f1 12 s       M12-S4 1 s          M12-T10b 4 s
M3-T18 0 s          M4-F4 6 s           M4-T15a 2 s
M5-F3a 9 s          M5-F3b-f2 8 s       M6-F1 7 s
M6-F1b 11 s         M6-F2 11 s          M6-F4 12 s
M6-F5 14 s          M6-F6b 19 s         M6-F7 9 s
M6-flake8 15 s      M6-T4a 11 s
```

Every selected script that declares deep coverage also passed the exact required `run.sh --deep .` form:

```text
C1-S5-f1 44 s       M12-S4 164 s         M3-T18 5400 s
M4-F4 850 s         M4-T15a 27 s         M5-F3a 1385 s
M6-F1 58 s          M6-F2 16 s           M6-F4 27 s
M6-F5 43 s          M6-F6b 350 s         M6-F7 26 s
M6-T4a 12 s
```

An earlier impact pass found `M5-F3a --deep` could not start without the generated fixture tree. Generating that prerequisite reported `2280 built, 0 errors`; its exact rerun passed, and the complete final-tree run above passed again. Raw logs and compact exit ledgers are under `build/c2-t2a-review-final/` and `build/c2-t2a-review-accept/` and are intentionally untracked.

`main` remained at `cbf4ba7c2` (`Merge C2-plan`), so C2-T1c had not merged and no merge from `main` was needed in this lane-L session. The task's sole gate remains for the later lane-T session. No cost was measured because it did not decide quality or coverage.

The lane-T session merged `main` (`Merge C2-T1c`, `6ee7c11be`, no conflict) and reran the impact sets that read what the merge touched: all 17 runnable sets `run.sh .` exit 0, and the five that run the real `achates diff` (C1-S5-f1, M6-F1, M6-F2, M6-F4, M6-F5) `run.sh --deep .` exit 0 (logs `build/c2-t2a-merge-review/`, untracked). Its one `make gate` ended at the 1800 s wall-clock limit with no failed step; the table, the load and the steps the limit ended are in `docs/runs/C2.md`, "C2-T2a gate". No cost was measured because it did not decide quality or coverage.
