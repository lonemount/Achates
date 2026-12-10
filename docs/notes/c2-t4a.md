# C2-T4a — empty class-path elements

Builder, 2026-11-17, branch `C2-T4a` from `cbf4ba7c2` (`Merge C2-plan`), lane S1 (cores 12 to 15), 16 GB.

## Census

The source census was:

```sh
rg -n -g '*.java' -g '*.sh' -g 'Makefile' \
  -e '@Option\(names = "--class-?path"' -e 'Compilers\.classPath\(' \
  -e 'ClassPath\.of\(' -e '--class-?path' \
  -e '\b(eval-corpus|scan|extract|jvm-run|counterexample)\b' \
  frontend/cli/src/main scripts demo realworld Makefile
```

The callers and whether an empty text element can reach them before this task:

| Caller | How it gets a class path | Could pass an empty element? |
|---|---|---|
| `achates extract --classpath` | Picocli split one option value on `:`; the option can be repeated | Yes: user input can be first, middle, last or consecutive separators |
| `achates scan --classpath` | The same Picocli form, then `Scanner` | Yes |
| `achates jvm-run --classpath` | Picocli split on the platform path separator | Yes |
| `achates counterexample --class-path` | Optional Picocli value, split on `:` or repeated | Yes |
| `achates eval-corpus` | `CorpusLibs.Library.classPath` always starts with the library's validated plain jar file name, then validated dependency file names; Kotlin can append the pinned standard library | No separated user string exists, and the list always has its own jar |
| fixture, differential, evidence, generated and near-miss commands | `Compilers.classPath` and explicit `List<Path>` values made from build directories, followed sometimes by the pinned standard library | No separated user string exists |
| `demo/java-to-lean/run.sh` | One quoted `$out/classes` element for `extract` and `jvm-run` | No |
| `make corpus` and `scripts/fetch-corpus-jars.sh` | The Make target passes the libs file; the fetcher materializes its validated jar file names; `eval-corpus` builds the list above | No |
| gate/determinism scripts | Fixture commands construct paths as `Path` values; the gate's other occurrences are names or scratch policy tests, not a class-path string passed to these four options | No |

The four options were the complete input boundary: the source grep found no other `@Option` named `--classpath` or `--class-path`.

## Rule and implementation

An empty class-path element is malformed CLI usage. Each of the four options exits 2, writes one error naming the first empty element's 1-based position, writes no product, and prints no stack trace. This applies across repeated option values: positions count the flattened elements in command-line order.

The alternative was the JVM launcher's reading of an empty element as the current working directory. Achates takes explicit class-path inputs and hashes the class files on them. Making the ambient working directory an implicit element would make the analysed class set easy to change accidentally. Refusal keeps the input explicit and satisfies the task's requirement without silently dropping the element.

`ClassPathOption` receives the raw repeated strings before Picocli can split them, splits with a negative limit so trailing empty strings remain visible, checks each element, then converts the nonempty elements to `Path`. Valid separated and repeated inputs keep their order.

## Tests and impact

`ClassPathOptionTest` has one test each for a first empty element (`:right`), a middle one (`left::right`), a last one (`left:`) and consecutive separators alone (`::`). It also dispatches all four commands and checks exit 2, the position, no standard output and no stack trace, and checks that valid separated plus repeated values keep their order.

The review-set impact grep was:

```sh
rg -n -g 'run.sh' -g 'tools/**' \
  -e '--class-?path[= ]+"?:' \
  -e '--class-?path[= ][^ ]*::' \
  -e '--class-?path[= ][^ ]*:"?[[:space:]]' \
  tests/fixtures/review
```

It printed no line: no set constructs an empty element. Valid element parsing is unchanged, and this change alters no report form, store record, tier row or set command, so the review-set rule selects no set to run.

Checks:

- `./gradlew -Pachates.t0=true :frontend:cli:test --tests achates.cli.ClassPathOptionTest --no-daemon`: exit 0.
- Two whole module-test attempts reached all 62 gate tests and failed only `MutationHitsTest.conformanceOperationAndVectorBracketsUseTheHashedResultsOwnBytes` at line 157 before the Conformance executable's cold build was complete. `docs/notes/m12-t4b.md`, “Checks”, records the same first-build effect at the same assertion. `bin/achates conformance --ops iadd --profile smoke --cache build/c2-t4a-conformance-diag --jobs 1` then completed the 64-job build and passed 60 rows with 0 mismatches, timeouts or crashes; the exact `MutationHitsTest` rerun passed.
- `./gradlew :frontend:cli:test --no-daemon`, after that build: exit 0, 10m30s.
- The first final `make t0` stopped at its 180s wall limit in the Gradle step with no test failure (`OVER LIMIT`, wall 185.1s). The unchanged Gradle test/install invocation read from `scripts/gate.sh` exited 0; the required normal retry passed: `total ok`, wall 15.8s, judged CPU 10.0s.
- The gate is deliberately left for the later lane-T session required by C2-T4a.

## The lane-T gate (2026-11-17, lane T, cores 0,2,4,6, this container 16 GB)

The tree was clean at `10fe367a2` and `main` had nothing this branch lacks, so there was no merge and no impact rerun.

- Run 1 (`make gate`, started in the foreground) was moved to the background by the Bash tool at 600 s and stopped by the tool at its 10-minute background limit (`make: *** [Makefile:22: gate] Error 143`). It had no verdict: every step it had finished was ok, and it was ending in the background steps (`make check-promise`, the mutation runner self-test). Its log is `build/gate1-killed.log`.
- Run 2 (`build/gate2.log`, 485,856 bytes, sha256 prefix `0720890f552c6f15`; started with a 2-hour limit): `total FAILED wall=474.7 budget=600 limit=1800.0 C=1481.3 f=1.00 judged=1478.4 Q=4/1 S=2400.0`. The probe's factor ran 1.06 to 1.26 (quiet CPU 0.8 s); the 1-minute load of the host was 5.8 at the start and 16 to 19 near the end. No step was over its limit, none was over its CPU share (judged 1478.4 of 2400 CPU s), and there was no stall diagnostic.
  - `gradle build` FAILED (1) at 465.6 s: `BUILD FAILED in 7m 44s`, two tests, no other failure. `proofs` and `review fixtures: M12-T9` were then cancelled; `review fixtures: M8-T7-r5` and `M8-T7-r9`, the determinism check and `diff --profile quick` were ok.
  - `:frontend:cli:gateTest`: `achates.cli.ToolImageRoutesTest.pinnedExtractionEqualsMainByteForByte()`, 35.8 s, `command did not finish: [.../main-runner/bin/achates, extract, --compiler, javac, --classpath, ...]` (`ImageRoutesTest.capture`, line 156: the command waits 30 s). The command that did not finish is the archived main runner's, which is the code before this change.
  - `:frontend:jvmrun:test`: `achates.jvmrun.CutReplyTest` case `[23] check, {"v":"achates-value/0.1","ok":0,"post":[]}<TAB>rule 4: finding, exit`, 45.3 s, `Expected java.lang.reflect.InvocationTargetException to be thrown, but nothing was thrown` (line 37; the request's limit is 10 s).
  - Neither test is in this change's files (`git diff --stat cbf4ba7c2 HEAD` lists `frontend/cli/src/main/.../{ClassPathOption,CounterexampleCommand,ExtractCommand,JvmRunCommand,ScanCommand}.java`, `ClassPathOptionTest.java`, three docs and `STATUS.md`; nothing in `frontend/jvmrun`). Run alone, in one invocation, on the same tree at a 1-minute load of 16.8 to 19.0:
    `./gradlew :frontend:cli:gateTest --tests achates.cli.ToolImageRoutesTest :frontend:jvmrun:test --tests achates.jvmrun.CutReplyTest` exit 0 in 14 s, `ToolImageRoutesTest` 11 of 11 (4.7 s) and `CutReplyTest` 25 of 25 (1.4 s). So they pass alone and failed inside the gate where each took 8 to 30 times as long: the same load-dependent kind that STATUS.md's "Failures under triage" records for `ImmutableRoutesTest.s11TwoStarts()`.
- No budget, limit, timeout or test was changed. No marker: the line stays in "Tasks in progress", and the person or the next session decides whether the gate runs once more.

The operator, 2026-11-16 about 19:10 -0800: no further branch gate; the merge gate decides.
