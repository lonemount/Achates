## M6-T1c: lane-T checks before round 1 (2026-10-21)

Appendable entry for triage in `docs/runs/M6.md`; builder-trusted's allowlist
excludes that path. Both commands ran alone in the foreground on `17ca96824`
(main `068797b70` merged at `7ddcf6f8f`, rule 5 `17ca96824`), nproc 4,
cpuset `0,2,4,6`, Q4/1, memory.max 7516192768.

| Command | Exit / result | Wall seconds |
|---|---|---:|
| `scripts/gate.sh --prove-keys` | 0, PASS; all nine plants, every retained result equals fresh; baseline 80 methods, 125 operations, four packages | 487.392 |
| `make gate`, once | 2, RED at `evidence --all` | command 272.495; tier 271.7 |

Gate: C843.9 CPU s, f1.04, judged805.2/S2400, budget600 s, limit1800 s.
27 check rows: 23 ok, one failed, three cancelled; seven review sets ok,
two cancelled. Exact failed row:

```text
evidence --all                               FAILED (1)         28.4   1561.5     71.6
```

Triage owns the stale stored result
`tests/fixtures/expected/evidence/kotlinc/review/M4/KRejects.evidence.json:7`:
`review.KRHold#<init>()V` is ACCEPT/diff+monitor in the committed reviewer
header and current result; the saved result is REJECT/NULLABLE_FIELD.
Evidence: 12,428 judged, all pass, 1,955 saved equal and one stale.
Cancelled: gradle build, review/M3-T4a, review/M5-F3b. No failed reviewer-set
row, cap failure or wall-limit end. No repair, rerun or affected deep.
Task remains in progress; round 1 waits for a green lane-T gate.

Completed differential: 14,348 methods / 2,829,706 rows, zero mismatches,
timeouts or crashes; conformance: 125 operations pass. Full table and
compressed output, R12 output and timing/load records:
`docs/notes/m6-t1c-data/lane-t2-*`; detailed record:
`docs/notes/m6-t1c-lane-t2.md`. Host load (1-minute): R12 5.66 to 17.29;
gate 16.02 to 21.72. No other timed work shared the container.
