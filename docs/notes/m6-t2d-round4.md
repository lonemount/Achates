# M6-T2d: F7 repair for round 4

Builder, 2026-10-20, lane L1: nproc 2, cpuset `8,10`, CPU quota
`200000 100000`. Starting head `0b4e5632a`, round 3 rejected (three
rounds). The person allowed round 4 to the operator on 2026-10-20,
about 05:20 -0700, under R10 (c). This is the allowance supplied in
this session's task instruction.

Read the round-3 review and its `fix-F7` transformation as the form;
the implementation is written here independently. The controlling
sections are `plan/M6-tasks.md`, M6-T2d and KU3; E3 item 3 and its
step-2 nest-access note in `plan/M5-tasks.md`; and the review's reading
of JVMS 5.4.4 and 5.4.3.1. R3-N1, R3-N2 and round 2's wording item
remain notes for the architect. No review set, fixture, comparison,
trusted path, promise text or listing bytes are edited.

`ClosureListing.nestHost` now calls the existing
`image.linkJarClass(host.name())` immediately after reading a named
host. Private access therefore cannot rely on a jar host that the
pinned JVM cannot derive and link. Failure propagates through the
existing `IOException` / `JDK_CLOSURE_UNRESOLVED` path and stops the
render. Image classes retain the existing linker's handling. The
linker uses the captured jar bytes and does not initialize the host.
Linking is stricter than the JVM's host derivation, in the sound
direction, as the review explains.

## Lane checks

The unchanged standalone `review/M6-T2d` set before the repair
reproduced round 3: **210 ok, 4 FAIL**, exit 1; W18.654 s,
user20.745 + system3.019 s. The four failures are exactly the two
checks each for `nest-host-version` and `nest-host-final-super`.
Scratch log: `build/m6-t2d-round4/baseline-review6.log`.

The checks below run in the foreground, one command at a time.
No gate or deep tier runs on L1; the task remains in progress for
lane T and round 4.

1. Module acceptance:
   `./gradlew -q :frontend:jdkclosure:test :frontend:cli:test --tests '*JdkClosure*' :frontend:cli:installDist`
   **PASS**, exit 0, W188.263 s. The closure module's 32 fast tests
   and two gate-tagged tests pass, as do the CLI's three closure tests
   and convention-selected gate tests. The observed wait in
   `MutationKeepOutcomesTest` completed normally. No known native-trace
   stop. Log: `build/m6-t2d-round4/modules.log`.
2. `ACHATES_NO_REBUILD=1 bash tests/fixtures/review/M6-T2d/run.sh`
   alone: **212 ok, 0 FAIL**, exit 0, W18.802 s,
   user20.985 + system2.884 s. All four F7 failures become passing
   checks. Compared by the reviewer's first-90-character convention,
   208 previously passing checks remain passing and no new check
   appears. The unchanged `if (!b.startsWith("STOP"))` in
   `Probe6d.plants()` omits exactly two previously passing reach
   comparisons: `nest-host-version` and `nest-host-final-super` now
   stop. This accounts for 214 becoming 212; nothing else moves.
   Logs: `build/m6-t2d-round4/review6.log` and `compare6.log`.
3. `ACHATES_NO_REBUILD=1 bash tests/fixtures/review/M5-T2d/run.sh`
   alone: **568 ok, 0 FAIL**, exit 0, W4.449 s,
   user4.918 + system0.280 s. All 568 check lines are byte-equal to
   the previous session's `build/m6-t2d-round3/review5.log`; only that
   log's appended timing footer differs. Log:
   `build/m6-t2d-round4/review5.log`.
4. Two fresh `ACHATES_NO_REBUILD=1 bin/achates jdk-closure` renders
   equal each other and `docs/jdk-model-closure.txt` byte for byte.
   `jdk-closure --check` passes: 49 roots (42 JDK, seven Kotlin).
   Outputs: `build/m6-t2d-round4/render{1,2}.txt`.

The required foreground root Gradle command and ordinary T0 precede
the repair commit. The round-4 request will cite that commit and keep
rounds 1 to 3 intact. STATUS closes the human entry with the person's
allowance above, and retains the task under Tasks in progress, ready
for its gate on lane T (round 4 next).

The required foreground root command,
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`,
**passed**, exit 0, W267.264 s. No known native-trace stop occurred;
the sampled wait in `MutationNativeTraceTest` completed normally.
Log: `build/m6-t2d-round4/root.log`. No STATUS or build-file edit
follows that command before the repair commit. Explicit `make t0`
and the ordinary hook decide the commit next.

Explicit `make t0` **passed**, exit 0: W15.9 s, C10.6 CPU s,
f1.00, judged10.6/120 CPU s, Q2/1, every row ok, no limit end.
Log: `build/m6-t2d-round4/t0.log`. The repair commit runs the
ordinary, unchanged pre-commit hook as well.

F7 is committed as **`13661b3ef`**. Its ordinary hook's T0
**passed**, exit 0: W6.4 s, C7.5 CPU s, f1.00,
judged7.5/120 CPU s, Q2/1, every row ok, no limit end
(`build/m6-t2d-round4/repair-commit.log`).

The following commit adds the round-4 request, citing `13661b3ef`,
and retains the full earlier review body byte for byte (everything
after its first status line). It changes only that request and this
note. There is no later STATUS or build-file edit, so this lane's
instruction requires no additional root Gradle run. Explicit T0 and
the ordinary hook still decide the request commit.

The request commit's explicit `make t0` **passed**, exit 0:
W6.2 s, C7.2 CPU s, f1.00, judged7.2/120 CPU s, Q2/1,
every row ok, no limit end (`build/m6-t2d-round4/request-t0.log`).
The retained rounds 1 to 3 compare byte for byte against the prior
review body. The request commit now runs its ordinary hook.
