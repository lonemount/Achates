# M6-T2g: lane-T gate before round 2, merge preflight stop

2026-10-21, builder-trusted. The initial worktree is clean at
`74ebcd24fa23ace351bd39e3da482b7685ff98db`. Lane checks first:
`nproc` is 4, `cpuset.cpus.effective` is `0,2,4,6`, and `cpu.max` is
`400000 100000`. No timed command runs beside the session's checks.

Both prerequisites are committed and ancestors of HEAD:
`e2d3bd73a` repairs F2 and F3; `74ebcd24f` records the round-2
request. Its first line remains `status: requested`, followed by
`diff range: main...M6-T2g`. The earlier repair validation and gate
records are retained. No old gate is claimed for the repaired tree.

Main has moved to `aa674a3e1cfc0a218e2b51e8c82301a997a17c0c`
(Merge M6-T2h). The read-only preflight gives:

```text
$ git merge-tree --write-tree --name-only HEAD main
45415c73061dd4e7f3a811f6c66de44a306f0066
frontend/cli/src/test/java/achates/cli/ScanCommandTest.java

Auto-merging STATUS.md
Auto-merging frontend/cli/src/test/java/achates/cli/ScanCommandTest.java
CONFLICT (content): Merge conflict in frontend/cli/src/test/java/achates/cli/ScanCommandTest.java
```

Exit 1. The sole conflicted file belongs to the untrusted builder
under `agents/paths.toml`, outside builder-trusted's allowlist.
This branch already carries the builder's CP4 scan-test repair in
`420a7d264`; main now carries M6-T2h's scan changes. This observation
does not choose a resolution.

The person's continuation brief says: "git merge-tree shows any
conflict: stop and record it, with the files". No actual merge was
started; no source, test, fixture, golden, comparison or governance
file was changed. Rule 5's post-merge STATUS reading and separate
commit remain after a successful merge. No acceptance command,
`make gate` or affected deep ran. STATUS remains in Tasks in progress,
and the request still waits for the repaired and merged tree's
lane-T gate before round 2.

Next: a builder handoff for the conflicting CLI test, then a clean
preflight, merge of main, separate rule-5 STATUS reading commit and
the once-only foreground lane-T gate. This session only records
the blocker and runs the mandated checks for that record's commit.

## Commit validation

The required foreground command, after the STATUS edit, is
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
It passed, exit 0, W2.978 s, quiet, with no native-trace stop.
The 1-minute host load was 5.49 at both ends. Command log and result:
`build/m6-t2g-round2-lane-t-stop/root{.log,-result.json}`.
The record commit uses the ordinary, unmodified T0 hook.

Explicit foreground `make t0` before the commit passed, exit 0,
`total ok`: W10.7/180 s, C9.9/f1.13 = 8.8/240 CPU s, Q4/1.
All nine check rows passed (Gradle memoized); no failure, limit end
or native-trace stop. The complete log and command result are
`build/m6-t2g-round2-lane-t-stop/t0{.log,-result.json}`. Tier table:

```text
tier t0: step                                result          seconds    limit      cpu
content hash of the checkout                 ok                  3.4        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  1.6    173.8      1.7
achates fixtures lint                        ok                  0.3    172.2      0.5
achates fixtures build (--affected)          ok                  0.4    171.8      0.6
achates fixtures list                        ok                  1.1    171.3      0.9
golden IR and Lean of the fixtures (--affected) ok                  0.4    170.2      0.6
lake build AchatesExec                       ok                  0.1    175.8      0.0
achates diff --affected --profile smoke      ok                  0.3    169.8      0.4
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      4.9
total ok wall=10.7 budget=60 limit=180.0 C=9.9 f=1.13 judged=8.8 Q=4/1 S=240.0
```
