# M5-mutdeep-f2: the checkout's repository, a path two rules could each claim (the thirteenth note's evidence)

Architect, 2026-10-14, on `ba68962f` (the builder's stop at T2's Z4 comparison, series on `582a41c3`).
Decision "M5-mutdeep-f2, step 1, the checkout's repository"; `plan/M5-tasks.md`, the thirteenth note of
2026-10-14 to the fourth amendment. Every run here reads; none starts Gradle, achates or a test.

## The stop

T2's plant starts `/usr/bin/git rev-parse HEAD` in the checkout's root and prints its number (183975) and
`red-git`. Its eleven raw red rows are six set rows. Five lie in the common repository: its `config`,
`packed-refs` and `refs/heads/M5-mutdeep-f2`, and the git dir's `HEAD` and `commondir`; `TestReads.kind`
gives them `red-git` (`mutation/TestReads.java`, :78). The sixth is the checkout's `.git`, a regular file
holding `gitdir: <common>/worktrees/M5-mutdeep-f2`. It lies beneath the checkout, and the checkout's rule
(:63 to :67) is read before :78, so it is `red-checkout`. T2's expectation gives every red row of git's
process one class, and Z4 stopped. The comment at :69 ("the checkout's repository lives outside the
worktree") holds for every entry of the repository but the one that says where it is.

## What git does with a `.git` entry (`git-entry.sh`, a private repository beneath `build/`, 0.3 s)

- `git update-index --add` of `.git` and of `sub/.git`: `Invalid path`, exit 128. Git refuses `.git` as a
  path component of its index, so no commit, no `git ls-files` listing and no `git archive` tree holds one.
- `git add -A` with a `sub/.git` file: not added. `git archive HEAD` holds the tracked file alone.
- `git worktree add` writes the new checkout's `.git` as `gitdir: <common>/worktrees/<name>`, and
  `git rev-parse --path-format=absolute --git-dir --git-common-dir` gives the two directories.
- Output: `git-entry.out` (paths masked).

In this container git reads one configuration file, the common repository's own (`git config
--show-scope --list`: five `local` settings). Its `core.hooksPath` names the main checkout's
`scripts/hooks`, an absolute path outside this checkout.

## The sweep's rows (`rows.py`, 8.3 s, the four retained records, worker rows)

Every row whose real path has a `.git` component, names a git control file (`.gitignore`,
`.gitattributes`, `.gitmodules`, `.mailmap`) or lies in the checkout's repository (its `.git` entry, git
dir or common dir), by place (`rows.out`):

| run | rows | the checkout's `.git` entry | the checkout's repository | in the checkout | beneath `/tmp` | elsewhere |
|---|---:|---:|---:|---:|---:|---:|
| base | 3,735 | 0 | 0 | 0 | 3,735 | 0 |
| T1 | 3,729 | 0 | 0 | 0 | 3,729 | 0 |
| Π | 3,730 | 0 | 0 | 0 | 3,730 | 0 |
| T2 | 3,741 | 1 | 10 | 0 | 3,730 | 0 |

- Beneath `/tmp`: 89 private repositories per run, JUnit's temporary directories and `RunCatalog`'s own
  snapshot and key repositories, read by `git` (commit, diff, add, init, rev-parse, ls-files, config, reset,
  and git's own `maintenance run`) and by the test JVMs. `N1-tmp` in T, as on `main`.
- The control files' rows (268 to 275 per run) are all in those repositories. No row reads the checkout's
  `.gitignore` or `.gitattributes`, and none reaches the checkout through git's own resolution.
- T2's eleven extra rows are git's (183975) alone: the entry and the repository.

## Re-judging the records (`run.sh`: `patch.py`, `Probe.java`; about 23 s)

`patch.py` makes `TestReadsG` from the head's `TestReads.java` with Γ1: the checkout's repository (its
`.git` entry, and the git dir and common dir that `git rev-parse` gives) is `red-git`, read after `bound`
and `bound-copy` and before every other rule of place. The head's `.git` component rule is removed.
`Probe` judges every worker row of each record by both, with T's own arguments (the record's model, the
series' store, the run's own scratch), and writes Γ1's result in T's format. The unchanged
`CompareTestReads` then makes Z4 from Γ1's results and from the recorded ones (`probe.out`):

| run | the head's T-counts reproduced | rows whose class moves | Z4, Γ1's results | Z4, the recorded results |
|---|---|---|---|---|
| base | yes | 0 | (the base) | (the base) |
| T1 | yes | 0 | 0 removed, 1 added, 1 expected; exit 0 | the same |
| Π | yes | 0 | 0 removed, 3 added, 3 expected; exit 0 | the same |
| T2 | yes | 1: the entry, `red-checkout` to `red-git` | 0 removed, 6 added, 6 expected; exit 0 | the builder's stop, exit 1 |

The head's counts are reproduced only with the builder's PATH: its run had one more entry, a session
directory beneath `/home/agent`, which four of the tests' children probed with refused execs
(`N1-PATH-exec`). Without it those four rows are `red-other` under both rules alike, and no other count
differs. `PROBE_PATH_ENTRY` gives it to the probe; the saved output masks it as `<session>`.

## Files

- `git-entry.sh`, `git-entry.out`: what git does with a `.git` entry.
- `rows.py`, `rows.out`: the sweep's rows.
- `run.sh`, `patch.py`, `Probe.java`, `probe.out`: the four records re-judged, and Z4.
