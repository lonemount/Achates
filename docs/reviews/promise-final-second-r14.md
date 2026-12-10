status: approved

Recommendation: accept the scoped round-14 amendment. Nothing remains open
in this second opinion; the person decides whether to approve the package.

## Scope and property

M8-T7, Order 14d, lane L1 (cores 8 and 10); no timed probes. Initial tree
clean at `34d69de28`; main's prerequisite passed: `1420746ee`,
`Merge M8-T5ab`. Read the requested diffs, `git diff a31281d40 --
docs/promise/` and `git diff adbc50cc4..main -- scripts/lake.sh
docs/proof-regression.md`, my round-13 review, and the cited main code.
No other review or note was opened. STATUS/plan summaries of other reviews
were not used as evidence. Apart from the expressly required prerequisite,
history was read as `git log --format='%h %ad'`, without subjects.
Unchanged text and code keep round 13's reading.

Property: the amended sentences must describe main's actual checking scope
and preserve the distinction between a checked entry call and its scanner
worker. The worker's inherited binary, environment and build remain a
code-reading invariant, not a guarantee established by the census.

## Changed sentences and concrete scenarios

- **Worker and parent, sections 1 and 5.** Scanning a separate target tree
  with `check-proof-statements.sh --scan --root <target>` must not confuse
  that target with the checkout providing the scanner and its build.
  Main `scripts/check-proof-statements.sh:76,188–198` computes absolute
  `here`, builds in `here`, passes the identical absolute scanner path to
  `--run` and `--script`, and passes the target separately as `--root`.
  `scripts/scan_sources.lean:50–70,86–114` reads that target and starts the
  same binary/script with inherited environment. r5 exercises a separate
  target; r12 pins the spawn record and logs equal parent/child executable,
  cwd, LEAN_SYSROOT, LEAN_PATH and PATH. Round 13's exception, invariant and
  entry-call distinction are preserved. No repair needed.
- **Census output, section 1.** With two record files that directly start
  a listed command after their check line, plus two files with no such
  start, the count must be two. Main `scripts/lake.sh:631,984–992` prints
  the stated line and compares the entire output to that exact two-file
  result. The new attribution to the census's own self-test is true.
  The r8/r12 accepted unlisted spellings and computed worker start still
  demonstrate why success is no universal routing proof. No repair needed.
- **Record scope in main's header and proof-regression documentation.**
  A review runner may directly start Lake after its check, as r6 does for
  its linked-source control. The changed sentences now exclude
  `docs/`, `plan/` and `tests/fixtures/review/` from their universal route
  wording, matching main's census header at `scripts/lake.sh:38–45` and
  its record-tree classification at line 589. The scanner uses the parent's
  build even when the judged target is elsewhere. No repair needed.
- **Removed inventories in section 1 and the amendment history.** A set
  compiling or running an oracle under `docs/notes/` is now described as
  that set's execution after the tier's first step, without a count of
  such sets or an assertion that none starts Lean. A record runner reaching
  Lake through the wrapper still checks each call; deleting the examples
  changes no condition. Dropping the enumerations of shell locations and
  check-line recipients similarly changes no routing or lint rule. These
  sentences retain round 13's distinction between tier execution and a
  reader's manual run. No schema or assumption word changed. No repair needed.

## F1 — resolved: r5 assumes an existing build directory

**Sentence.** Section 1 says the gate runs reviewer directories having a
`run.sh`; Order 14d requires these sets to exit zero on archived main.

**Scenario.** On the fresh main archive, before any build directory exists,
r5 exits 2 at `mktemp`, before reaching its proof-checker assertions.

**Repair and owner.** Reviewer: create `root/build` before `mktemp` in
`tests/fixtures/review/M8-T7-r5/run.sh`. No assertion or expected refusal was
changed. The adapted set passes; no package or builder repair is required.

## Every executable M8-T7 set on main

