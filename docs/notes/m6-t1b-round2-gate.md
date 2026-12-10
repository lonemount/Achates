# M6-T1b: lane-T gate before round 2, 2026-10-20

The continuation starts from `2cbc0298b`. F1's repair is committed at
`71db5b375`, and the round-2 request is committed at `2cbc0298b`; STATUS has
the required `M6-T1b · F1 repaired; the gate on lane T, then round 2` handoff.
The earlier repair, module acceptance, R12, R6 and gate records remain in
`m6-t1b-f1.md` and `m6-t1b-acceptance-20261020.md`.

Lane T checked: nproc 4, cpuset `0,2,4,6`, quota `400000 100000`, memory
`7516192768` (7 GiB). All validation commands run sequentially in the
foreground. No product, fixture, reviewer pin, comparison or limit is edited.

## Merge and rule 5

Main advanced to `afb69cb3e` (the native-trace diagnostic repair). The
required `git merge-tree --write-tree --name-only HEAD main` exited 0,
reported tree `47aea9a4260b83d4224b15a150c284496b370604`, and named no
conflicting path. Merge commit `fdc613f3d` is that automatic merge, with no
resolution or hand edit.

Before its commit, item 11's root command ran once in the foreground:
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`, exit 0,
W161.320 s, no native-trace stop. The normal merge hook passed `make t0`:
W8.8/180 s, C10.1/f1.04, judged9.7/240 CPU s, Q4/1, every row ok.

Read `git diff main -- STATUS.md` after the merge. Its two hunks add only
this branch's three in-progress records and its earlier Done record. No line
that main removed was restored by the union driver, so nothing needs
removing. Main's header, task list, waiting lines and other tasks' records
are unchanged. This reading is recorded in a commit of its own, with item
11's command once again before it because STATUS is edited: exit 0,
W0.511 s, quiet, no native-trace stop. The normal hook decides this commit.

Logs, timings and the exact post-merge STATUS diff are in
`docs/notes/m6-t1b-round2-gate-data/`. This role records T1 output in its notes
allowlist; `docs/runs/` belongs to triage. No affected deep runs in this
continuation: the existing handoff keeps it for the later stack after review.

The separate reading commit is `ed20792df`. Its normal hook passed T0:
W6.2/180 s, C7.6/f1.01, judged7.5/240 CPU s, Q4/1, every row ok.

## Once-only gate on ed20792df

The foreground `make gate` ran once, 16:53:59–17:03:15 UTC, exit 0. The
tracked tree was clean, main `afb69cb3e` was an ancestor, and lane T's four
cores were checked again immediately before the command. The wrapper took
555.972 s; the tier's complete table and probe readings end:

```text
total ok wall=555.4 budget=600 limit=1800.0 C=1698.7 f=1.01 judged=1672.0 Q=4/1 S=2400.0
```

All 130 check rows / 107 review sets are ok, 24 memoized. No set exceeded
its cap, no step was cancelled or ended by the limit, and the gate was not
rerun. The printed judged CPU is authoritative; the factor is rounded.
The full table is `m6-t1b-round2-gate-data/gate-table.txt`, and the complete
log is `gate.log.gz` beside it. Timings, preflight, exit status and host-load
samples are retained there too. Start/end load: `4.63 3.05 2.56` /
`6.41 8.74 5.96`. The gate finished before a 600-second sample was due;
the load file also holds the intermediate observations made during it.

The Kotlin and ownership reports have 15 and 433 tests respectively, with
zero failures, errors or skips. Native-trace ordinary tests passed 60/60
(42.610 s), and the two gate guard plants passed 2/2 (121.438 s). Their XML
reports are retained alongside the table. No new native-trace stop occurred.

All 1,932 IR documents/manifests and 9,988 Lean modules equal their goldens.
The differential passed 14,212/14,212 methods in 1,350 units, 2,809,751 rows,
zero mismatches or errors (all methods memoized). Evidence passed
12,375/12,375 judgments; all 1,932 evidence files equal. Determinism checked
1,932 IR documents, 1,932 manifests and 10,939 package files in two runs.
Near-miss quick passed, zero failures.

`review/M6-T1b` passed all 51 checks with no skip, including F1's closed-tree
cases. The prerequisite sets also passed. All four existing reviewer pins
remain byte for byte round 1's; the saved SHA-256 check is green. This
continuation changes no product or fixture, so the source diff for round 2
remains the committed F1 repair and original implementation.

## Handoff

STATUS's current Done line is `M6-T1b · gate green on lane T; round 2 next`,
with the gate's summary table beneath it. The round-2 request remains
`status: requested`, diff `main...M6-T1b`, and now names gate commit
`ed20792df` and this result. Round 1 and the reviewer step before it remain
intact. R12 and R6 are the already green scoped acceptance records, retained
above; this gate-only continuation does not rerun them. The affected deep
remains for the later stack after approval.

After the final STATUS edit, item 11's root command ran once in the
foreground: PASS, exit 0, W0.560 s, quiet. Round 1 and the reviewer
prerequisite were compared with `ed20792df` and remain byte for byte
unchanged in the review file. Scoped `git diff --check` passes. The normal
pre-commit T0 hook decides the final record commit; no hook is bypassed.
