# M5-mutdeep-f2: builder acceptance complete

Builder, 2026-10-16, on `9a4bea28`, continuing the twenty-eighth note.
Implementation review requested for `main...M5-mutdeep-f2`; no merge or push.
This session changes only documentation and retained evidence.

The reviewer’s Ц commit is `9a4bea28a98e352bb4dbb5816815b59f00fbe772`,
on this branch. Apart from its required STATUS line, its four changed
files are beneath `tests/fixtures/review/M5-F3b-f2/`; none is Java,
Kotlin or assembly. Its STATUS entry records the changed set passing:
exit 0, 151 ok checks, W11.6/C29.8. Я1 remains at `4f95bbfd`.

The twenty-eighth note leaves these completed acceptance records standing:

- Step 1: the self-test, and Э1’s forced I6 on `aa22a1cd` (491 fast and
  17 gate-tagged tests, no failures, errors, skips or fills).
- Step 1b on `02c717da`: base T, T1–T8 and W1 exact, every T-fill zero,
  every N0 S binding passing, including S6(a), S6(a′), S6(b) and S10.
- Steps 2 and 3 on `02c717da`: traced K(a)–K(c) with zero differences,
  then the full first K(d), K0–K5d passing. No N47 rerun was used.
- Step 4: runtime on `02c717da`; structure/ownership, lift/jobs 2,
  lift/jobs 1 and deep on `b633dea5`. Each overlay shows every result
  read and an empty upper. Every selected mutant is caught; both lift
  verdicts and all attempt lines agree. No rerun.

Their exact locations and counts remain in `m5-mutdeep-f2-pass-seed-stop.md`,
`m5-mutdeep-f2-shch-gate-stop.md` and `m5-mutdeep-f2-e1-gate-stop.md`.
No stopped series, overlay, K run or gate was resumed. Ю, Ш, Ч, Щ and Э
are unchanged. Neither reviewer commit warrants a new forced I6.
Ψ4 remains the person’s question; nothing was built for it.

## Steps 5 and 6 on the reviewer’s tree

With no other task build or test running, in the foreground:

```text
./gradlew -q :frontend:cli:installDist && touch frontend/cli/build/install/achates/.built
make gate
make t0
```

G1 succeeds. The one gate passes, exit 0: W304.8/C815.4/f1.00/Q4,
judged815.4 against share2400, within its 1800-second limit.
All 110 non-accounting table rows pass (including memoized rows).
M5-F3b-f2 passes fresh, W13.7/C17.6, judged16.2; M3-T6 passes fresh,
W20.8/C15.0, judged13.5. No cancellation, cap failure, limit end or
code-cache fill message. The Gradle build row is memoized; this is not
a new CLI module-test measurement.

The unchanged container has four cores (`cpu.max=400000 100000`,
cpuset `0,2,4,6`), 24 GiB memory and store `/cache/achates`.
Start load is 1.02/2.00/2.49; end load is 3.43/4.44/3.49.
The gate’s own table, rather than the G1 envelope, judges its budget.

The single foreground acceptance T0 on the same tree passes, exit 0:
W5.3/C6.3/f1.00/Q4/share240; all nine non-accounting rows pass.
Its Gradle test row is memoized. No fill message.

`mutation/RouteComparison.java`, compiled with `GateListing.java` into
a private directory with explicit empty class and source paths, reads
the actual printed tables. It verifies every one of K(d)’s 28 retained
listing SHA-256 digests before comparing by step name. Only accounting
rows are left out. Native output:

```text
route comparison	t0	real=9	listed=8	own=9	missing=0
route comparison	gate	real=110	listed=109	own=110	missing=0
route comparison	deep	real=295	listed=295	own=298	missing=0
```

T0 and gate use B’s retained listings; deep uses A’s. The deep input is
`git show main:docs/runs/C1-deep-3.log`, not a reconstructed list. Its
main commit and git blob are retained. `scripts/gate.sh` and `Makefile`
are byte-equal between C1 step 2’s `1323f209` and A’s `a8f36156`;
the twenty-fourth note’s route sweep covers the other script changes.
The checker’s 295 is its native count of non-accounting printed rows;
the older prose’s 293 count is not substituted for it.

## Record and handoff

`m5-mutdeep-f2-domain-data/n28-completion/` retains the reviewer-commit
check, G1 output, complete gate and T0 logs and tables, original drivers,
heads, clocks, cgroup counters, load, source digests, listing digest
verification, C1’s original table and blob identity, and all three route
comparisons. `docs/runs/M5.md` keeps both new tables whole as printed.
The normal commit hook runs T0 on the completed documentation tree.

The builder is recorded under Done this milestone as requested. This
means builder acceptance is complete; the implementation reviewer step
and the operator’s `ops/finish` remain. The review request names the
approved consolidated section and all amendments, notes and answers.
