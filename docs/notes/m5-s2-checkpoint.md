# M5-S2, the checkpoint: evidence

Architect, 2026-10-09, branch `M5-S2` from `main` at `b9d9eabb`. Evidence for decisions "M5-T7c deferred" and "M5-S2". Every measurement here was run once, in the agent container, at host loads of 10 to 26 from other sessions. Nothing here is timed against a budget.

## 1. The person's answer, and the two gaps on `main`

- **The answer** (2026-10-09, about 11:15), after the trial run of `containers/check.sh` in one container started with M5-T7a's two profiles: "we can make decision on this when the actual issue shows up."
  - The person's summary of the trial: the perimeter's AppArmor label was in force and 227 refusals held. `unshare` could not change the propagation of the root filesystem, so in that setup there was no perimeter and no key.
  - The output is in the main checkout's ignored `build/m5-t7a-trial/`. This session did not read it: it stays in its worktree.
- **The reads of findings 29 and 30, searched again on `b9d9eabb`** (as M4-T10e did at `6928a2ea` and M4-S3 at `1318e2a1`):
  ```
  grep -rnE 'include_str|initialize|builtin_init|@\[init|IO\.FS|readFile|IO\.Process|getEnv|run_cmd|run_elab|run_meta|#eval' lean --include=*.lean   # without lean/Spikes and comments
  grep -rnE 'include_str|initialize|IO\.FS|readFile|getEnv|IO\.Process' frontend/emit/src/main
  grep -rlE 'include_str|initialize|IO\.FS|readFile|getEnv|IO\.Process' tests/fixtures/expected/lean
  ```
  - *`lean/`:*
    - `Conformance/Main.lean`: `IO.FS.Stream` for the standard streams (402, 422), and `IO.FS.readFile file` for the vectors file named on the command line (503), which the vectors key hashes;
    - `AchatesProof/ExecImports.lean`: an `#eval` that runs `importModules` on `AchatesExec` and fails the build on an import outside `Init`, `Std` and `AchatesExec`;
    - `AchatesProof/Sealed.lean`: an `#eval` of `MetaM` over the environment;
    - `getEnv` in `FixpointCheck`, `SealedEquations` and `Sealed`, which is Lean's `Environment`, not the process's.
  - *`frontend/emit`:* only `lean-reserved.txt`, the names it escapes.
  - *Lean goldens:* none.
  - `lean/lakefile.toml` has no `moreLeanArgs`, input file, `extern_lib` or `precompileModules`, and `lake-manifest.json` has no package.
- **Branches:** `M4-T10` at `d12a7873`, the 7c session's last commit ("M5: cli: record T0 blocker and tested whole-file handoff"). `M5-T7b` at `8bf3b505` (the review's set, F1 open, running).

## 2. The tripwire (M5-T7d)

- **Landlock in the agent container:** ABI 6.
  ```
  python3 -c "import ctypes; l=ctypes.CDLL(None, use_errno=True); l.syscall.restype=ctypes.c_long; print(l.syscall(444, None, ctypes.c_size_t(0), ctypes.c_uint(1)))"   # 6
  ```
  The kernel is 6.14, so Landlock has no audit log (that comes in 6.15). A denial cannot be observed, only its effect, which is why T4 and T5 compare bytes.
- **The toolchain:**
  - the pinned `lean` (`/cache/elan/toolchains/leanprover--lean4---v4.34.1/bin/lean`) links `libleanshared*.so` from the toolchain and glibc from `/lib/x86_64-linux-gnu` (`ldd`), so the list needs the toolchain and `/lib`, `/lib64`;
  - the toolchain ships `clang`, which built M4-T10's Landlock probe (`docs/notes/m4-t10d-build-probes/landlock.c` on branch `M4-T10`);
  - that probe granted: the toolchain read-only, the place read-write, `/lib` and `/lib64` read-only, `/dev/urandom` read, `/dev/null` read-write.
- **No `strace` in the image** (`which strace` finds nothing), and no `gcc`. Observation by `ptrace` would need an image change (`ops/`, governance). The tripwire does not use it.
- **The probes that it must catch:** round 9 of `tests/fixtures/review/M3-T13a/` on branch `M4-T10`, with `probes/<name>.lean` and `<name>.{A,B}.data` laid out by that set's `run.sh`:
  - `includeStr`: `include_str "ops.txt"` in the runner;
  - `includeStrOut`: `include_str "../../ops.txt"`, outside `lean/`;
  - `elabRead`: an `elab` command of the runner that reads `ops.txt` with `IO.FS.readFile`;
  - `includeStrRt`: `include_str` in a runtime module;
  - `initRead`: `initialize table : String ← IO.FS.readFile "Conformance/ops.txt"` in the runner.
