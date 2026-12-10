# M6-S2: the gate after the status trim (lane T, 2026-10-24)

The one `make gate` the brief of part 1 asks for, on `dbe8a2fc6` (the trim committed), lane T (`cpuset.cpus.effective` `0,2,4,6`, nproc 4, `cpu.max` 400000 100000), 03:54:34 to 03:57:46 UTC, `/proc/loadavg` 0.17 at the start. The architect cannot write `docs/runs/` (`agents/paths.toml`), so the record is here; the log is `docs/notes/m6-s2/gate.log.gz`. Judged by CLAUDE.md's rule: a step failed, so the gate is red; no step was over its cap or ended by the limit.

## The table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.6        -        -
install the achates command                  ok                  0.4   1796.5      0.3
achates fixtures lint                        ok                  0.6   1791.9      0.5
achates fixtures build                       ok                  1.4   1791.2      2.0
achates fixtures list                        ok                  0.4   1789.8      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1789.3      0.0
mutation runner self-test                    ok                 17.8   1789.3     45.6
deep verdict judge self-test                 ok                  0.3   1771.4      1.0
make check-promise                           ok                  0.0   1771.1      0.0
lake build AchatesExec AchatesProof conformance ok                  7.7   1797.7     25.0
review fixtures: M6-T4e                      FAILED (1)         36.1   1653.9     29.1
review fixtures: M2-T1a                      ok                  0.1   1654.5      0.1
review fixtures: M2-T1d                      ok                  0.2   1654.2      0.1
review fixtures: M2-T1e                      ok                  0.1   1654.4      0.1
review fixtures: M3-T3b                      cancelled             -        -        -
review fixtures: M6-S1-f4                    ok                 31.1   1650.8     15.2     1.09     13.9       31/26ms
review fixtures: M6-T6                       cancelled             -        -        -
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  3.5   1654.4      3.9
coverage rule (achates coverage)             ok                  0.9   1789.3      0.9
licenses of the public fixtures (achates licenses check) ok                  2.3   1789.3      2.2
gradle daemons                               accounting            -        -      5.2
the gate's own shell                         accounting            -        -    237.5
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    145.5  took   0.9  cpu   0.8  factor 1.04
  at    166.5  took   1.1  cpu   0.9  factor 1.09
