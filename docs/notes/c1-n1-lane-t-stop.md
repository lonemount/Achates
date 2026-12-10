# C1-N1: lane-T gate stopped at the merge preview

Builder-trusted, 2026-10-20, branch `C1-N1`, starting at `da9b963df`.
The continuation brief requires a stop if `git merge-tree` finds any conflict
with the advanced `main`. This session records that stop; it runs no gate.

## Prerequisites

The ancestry path after `479438c31` contains, in order:

1. `6d227ea8b` (Role: builder-trusted), F1 and F2 repaired, with the matching
   Tasks in progress record and `docs/notes/c1-n1-f1-f2.md`.
2. `da9b963df` (Role: reviewer), the repair read and review/C1-N1 brought to
   it. `docs/reviews/C1-N1.md`, “Step before round 1”, retains the reviewer's
   reasoning, all 22 runs and the seven judge plants.

Lane T passes its checks: `nproc` is 4,
`/sys/fs/cgroup/cpuset.cpus.effective` is `0,2,4,6`, `cpu.max` is
`400000 100000`, and `memory.max` is 7,516,192,768 bytes (7 GiB).
The container's process list has no other timed workload. Initial host load
is `7.91 6.64 5.52`; before the stop-record edit it is `4.36 5.87 5.33`.

## Main has advanced; the preview conflicts

The last merged main / merge base is `6c5698e06` (merge `42cb6ba1d`).
The current main is `fbc3c8e60` (full id
`fbc3c8e6091c193d8d9a0f9c11f0afd4339e6041`).
`git merge-tree --write-tree HEAD main` exits 1 and reports these six content
conflicts:

| Path | Owner |
|---|---|
| `frontend/lift/src/main/java/achates/lift/Lifter.java` | builder-trusted |
| `frontend/lift/src/main/java/achates/lift/Refusal.java` | builder-trusted |
| `frontend/lift/src/test/resources/catch-census.txt` | builder-trusted |
| `mutation/patches/lift-const-d4-all-fields-not-fixed.patch` | builder |
| `tests/fixtures/review/M5-F3b-f3/tools/plants.txt` | reviewer |
| `tests/fixtures/review/M5-F3b/expected/changed-lines.sha256` | reviewer |

The preview's tree id is `e65fc1bf6e182b73a8781f602d3ec81460fc6224`.
It auto-merges `STATUS.md` and the review set's README, but does not update the
index, worktree or branch. No actual `git merge main` is attempted. No
conflict is resolved or ported in this session.

## Handoff

C1-N1 stays in Tasks in progress. The gate, affected deep, Done line and
round-1 request wait. The review document remains unchanged, including its
first line (`status: no request yet`) and the complete Step before round 1.

The next merge session must cover each conflicted path's role, using rule 5
and R10(a) in `plan/M6-tasks.md`, “Every task”: split the merge or port one
role's files in an ordinary commit. After merging main, read
`git diff main -- STATUS.md` and commit the union-driver cleanup/read in its
own commit, with item 11's foreground Gradle command before it. Bring the
patches and reviewer pins to that merged implementation before the once-only
lane-T gate. This stop does not certify compatibility with current main.

## Validation of this record

- Required foreground
  `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: **PASS**,
  exit 0, wall 2.752 s. Quiet output; no native-trace stop.
- Standalone foreground `make t0`: **PASS**, exit 0, `total ok`;
  W7.9/180 s, budget 60 s, C8.9 CPU s, f1.00, judged 8.9/240 CPU s,
  Q4/1. All steps pass; Gradle is memoized, no fixture is affected by this
  record, and the Lean build succeeds. No native-trace stop or limit end.
- The commit uses the unchanged pre-commit hook, which must pass its own T0.
  No bypass, budget change or file hiding.

Full root-command and standalone T0 output and elapsed times are in
[`c1-n1-lane-t-stop/`](c1-n1-lane-t-stop/). These are pre-commit checks of
the unmerged branch, not a gate or acceptance record against current main.
