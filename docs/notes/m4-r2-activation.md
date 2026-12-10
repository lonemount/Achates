# M4-R2: activation of the reviewed whole-checker fixtures

2026-10-08 UTC, builder-trusted. Reviewer approval `eabefafe` has no finding.
The conflict-free `git merge-tree --write-tree HEAD main` check preceded the
merge of main `75a0e384`, committed at `014ce3f5` before activation. Main adds
M4-F2; this step preserves its files and every existing expected output.

## Spec and API reading

`docs/fixture-format.md` 3.1 makes the exact `- M4-R2 · ` Done line activate
the set; this step removes only its `review/M4/` waiting line. The heading,
waiting comment and all 22 M4-T16e waiting lines stay.

Section 3.2 compares the complete reason-code set. A bare header code accepts
any details of that code; explicit detail sets must agree exactly. Saved
evidence includes full `CODE:detail` strings (12.1). The audit compares those
strings with the manifest byte for byte, then applies 3.2 to the header.
Read `ReasonMatch.Found`, `ReasonMatch.compare` and `EvidenceJudge.entries`
to check these representations; no comparison, rule or header is changed.

Section 12.1 writes results only for fixtures whose every part passes.
The targeted update preserves all other results and writes no profile, seed,
row count or timing into the result. The 81 accepted entries use the unchanged
quick differential and heap monitor; no limit or sample count is changed.

## Add-only output audit

Eight fixtures / 13 compiler-fixture pairs / 210 judged methods. The 104 new
files are 13 IR documents, 13 manifests, 65 Lean modules and 13 evidence results.
All 12,936 original expected-file SHA-256 values still agree; no existing
output is changed or removed. The audit reads all new JSON documents and Lean
modules, verifies each manifest IR digest, exact header verdicts and reasons,
evidence identities and kinds, all passing statuses, all five modules per
pair, and the definition of every accepted manifest method in Funs. The
329 manifest methods include the closure, beyond the 210 judged entries.

Evidence kinds: 81 diff+monitor, 71 monitor and 58 none, all pass. The verbose
product output reports 71 passing monitor witness checks. The acceptance script
prints "parts that pass: 72": its grep also counts the final evidence summary
line. All 13 reviewer pins and 210 header parts agree.

| Compiler | Fixture | Judged methods | Manifest methods | Evidence |
|---|---|---:|---:|---|
| javac | Accepts.java | 32 | 56 | 32 diff+monitor |
| ecj | Accepts.java | 32 | 56 | 32 diff+monitor |
| kotlinc | KAccepts.kt | 17 | 26 | 17 diff+monitor |
| kotlinc | KRejects.kt | 10 | 24 | 10 none |
| kotlinc | KShare.kt | 11 | 13 | 11 monitor |
| javac | Rejects.java | 24 | 37 | 24 none |
| ecj | Rejects.java | 24 | 37 | 24 none |
| javac | ShareArgs.java | 9 | 17 | 9 monitor |
| ecj | ShareArgs.java | 9 | 17 | 9 monitor |
| javac | ShareReturns.java | 10 | 11 | 10 monitor |
| ecj | ShareReturns.java | 10 | 11 | 10 monitor |
| javac | ShareStores.java | 11 | 12 | 11 monitor |
| ecj | ShareStores.java | 11 | 12 | 11 monitor |

Also inspected the leaf copy constructor, a fresh array moved and then
written in a loop, and the delegated record constructor that returns the
constructed value and the updated holder. Their emitted signatures, root
writeback and paths follow `docs/naming.md`, Objects, calls and exceptions
(M4), and `docs/ownership.md` 3 to 8. Rejected judged methods have no emitted
model. No trusted implementation, fixture source, reviewer pin or promise
file changes in this step.

## T1/T2 commands and timings

Recorded here for triage to transfer to `docs/runs/M4.md`, which is outside
the builder-trusted path allowlist. Every command ran in the foreground.

| Command | Result | Wall seconds |
|---|---|---:|
| `bash tests/fixtures/review/M4/run.sh .` | pass | 5.743 |
| `bin/achates fixtures build --out build/fixtures tests/fixtures/review/M4/` | pass | 0.947 |
| `bin/achates fixtures golden --update tests/fixtures/review/M4/` | pass | 1.160 |
| `bin/achates evidence --update --verbose tests/fixtures/review/M4/` | pass | 7.058 |
| `bin/achates fixtures golden tests/fixtures/review/M4/` | pass | 16.148 |
| `bin/achates evidence tests/fixtures/review/M4/` | pass | 29.521 |

Task acceptance: 13 pins, 210 parts, zero failures; rejected evidence 129 pass,
zero pending/fail. Targeted comparison: 13 IR, 13 manifests and 65 Lean modules
equal; 13 saved evidence files equal, 210 methods pass, 81 differential results
read, zero pending/fail. Targeted lint: 8 valid files, zero waiting/errors.

## T0 setup and main-merge commit

