# M6-T4a — main merge and section-number continuation

Builder-trusted, 2026-10-19, lane T, branch `M6-T4a`.
Review range: `main...M6-T4a`.

The lane checks passed before the merge: `nproc` 4; affinity and cgroup
`cpuset.cpus.effective` `0,2,4,6`; `cpu.max` `400000 100000`.
The architect's port is `d8c0ae0b`, with decision `M6-T4a-number` in
`c6904a3a`. Main was `76cca7c9` (the preceding text's merge).
`git merge-tree --write-tree HEAD main` named only the two trusted docs as
conflicts; the plan files merged without a resolution.

## Merge resolutions

Merge: `602a6cbd4b11226f5d4bdbfbddcc0637bb515e5b`.
Parents: `c6904a3a` and `76cca7c9`.
The merge commit preserves both original 10e headings. Renumbering is
exclusively in its ordinary child commit.

| Conflicted region | Resolution |
|---|---|
| IR after L39 | Main's entire L40, the branch's entire 6.1 closed-tree lifting section, then main's entire 6a metadata section. Both sides retain their words and paragraph order. |
| IR section 7, two adjacent rows | The branch's instruction row keeps only the non-tree or inaccessible `instanceof` at step 1; main's step-4 call row retains `or a marker call fails L40`. Neither older version of either row is duplicated. |
| IR before section 11 | Main's entire 10e default-argument marker section, then the branch's entire 10e closed-class-tree section. |
| Ownership after section 3 | Main's entire data-class and marker-declaration paragraphs, then the branch's entire 3.1 closed-class-tree section. |

The resolution check compared the pre-resolution conflict file and the
resolved file: each intervening segment and the suffix were byte-identical;
only the four marked regions changed. Both full append-only bodies were
retained, with the section-7 pair selected row by row as directed. The
staged diff against the automatic merge tree named only `docs/ir-spec.md`
and `docs/ownership.md`; the role-path check passed.

## Renumbering

Ordinary commit: `8ef69be47b560ad2dafe79cf7efd4405370cc467` (direct child of the merge).
Exactly decision `M6-T4a-number`, item 3: nine `10e` to `10f` substitutions,
no other byte, in five files:

- `docs/ir-spec.md`: the closed-tree heading; two cites in 2.6.1; 6.1's opening.
- `docs/ownership.md`: two cites in 3.1.
- `docs/naming.md`: its closed-tree cite.
- `docs/notes/m6-t4a-text.md`: the sentence identifying the V1–V6 section.
- `docs/notes/m6-t4a-text-check.py`: the full heading it finds.

The three docs contain respectively 4, 2 and 1 occurrences of `10f`.
Their `10e` counts are 4, 1 and 1, equal to main's. The earlier reviews,
decisions and round notes keep their historical section numbers.

## STATUS rule 5

Separate STATUS-only commit: `cb8da515b3d5f3b5b92237038d8e644dbdfdb129`.
I read `git diff main -- STATUS.md` after the union merge. The cleanup
retains main's current text byte for byte and adds only this task's current
Done entry. It removes stale union-restored header, old Done and answered
Needs-a-human entries, and replaces the task's port/in-progress and old
Done records with the current result. The historical records remain in
Git and the earlier notes/reviews. Main's task list and waiting lines stay
exactly as on main. The new Done entry stripped from the file reproduces
main's STATUS byte for byte.

## Validation

The required foreground command, after merging and resolving main and
before the first commit, passed, exit 0, W314.301 s:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

IR results: 164 tests, zero failures/errors/skips. After the STATUS edit,
the same foreground command passed again, exit 0, W0.410 s. An intervening
unchanged warm invocation also passed in W0.418 s. These are elapsed times;
the shell's user/system times exclude detached Gradle-daemon CPU.

The existing focused text probe passed on the resolved and renumbered
docs, with its files unchanged:

```sh
python3 tests/fixtures/review/M6-T4a/tools/text4a.py .
```

Result: **30 ok, 0 failed**, including all 17 closed-tree patches, F1's
step-1/step-3 partition, F2's call stage, F3's inclusive wording and N4.
The historical builder acceptance's comparisons against its pre-merge
validator tables were not rerun: main intentionally supplies its approved
marker/type-table changes. The merge-specific checks above preserve both
approved texts, and the reviewer performs the limited round independently.

Every commit uses the ordinary hook. Merge T0 passed W20.0 s,
C/f52.1/240 s: full goldens equal (1,903 IR and manifests, 9,830 Lean);
smoke differential 14,170/14,170 methods, 678,810 rows, zero mismatches,
timeouts or crashes (memoized). The renumbering hook completed every step
ok but exceeded only the total CPU share, W160.1 s, C/f348.8/240 s. No
step was cut or failed. CLAUDE.md's budget-only T0 rule permits a retry
after the one-minute load is low: load was 2.22 when read and 1.88 at the
retry. The unchanged retry passed W5.4 s, C/f6.5/240 s. STATUS cleanup's
hook passed W5.6 s, C/f6.6/240 s. No hook was bypassed.

No new gate runs in this continuation, by the person's explicit brief;
the prior text gate is recorded in `m6-t4a-gate.md`, and the operator's
merge gate decides. This continuation changes docs only; no affected deep
or fixture/pin changes. The limited reviewer round is requested in
`docs/reviews/M6-T4a.md`, on the merge's resolutions and the renumbering
commit. PLAN 3, 4, 6, 7 and 8; ir-spec 2.6.1, 3.2.4, 3.3, 4.1, L40,
6.1, 6a, 7, 7.3, 10e/10f; ownership 3/3.1; naming's closed-class-tree
section supply the contracts. No new API/spec behavior was inferred.

## Merge hook

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.1        -        -
gradle test (excluding deep, gate)           ok                  0.5    176.2      0.3
install the achates command                  ok                  0.1    175.2      0.1
achates fixtures lint                        ok                  0.2    175.1      0.3
achates fixtures build (--affected)          ok                  1.0    174.8      1.9
achates fixtures list                        ok                  0.3    173.8      0.5
golden IR and Lean of the fixtures (--affected) ok                  1.2    173.4      2.2
lake build AchatesExec                       ok                  0.1    177.3      0.0
achates diff --affected --profile smoke      ok                 12.0    172.1     41.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      5.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total ok wall=20.0 budget=60 limit=180.0 C=52.1 f=1.00 judged=52.1 Q=4/1 S=240.0
```

## Renumber hook, budget-only

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
gradle test (excluding deep, gate)           ok                154.4    176.7      0.4
install the achates command                  ok                  0.1     21.7      0.1
achates fixtures lint                        ok                  0.2     21.6      0.3
achates fixtures build (--affected)          ok                  0.3     21.4      0.4
achates fixtures list                        ok                  0.3     21.0      0.5
golden IR and Lean of the fixtures (--affected) ok                  0.3     20.6      0.5
lake build AchatesExec                       ok                  0.1    177.8      0.0
achates diff --affected --profile smoke      ok                  0.2     20.3      0.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -    345.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    160.1  took   0.5  cpu   0.8  factor 1.00
total FAILED, over budget wall=160.1 budget=60 limit=180.0 C=348.8 f=1.00 judged=348.8 Q=4/1 S=240.0 (wall over the budget)
make: *** [Makefile:20: t0] Error 1
```

## Renumber hook, passing retry

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    176.3      0.1
achates fixtures lint                        ok                  0.2    176.2      0.3
achates fixtures build (--affected)          ok                  0.3    176.0      0.4
achates fixtures list                        ok                  0.4    175.6      0.5
golden IR and Lean of the fixtures (--affected) ok                  0.3    175.2      0.4
lake build AchatesExec                       ok (memoized)       0.0        -        -
achates diff --affected --profile smoke      ok                  0.2    174.9      0.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      4.1
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total ok wall=5.4 budget=60 limit=180.0 C=6.5 f=1.00 judged=6.5 Q=4/1 S=240.0
```

## STATUS cleanup hook

```text
tier t0: step                                result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
gradle test (excluding deep, gate)           ok (memoized)       0.0        -        -
install the achates command                  ok                  0.1    176.2      0.1
achates fixtures lint                        ok                  0.2    176.1      0.3
achates fixtures build (--affected)          ok                  0.3    175.8      0.4
achates fixtures list                        ok                  0.3    175.5      0.5
golden IR and Lean of the fixtures (--affected) ok                  0.3    175.1      0.4
lake build AchatesExec                       ok                  0.1    177.8      0.0
achates diff --affected --profile smoke      ok                  0.2    174.8      0.3
gradle daemons                               accounting            -        -      0.0
the gate's own shell                         accounting            -        -      4.3
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total ok wall=5.6 budget=60 limit=180.0 C=6.6 f=1.00 judged=6.6 Q=4/1 S=240.0
```
