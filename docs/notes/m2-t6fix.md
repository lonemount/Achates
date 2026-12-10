# M2-T6fix: a cold fixture build under C1, and a mutant that runs to the timeout

Two failures that M2-T6a filed under "Failures under triage" (items 2 and 3).

## 1. `StackOverflowError` in javac on `review/M1-T2/Deep.java`, cold, under the gate's JVM options

**Cause.** `achates fixtures build` runs javac, ECJ and kotlinc in the CLI's own process (M2-T4), on the pool threads that
`FixtureBuild` starts. `Deep.java` has expressions with 1000 left-nested terms; javac's `Attr.visitBinary` recurses once per
level. With `-XX:TieredStopAtLevel=1` (C1 only: the gate's `short_jvm`, `scripts/gate.sh`) a compiled frame is larger than
with C2, and the default thread stack (1 MB on Linux x64 unless `-Xss`) overflows.
A warm compile memo hid it: every earlier gate of the branch had the results (`492 from the store`), so javac never ran.

**Fix.** `Compilers.compile` (`frontend/fixture/.../Compilers.java`) now runs the compile on a fresh thread with a 512 MB stack
(`COMPILE_STACK_BYTES`; the memory is reserved address space, committed only as the stack grows) and rethrows what it
threw. It covers javac, ECJ, kotlinc and the assembler alike, and every caller (`SourceSet`, `FixtureBuild`, the test
helpers of `lift` and `structure`). The C1 setting and every fixture stay.

**Proof.** A cold build (no memo: `--no-cache`, a new output directory) under the gate's flags:

```
JAVA_OPTS="-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData" bin/achates fixtures build --no-cache --out /tmp/x6-cold-<pid>
528 built, 0 deferred part(s), 0 waiting part(s), 0 skipped compiler(s), 0 error(s), milestone M2
real 1m32s
```

(M2-T6a saw the same command fail 3 times in 3 on the unfixed tree, at `Deep.java`.)

Not changed: the second thing M2-T6a saw (`achates fixtures list --json` throwing `IndexOutOfBoundsException` when
`build/fixtures` holds nothing). It is outside the two items of this task; it stays in `STATUS.md`, "Findings".

## 2. The mutant `ir-swap-arms`: a harness error at the runner's 3600 s limit

**Cause.** `swap-arms` exchanges the arms of every `if` whose arms differ. In a loop, that makes methods whose model never
ends. Each input then costs a model timeout (2 s, D13); `achates diff` runs every row of every method, so the run is over
an hour at a few percent CPU. Not a survivor: a mutant is caught at its first mismatch, and this one has thousands.

**Fix.** The limit stays at 3600 s. The differential has a new option, `--stop-at-first-mismatch`
(`DiffCommand`, `Diff.stopAtFirstMismatch()`):

- a method runs its rows in batches of 8, 16, 32, ... (not in one batch) and stops after the first batch that has a mismatch;
- once a method has failed, no method starts (in any unit): the methods not started are not in the results;
- a result that stopped early (`rows` below the inputs) is not stored in the memo store; a result without a mismatch ran
  every row, is identical to one without the option and is stored as before.

`mutation/RunCatalog.java` passes the option to every mutant's differential (the `diff:` suites of replace-def entries and
of the rewrite entries, `mutantDiff`), and not to the control run on the unmutated copy, which stays complete: a mutant that
survives has run every row, as before. The mismatch count in the table of a caught mutant is now the count in the rows that
ran; the section of `docs/runs/*.md` says so.

**Proof.** `java mutation/RunCatalog.java --self-test` (a new check: the mutant's options end with the stop, the control's
have none); `DiffTest` (three new tests: the rows stop at the first mismatching batch, no method starts after a failed one
and a pass is complete, an early stop is not stored); and the run of the entry, recorded in `STATUS.md` (Done line of
M2-T6fix) with its time.
