## M6-T1c: post-activation step (4), R12 RED before the gate (2026-10-22)

Tested `d61c41db6`, after automatic merge `34330bfb7` of main `b527281c6`
and the separate rule-5 audit. Lane T: nproc 4, cpuset `0,2,4,6`, Q4/1,
7 GiB; nothing else timed beside R12.

| Command | Result | W seconds |
|---|---|---:|
| `./gradlew -q :frontend:lift:test :frontend:kotlin:test` | PASS, exit 0, up to date | 1.460 |
| `scripts/gate.sh --prove-keys` | RED, exit 1, once foreground | 91.065 |
| `make gate` | NOT RUN: stop on R12 failure | — |

R12 baseline `keys/base.conf.txt` is refused as "unexpected conformance
row" on `no case file yet (14):` followed by the fourteen unsigned
operation names, the notice M6-T2e already records before M6-F3's files.
Owner: untrusted builder, `scripts/gate.sh`'s `keys_rows` line 1402. No
plant proof completes; no reviewer-set failure, no gate table, no rerun
or repair. Task remains in progress; round 2 waits. Full exact diagnostic,
logs/timing/load and committed prerequisites:
`docs/notes/m6-t1c-post-activation-step4.md`, data directory
`docs/notes/m6-t1c-data/post-activation-step4/`.
