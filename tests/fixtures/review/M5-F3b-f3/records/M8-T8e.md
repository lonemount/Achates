## M8-T8e — review/M5-F3b-f3 independent of timing and host load (reviewer, 2026-10-26, lane S2, cores 16–19)

For `docs/runs/M8.md` under "M8-T8e" (the reviewer's paths, `agents/paths.toml`, exclude `docs/runs/**`: triage or the
operator copies this section there). Branch `M8-T8e` from `dc15c2130` (`Merge M8-T8c`); repair `8e52dbaca`; the hand-off is
"M8-T8c", section 2. Raw output stays under `build/rv8e/` of the worktree (not committed).

### Cause (established by forcing the order, not by load)
- `S2.interrupt` (and `O2.interrupt`) sets its own interrupt flag before `Structurer.structure`, so the product's `join` throws
  at once; the started `achates-structure` worker may reach its hook (`Structurer.method`) only after the check has ended.
  `Judge.runAll` disarmed the hooks and went on while that worker still ran. The next plant's `S2.runtime` armed
  `Structurer.method` with its `IllegalStateException`; the late worker took it on its own thread, and `S2.runtime`'s worker ran
  clean: `S2.runtime FAIL no failure`, so `S2.runtime(FAIL)` joins the catch set of the plant after an S2 plant (S2d, S2e, S2b).
