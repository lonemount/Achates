status: approved (round 2: F6 is repaired; every fixture class is defined and linked before the witness runs, and PairSwallow and PairVerify guard the repair under shared-vs-copied)

# M4-T6b: constructor results and witness preparation

## Builder follow-up, round 2 (2026-10-07)

F6 is repaired: `MonitorRun` defines and verifies every fixture class before
any fixture code runs, without initializing it. F4 and F5 refusals stay.
Failure details use the memo's single-line form, so fresh and cached
`VerifyError` lines match. Two module regressions cover caught weaving
refusals and caught verification errors with and without owned class records.
No fixture is edited. The unchanged M4-T6 set passes `--deep`: 139 CLI lines,
87 object pins, seven Kotlin lines, 48 ownership checks and all four plants.
Acceptance passes 279 tests; all 7,665 active evidence checks pass and 992
results match; M3-T6 passes too. One foreground gate ended only over budget,
602.6/600 s, with every completed step passing and no CPU-cap failure. Four
review steps were cancelled; no rerun. This counts under the repository's
gate budget rule; the operator's merge gate must be green. Full table and
timings: `docs/runs/M4.md`, M4-T6b round 2. Implementation/API notes:
`docs/notes/evidence-preparation-m4-t6b-r2.md`.

## Original request and round-1 record

The person's 2026-10-07 about 09:00 routing requests the follow-up to F5 of
`docs/reviews/M4-T6.md`, round 5. A constructor's local 0 can be overwritten
after `super(...)`, so using it as the result can credit sharing the
activation never made. `Weave` now refuses monitored constructors that
overwrite local 0 with `CONSTRUCTOR_LOCAL0`, during its original-bytecode
pre-pass. The F4 frame-based refusal is retained.

Review the conservative refusal's scope (judged constructors and fixture
calls), all store kinds and increments, and the retained constructor
controls. The final evidence module suite passes 42 tests across five
suites. The complete existing review set in a scratch copy with only F5's
`open:` prefix removed passes 136 CLI expectations and 76 judged object
pins. The pre-repair weaver fails that judged pin alone, falsely reporting
checks `[1, 3]` on `asm6.Local0#l3`.

The builder pre-commit path checker forbids review-fixture edits. Please
apply `docs/notes/m4-t6b/judge-F5.patch` in a reviewer or human commit; it
removes exactly the one requested prefix and changes nothing else in the
set. This fixture handoff remains required before M4 closes. No trusted,
promise or governance files changed. Implementation and cache notes:
`docs/notes/evidence-constructor-local0-m4-t6b.md`.

The single foreground gate failed at 602.6/600 s, exit 2, with M1-S1,
M3-R2 and M3-T4a over their CPU caps despite all assertions passing.
Four review sets were cancelled; golden, roles, conformance, determinism,
evidence and the remaining sets (M4-T6 included) did not start. No rerun.
Gradle build passed; quick differential passed all 8,169 methods and
1,777,166 rows, zero mismatches/errors. The complete table and T0 results
are recorded in `docs/runs/M4.md`, M4-T6b. The operator's merge gate must be
green. Final-source T0 passed, 9.5/60 s, after its budget-only attempt,
completing the interrupted Gradle task, and waiting for lower host load.
The staged builder role-path check passes.

## Review, round 1 (reviewer, 2026-10-07): rejected

Reviewed `git diff main...M4-T6b` (`952ed48d`, `ce7bc2a7`): `Weave.rejectUnsupportedConstructors`, `ConstructorEntryTest`, the notes
and the patch. `main` is the branch base (`ee1b66fe`). The diff touches no `docs/promise/**` path and no trusted path, and no golden.
The pre-pass that already ran over every constructor that will get probes (a judged one, or every constructor of a fixture class when
calls are monitored) now also refuses a store into local 0 (`ISTORE` to `ASTORE`) or an `IINC` of it (`CONSTRUCTOR_LOCAL0`).

**The property.** Fixture-format 6.2 and decision "M4-S2" item 6: a constructor's activation has its declared arguments and, as its
result, the new object, and it is credited only with a sharing that it made. A witness run is evidence about the program only if the
woven run is the program's run: anything that the weaving adds (a probe, a refusal, a failure) must not change what the fixture's
code does, or it must end the run.

