# M6-F4 round-1 repair handoff

2026-10-20, builder-trusted, branch `M6-F4`, starting at `edc69b5a1`.

The review's sole finding, F1, concerns `tests/fixtures/CATALOG.md`:
section 3.14 and its thirteen rows disappeared when section 3.15 was added.
`docs/reviews/M6-F4.md` assigns the repair to the test writer.
`agents/paths.toml` permits that role to change the catalog and excludes it
from builder-trusted. The pre-commit hook enforces the role's paths.

The prepared patch, `docs/notes/m6-f4-catalog-restoration.patch`, restores
section 3.14 immediately before 3.15, byte for byte from main at
`2e6307c69ee9c7352e3111e29670f78192a8be52`. Its twenty added lines include
the thirteen original rows. No fixture, golden, catalog, review verdict,
trusted component or governance file was changed by this follow-up.

Validation before applying the patch:

- `python3 tests/fixtures/review/M6-F4/tools/catalog7.py . --plant`:
  fourteen F1 errors (the missing section and thirteen missing rows);
  all six plants caught.
- `bash tests/fixtures/review/M6-F4/run.sh .`: exit 1, check 3 alone fails
  on F1. Check 1 passes (43 methods, 26 plants), check 2 passes (54 method
  records, 28 accepted records, three checker pins, 91 plants), and
  check 4 passes (14 probe lines).
- The unchanged `catalog7.py` checker evaluated against the restored
  catalog text in memory: zero errors, all six plants caught.
- `git apply --check docs/notes/m6-f4-catalog-restoration.patch`: passes.
  This checks applicability without changing the catalog.

The test-writer step on this branch can apply the prepared restoration:

```sh
git apply --check docs/notes/m6-f4-catalog-restoration.patch
git apply docs/notes/m6-f4-catalog-restoration.patch
```

After that repair, validate the unchanged review set and run the gate.
Only when those pass should `docs/reviews/M6-F4.md` become
`status: requested (round 2)`, preserving the round-1 report and adding
the restoration and validation record. Keep the catalog repair in a
test-writer commit; builder-trusted cannot commit that path.

`make gate`: FAILED, make exit 2, at review fixtures M6-F4 (F1).
The set took 33.4 wall seconds and 19.9 CPU seconds. Completed rows passed;
queued work was cancelled after the failure, so this is not a full
successful gate. Total wall 164.1/1800 seconds, raw CPU 415.4 seconds,
factor 1.03, judged CPU 403.3/2400 seconds, Q 4/1. No budget or wall-limit
failure. Host load sampled after completion: `10.89 7.95 8.22`.

The T1 output is retained here for the triage step to copy into
`docs/runs/M6.md`, which is outside builder-trusted's allowed paths.
No gate rerun was made on the unrepaired tree.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  0.1   1797.1      0.2
achates fixtures lint                        ok                  0.3   1795.9      0.4
achates fixtures build                       ok                  1.1   1795.5      1.9
achates fixtures list                        ok                  0.4   1794.4      0.6
no forbidden keyword in AchatesExec          ok                  0.0   1793.9      0.0
mutation runner self-test                    ok                 18.8   1793.9     49.1
deep verdict judge self-test                 ok                  0.3   1775.1      1.1
make check-promise                           ok                  0.0   1774.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.0
review fixtures: M6-F4                       FAILED (1)         33.4   1674.4     19.9
review fixtures: C1-S5-f1                    ok                 19.9   1708.6     20.5     1.15     17.7         0/0ms
review fixtures: M1-S1                       ok                 14.4   1689.1     11.0     none     11.0         3/3ms
review fixtures: M1-T1d                      ok                  0.1   1711.3      0.0
review fixtures: M2-T1a                      ok                  0.3   1712.0      0.2
review fixtures: M2-T1d                      ok                  0.1   1711.6      0.0
review fixtures: M2-T1e                      ok                  0.2   1712.0      0.1
review fixtures: M3-D2spike                  cancelled             -        -        -
review fixtures: M3-T12                      ok                 38.4   1711.1     12.9     1.15     11.1         4/5ms
review fixtures: M3-T3c                      ok                 46.6   1688.5     30.4
review fixtures: M3-T6                       ok                 22.2   1711.5     22.2     1.15     19.2         1/1ms
review fixtures: M4-T3a                      cancelled             -        -        -
review fixtures: M5-F3a                      cancelled             -        -        -
build of generated code                      ok                 39.7   1712.0     45.7
conformance --profile quick                  ok                  3.3   1712.0      3.9
determinism check (extract, lean twice, cmp) ok                 30.0   1672.6     18.5
diff --profile quick, fixtures + generated   cancelled             -        -        -
coverage rule (achates coverage)             ok                  0.8   1793.9      0.9
licenses of the public fixtures (achates licenses check) ok                  2.5   1793.9      2.4
gradle daemons                               accounting            -        -     17.3
the gate's own shell                         accounting            -        -    155.0
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.03
  at     87.9  took   1.2  cpu   0.9  factor 1.17
  at    109.1  took   1.1  cpu   0.9  factor 1.15
  at    130.3  took   1.2  cpu   0.9  factor 1.12
  at    151.6  took   1.9  cpu   1.0  factor 1.19
total FAILED wall=164.1 budget=600 limit=1800.0 C=415.4 f=1.03 judged=403.3 Q=4/1 S=2400.0
```

`make t0`: PASS, exit 0, all nine check rows ok (Gradle tests memoized).
Wall 6.2/180 seconds, raw CPU 7.4 seconds, factor 1.02, judged CPU
7.2/240 seconds, Q 4/1. `git diff --check` passes. The commit uses the
normal hooks and the builder-trusted role.