- **The cost of a cold Lake build of the three targets**, the rows `lake build AchatesExec AchatesProof conformance` of `docs/runs/M5.md`, where the step built:
  - 53.0 s / 44.7 CPU s (line 130), 51.6 / 44.3 (473), 48.2 / 44.7 (651);
  - under load or after M5-T2b's models: 109.8 / 111.0 (949), 123.0 / 191.2 (990);
  - the M5-T1-f2 notes: 27.9 to 39.6 s / 37.1 to 47.3 CPU s;
  - a warm step is 0.1 s.

## 3. The reducer (M5-T10)

- **The sets** (`scripts/gate.sh`, `scripts/review-reads.sh`, every `tests/fixtures/review/*/run.sh` and `reads`):
  - 66 runnable sets, 61 with a `reads` file, 42 of which declare `cli`. The 5 without one are M3-T1c, M3-T3b, M4-T3a, M4-T3b and M5-t0warm;
  - 13 sets run `./gradlew` on a line that is not a comment, 45 load jars of `frontend/cli/build/install/achates/lib`, most of them all of them (`$lib/*`), and 9 read only Lean and the JDK.
- **The key of a `cli` set:** `reads_key` adds `cli: $(install_key)`. `install_key` hashes `tree_without(install_left_out)`: every file under `frontend`, `generator`, `mutation`, `build-logic` and `gradle`, and the root build files, except `*/src/test/`. So it is one hash of the install's source inputs.
- **The install:** `frontend/cli/build/install/achates/bin/achates` puts all 38 jars of `lib/` on its `CLASSPATH`: 20 of the project's and 18 external ones. Its `DEFAULT_JVM_OPTS` is empty.
- **The CLI's start loads every command's model.** `java -Xlog:class+load=info -cp "$lib/*" achates.cli.Main --version`, and the same with `validate-ir --help`, loads classes from 15 project jars: cli 35, ir 4, fixture 3, verify 2, own 2, lift 2, generator 2, diff 2, conformance 2, affected 2, and value, structure, jvmrun, evidence and emit 1 each (picocli: 170 and 187).
- **M5's merges and the install modules they changed:**

  ```
  for m in $(git log --merges --first-parent --format=%h 07eef605^..main); do git diff --name-only $m^1 $m | ...; done
  ```

  | Merge | Install modules changed (not `src/test`) |
  |---|---|
  | M5-T2b | none (`lean/`: 9 files) |
  | M5-F4, M5-T1a, M5-T7a, M5-F1c, M5-F1b, M5-T2a, plan-change-3, M5-plan | none |
  | M5-T1-f2 | `frontend/lift` |
  | M5-T2d (twice) | `frontend/cli`, `frontend/jdkclosure` |
  | M5-t0warm | `build-logic`, `frontend/cli`, `frontend/conformance`, `frontend/fixture` |
  | M5-T9 | `frontend/cli` |
  | M5-diffmemo | `frontend/diff` |

  So 7 of 15 merges changed the install, and under `install_key` each reran every `cli` set.
- **The ranking numbers:**
  - M4-T4b's gate (`docs/notes/m5-plan.md`, section 4): 9 sets finished at 20.9 to 46.0 CPU s, 5 were cut, 35 did not start. The differential took 121.9, determinism 86.3, the build of generated code 22.3.
  - M5-t0warm's round 3 (`docs/runs/M5.md`, from line 1497): 24 sets finished, at 731.7 CPU s together.

## 4. The kotlinc probe (`[M5.kotlin]`)

The pinned kotlinc (2.4.20), with the fixture build's flags (`frontend/fixture/.../Compilers.java`):
```
L=frontend/cli/build/install/achates/lib
java -cp "$L/*" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture \
     -classpath $L/kotlin-stdlib-2.4.20.jar -d /tmp/m5s2kt/out TopVal.kt Companion.kt Obj.kt
javap -c -p -v /tmp/m5s2kt/out/probe/*.class
```

