# M6-T2h: lane-T continuation

Builder, 2026-10-20. The implementation and module acceptance are retained
from `m6-t2h-scan-index.md`; this continuation changes records only.

The first check passed: nproc 4 and cpuset 0,2,4,6. Preflight for the gate
also recorded quota 400000/100000 and memory 7516192768 bytes (7 GiB).
No other timed command ran beside the gate.

`git merge-tree --write-tree HEAD main` reported no conflict. Main
`fbc3c8e6091c193d8d9a0f9c11f0afd4339e6041` merged as `8e53aacd7`.
The post-merge STATUS diff added only this task's claim and blank line:
no removed line was restored by the union driver. That rule-5 reading is
its own commit, `0fb7e3a4d`. Decision M4-S3 item 11's root command ran
once in the foreground before it: exit 0, W163.093 s. The normal commit
hook passed t0, W13.2 s, C/f9.9/240 CPU s, f1.00, Q4/1.
`/usr/bin/time` was absent; the failed timing-wrapper invocation started
no Gradle command. Bash's `time` recorded the actual once-only command.

One foreground `make gate`, on `0fb7e3a4d`: **PASS, exit 0, total ok**.
All 128 check rows / 104 review sets ok; 23 rows memoized.
W537.8/600 s, limit1800 s, C/f1647.9/2400 CPU s, f1.00, Q4/1.
No red, cap failure, cancellation or wall-limit end; no rerun.
The host was busy (observed 1-minute load about 19 to 26 during the run);
the gate's probe readings range from f1.00 to f1.15, including the quiet
start boundary, so the final CPU is undiscounted.

Goldens/evidence equal; determinism covers 1922 IR documents, 1922
manifests and 10911 package files for 1259 fixtures. Quick conformance:
125 operations, 0 failed. Quick differential: 14212 methods in 1350 units,
all pass, 2809751 rows, 0 mismatches/timeouts/errors. Evidence: 12362/12362
pass, 1922 results equal, none missing/stale. Near-miss: 11 programs,
33 exact-code rejections, 0 failures.

The complete gate table is `m6-t2h-lane-t/gate-table.txt` and appears in
`docs/runs/M6.md`. `m6-t2h-lane-t/gate.log.gz` preserves the full
transcript; `gate.exit` is its process status; `preflight.txt` its head,
main, resource readings and starting load. `root-rule5.log` and
`rule5-commit.log` retain the initial root command and hook result.

The Done line and requested reviewer step are recorded. The reviewer
checks the three plants and every scan review set as the plan requires;
the request names the gate's commit and result. No trusted component or
fixture differs from main, so no affected deep is required.
After the status, review request and run record edits, item 11's foreground
root command passed once more, exit 0, W0.491 s (`root-final.log`).
The final record commit runs the normal T0 hook; its result is reported
with the commit. No known mutation stop occurred in either root command
or the gate.
