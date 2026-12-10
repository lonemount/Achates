status: approved

Recommendation: approve this scoped second opinion; no findings remain open.
The person decides package approval. This does not update APPROVED.lock.

## Scope and property

M8-T7, round 13, Order 13d, lane L1 (cores 8 and 10); no timed probes.
Initial tree clean at `9f6ef8390`; main's first-parent prerequisite passed:
`adbc50cc4`, Merge M8-T5aa. Read the two requested diffs:
`git diff f849e909a -- docs/promise/` and
`git diff 65d2403ab..main -- scripts/lake.sh scripts/gate.sh docs/proof-regression.md`.
The only package file changed is `proof-templates.md`; no schema or assumption
word changes. Main's diff changes comments/documentation only.

Read only my round-12 review, its F1, and the cited code for the changed
sentences. Unchanged text/code retains round 12's reading. No other file
under `docs/reviews/`, or note, was opened. The required STATUS and plan reads
exposed summaries of the other review; those were not used as independent
evidence. Apart from the expressly requested prerequisite log, history was
read as `git log --format='%h %ad'`, without subjects.

Property: the package must describe main's actual proof-checking routes and
limits, distinguishing the checked entry call from the scanner's direct
worker start. Its finite-form census must not be credited with establishing
the worker invariant that the reviewer must read in code.

## F1 — resolved: the scanner worker exception

**Sentence.** Section 1 now says the script is the one Lean route “but for
two starts of the running toolchain's `lean`”, naming the host probe and
scanner workers. Section 5 requires the worker start to be as section 1
states and says “which no check holds”. The matching main header and
`docs/proof-regression.md` now say the same thing.

**Scenario.** One inert definition scanned by main's actual scanner starts
one worker directly through `IO.appPath`, after one wrapper preflight. This
was round 12's counterexample to the universal route sentence. It now falls
under the explicit exception. Main `scripts/scan_sources.lean:50–70,86–112`
uses the same script/root arguments, no separate environment or cwd, and
sets the child directory to the same `dir`. `scripts/check-proof-statements.sh:188–198`
builds AchatesProof and starts the parent through the wrapper.

The adapted r12 set pins the complete spawn record and observes equal
parent/child executable, cwd, LEAN_SYSROOT, LEAN_PATH and PATH. Contexts are
escaped onto single lines before comparison. The inherited sysroot is
nonempty. The pinned toolchain's `Lean/Util/Path.lean:180–187` returns that
variable before its process-start fallback; `lake/Lake/Config/Env.lean:302`
sets it. These API observations concern the newly cited invariant only.
No new file IO or process start is added by instrumentation; it logs state.

**Repair and owners.** Resolved by M8-T5b's explicit exception/limit and the
builder's matching main text. Reviewer adaptation: withdraw the old
universal-route assertion, retain the direct start as a positive control,
and check the stated invariant. Main's census still does not enforce it;
this fixture's check does not change that package limit.

## F2 — resolved: r11's session-specific branch dependency

**Sentence.** Section 1 says the gate runs reviewer directories with a
`run.sh` on its checkout. The task requires those sets to pass on an archive
of main with this branch's M8-T7 sets added.

**Scenario.** The archived tree has no M8-T3a/b/c refs. The old r11 driver
raises `RuntimeError: cannot read required branch M8-T3a` after its two F3
controls pass. Its F4 loop was a previous session's branch inspection,
not a main-checkout regression. This is a reviewer-set defect, not a
counterexample to the amended package.

**Repair and owner.** Reviewer: withdraw that loop explicitly, retaining
its completed round-12 evidence in the historical review. No missing-ref
case is silently counted as success. The two literal-lint/prelude controls
remain executable and pass; the normal census reads the actual tracked
sets. No product or package repair is required.

## Other changed sentences checked

- **Host-probe exception:** `main:scripts/gate-probe.sh:6–24` re-enters with
  an empty environment and invokes the absolute toolchain Lean on its own
  probe file. The r8 census control admits that named exception. No new
  ambiguity was found in the amended route sentence.
- **Notes programs run by tiers:** the concrete M3-T3c oracle scenario is
  supported by `run.sh:86–91` (compile Json/OwnCheck and run Manifests3c,
  whose calls use both); the deep GClosure scenario by M5-T2a `run.sh:70,552–554`.
  These cited runners support the replacement of “no tier, step or set
  runs” with the two named uses. No note was opened or executed as evidence.