The three files:
- `TopVal.kt`: top-level `val TOP = intArrayOf(3, 1, 4, 1, 5)`, a `LongArray`, an `Array<IntArray>`, a `@JvmField` table, a `const val`, and a reader;
- `Companion.kt`: a class whose companion holds a `@JvmField` table and a plain one;
- `Obj.kt`: an `object` with a `@JvmField` table and a plain one, and a reader in the file.

What kotlinc wrote, at major 65:
- **`probe.TopValKt`:** `public final`, super `java/lang/Object`, no interface.
  - The tables are `private static final` fields, `TOPF` is `public static final`, and `K` is `public static final` with no write (`const`; its reads are `bipush 42`).
  - `<clinit>` is straight-line: `iconst_5, newarray int, astore_0, aload_0, iconst_i, iconst_v, iastore …, aload_0, putstatic TOP`; `lconst_1` and `ldc2_w` for the long table; `anewarray "[I"` with nested `newarray` for the 2D one.
  - The reader `readTop` does `getstatic TOP` in the class itself. A reader in another file calls the getter `getTOP()`, a static method of the same class whose body is `getstatic` and `areturn`.
  - So these are in L38.3's list, and D1 links the read in D.
- **`probe.WithCompanion`:** `<clinit>` begins `new WithCompanion$Companion, dup, aconst_null, invokespecial <init>, putstatic Companion`, then the tables. It is outside L38.3.
- **`probe.Tables`** (the `object`): `<clinit>` begins `new Tables, dup, invokespecial <init>, putstatic INSTANCE`. It is outside L38.3. The reader in `ObjKt` also reads `Tables.INSTANCE` and calls `getU()` for the plain table.
- **M5-F2a's waiting Kotlin files** (`git show M5-F2a:tests/fixtures/kotlin/spec/…`): `StaticTableRead`, `StaticTableLong`, `StaticTable2D`, `StaticTableByte`, `StaticTableScalar`, `StaticTableBound`, `StaticTableSharedRow` and `StaticClinitOrder` declare `covers: rule:statics` with `verdict: ACCEPT`, and `KtStaticCompanion`, `KtStaticObject` and others with `REJECT`.

## 5. L12 on `main` (M5-T1-f1)

Read in `frontend/lift/src/main/java/achates/lift/JvmVerifier.java`, and the lines of `Lifter.java` and `Refusal.java` that call it.
- **Lifetime.** One `JvmVerifier` per lift call (`Lifter.java` 109, 283). Its `Scratch` loader is made at first use and kept for every class of the run.
- **Loading.**
  - `Scratch` (named `achates-scratch`, parent the platform loader) defines a name that the run read directly from its bytes. Any other name goes to the parent, then to `findClass`.
  - `findClass` refuses `java.*`, and otherwise defines from `ClassPath.find(name)`, a second reading of the class path. That is on the JVM's demand, so the loads nest.
- **Threads.** Everything runs on the caller's thread. No thread is made in `frontend/lift/src/main`.
- **Errors.**
  - `require` (L12) catches `ReflectiveOperationException | LinkageError | RuntimeException | StackOverflowError` and throws `LiftFailure`.
  - `loadable` (L31's `new`, L32's fields, from `Refusal.instructionClasses`) catches the same and returns `false`, which is a refusal.
  - `OutOfMemoryError` and `InternalError` are not caught. The callers (`Lifter.java` 353, 472) catch only `RuntimeException | StackOverflowError`.
- **`Self`** measures, in fresh `Scratch` loaders, that a broken class gives `VerifyError` and that no `<clinit>` runs.
- **D4 is not on `main`.** M5-T1d is not started. The patterns are in `tests/fixtures/review/M5-T1a/tools/Probe5.java`:
  - `Alone`, a loader that defines D only;
  - `onFresh`, a thread of `8L << 20` joined with no limit;
  - `Loader` with `TOP_DOWN`, a post-order work list of supertypes.
- **Round 2's cost with the work-list loader** (`docs/reviews/M5-T1a.md`, round 2, F6): 1,000 interfaces 0.6 s and 69 MB; 2,000, 1.4 s and 106 MB; 4,000, 6.9 s and 221 MB; 20,000, more than 2.4 GB and 7 CPU minutes before it was stopped. 4,000 superclasses: 1.25 s and 150 MB.
- **Versions.** On record: 49 (6), 52 (72), 61 (15), 65 (2,599), none at 50 (`docs/notes/m5-t1a-redesign3.md`, section 2). The Gradle cache has 15,889 class files at 50 (`docs/notes/m5-t1a-redesign4.md`).
- **The fail-over flag.** `java -XX:+PrintFlagsFinal -version | grep -i -E 'failover|verif'` prints only `VerifySharedSpaces`. The pinned JVM (Temurin 21.0.12.1+1) has no product flag that turns the fail-over to type inference off (R4-N2).