**F5 is repaired.** I applied `docs/notes/m4-t6b/judge-F5.patch` (the `open:` prefix dropped, nothing else). `Local0#l3` is refused
(`CONSTRUCTOR_LOCAL0`) and its pin holds. Bytecode changes local 0 only through a store or an `iinc` (wide or not; ASM's reader gives
both encodings as `visitVarInsn`/`visitIincInsn` with index 0, checked on a byte-patched `wide astore 0` in `build/` only), and a long or
double store touches local 0 only at index 0, so the instruction-level check is complete for the constructors it reads.

**F6 (new; rejects).** `Weave` refuses a class by throwing while the class is defined, and the JVM verifies a woven class only when it
is linked. `MonitorRun` defines the owned and value classes before the witness runs, but links none, and defines no other class
before the witness (on this branch, whose documents carry no class records, that is every class but the witness's). So a refusal of an
open class, and a `VerifyError` of any woven class, is thrown inside the witness at the class's first use, where the fixture's own
handler can catch it, and the run goes on along a path that the program never takes. Three triggers, each a judged method
`m(int[][] mat, int[] a)` that builds an object of a second class of the listing and, on any `Throwable` from that, stores `a` into
`mat[0]`; unwoven, the object is built and `m` stores nothing, so want no credit (`monitor fail`) or a refusal of the run:
- `Swallow` / `Swallow0` (**a regression of this diff**): the second class is open and its constructor is F5's shape. Round 5's `Weave`
  weaves it (its activation's wrong result is unused, the constructor is not judged) and gives `monitor fail` / `[]`. M4-T6b refuses
  it by the conservative scope (every fixture constructor when calls are monitored), inside `m`: `monitor pass`, checks `[1]`.
- `SwallowPre`: the same through round 5's `CONSTRUCTOR_PREWRITE` (F4's shape). `monitor pass`, `[1]` on `main` too: round 5's verdict
  ("a refusal can neither be caught by the fixture") held for owned classes only. A narrower F5 repair (refusing only judged
  constructors) would leave this, and `Swallow` with the second class's constructor judged in the same run.
- `VerifyCatch`: the second class's constructor verifies as written (`k == 0` calls `super()` on local 0, `k != 0` on a copy in local
  3); `Weave` marks the activation's start at the first call and its catch-all covers the second path's uninitialised code, so the
  woven class fails verification ("Stack map does not match the one at exception handler"), inside `m`. `[1]` on `main` too, and with
  the class owned (defined before the witness, not linked). Round 5's argument that a wrongly woven constructor "would fail
  verification (could not run)", which F4's and F5's refusals lean on for the shapes they let through, holds only if that failure
  ends the run.

### Fixtures filed (round 1)

In `tests/fixtures/review/M4-T6/` (README, `run.sh`, `tools/objects.txt`, `tools/attribution.txt`; no marker anywhere):
- F5: the `Local0` pin judged (the patch). Four more ways to leave something other than the receiver in local 0 at a constructor's
  return, each its own listing in `tools/objects/asm6/` that verifies (`-Xverify:all`) with the receiver holding nothing on the
  witness's path: `Handler0` (the store in an exception handler that returns normally), `Early0` (the store before `super()`, the
  receiver initialised through local 3), `Old0` (`Local0` at version 49, the store where no frame is known), `Fresh0` (a fresh object of
  the class, holding the argument, in local 0). **All hold on the branch (refused).** Power, in `build/rv6b/plants` (copies of `Weave`
  ahead of the install): round 5's `Weave` fails exactly these five pins (`[1, 3]` each); narrower refusals fail one each: reading only
  an initialised local 0 (`Early0`), skipping unknown frames (`Old0`), skipping a stored value of the class's own type (`Fresh0`),
  checking local 0's type at each `return` (`Old0`, `Fresh0`).