total FAILED wall=191.3 budget=600 limit=1800.0 C=370.2 f=1.00 judged=370.2 Q=4/1 S=2400.0
```

## The failed set, as the gate printed it

```text
== review fixtures: M6-T4e (ran in the background)
== 1. lint and build (--with-waiting)
ok   lint: the four fixtures' headers
ok   build: 6 units (Boundary4e.kt and Round4e.kt under kotlinc, Boundary4eJ.java and Round4eJ.java under javac and ecj)
== 2. achates evidence on each fixture (verdicts, reasons, the differential of the ACCEPT parts)
ok   evidence Boundary4e.kt: evidence: 11 method(s) judged, 11 pass, 0 pending, 0 fail, milestone M6, 9 differential result(s) read
review/M6-T4e/Boundary4eJ.java [javac] review4e.Boundary4eJ#tag(Lreview4e/JS;)I: diff+monitor: the differential: error: L2: `lake build` failed in /home/wenye/projects/codetrans/achates/wt/M6-S2/build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ:
review/M6-T4e/Boundary4eJ.java [javac] review4e.Boundary4eJ#mid(Lreview4e/JS;)I: diff+monitor: the differential: error: L2: `lake build` failed in /home/wenye/projects/codetrans/achates/wt/M6-S2/build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ:
review/M6-T4e/Boundary4eJ.java [javac] review4e.Boundary4eJ#empty(Lreview4e/JS;)I: diff+monitor: the differential: error: L2: `lake build` failed in /home/wenye/projects/codetrans/achates/wt/M6-S2/build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ:
review/M6-T4e/Boundary4eJ.java [javac] review4e.Boundary4eJ#same(Lreview4e/JS;)Lreview4e/JS;: diff+monitor: the differential: error: L2: `lake build` failed in /home/wenye/projects/codetrans/achates/wt/M6-S2/build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ:
review/M6-T4e/Boundary4eJ.java [javac] review4e.Boundary4eJ#up(Lreview4e/JA;)Lreview4e/JS;: diff+monitor: the differential: error: L2: `lake build` failed in /home/wenye/projects/codetrans/achates/wt/M6-S2/build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ:
review/M6-T4e/Boundary4eJ.java [javac] review4e.Boundary4eJ#unbox(Lreview4e/JH;)I: diff+monitor: the differential: error: L2: `lake build` failed in /home/wenye/projects/codetrans/achates/wt/M6-S2/build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ:
review/M6-T4e/Boundary4eJ.java [javac] review4e.Boundary4eJ#bump(Lreview4e/JQ;)I: diff+monitor: the differential: error: L2: `lake build` failed in /home/wenye/projects/codetrans/achates/wt/M6-S2/build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ:
review/M6-T4e/Boundary4eJ.java [javac] review4e.JW#g()I: diff+monitor: the differential: error: L2: `lake build` failed in /home/wenye/projects/codetrans/achates/wt/M6-S2/build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ:
FAIL evidence Boundary4eJ.java: evidence: 20 method(s) judged, 12 pass, 0 pending, 8 fail, milestone M6, 16 differential result(s) read (wanted 20 judged, 20 pass)
ok   evidence Round4e.kt: evidence: 54 method(s) judged, 54 pass, 0 pending, 0 fail, milestone M6, 45 differential result(s) read
ok   evidence Round4eJ.java: evidence: 20 method(s) judged, 20 pass, 0 pending, 0 fail, milestone M6, 16 differential result(s) read
== 3. the node paths that the default builder does not reach (docs/fixture-format.md 9.1), hand lines against the JVM's pinned outcomes
ok   pins: 49 lines of 9 methods
ok   kotlinc review4er.Round4eKt#deep(Lreview4er/G;)I: the model gives the 7 pinned lines
ok   kotlinc review4er.Round4eKt#dag(Lreview4er/Y;)I: the model gives the 7 pinned lines
ok   kotlinc review4er.Round4eKt#callTake(Lreview4er/HW2;)I: the model gives the 17 pinned lines
ok   kotlinc review4er.Round4eKt#nulField(Lreview4er/HN;)I: the model gives the 9 pinned lines
ok   kotlinc review4er.Round4eKt#mixT(Lreview4er/HQ;)I: the model gives the 2 pinned lines
ok   kotlinc review4er.Round4eKt#asq(Lreview4er/HQ;)I: the model gives the 2 pinned lines
ok   kotlinc review4er.Round4eKt#setS(Lreview4er/S;)I: the model gives the 1 pinned lines
ok   javac review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I: the model gives the 2 pinned lines
ok   ecj review4erj.Round4eJ#deepM(Lreview4erj/JHM;)I: the model gives the 2 pinned lines
ok   plant deep TC->TE: the model gives {"v":"achates-value/0.1","ok":-1,"post":[{"h":{"s":{"review4er.C":{"t":{"review4er.TE":{}}}}}}]}, not the pin (the comparison sees the inner variant)
M6-T4e review: 16 ok, 1 failed
```

## Diagnosis

The 8 failing rows are the javac rows of `Boundary4eJ.java`; the ecj rows of the same file and every other unit pass. Each row says ``the differential: error: L2: `lake build` failed in build/fixtures-lean/javac/review/M6-T4e/Boundary4eJ:`` and the set keeps nothing after the colon (its `grep "^review/M6-T4e/"` drops the detail lines; its scratch is removed at exit). After the gate that directory did not exist: `javac/review/M6-T4e/` held `_pack-Boundary4eJ` (mtime 03:57:17) and `Round4eJ` (03:57:30); `ecj/review/M6-T4e/` held `Boundary4eJ` and `_pack-Boundary4eJ` (both 03:57:17) and `Round4eJ` (03:57:34). `build/fixtures-lean` itself was created at 03:57:16, during the gate, by its concurrent first writers (the javac directories of review/M1-S1 and review/M2-T1a carry 03:57:16): the worktree was fresh (`build/` created 03:38:58 by the Gradle warm-up), so this was the first population of the tree. `LeanBuild.operation` reports a `ProcessBuilder` that cannot start (a missing directory) as exit -1 with the exception's text on the lines the set drops, which fits the empty detail.

Run alone afterwards, with the set's environment (`ACHATES_NO_REBUILD=1`, `ACHATES_CACHE_BELOW` unset, its `JAVA_OPTS`), into a scratch under `build/s2/`:

```text
bin/achates fixtures build --with-waiting --out build/s2/fx --cache build/s2/cache tests/fixtures/review/M6-T4e
6 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M6
bin/achates evidence --with-waiting --built build/s2/fx --cache build/s2/cache tests/fixtures/review/M6-T4e/Boundary4eJ.java
evidence: 20 method(s) judged, 20 pass, 0 pending, 0 fail, milestone M6, 16 differential result(s) read
```

and `javac/review/M6-T4e/Boundary4eJ` exists afterwards. Not reproduced alone; the branch changes no code and no input of the set (its reduced `STATUS.md` is the milestone line and the empty "Waiting fixtures" section before and after the trim). The entry under "Failures under triage" in `STATUS.md` hands it to triage, and to a builder of `frontend/cli` if it is a race of the unit writers (`DiffUnits.fixtures` builds the units in parallel, 4 jobs; `LeanPackage.write`; `LeanBuild.operation`) on a cold `build/fixtures-lean`.