## 6. The coverage check

```
bin/achates fixtures build --out build/fixtures      # 1690 built, 291 waiting, 0 errors (compile memo: 1628 from the store)
bin/achates coverage
```
- `tables M1, M2, M2.kotlin, M3, M3.kotlin, M3.assembler, M4, M4.kotlin, M5, M5.kotlin`.
- 764 requirements, including 124 conformance operations; 725 met.
- 39 of M5's own are pending, listed and not failed: the 34 `jdk_*` case files; `rule:statics@accept` under javac, ECJ and kotlinc; `CLINIT_SIDE_EFFECT` under javac and ECJ.
- `coverage M5: ok`.

## 7. The gate

One foreground `make gate` on `09c96356` (load 13 at the start, 20 to 22 during it): **FAILED only over budget, 606.2/600 s, exit 2.**
- Every step that finished is `ok`, the coverage rule among them: the one step that reads this branch's change (`plan/coverage.toml`).
- `diff --profile quick, fixtures + generated` was cut OVER BUDGET: it started with 1.5 s left.
- No row: `evidence`, and the review sets but the six that ran (the timed sets among them).
- Nothing is over its cap. Not rerun (decision "M2-over-budget").
- This branch changes only `plan/`, `docs/decisions.md`, `docs/notes/` and `STATUS.md`, so no step but the coverage rule and the lint reads it. Triage may copy the table to `docs/runs/M5.md`.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.4        -        -
install the achates command                  ok                  1.5    593.3      0.4
achates fixtures lint                        ok                  4.3    584.3      0.9
achates fixtures build                       ok                 21.1    579.8      4.0
achates fixtures list                        ok                  6.5    558.6      1.3
no forbidden keyword in AchatesExec          ok                  0.3    551.7      0.0
mutation runner self-test                    ok                 17.0    551.2      4.1
make check-promise                           ok                  0.2    534.1      0.0
lake build AchatesExec AchatesProof conformance ok                 79.3    597.4     62.2
diff --profile quick, fixtures + generated   OVER BUDGET         1.5      1.5      1.1
gradle build                                 ok                 31.9    584.5      0.9
golden IR and Lean of the fixtures           ok                 19.8     48.2      4.3
JDK model closure (35 roots)                 ok                 10.4     28.0      1.8
make check-roles                             ok                  0.6     49.6      0.0
review fixtures: M0-T5                       ok                106.4    168.9     22.9     1.00     22.9      16/413ms
review fixtures: M3-T1c                      ok                 73.4    163.8     26.9     1.00     26.9      10/158ms
review fixtures: M3-T3b                      ok                 88.7    274.9     38.4     1.00     38.2     66/1678ms
review fixtures: M4-T3a                      ok                105.2    274.7     25.8     1.00     25.6     64/1674ms
review fixtures: M4-T3b                      ok                 40.3     90.2      7.6     1.03      7.4       8/311ms
review fixtures: M5-t0warm                   ok                 38.3     61.9      2.9     1.00      2.9      15/459ms
build of generated code                      ok                273.4    275.2     73.6
conformance --profile quick                  ok                 21.9    185.9      6.5
determinism check (extract, lean twice, cmp) ok                269.1    275.1     39.6
near-miss quick (11 programs, all compilers) ok                  6.9     23.0      1.5
coverage rule (achates coverage)             ok                 15.0    551.8      1.7
licenses of the public fixtures (achates licenses check) ok                 31.1    551.7      4.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    325.1  took   6.0  cpu   2.1  factor 1.05
  at    351.1  took   8.2  cpu   2.1  factor 1.05
  at    379.3  took   6.2  cpu   2.0  factor 1.00
  at    405.5  took   8.0  cpu   2.1  factor 1.05
  at    433.6  took   8.3  cpu   1.9  factor 1.00
  at    462.0  took   8.0  cpu   2.3  factor 1.16
  at    490.6  took  10.3  cpu   2.0  factor 1.00
  at    520.9  took   9.7  cpu   2.0  factor 1.03
  at    550.6  took   8.6  cpu   1.8  factor 1.00
  at    579.2  took   6.8  cpu   2.2  factor 1.10
total                                        FAILED, over budget    606.2    600.0
```
