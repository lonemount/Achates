status: approved

Recommendation: accept the scoped round-15 amendment. No findings remain
open in this second opinion; the person decides whether to approve the package.

## Scope and property

M8-T7, Order 15d, lane L1 (cores 8 and 10); nothing timed. The initial tree
was clean at `0c241f712`. Main's prerequisite passed: `09253624f`,
`Merge M8-T5ac`. Read `git diff 271e188d7 -- docs/promise/`,
`git diff 1420746ee..main -- scripts/lake.sh docs/proof-regression.md`,
my round-14 file, and the code cited by step 15d and the changed sentences.
No other review or note was opened. STATUS/plan summaries of other reviews
were not used as evidence. Apart from the expressly required prerequisite,
history was read with `git log --format='%h %ad'`, without subjects.
Unchanged text and code keep round 14's reading.

Property: each amended sentence must describe main's actual checking scope
without strengthening the census's guarantee. The scanner worker's inherited
binary, environment and build remain a code-reading invariant, distinct from
the parent's checked entry call and not established by the census.

## Changed sentences and concrete scenarios

- **Main's header and proof-regression route sentence:** “the files the
  census reads” and “every tracked file but *.md and the data kinds”. A
  tracked `ReviewScope.md` containing `lake --version` is excluded by
  `scripts/lake.sh:626`; the same text in `ReviewScope.txt` is skipped as
  data by lines 589–595. The same text in `ReviewScope.sh` is refused.
  Separate census runs against these three inputs returned 0, 0 and 1,
  respectively; no probe command was executed. The changed scope agrees
  with the header's kind definitions at lines 68–70 and the implementation.
  No repair needed.
- **Section 1's note-program sentence:** “a set may compile or run one in
  a step of a tier”, with “as its oracle” removed. Main's
  `tests/fixtures/review/M4-T4b/run.sh:75–77` asks `objdocs.py` for random
  inputs; `tests/fixtures/review/M3-T4a/tools/objdocs.py:54–59` calls
  `gen.gen_doc` and serializes those generated inputs. A note program can
  supply inputs rather than expected answers. The amended sentence covers
  that scenario without changing when the set runs. No repair needed.
- **Section 1's route sentence:** the caller enumeration and “for three
  projects' tests” are removed. For a run reading a linked `lean/` path,
  `LakeRoute.rootOf` uses the real directory's parent;
  `LakeRoute.command` constructs `<root>/scripts/lake.sh --root <root>
  -C <dir> …`. A Gradle version query also calls the script by its path
  (`JavaModulePlugin.java:108–123`, particularly 115–118). Removing the
  list and count preserves those rules and requires no assertion about
  the number of callers. No repair needed.
- **Worker and entry-call distinction retained:** a scan of a separate
  target still enters through the checked checkout's wrapper, with the
  same absolute script supplied to `--run` and `--script`
  (`scripts/check-proof-statements.sh:188–198`). The worker spawn at
  `scripts/scan_sources.lean:112–113` supplies neither a new environment
  nor a working directory. Section 1 retains the same exception and
  explicitly says that no census rule checks this invariant. r5 exercises
  a separate target; r12 pins the spawn record and compares parent/child
  executable, cwd, LEAN_SYSROOT, LEAN_PATH and PATH. Round 14's reading
  is preserved. No repair needed.
- **Amendment history:** the round-14 timestamp and description are
  corrected and the round-15 paragraph records the two removals above.
  The claim “no schema change” agrees with the diff: no template block,
  fingerprint or assumption word changed. This history grants no new
  checking guarantee. No repair needed.

Findings F<n>: none. No package, builder or reviewer-set repair is required.

## Every executable M8-T7 set on main

Snapshot: `git archive main` at `09253624f`, extracted under
`build/m8-t7-r15-main`, with this branch's `tests/fixtures/review/M8-T7-r*/`
overlaid. Main's code and package were retained. A local git index supplies
the census's tracked-file view; every main tracked file is present in it.
No worktree was created. Rounds 2–4 have no runner.

Each command ran sequentially in the foreground on cores 8 and 10:
`bash <snapshot>/tests/fixtures/review/<set>/run.sh <snapshot>`.
Logs: `build/m8-t7-r15-r<n>.log`; pairs recorded in
`build/m8-t7-r15-results.tsv`. `S` below abbreviates
`/home/wenye/projects/codetrans/achates/wt/M8-T5/build/m8-t7-r15-main`.

| Set | Exit | Last line |
| --- | ---: | --- |
| M8-T7-r5 | 0 | `M8-T7-r5: 0 failure(s); logs: S/build/m8-t7-r5-fixtures.P5JWMu` |
| M8-T7-r6 | 0 | `M8-T7-r6: ok (the linked source is refused before the suite build)` |
| M8-T7-r7 | 0 | `M8-T7-r7: ok` |
| M8-T7-r8 | 0 | `gate-probe exception: census exit 0; lake: census ok (no lake or lean command in the code trees outside scripts/lake.sh; 0 files of the record trees check first)` |
| M8-T7-r9 | 0 | `PASS: both names preserve the missing-witness refusal` |
| M8-T7-r10 | 0 | `PASS: standalone tool refuses before starting work` |
| M8-T7-r11 | 0 | `Failed expectations: 0` |
| M8-T7-r12 | 0 | `PASS: stated scanner-worker exception retains parent context; census does not check the route` |

All eight passed on their first invocation; no set was adapted or withdrawn.
In particular r10–r12 remain consistent with the amended text. r9 reaches
the required missing-witness refusal for both names, in addition to the
absent-draft-schema refusals expected from main's package.

The supplementary census inputs and output are under
`build/m8-t7-r15-census-scope/`. To reproduce, index a file named
`ReviewScope.md`, `.txt`, then `.sh`, separately, containing only
`lake --version`, and run main's `scripts/lake.sh --root <directory>
--census`. This tests classification without running the file.

## Validation

The required foreground Gradle command ran once and passed (exit 0):
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`.
Raw logs stay under `build/`; no raw evidence is committed.

One foreground `make gate` exited 2 at `make check-promise`: the five
draft package files differ from APPROVED.lock. The lock is untouched.
This is not a full gate pass: Gradle was cancelled and later steps did not
finish. The reviewer sets passed separately as recorded above.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.2      0.0
lake callers (scripts/lake.sh --census)      ok                  0.6   1799.2      0.9
content hash of the checkout                 ok                  0.8        -        -
install the achates command                  ok                  1.6   1797.2      1.6
achates fixtures lint                        ok                  0.5   1795.6      0.5
achates fixtures build                       ok                  2.3   1795.0      2.2
achates fixtures list                        ok                  1.3   1792.6      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.2   1791.3      0.0
mutation runner self-test                    ok                 56.3   1791.0     44.8
deep verdict judge self-test                 ok                  1.2   1734.6      0.9
make check-promise                           FAILED (2)          0.0   1733.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.7      0.0
gradle build                                 cancelled             -        -        -
coverage rule (achates coverage)             ok                  3.3   1791.3      0.9
licenses of the public fixtures (achates licenses check) ok                  7.6   1791.3      2.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    304.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=200000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.7  cpu   0.9  factor 1.00
total FAILED wall=186.5 budget=600 limit=1800.0 C=359.9 f=1.00 judged=359.9 Q=2/1 S=1200.0
```

`make t0`: exit 0; wall 6.6 s, CPU 7.7 s, factor 1.00, judged 7.7 s,
share 120.0 CPU s. The ordinary pre-commit hook remains enabled.