The first T0 before the main-merge commit failed at the fixture listing in 26.4/60 s:
`FixtureList.json:78`, `IndexOutOfBoundsException: Index 0 out of bounds for
length 0`. The affected build compiled only the newly merged public files;
the local build output for the rest of the checkout was incomplete. A normal
full `bin/achates fixtures build --out build/fixtures` restored the active
fixture outputs (1,617 pairs; zero errors); the normal listing then passed.
No file was hidden or removed to pass the hook and no source was edited.
T0 after setup passes 19.2/60 s; the normal merge-commit hook passes 19.4/60 s.

## Foreground gate and final commits

One foreground `make gate`: budget-only failure, **636.8/600 s** in its
table, **639.263 s** command wall. Every completed row passes; no assertion
failure or OVER CAP. Host load rises from 24.38 to 30.09; the three completed
review sets remain below their unchanged CPU caps (40.6, 48.3 and 47.1 judged
CPU s), with heavy cgroup throttling. This counts under the task rule
(`plan/M4-tasks.md`, Every task), and the gate is not rerun.

Cut over budget: build of generated code, review/M3-T3c, review/M3-D2spike
and review/M3-T12. review/M1-S1 has zero time. Five other checks have no
completion row: full goldens, make check-roles, determinism, quick differential
and evidence --all. Fifty review sets have no outcome row (including M4, whose
standalone task acceptance passes):

M0-T3b, M0-T4, M0-T5, M0-T6, M1-S2, M1-T1a, M1-T1d, M1-T2, M1-T3, M1-T4b, M1-T6, M2-S1, M2-T1a, M2-T1c, M2-T1d, M2-T1e, M2-T2a, M2-T2b, M2-T3a, M2-T6a, M3-S1, M3-T11, M3-T13a, M3-T16b, M3-T18, M3-T1a, M3-T1c, M3-T2, M3-T3a, M3-T3b, M3-T6, M4, M4-F2, M4-F4, M4-T15a, M4-T15b, M4-T16b, M4-T16c, M4-T16d, M4-T1a, M4-T1c, M4-T1d, M4-T1e, M4-T2a, M4-T2b, M4-T3a, M4-T4a, M4-T4b, M4-T6, M4-T8e.

No affected deep is required: only fixture outputs and records change. The
generator-at-scale step belongs to M4-genrun2 and is not run here. The operator
merge gate must be green.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                 14.0        -        -
install the achates command                  ok                  1.7    578.3      0.4
achates fixtures lint                        ok                  2.3    567.2      0.7
achates fixtures build                       ok                  8.5    564.9      3.5
achates fixtures list                        ok                  2.4    556.3      1.1
no forbidden keyword in AchatesExec          ok                  0.0    553.8      0.0
mutation runner self-test                    ok                  5.8    553.8      3.3
make check-promise                           ok                  0.1    547.8      0.0
lake build AchatesExec AchatesProof conformance ok                 38.9    585.7     38.3
build of generated code                      OVER BUDGET       413.0    411.8    112.9
review fixtures: M3-T3c                      OVER BUDGET        82.7     80.7      2.7
review fixtures: M3-D2spike                  OVER BUDGET       166.7    164.1      9.2
review fixtures: M3-T12                      OVER BUDGET       320.6    320.6      7.3
gradle build                                 ok                 38.7    567.3      0.8
review fixtures: M1-S1                       OVER BUDGET         0.0      0.0      0.0
review fixtures: M2-T3b                      ok                 72.9    411.5     40.6     1.00     40.6   691/47099ms
review fixtures: M3-R2                       ok                245.4    411.7     48.3     1.00     48.3  1048/77542ms
review fixtures: M3-T4a                      ok                330.7    411.8     47.1     1.00     47.1  1049/77601ms
conformance --profile quick                  ok                 17.3    338.2      6.1
coverage rule (achates coverage)             ok                  6.5    553.9      1.5
licenses of the public fixtures (achates licenses check) ok                 10.8    553.8      4.2
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    188.2  took   4.8  cpu   1.9  factor 1.00
  at    213.0  took   4.4  cpu   1.8  factor 1.00
  at    237.5  took   4.7  cpu   1.8  factor 1.00
  at    262.3  took   6.0  cpu   1.8  factor 1.00
  at    288.3  took   6.0  cpu   1.8  factor 1.00
  at    314.4  took  14.0  cpu   1.8  factor 1.00
  at    348.3  took  38.2  cpu   2.0  factor 1.00
  at    407.1  took  34.4  cpu   2.0  factor 1.02
  at    461.6  took  35.8  cpu   2.1  factor 1.06
  at    517.5  took  39.3  cpu   2.0  factor 1.03
  at    577.9  took  31.0  cpu   2.2  factor 1.10
total                                        FAILED, over budget    636.8    600.0
```

Activation T0 passes **30.8/60 s**, **30.941 s** command wall: all 13 IR,
13 manifests and 65 Lean modules equal, fixture build/list/lint pass, runtime
build and fast Gradle tests pass. The normal activation-commit hook passes **11.3/60 s**. The Done line,
104 outputs and this record commit together at `3939a9b2`. The separate
round-2 request records that commit and the gate table, preserving every
reviewer section (the empty Gate section included).
