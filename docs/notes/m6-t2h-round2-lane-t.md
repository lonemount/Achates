# M6-T2h round-2 lane-T continuation

2026-10-21, builder, lane T: nproc 4, cpuset `0,2,4,6`. Main
`a7e4893f58f68de8ac84e108c142855e03b475ae` merged conflict-free as
`4c0e85d13`; `git merge-tree --write-tree main HEAD` had exited 0 and named
no conflict. Rule 5's STATUS diff held only M6-T2h's own progress/review
lines and blank separators, so no restored line was removed. Its separate
commit is `3c14c2cc9fe7f5737bb2278a088e1d0590265742`. The required foreground
root Gradle command passed before it (W154.8 s), and its hook T0 passed
(W11.4/60 s, judged10.3/240 CPU s, f1.00, Q4/1). Neither stopped in
MutationNativeTraceTest.

The focused acceptance command on that committed tree passed, exit 0:

```
./gradlew -q -Pachates.t0=true :frontend:cli:test \
  --tests achates.cli.ScanIndexTest --tests achates.cli.ScanCommandTest \
  :frontend:scan:test :frontend:cli:installDist
```

It covered 27 CLI cases; the scan-report module's tests were up to date.
Then one foreground `make gate`, with nothing else timed beside it, passed:
exit 0, `total ok`, all 163 check rows / 114 review sets ok (24 memoized
review rows). W687.7/600 s, limit1800 s; C2003.9, f1.03,
judged1936.1/2400 CPU s, Q4/1. Wall was over budget, but judged CPU stayed
within the tier's share. No cap failure, cancellation, wall-limit end,
reviewer-set red or rerun; no MutationNativeTraceTest stop.

`review/M6-T2h` passed inside the gate (W3.0 s, C2.5 s). The quick
differential passed 14,340 methods and 2,829,631 rows; evidence passed
12,428 methods and kept all 1,956 results equal; each had zero failure.
`gate-table.txt` is the supervisor's complete table, and `gate.log.gz` is
the complete transcript. The round-2 request in `docs/reviews/M6-T2h.md`
keeps round 1 and names this commit/result. No affected deep applies to this
untrusted task.
