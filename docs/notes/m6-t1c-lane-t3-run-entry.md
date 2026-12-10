## M6-T1c: lane-T checks before round 1, continuation 3 (2026-10-21)

Appendable entry for triage in `docs/runs/M6.md` (outside builder-trusted's
allowlist). Both commands run alone in the foreground on
`4c29b73eebe90bc2afb2c17b229d13152db72852`, main `32b473402` merged at
`e0f49227f`, rule-5 audit `4c29b73ee`, nproc 4, cpuset `0,2,4,6`, Q4/1,
memory.max 7516192768. Required triage handoff `72f8b3411` is committed:
evidence --all green, 12,428 pass, 1,956 results equal, zero stale.

| Command | Exit / result | Wall seconds |
|---|---|---:|
| `scripts/gate.sh --prove-keys` | 0, PASS; nine plants, every retained result equals fresh; baseline 80 methods / 125 operations / four packages | 398.224 |
| `make gate`, once | 2, RED at reviewer set `review/M5-F3b` | command 223.308; tier 222.8 |

```text
review fixtures: M5-F3b                      FAILED (1)         21.0   1602.5     22.4
total FAILED wall=222.8 budget=600 limit=1800.0 C=615.5 f=1.00 judged=615.5 Q=4/1 S=2400.0
```

Owner of the red set: reviewer of `review/M5-F3b`, per the session's routing
rule. Diagnostic: `lift-const-d4-all-fields-not-fixed` patch does not apply
at `frontend/lift/src/main/java/achates/lift/Lifter.java:345`;
`tools/Plant6.java` fails. This is already F3 of the owner-update record
(patch rebase: untrusted builder; then pins: reviewer). No repair or rerun.

26 check rows: 22 ok, one failed, three cancelled (`gradle build`,
`review/M6-G3`, `review/M6-T4b`); nine review sets: six ok, one failed,
two cancelled. No cap failure or wall-limit end. Completed differential:
14,348 methods / 2,829,706 rows, zero mismatches/timeouts/crashes;
conformance: 125 operations pass. `evidence --all` not reached in this gate.
Task stays in progress, round 1 waits for a green lane-T gate; affected
deep remains after approval.

Host 1-minute load: R12 2.55 to 5.38; gate 5.03 to 11.83. Full logs,
command timings, exact table and row inventory:
`docs/notes/m6-t1c-data/lane-t3-*`; detailed record:
`docs/notes/m6-t1c-lane-t3.md`. No other timed workload shares the container.