Snapshot: `git archive main` at `1420746ee` under `build/m8-t7-r14-main`,
with this branch's executable M8-T7 sets overlaid and a local git index for
`git ls-files`. No worktree was created. Main's code/package were retained.
Commands: `bash <snapshot>/tests/fixtures/review/<set>/run.sh <snapshot>`,
foreground, output in `build/m8-t7-r14-r*.log`; retries in
`build/m8-t7-r14-after-r*.log`. Rounds 2–4 have no runner.

`S` abbreviates `/home/wenye/projects/codetrans/achates/wt/M8-T5/build/m8-t7-r14-main`. An empty last line is recorded explicitly.

| Set | Exit | Last line |
| --- | ---: | --- |
| M8-T7-r5 | 2 | `mktemp: failed to create directory via template ‘S/build/m8-t7-r5-fixtures.XXXXXX’: No such file or directory` |
| M8-T7-r6 | 0 | `M8-T7-r6: ok (the linked source is refused before the suite build)` |
| M8-T7-r7 | 0 | `M8-T7-r7: ok` |
| M8-T7-r8 | 0 | `gate-probe exception: census exit 0; lake: census ok (no lake or lean command in the code trees outside scripts/lake.sh; 0 files of the record trees check first)` |
| M8-T7-r9 | 1 | `(empty log)` |
| M8-T7-r10 | 0 | `PASS: standalone tool refuses before starting work` |
| M8-T7-r11 | 0 | `Failed expectations: 0` |
| M8-T7-r12 | 0 | `PASS: stated scanner-worker exception retains parent context; census does not check the route` |

After the setup fix (r5) and exclusive retry (r9):

| Set | Exit | Last line |
| --- | ---: | --- |
| M8-T7-r5 | 0 | `M8-T7-r5: 0 failure(s); logs: S/build/m8-t7-r5-fixtures.Q1VQxS` |
| M8-T7-r9 | 0 | `PASS: both names preserve the missing-witness refusal` |

All eight final results are zero. r10–r12 retain their round-13 assertions.

The first r9 invocation overlapped my r5 retry's build of the same snapshot
library. Its empty outer log ended with exit 1; its library log reported
missing `AchatesProof/Array.olean` and `AchatesProof/BridgeM6.olean` while
building those targets. The overlapping builds were my validation error; this is consistent with
the transient missing-output failures. The r9
retry ran after all other snapshot runners finished, with no r9 changes.
No refusal assertion was loosened or missing prerequisite counted as a pass.
The successful r9 decisions also mention the absent draft schemas in main,
but both names reach the required missing-witness refusal specifically.

## Validation

The required foreground command ran once and passed (exit 0):
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.

One foreground `make gate` exited 2 at `make check-promise`: the five draft
package files differ from APPROVED.lock. The lock is untouched. This is not
a full gate pass; Gradle was cancelled and later steps did not finish.
The eight reviewer sets were run separately as recorded above.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.2      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.2      0.9
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  1.5   1797.2      1.6
achates fixtures lint                        ok                  0.5   1795.6      0.5
achates fixtures build                       ok                  2.3   1795.0      2.1
achates fixtures list                        ok                  1.2   1792.6      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1791.3      0.0
mutation runner self-test                    ok                 68.6   1791.0     44.6
deep verdict judge self-test                 ok                  1.1   1722.4      0.9
make check-promise                           FAILED (2)          0.0   1721.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
gradle build                                 cancelled             -        -        -
coverage rule (achates coverage)             ok                  2.6   1791.3      0.9
licenses of the public fixtures (achates licenses check) ok                  7.4   1791.3      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    353.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.9  factor 1.00
total FAILED wall=210.6 budget=600 limit=1800.0 C=408.8 f=1.00 judged=408.8 Q=2/1 S=1200.0
```

`make t0`: exit 0; wall 16.0 s, CPU 31.0 s, factor 1.00, judged 31.0 s,
share 120.0 CPU s. The ordinary pre-commit hook remains enabled. Raw logs
stay under `build/`; no raw evidence is committed.