- **Census success text and shell locations:** main's actual ok line is
  unchanged (now line 630 after the header grew). The amended header
  explicitly limits it to the listed forms and allowed entries. r8 admits
  the two unlisted shell spellings while refusing literal `lake`, and r12
  admits the original scanner's direct computed start. These scenarios
  agree with the changed sentence; neither success asserts universal routing.
  The expanded list of shell locations removes the stale “four places”.
- **Section 5 and amendment history:** section 5 now uses the same two
  exceptions and expressly assigns the worker invariant to code reading.
  The changed metadata describes this text-only amendment; the diff has no
  schema change. The forbidden summary note was not consulted to validate
  its historical inventory. No additional program scenario arises from
  the round-count edit.

## Every executable M8-T7 set on main

Snapshot: `git archive main` extracted under `build/m8-t7-r13-main`, with
this branch's `tests/fixtures/review/M8-T7-r*/` overlaid. A local git index
records the archive for checks using `git ls-files`; no worktree was entered
or created. Main's code and package were retained. Each command was
`bash <snapshot>/tests/fixtures/review/<set>/run.sh <snapshot>`, foreground,
with output under `build/m8-t7-r13-before-r*.log`. Only the changed sets were
rerun, under `build/m8-t7-r13-after-r*.log`. Rounds 2–4 have no run.sh.

The pair (set, exit, last line) for every original run follows. `S` abbreviates
`/home/wenye/projects/codetrans/achates/wt/M8-T5/build/m8-t7-r13-main` only.

| Set | Exit | Last line |
| --- | ---: | --- |
| M8-T7-r5 | 0 | `M8-T7-r5: 0 failure(s); logs: S/build/m8-t7-r5-fixtures.PI7i42` |
| M8-T7-r6 | 0 | `M8-T7-r6: ok (the linked source is refused before the suite build)` |
| M8-T7-r7 | 0 | `M8-T7-r7: ok` |
| M8-T7-r8 | 0 | `gate-probe exception: census exit 0; lake: census ok (no lake or lean command in the code trees outside scripts/lake.sh; 0 files of the record trees check first)` |
| M8-T7-r9 | 0 | `PASS: both names preserve the missing-witness refusal` |
| M8-T7-r10 | 0 | `PASS: standalone tool refuses before starting work` |
| M8-T7-r11 | 1 | `RuntimeError: cannot read required branch M8-T3a` |
| M8-T7-r12 | 1 | `FAIL F1: a scanner worker starts Lean directly, outside scripts/lake.sh` |

After the explicit adaptations above:

| Set | Exit | Last line |
| --- | ---: | --- |
| M8-T7-r11 | 0 | `Failed expectations: 0` |
| M8-T7-r12 | 0 | `PASS: stated scanner-worker exception retains parent context; census does not check the route` |

No set is left failing on main. r9's decision also reports the absent draft
templates in main's package, but the asserted missing-witness reason occurs
for both names; its expected refusal is not merely an unrelated failure.
Tooling drivers have no JVM fixture marker or `achates evidence` kind
(`docs/fixture-format.md` section 1); their executable runners are evidence.

## Validation

The required foreground root command ran once and passed (exit 0):
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
One foreground `make gate` exited 2 at `make check-promise`: the five draft
package files differ from APPROVED.lock. This is not a full gate pass;
Gradle was cancelled and later steps did not finish. The lock is untouched.
The reviewer sets were run separately as recorded above. No raw log is committed.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.2      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.2      0.9
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1797.2      1.6
achates fixtures lint                        ok                  0.5   1795.6      0.5
achates fixtures build                       ok                  1.9   1795.1      2.1
achates fixtures list                        ok                  1.1   1793.1      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1791.9      0.0
mutation runner self-test                    ok                 56.0   1791.6     44.2
deep verdict judge self-test                 ok                  1.1   1735.6      0.9
make check-promise                           FAILED (2)          0.0   1734.4      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 cancelled             -        -        -
coverage rule (achates coverage)             ok                  3.0   1791.9      0.9
licenses of the public fixtures (achates licenses check) ok                  7.4   1791.9      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    304.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.6  cpu   0.9  factor 1.09
total FAILED wall=185.6 budget=600 limit=1800.0 C=358.9 f=1.09 judged=329.3 Q=2/1 S=1200.0
```

`make t0`: exit 0; wall 6.8 s, CPU 7.9 s, factor 1.07, judged 7.3 s,
share 120.0 CPU s. The ordinary pre-commit hook remains enabled.