- Forced: `tools/forced/forced.sh <Judge.java> <out>` (a `Hooks` whose structurer worker, started under S2.interrupt's hold,
  waits for the check's thread to end and for the key to be armed again, or 3 s):

| Judge | exit | catch lines that differ from `expected/caught.txt` | late workers (err.txt) | wall |
|---|---|---|---|---|
| before (`dc15c2130`) | 1 | `S2d` `S2.runtime(FAIL) S2.checked(FAIL)`; `S2e` `S2.runtime(FAIL) S2.interrupt(FAIL)` (M8-T5f's runs C and D); `S2b` `S2.runtime(FAIL) S2.decided(FAIL)` | 3 met the armed ISE, 4 nothing armed | 27.1 s |
| repaired (`8e52dbaca`) | 0 | none (`judge: all ok`) | 7 met their own hold | 36.5 s |
| repaired, the wait removed (`String left = null;`) | 1 | the same three; moved lines printed: `plant S2.runtime FAIL no failure` | as before | 27.3 s |

### Repair (`tools/review/Judge.java` only; `8e52dbaca`)
Each check's thread is in a thread group of its own; the product's workers (`new Thread(null, ...)`) join it; `Judge.one`
returns the line only when every thread of the group has ended (120 s, then a `FAIL` line), so before `runAll` turns the plant
off and disarms the hooks. A differing catch line now prints its moved lines (product, plant). No check, plant or pin changed.

### Runs
- **Alone** (`bash tests/fixtures/review/M5-F3b-f3/run.sh .`, host 1-min load 8.4 to 9.9, other lanes busy): exit 0,
  `M5-F3b-f3 review: all ok`, 23.5 s wall, 49.1 + 2.1 CPU s; Judge 15.1 s, `--g0` 2.3 s. The same set with the Judge of
  `dc15c2130`, same conditions: exit 0, 22.7 s, 47.7 + 2.0 CPU s, Judge 14.6 s (the wait costs nothing seen).
- **Under load, inside `make gate`** (once, foreground, lane S2, on `8e52dbaca`; 1-min load 7.32 at the start, 18.18 at the
  end): the set's row `ok 67.9 s, limit 1463.4, cpu 60.2, factor 1.98, judged 30.4, throttled 113/41ms`; its Judge
  `110 check lines, 90 plants, 46.5 s` (runs C and D failed at 48 s), `judge: all ok`, `--g0` 5.3 s, `census: all ok`,
  `M5-F3b-f3 review: all ok`.
- **The gate**: `total FAILED, over budget wall=1035.1 budget=600 limit=1800.0 C=3387.7 f=1.00 judged=3387.7 Q=4/1
  S=2400.0 (wall over the budget)`. Every step finished ok, no set over its cap, nothing ended by the limit: it fails only over
  its budget, counts, not rerun (CLAUDE.md). Log 1,487,577 bytes, sha256 `371f883be342289530bd33be1fd4fbe634edb2407c4395a0cae81e3d654b4596`;
  command `make gate` in the worktree. The table, the 62 rows that ran (111 more rows `ok (memoized)`):

```
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.5        -        -
install the achates command                  ok                  1.1   1794.6      0.6
achates fixtures lint                        ok                  2.9   1793.4      1.1
achates fixtures build                       ok                 11.0   1790.4      4.3
achates fixtures list                        ok                  4.2   1779.4      1.5
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.4   1775.0      0.0
mutation runner self-test                    ok                101.2   1774.6    104.5
deep verdict judge self-test                 ok                  1.9   1673.3      2.2
make check-promise                           ok                  0.1   1671.4      0.0
lake build AchatesExec AchatesProof conformance ok                 52.7   1796.7     90.7
gradle build                                 ok                972.8   1793.4      5.4
golden IR and Lean of the fixtures           ok                  4.6   1108.1      4.9
JDK/Kotlin model closure (49 roots)          ok                  4.7   1103.5      3.9
make check-roles                             ok                  0.2   1135.2      0.0
review fixtures: M1-S1                       ok                 84.2   1380.7     34.6     2.13     16.2      211/92ms
review fixtures: M1-T1d                      ok                  0.4   1455.8      0.2
review fixtures: M2-S1                       ok                 73.2   1204.7     42.1
review fixtures: M2-T1a                      ok                  0.2    820.5      0.2
review fixtures: M2-T1d                      ok                  0.5   1464.0      0.2
review fixtures: M2-T1e                      ok                  0.5   1464.7      0.2
review fixtures: M2-T6a                      ok                 89.5   1296.0     39.6     2.13     18.5     335/158ms
review fixtures: M3-D2spike                  ok                 96.4   1395.3     51.9     2.16     24.0      210/91ms
review fixtures: M3-S1                       ok                 27.5   1131.3     21.8     2.16     10.1       83/33ms
review fixtures: M3-T12                      ok                 47.5    820.5     19.9     1.97     10.1         4/2ms
review fixtures: M3-T18                      ok                  0.3   1093.5      0.3     none      0.3         0/0ms
review fixtures: M3-T1a                      ok                  0.2    820.2      0.2
review fixtures: M3-T3a                      ok                  0.2    820.4      0.2
review fixtures: M3-T3c                      ok                 44.2   1101.8     45.7
review fixtures: M3-T6                       ok                 93.2   1298.2     44.6     2.13     20.8     341/161ms
review fixtures: M4-F2                       ok                  0.8   1094.5      0.6
review fixtures: M4-F4                       ok                 21.3   1094.6     20.3
review fixtures: M4                          ok                  0.3   1095.0      0.3
review fixtures: M4-T15a                     ok                  0.2   1095.1      0.2
review fixtures: M4-T15b                     ok                  0.3   1095.5      0.2
review fixtures: M4-T16b                     ok                  0.3   1095.5      0.2
review fixtures: M4-T1a                      ok                  0.2   1096.0      0.2
review fixtures: M4-T1c                      ok                  0.2   1096.0      0.2
review fixtures: M4-T1d                      ok                  0.2   1096.4      0.2
review fixtures: M4-T2a                      ok                  1.0   1098.5      1.0
review fixtures: M4-T2b                      ok                  0.2   1096.5      0.2
review fixtures: M4-T6                       ok                  0.2   1096.9      0.2
review fixtures: M4-T8e                      ok                  0.2   1096.9      0.2
review fixtures: M5-F3a                      ok                 70.8   1206.3     28.5     2.12     13.4     247/109ms
review fixtures: M5-F3b-f3                   ok                 67.9   1463.4     60.2     1.98     30.4      113/41ms
review fixtures: M5-F4                       ok                  3.2   1103.4      2.7
review fixtures: M5-T1d-d3                   ok                 32.8   1134.7     18.7     2.16      8.6      104/44ms
review fixtures: M5-T1-f2                    ok                  0.2   1097.4      0.2
review fixtures: M5-T2a                      ok                  0.2   1097.4      0.2
review fixtures: M5-T2d                      ok                  0.2   1097.6      0.2
review fixtures: M6-S1-f4                    ok                 42.5    820.4     24.4     1.97     12.4         4/2ms
review fixtures: M6-T1a                      ok                  0.3   1098.1      0.3
build of generated code                      ok                 99.0   1464.8     89.2
conformance --profile quick                  ok                  8.7   1464.7      6.5
determinism check (extract, lean twice, cmp) ok                 74.3   1455.3     37.2
near-miss quick (11 programs, all compilers) ok                  1.7   1100.0      1.4
diff --profile quick, fixtures + generated   ok                151.8   1365.6    211.0
evidence --all                               ok                105.3   1213.7    162.5
coverage rule (achates coverage)             ok                  5.4   1775.1      1.8
licenses of the public fixtures (achates licenses check) ok                 12.7   1775.1      4.2
gradle daemons                               accounting            -        -     27.8
the gate's own shell                         accounting            -        -   2163.1
```
