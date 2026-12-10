status: approved

Recommendation: accept the scoped round-16 amendment. No findings remain
open in this second opinion; the person decides whether to approve the package.

## Scope and property

M8-T7, lane L1 (cores 8 and 10); nothing timed. The initial tree was clean
at `522ea68c6`. Main is `09253624f`, `Merge M8-T5ac`, satisfying the
prerequisite and unchanged since round 15. The requested `16d` heading
does not exist: `git show M8-T5:plan/M8-tasks.md` line 162 calls this
scoped second-opinion step **16a**. That step specifies the requested
version-line review and the two historical diffs; it cites no new main-code
lines. I followed that scope, with the task's broader requirement to run
every executable M8-T7 set.

Read the change since `9c6f603e7`, my own round-15 review, and the package
diffs `a4e63544e..271e188d7` and `271e188d7..9c6f603e7` named by 16a.
No other review file or note was opened. STATUS/plan descriptions of other
reviews were not used as evidence. Except for the expressly required main
prerequisite, log output used `git log --format='%h %ad'`, without subjects.

Property: the amended version-history sentence must attribute each removal
to the round that actually made it, without changing the package's checking
guarantees. Unchanged text and code keep my round-15 reading, including the
scanner-worker invariant and its distinction from a checked entry call.

## Changed sentences and concrete scenarios

- **Round-14 sentence:** “sections 1 and 5 drop counts, lists and
  enumerations” now includes “the callers listed in the sentence on a
  file that reaches Lake only through a call of the script”. Consider
  comparing section 1 immediately before and after round 14. At
  `a4e63544e`, that sentence contains “(itself, the CLI, Gradle, `make`,
  the emitter's test helper)”; at `271e188d7`, it does not. The separate
  “Of the one way” sentence still enumerates CLI routes and other callers
  at `271e188d7`; `271e188d7..9c6f603e7` removes that enumeration in
  round 15. Naming the particular sentence, and dropping “the” before
  “counts”, accurately describes the round-14 removals without claiming
  that every such list disappeared then. The same historical diff removes
  the note-program count/names, shell-place list, and numeric list of files
  given a check line; it narrows the ok-line pin to the census self-test
  and clarifies the worker/parent distinction. No repair needed.
- **Appended round-16 sentence:** records this as a change to the round-14
  history sentence. The concrete scenario is a reader comparing the
  package at `9c6f603e7` with this branch. Only line 3 of
  `docs/promise/proof-templates.md` differs: the two substitutions above
  and the appended round-16 record. All text below it is byte-for-byte
  unchanged; no other promise file changes. No new runtime assertion,
  schema, fingerprint or assumption word is introduced. The history
  record agrees with the task's supplied scope and my round-15 approval.
  No repair needed.

Findings F<n>: none. No package repair (M8-T5b), builder repair, or
reviewer-set repair is required. This review does not independently reopen
the unchanged code or certify the wording of another review.

## Every executable M8-T7 set on main

Snapshot: `git archive main` at `09253624f`, extracted under
`build/m8-t7-r16-main`, overlaid with this branch's tracked
`tests/fixtures/review/M8-T7-r*/`. Main's code and package are retained.
A local git index contains every tracked main file plus the branch's sets,
so the census sees the intended tracked tree. No worktree was created.
Rounds 2–4 have no runner.

Each runner executes sequentially in the foreground:
`bash <snapshot>/tests/fixtures/review/<set>/run.sh <snapshot>`.
Logs are `build/m8-t7-r16-r<n>.log`; the result triples are in
`build/m8-t7-r16-results.tsv`.

`S` abbreviates `/home/wenye/projects/codetrans/achates/wt/M8-T5/build/m8-t7-r16-main`.

| Set | Exit | Last line |
| --- | ---: | --- |
| M8-T7-r5 | 0 | `M8-T7-r5: 0 failure(s); logs: S/build/m8-t7-r5-fixtures.d8MVQt` |
| M8-T7-r6 | 0 | `M8-T7-r6: ok (the linked source is refused before the suite build)` |
| M8-T7-r7 | 0 | `M8-T7-r7: ok` |
| M8-T7-r8 | 0 | `gate-probe exception: census exit 0; lake: census ok (no lake or lean command in the code trees outside scripts/lake.sh; 0 files of the record trees check first)` |
| M8-T7-r9 | 0 | `PASS: both names preserve the missing-witness refusal` |
| M8-T7-r10 | 0 | `PASS: standalone tool refuses before starting work` |
| M8-T7-r11 | 0 | `Failed expectations: 0` |
| M8-T7-r12 | 0 | `PASS: stated scanner-worker exception retains parent context; census does not check the route` |

All eight passed on their first invocation. No set was adapted or withdrawn.
In particular, r10–r12 retain the amended text’s reading; r9 reaches the
missing-witness refusal for both names despite main’s still-approved
package lacking the draft schemas.

## Validation

The required foreground command ran once and passed (exit 0):
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.

One foreground `make gate` exited 2 at `make check-promise`: the five
unapproved draft package hashes differ from `APPROVED.lock`. The lock is
untouched. This is not a gate pass: Gradle was cancelled and later steps
did not finish. The eight review sets passed separately as recorded above.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.1      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.1      0.9
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1797.1      1.7
achates fixtures lint                        ok                  0.5   1795.5      0.5
achates fixtures build                       ok                  2.5   1794.9      2.1
achates fixtures list                        ok                  1.3   1792.4      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1791.1      0.0
mutation runner self-test                    ok                 54.8   1790.8     44.3
deep verdict judge self-test                 ok                  1.2   1735.9      0.9
make check-promise                           FAILED (2)          0.0   1734.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
gradle build                                 cancelled             -        -        -
coverage rule (achates coverage)             ok                  2.7   1791.1      0.9
licenses of the public fixtures (achates licenses check) ok                  7.3   1791.1      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    300.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.7  cpu   0.9  factor 1.00
total FAILED wall=184.0 budget=600 limit=1800.0 C=355.1 f=1.00 judged=355.1 Q=2/1 S=1200.0
```

`make t0` passed (exit 0): wall 6.6 s, CPU 7.7 s, factor 1.04,
judged 7.4 s against a share of 120.0 CPU s. `git diff --check` passed.
The ordinary commit hook remains enabled. Raw logs stay under `build/`:
`m8-t7-r16-gradle.log`, `m8-t7-r16-gate.log`, and `m8-t7-r16-t0.log`.

