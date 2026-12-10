# M5-mutdeep-f2, the twenty-fourth note: C1-codecache-f1 on both sides (architect, 2026-10-16)

The evidence for the twenty-fourth note to the fourth amendment (`plan/M5-tasks.md`) and for decision "M5-mutdeep-f2,
C1-codecache's second occurrence: the person's answer, C1-codecache-f1 before f2 and step 3". Read on the merge commit
`9f0b5137` (`main` at `a8f36156` merged into the branch). Nothing here changes a rule; it records what was read and measured.

## 1. What was read

- **`KotlinServer`** (`frontend/fixture/src/main/java/achates/fixture/KotlinServer.java`, from `main`).
  - `start`: the environment is cleared to `LANG=C.UTF-8`, `LC_ALL=C.UTF-8` and `TZ=UTC`, and stderr is `Redirect.INHERIT`. So the server's
    stderr is its parent's: a K line's stderr file, or a Gradle worker's stderr.
  - `command`: `java.home`'s `java`, `-XX:TieredStopAtLevel=1 -XX:ReservedCodeCacheSize=128m -XX:+UseSerialGC -XX:-UsePerfData -Xmx1g`,
    the parent's class-load argument only in the guard's form, and a class path of the `fixture` code source and Kotlin's jars.
  - `compile`: stdout is the reply channel. Anything else on it (HotSpot's code-cache block, for one) fails the header check:
    `CompileFailure("Kotlin compile server failed")`, which `Main` turns into exit 2.
  - `close`: `destroyForcibly`, from the shutdown hook too. So the server ends by SIGKILL when its parent JVM ends.
- **`NativeDomain`** (`mutation/NativeDomain.java`:37, `:160` to `:172`). The ruleset handles `READ` (execute, read file, read
  directory), `WRITE` (every other file right) and `IOCTL`, with TCP and the abstract-socket and signal scopes. Reading, with
  execution, is granted from `/` down, except the denied paths. Writing is granted beneath the scratch, beneath `/tmp` with `--tmp`,
  and on `/dev/null`. K's steps pass `--tmp` (`KSteps.java`:100, `:151`, `:210`; `K0.java`:180, `:196`); K0's gate listings do not
  (`K0.java`:146; they compile nothing). `KPass` denies nothing and passes `--tmp` (`KPass.java`:28).
- **`TestReads.kind`** (`mutation/TestReads.java`:52 to `:89`). An open is classed by its path, its type and its call, never by
  which process made it: the JDK, the Gradle home, `/proc`, `/sys`, `/dev`, `/etc`, `/usr` and the like are `N1-system`; `/tmp` is
  `N1-tmp`; a store is `red-store`; the checkout outside the declared inputs is `red-checkout`; the passwd home is `red-other`
  except `.gitconfig` and `.config/git`. Rows with no Gradle worker are skipped; a descendant is attributed to its worker.
- **`GeneratedKotlinTest`** (`frontend/cli/src/test/java/achates/cli/GeneratedKotlinTest.java`:45, `:72` to `:79`): it compiles
  Kotlin through `SourceSet.compile("kotlinc", …)`, so the CLI's test JVM starts a server since f1.
- **K0's comparisons** (`mutation/K0.java`:209 to `:230`): A's and B's route listings must be equal by name and word vector, and
  the live suite lines must equal `mutation/gate-suite-lines.tsv`. `mutation/gate-listing.sh` checks the sourced gate's runner and
  store-function names against two fixed lists. `scripts/gate.sh` is unchanged from `e9e38f2b` to `a8f36156`.
- **`RouteComparison.missing`** (`mutation/RouteComparison.java`): a real row must be in the listing; extra listed rows are allowed.
- **`RunCatalog.judge`** (`mutation/RunCatalog.java`:1051 to `:1076`): a catch is exit 1 with a failing count; exit 2 never is.
- **`mutation/key-check.sh`**:8: the base must be `git merge-base main HEAD`.
- **`main` from `e9e38f2b` to `a8f36156`** (`git diff --name-status`): under `tests/fixtures` and `scripts`, only additions and
  modifications (review/C1-codecache-f1, review/M5-cpubudget, C1-host-sup's pin, `GateSupervisor.java`, `gate-costs.tsv`); no build
  file; in `frontend`, `fixture`'s server and `cli`'s `Main`. No commit of `main`'s is named in `mutation/`, `frontend/cli/src` or
  review/M5-mutdeep-f2.

## 2. What was measured

`probe.sh` in this directory, once, under its usage line (about two minutes; most of it is `installDist` in a private copy).
Output: `probe.out`.

- HEAD's install (`9f0b5137`) builds `CallPrivate.kt` and `review/M3-T1a/Intrinsics.kt` with `--no-cache`, under K's environment
  (`KSteps.command`'s variables, a new store, the gate's `JAVA_OPTS`).
- It ran four ways: unconfined; in `NativeDomain` with `--tmp` and the session store denied (K's steps); without `--tmp` (K0's
  listing form); and K's form with the guard's class-load argument.
- Each exits 0 with 6 class files. The three confined trees equal the unconfined one. No `KotlinCompileServer` is left running.
- The domain's line reads `abi 6, {read=28, withheld=1, write=2, write-file=1}` with `--tmp`, and `write=1` without.
- The class-load logs: the CLI's JVM loads `achates.cli.Main` and no `K2JVMCompiler`; the server's JVM loads `KotlinCompileServer`
  and `K2JVMCompiler`.

Not measured: the server under f2's tracer (T). Base T on the new head is that measurement.