- `Keep`: `Copy` (round 5) clears local 0, so `CONSTRUCTOR_LOCAL0` now refuses it before the F4 check is asked and it guards nothing
  for F4 (M4-T6b's `Weave` without its F4 refusal passes `Copy`). `Keep` is `Copy` with local 0 kept: refused by
  `CONSTRUCTOR_PREWRITE` on the branch; `[1, 3]` with the F4 refusal removed, with round 4's refusal, and with none.
- `Inst0` (scope control): instance methods that overwrite local 0 are woven and judged (`keep` `[1]`, `drop` `[]`): their receiver is
  argument 0 at entry and their result is the returned value. Pinned without a failure alternative; holds on the branch and `main`.
- **F6**: `tools/probes/Swallow.asm`, `SwallowPre.asm`, `VerifyCatch.asm` through `achates evidence` (check 1 now judges the compiler
  `assembler`; 139 lines) and `tools/objects/asm6/Swallow0.asm`, `SwallowPre.asm`, `VerifyCatch.asm` through `Judge6` (87 pins).
  **On the branch the set fails: 3 of 139 CLI lines (`monitor pass`, checks [1]) and 3 of 87 pins (`[1]`).** On `main`'s `Weave`:
  `SwallowPre` and `VerifyCatch` fail, `Swallow` holds.

### A repair that passes (scratch, `build/rv6b/plants/predef3`, not filed)

In `MonitorRun.run`, before the witness: `for (String name : names) Class.forName(name.replace('/', '.'), false, loader).getDeclaredMethods();`
(defines every fixture class, so `Weave` refuses there, and links it, so the JVM verifies there), and the failure text on one line
(`replace('\n', ' ')`, as `EvidenceJudge` stores it in the memo). It passes the whole set with `--deep` (139 lines, 87 pins, kotlinc 7,
the 48 ownership witnesses, the four plants), `evidence --all` from an empty witness memo (7665 methods pass, 992 results equal) and the
M3-T6 set. Defining without linking leaves `VerifyCatch` failing. Without the one-line text, check 1's memo comparison fails on the
`VerifyError`'s multi-line message (N1). Any repair under which no refusal or verification error of the weaving reaches fixture code
is accepted.

### What was tried that did not break the repair

`wide astore 0` (byte-patched `Local0`, `build/` only: refused; `[1, 3]` on `main`). `iinc 0` cannot verify without a prior `istore 0`
(refused). `jsr`/`ret` make `AnalyzerAdapter` throw (a refusal). A store into local 0 in a delegating constructor that is not the judged
one (the judged one's own local 0 is intact: correct with or without the refusal). An unjudged fixture constructor that overwrites
local 0 while the judged method returns its object: refused (conservative; the unjudged activation's result is never used).
`evidence --all` on the branch from an empty witness memo: 7665 pass, 992 equal, no `CONSTRUCTOR_LOCAL0` (no active fixture has the
shape). The set alone before F6's files: 136 lines and 84 pins, `--deep` all ok, `--prove-reads M4-T6` ok.

### Notes (no finding)

- N1. A failure whose text has line breaks (a `VerifyError`'s) is printed with them by a fresh `achates evidence` run, and joined by
  spaces from the memo (`EvidenceJudge.java:331`), so the two runs' lines differ. Unreachable on the branch in the sets; F6's repair
  reaches it (check 1 compares the runs).
- Rounds 1 to 5's N1 to N8 of `docs/reviews/M4-T6.md` stand.

### Gate

One `make gate` on `ce7bc2a7` with the F5 pin and the five new F5 listings, `Keep` and `Inst0` in the tree (F6's files came after it),
detached and waited for in the foreground (load 2.6 at the start; probe factor 1.00 to 3.88): **FAILED, 602.6 s of 600, exit 2, not
budget-only**: M1-S1, M3-D2spike and M3-T4a OVER CAP at factor 1.00 with the container throttled (1670, 2625 and 3152 periods), as in the
builder's run. Alone, each passes under its cap: M1-S1 45.3 CPU s, M3-D2spike 37.8, M3-T4a 42.4. Cut: M4-T4b, M1-T6, M4-T2b, M4-T8e,
M2-T1a (no slice). Unstarted: golden IR and Lean, roles, conformance, determinism, `evidence --all`, and the review sets not in the
table, M4-T6 and M3-T6 among them. Run alone afterwards: `evidence --all` (exit 0; from an empty witness memo too), M3-T6 (ok), M4-T6
(above). Not rerun.

| step | result | s | CPU s |
|---|---|---|---|
| content hash, install, lint, fixtures build, list, forbidden keywords, check-promise, lake build | ok | 0.0 to 6.2 | |
| mutation runner self-test | ok | 14.0 | 12.1 |
| gradle build | ok | 23.2 | 1.2 |
| review fixtures: M2-T3b, M3-R2, M3-T12, M3-T3c, M4-T16d | ok | 135.9 to 266.3 | 33.5 to 106.8 (judged 32.5 to 53.7) |
| review fixtures: M1-S1, M3-D2spike, M3-T4a | OVER CAP | 167.9, 263.9, 319.0 | 92.6, 92.6, 96.6 (factor 1.00) |
| review fixtures: M4-T4b, M1-T6, M4-T2b, M4-T8e, M2-T1a | OVER BUDGET (cut; M2-T1a no slice) | 53.2, 105.6, 23.2, 66.3, 0.0 | |
| build of generated code | ok | 101.5 | 46.3 |
| diff --profile quick, fixtures + generated | ok | 42.8 | 20.2 |
| coverage rule, licenses | ok | 12.0, 2.9 | |

### For the builder

F5's refusal is right and stays. F6 asks that no refusal or verification failure of the weaving reach the fixture's code: the scratch
repair above (two lines in `MonitorRun`) is one way. Then the set passes with its three F6 lines and pins, and `Copy`'s F4 role is kept
by `Keep`.

## Review, round 2 (reviewer, 2026-10-07): approved

Reviewed `git diff 1cf6d119..c857eec7`: `MonitorRun.run` loads every class of the fixture without initialising it and calls
`getDeclaredMethods()` on each before any fixture code runs, `MonitorRun.Result` puts a failure on one line (newlines and tabs become
spaces), and two `ConstructorEntryTest` regressions. `git diff main...M4-T6b` touches no `docs/promise/**` path, no trusted path and no
golden, and adds no `assumes` word. The property is round 1's: a witness run is evidence about the program only if the woven run is the
program's run, so whatever the weaving adds (a probe, a refusal, a failure) must not change what the fixture's code does, or it must
end the run.

**F6 is repaired.** The set passes on the branch with `--deep`: 141 CLI lines (139 from round 1 and the two below), 87 pins, kotlinc 7,
the 48 ownership witnesses and five plants. `Swallow`, `SwallowPre` and `VerifyCatch` (CLI and `Judge6`) are refused before the
witness runs (`could not run: ... CONSTRUCTOR_LOCAL0`, `CONSTRUCTOR_PREWRITE`, `VerifyError`). The repair covers every woven class.
`Loader.findClass` weaves only a class in `options.classes()` (`EvidenceJudge`: every `.class` file of the build output) or one with
target slots (always a fixture class), and the pre-pass loads every one of those names. `getDeclaredMethods()` links the class (HotSpot
links before it lists, superclasses first), so the JVM verifies it there. A class that verification loads is woven at that point, and
its refusal fails the link. Each of these throws ends the run. The pre-pass runs no fixture code (`initialize` false, and reflection
runs no class code), and `static-write` still initialises the primary first and then the others by binary name. N1 of round 1 is
closed: a fresh `VerifyError` line equals the memo's (check 1's second run gives the same 141 lines).

### Fixtures filed (round 2)

In `tests/fixtures/review/M4-T6/` (README, `run.sh`, `tools/attribution.txt`; no marker anywhere):
- `tools/probes/PairSwallow.asm`, `PairVerify.asm` (guards, compiler `assembler`): F6 under `shared-vs-copied`, whose witness on `main`
  runs with no class defined first. `m(a, b)` builds an object of a second class of the listing and returns 7, or returns `a == b` when
  building it throws. Unwoven, both runs return 7. `PairSwallowZ` has F5's shape and `PairVerifyZ` is `VerifyCatchZ`. Want
  `shared-vs-copied fail` (equal results, or a refusal of the runs). **Both hold on the branch** (refused before the witness).
  Power, in `build/rv6b2` (copies of `frontend/evidence` ahead of the install): round 1's `MonitorRun` passes both (the results
  differ); a `MonitorRun` that links the classes first only in monitor mode passes both, and the round-1 F6 lines still hold under it;
  `main`'s `MonitorRun` and `Weave` pass `PairVerify` (F6 under `shared-vs-copied` on `main` too) and fail `PairSwallow` (`main` has no
  `CONSTRUCTOR_LOCAL0`). That monitor-only plant is now `--deep` plant 5 (`link-monitor-only`: two lines change). `PairVerify.asm` is
  left out of check 1's `VerifyError` test, as `VerifyCatch.asm` is.

### What was tried that did not break the repair

- `static-write` with the refusal caught in the primary's `<clinit>`: on `main`, and with the monitor-only plant, the initialisation
  loop loads every class afterwards and refuses the run, so a fixture would have no power. Not filed.
- Exceptions of the probe inside fixture code. `Session.open` can throw before it changes any state only in `HeapMonitor.callEntry`,
  which reflects over arrays and owned objects. The field types of an owned class are classified classes (`TypeClasses`), so they are
  present and the pre-pass has loaded them. A throw after `depth` is raised, or after the token leaves the stack in `close`, leaves the
  run unbalanced and gives `did not complete`. That leaves `VirtualMachineError`s (N3).
- The pre-pass's own refusals. A fixture class that fails to weave or verify, or whose method signatures name a missing class, now
  ends every run of its fixture, even when the witness never uses it. That is conservative. `evidence --all`, run alone: 7665 pass,
  992 results equal, exit 0.
- The memo key: `tool` hashes the evidence code (`codeClasses()`), so a witness result stored by round 1's `MonitorRun` cannot be read
  by this one.

### Notes (no finding)

- N2. Loading is now eager in every mode, and fixture code could observe it through class-definition APIs. Two examples, by reading
  only and not run: a witness that defines one of its own classes from its class file with `MethodHandles.Lookup.defineClass`
  would now get a duplicate-definition `LinkageError`, and `ClassLoader.getDefinedPackage` would see a second package of the fixture
  earlier. Fixture-format 6.3 promises a fresh loader per run, not lazy loading, and `static-write` has always initialised every class
  first.
- N3. A `VirtualMachineError` raised by the probe's own work (an `OutOfMemoryError` while snapshotting a large array at a call, or a
  `StackOverflowError` in `HeapMonitor`'s recursive walk) can be caught by fixture code. JVMS 6.3 allows these errors at any point,
  so such a run is still a run of the program. A throw of this kind in `Session.unwind`, after an inner token has left the stack,
  keeps the balance flag set.
- Round 1's N1 is closed. N1 to N8 of `docs/reviews/M4-T6.md` stand.

### Gate

One `make gate` with round 2's files in the tree, on `c857eec7`, detached and waited for in the foreground (load 3.3 at the start;
probe factor 2.69 to 3.82). **FAILED, 603.1 s of 600, exit 2, not budget-only.** M3-T3b and M4-T3a were OVER CAP at factor 1.16
while the container was throttled (2288 and 2527 periods). Run alone afterwards, each passes under its cap: M3-T3b 43.1 CPU s,
M4-T3a 21.0. Cut: M1-T1d, M2-T6a, M3-T6 and M2-T1d. Unstarted: golden IR and Lean, roles, `evidence --all`, and the review sets not in
the table, M4-T6 among them. Run alone afterwards: `evidence --all` (exit 0, 7665 pass, 992 equal, 35.7 CPU s), M3-T6 (ok, 20.1 CPU s)
and M4-T6 `--deep` (above). Not rerun.

| step | result | s | CPU s |
|---|---|---|---|
| content hash, install, lint, fixtures build, list, forbidden keywords, check-promise, lake build | ok | 0.0 to 5.6 | |
| mutation runner self-test | ok | 14.0 | 12.4 |
| gradle build | ok | 22.9 | 1.9 |
| review fixtures: M1-S1, M3-D2spike, M3-T12, M3-T3c | ok | 310.0, 211.0, 223.0, 298.8 | 158.7, 89.5, 38.7, 94.1 (judged 57.3, 57.8, 25.0, 34.0) |
| review fixtures: M3-T3b, M4-T3a | OVER CAP | 229.0, 252.9 | 112.2, 77.9 (factor 1.16: 96.3, 66.9) |
| review fixtures: M1-T1d, M2-T6a, M3-T6, M2-T1d | OVER BUDGET (cut) | 66.4, 6.5, 53.5, 115.2 | |
| build of generated code | ok | 89.0 | 42.8 |
| conformance --profile quick | ok | 57.7 | 23.9 |
| determinism check | ok | 102.7 | 35.0 |
| diff --profile quick, fixtures + generated | ok | 51.5 | 24.2 |
| coverage rule, licenses | ok | 11.2, 2.0 | |

### For the operator

The repair is approved. The operator's merge gate must be green, which this host's load did not allow in one run here.
