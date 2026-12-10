# C1-codecache: a tool JVM whose fixed code cache a cold run can fill

Architect, 2026-10-14. Decision "C1-codecache"; the follow-up is C1-codecache-f1 (`plan/C1-tasks.md`). The probes' scripts and their outputs are in `docs/notes/c1-codecache/`.

## 1. The finding

Triage on branch `M6-P1-f1` (`37c8f1c0`; `git show M6-P1-f1:docs/runs/m6-p1-f1-codecache.md`).
- M6-P1-f1's second hook t0 failed in `achates diff --affected --profile smoke`, 22.4 s into the tool JVM (`git show M6-P1-f1:docs/notes/m6-p1-f1-data/second-t0-2.log`, lines 2042 to 2068):
  ```
  [22.430s][warning][codecache] CodeCache is full. Compiler has been disabled.
  CodeCache: size=49152Kb used=49151Kb max_used=49151Kb free=0Kb
   total_blobs=20036, nmethods=19017, adapters=938, full_count=1
  achates diff: the generated programs do not compile with kotlinc: G0015.kt: kotlinc: exception: java.lang.VirtualMachineError: Out of space in CodeCache for adapters ...
  ```
- The unchanged retry passed. Triage measured main's cold full smoke diff at 47,988 of 49,152 KiB (97.6 %), the branch's at 44,272 and 44,315, and main's fixtures-build JVM at 44,488.
- Triage classed it as environmental: a latent limit of `main`'s tool JVM, met by timing and by what the store keeps, and not caused by the branch.

Two facts of the failure matter below:
- **kotlinc caught the error itself.** It printed it as an `exception:` line, and `Compilers.compileKotlin` read that line as a compile problem (`Compilers.java`, the `KOTLIN` pattern matches `error|exception`). So the step said "do not compile", not "the JVM failed".
- **The compile memo keeps only successes:**
  - `SourceSet.one` stores a compile only when it has no errors;
  - so does `FixtureBuild.compile`;
  - `CompileCache.key` holds the compiler's version and flags, the class path's names and the stdlib's hash, the file name and the source's bytes, and nothing of the JVM's flags or the install.

  So nothing the fill touched was kept, and the retry compiled those two files again.

## 2. Why the cache is 48 MiB

`-XX:TieredStopAtLevel=1` (the C1 compiler alone) shrinks the JDK's default `ReservedCodeCacheSize` from 245,760 KiB (segmented) to 49,152 KiB (one heap). This was measured at M5-T8 (`docs/notes/m5-t8-codecache.md`) and read again here with `jcmd <pid> VM.flags`. When the cache is about 90 % full the JVM starts freeing cold code. When it is full the JVM disables the compiler, and any adapter that it still needs fails with `VirtualMachineError`.

The flag cannot be given to the tool's JVM through `JAVA_OPTS`. The lifter's guard refuses every input argument outside `ConstantExtraction.permitted` (`JvmVerifier.java:392`, M5-T7d's contract on the tool JVM's arguments). That set holds `-XX:TieredStopAtLevel=1`, `-Xint`, `-Xmx`/`-Xms`/`-Xss`, `-XX:ActiveProcessorCount`, the class-load log and some `-D` names, but no code-cache size. Removing `-XX:TieredStopAtLevel=1` needs no permission.

## 3. The class

**A JVM of the tool or of a tier whose code cache is the fixed 48 MiB (C1 alone, no size given), and which runs an in-process compiler or long work.** Members, by rule, from the sources at `4927fbcd`:

| JVM | where its flags come from | what fills it | in which tiers |
|---|---|---|---|
| The CLI JVM, `achates fixtures build` | `short_jvm` (`scripts/gate.sh:2446`) into `JAVA_OPTS`, which the start script reads | javac, ECJ and kotlinc in process (`Compilers.compile`, from `FixtureBuild.compile`) | t0 (`--affected`), the gate, the merge gate |
| The CLI JVM, `achates diff` | the same | the generated programs, compiled by the three compilers in process (`SourceSet.compile`); extraction; the comparison | t0 (smoke, `--affected`), the gate and the merge gate (quick) |
| The CLI JVM, `achates near-miss` | the same | 11 programs, three compilers, in process | the gate, the merge gate |
| The CLI JVM in review sets | `short_jvm` again for `cli loaded` sets (`scripts/review-loaded.sh:112`), or each set's own `-XX:TieredStopAtLevel=1` (about 100 `run.sh` files name it) | whatever CLI command the set runs. A rough count finds 32 of 87 sets that pair the short flags with a compile, diff or near-miss path | the gate, the deep tier's gate portion and `--deep` |
| Gradle test JVMs, `test` and `gateTest` | the convention plugin (`JavaModulePlugin.java:144`); `deepTest` has no tier limit since M5-T8 | kotlinc in process through `Compilers.compile`, from the tests of `lift`, `structure`, `cli`, `fixture` and `coverage` (their `Compile` helpers, `GeneratedKotlinTest`, `CompilersTest`, ...) | t0, the gate, the deep tier's gate portion |
| The Gradle daemon | `gradle.properties`, `org.gradle.jvmargs` | javac for every module, in process; build scripts; it lives for hours, across builds | every Gradle step |

Outside the class:
- **The deep tier's own CLI JVMs.** `gate.sh deep` does not call `short_jvm`, so they have the JDK's defaults: 240 MiB, segmented. Its review sets and Gradle test JVMs are members, as above.
- **C1's step 3, and the steps before it.** Its lines run `bin/achates mutate` from a shell with `JAVA_OPTS` unset (empty in the agent container). The mutation runner passes the caller's environment to its children (`RunCatalog.run`), and its verdict stamp hashes `JAVA_OPTS`. Besides, it reads an `Error` root as F4, a harness error and never a catch (its self-test, `RunCatalog.java:2594`).
- **The `jvmrun` workers** (`Worker.java:43`, C1 alone, 48 MiB). In R3, 90 worker JVMs peaked at 4,228 KiB at most (8.6 %). They run no compiler.
- **Two review sets, M4-T16c and M4-T3a.** They start `K2JVMCompiler` as a JVM of its own for each file, so no cache holds more than one compile.

## 4. The probes

- **The tree.** `C1-codecache` at `431928e0`, which is `main` `4927fbcd` plus this task's claim (STATUS only). The code is main's.
- **The host.** NEW, the slow cores 16 to 19 (`cpuset.cpus.effective` 16-19, `cpu.max` 400000 100000, 7 GiB). The 1-minute load was 0.7 to 7.3 during the probes. The probes are untimed scratch work, which decision "C1-host" allows on these cores. The wall seconds below are the slow cores' and compare with nothing timed.
- **The time.** 2026-10-14, 08:25 to 09:00 UTC.
- **Cold.** Every run that used a store had a new empty one under `build/cc/` (`--cache` and `ACHATES_CACHE` both set), never the shared one. Every CLI run had the gate's `JAVA_OPTS` (`-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`) and `ACHATES_NO_REBUILD=1`.
- **The reading.** `docs/notes/c1-codecache/sample.sh` reads `jcmd <pid> Compiler.codecache` every 1.5 s from outside, for the command's JVM and every JVM below it. It keeps `jcmd <pid> Compiler.codelist` at each JVM's highest `used`.
  - `max_used` is the JVM's own high-water mark, so the last reading holds every earlier peak. Only what happens after the last sample is missed.
  - `attrib.sh` sizes each live nmethod from its header to the end of its code, a lower bound, and sums them by package. That gives the shares of the code at the peak, not the cache's total.
  - Two slips of the first version are corrected in the table: R1's blank `full_count` is 0, and R5b's segmented readings were counted twice (the heaps and the total line), so they are halved.

| | run | wall | tool JVM's `max_used` of its size | kotlinc's share of the live code at the peak |
|---|---|---:|---:|---:|
| R1 | `fixtures build`, all 1,884 parts (1,810 compiles, 453 of them kotlinc) | 123.3 s | **44,281 / 49,152 KiB (90.1 %)** | 87.2 % |
| R1k | the same, with only kotlinc's 453 compiles in the store | 43.6 s | 19,757 / 49,152 (40.2 %) | none ran |
| R2 | `near-miss --seed 1 --count 11` | 15.9 s | **39,633 / 49,152 (80.6 %)** | 83.4 % |
| R3 | `diff --method all --profile smoke`, fixtures (from R1) and 50 generated programs | over 580 s (cut by my bound) | **44,263 / 49,152 (90.1 %)**, reached at 44 s while the generated programs compiled, then flat to 565 s | 89.0 % |
| R3k | the same, with only kotlinc's 50 compiles in the store | cut at 200 s | 24,517 / 49,152 (49.9 %), flat after 30 s | none ran |
| R5a | kotlinc alone (`KotlincAlone.java`, `Compilers.compile("kotlinc", …)` on all 509 Kotlin sources: every `tests/fixtures/**.kt` and the 50 generated), the gate's flags | 109.6 s; user+sys 147.7 s | **44,942 / 49,152 (91.4 %)** | 91.1 % |
| R5b | the same, the JDK's defaults (C2, 240 MiB segmented) | 88.8 s; user+sys 200.9 s | 95,676 / 245,760 (38.9 %) | |
| R5c | the same, C1 alone with `-XX:ReservedCodeCacheSize=128m` | 104.1 s; user+sys 140.1 s | 58,764 / 131,072 (44.8 %) | 89.4 % |
| D | the Gradle daemon after `./gradlew -q help` (16 s old) | | 19,083 / 49,152 (38.8 %) | |
| D2 | the same daemon after `compileJava compileTestJava --rerun-tasks --no-build-cache` (every module's Java compiled in process) | | 29,721 / 49,152 (60.5 %) | |
| T | the Gradle test JVM of `:frontend:lift:test --rerun-tasks --no-build-cache` | | at least 31,107 / 49,152 (63.3 %); two samples only, a lower bound | |

What the numbers say:
- **Every member with kotlinc in it reads 80 to 98 % cold.** Triage's 97.6 %, R1's 90.1 %, R2's 80.6 % and R3's 90.1 % are all in this band. The JVM then frees cold code at about 90 % (R3: `used` 44,024 KiB at 42.5 s, 18,125 at 44.0 s), so whether it fills depends on timing and on what the store keeps. That is the class's character: a fill on one run, a pass on the next.
- **Kotlinc is 83 to 91 % of the code at every peak.** Without it, the same JVMs read 40.2 % (R1k) and 49.9 % (R3k).
- **Kotlinc alone fills a 48 MiB cache (R5a, 91.4 %).** A JVM of its own with the gate's flags would only move the fill. With room it uses 58.8 MiB (R5c), which is more than 48 MiB holds.
- **C1 alone with room is the cheapest** for kotlinc's work on these cores: 140.1 CPU s (R5c), against 147.7 at 48 MiB (R5a, freeing and compiling again) and 200.9 with C2 (R5b, +36 %).
- **The Gradle JVMs are in the class but below the band** in these readings: 60.5 % (daemon, one compile of everything) and at least 63.3 % (one test JVM). The daemon adds up across builds; the follow-up measures it after a cold build.

## 5. How the fix can be built

**D1, recommended: kotlinc in a JVM of its own, from its one site.**
- `Compilers.compileKotlin` is the only in-process `K2JVMCompiler` in the product (`git grep K2JVMCompiler`: `Compilers.java:242`; the two review sets above start their own JVMs). Every member that compiles Kotlin reaches it: `FixtureBuild`, `SourceSet` (`diff`, `near-miss`), the Gradle tests' `Compile` helpers and the review sets that drive the CLI.
- One compile server per tool JVM: started at its first Kotlin compile, compiling one file at a time as `KOTLIN_LOCK` does now, and ended with the tool JVM.
- Its own fixed flags: C1 alone with a cache sized by measurement (R5c: 128 MiB gives 44.8 %), and a bounded heap.
- The lifter's guard is not involved. It reads the arguments of the JVM that runs the lifter, and the server runs no lifter.
- Untrusted: `frontend/fixture`. No trusted path changes, and the freeze at `c1-trusted-b` stands.
- **No key moves for compiles.** `CompileCache.key` holds nothing that this changes, and kotlinc's output does not depend on the JVM it runs in; the acceptance checks that byte for byte. Keys that hold the CLI install move, as for any CLI change.
- **What it removes besides the fill:**
  - the members that this note cannot measure one by one (the review sets that drive the CLI, every Gradle test JVM that compiles Kotlin);
  - kotlinc's global state (IntelliJ core's application environment, which `KOTLIN_LOCK`'s comment names) from the JVM that runs the lifter.
- **The rest stays in process**, with the headroom measured: javac and ECJ (R1k 40.2 %, R3k 49.9 %). If a member reads over the acceptance's bound without kotlinc, the server also takes javac and ECJ (the same site, `Compilers.compileHere`). That is a fallback, decided by the measurement.

**D2: the CLI's flags in `gate.sh`, without `-XX:TieredStopAtLevel=1`** (the guard's set unchanged). Not recommended:
- It reaches only the CLI under `short_jvm`. It does not reach the Gradle test JVMs, the review sets' own flags or the daemon.
- C2 costs CPU in every short JVM of t0 and the gate (R5b: +36 % on kotlinc's work; M2-budget3: a third less CPU with C1 for short commands), against shares that do not move.
- It moves every key that hashes `JAVA_OPTS` (`reads_loaded_key`, the mutation stamp, `review-reads`).
- It changes the JIT state of the tier's lifter. C1-host-depth found an IR test sensitive to it.

**D3: a code-cache size in the guard's permitted set** (`ConstantExtraction.permitted`), then in `short_jvm` and the convention plugin's test flags. Not recommended:
- It is trusted (`frontend/lift`) and frozen until step 3's end.
- It needs a reviewer's step on the guard's contract and its own affected deep: `achates affected` makes a lifter change affect every generated method, so that is the generator at scale, about 8 h. And a new record.
- It does not reach the review sets' own flags.
- It is D1's fallback only if D1's acceptance cannot be met.

**The daemon** is untrusted (`gradle.properties`) and runs no lifter. If its cold-build reading is over the bound, its flag gets a cache size; D1 does not reach it.

## 6. What a fill can hide, and what it cannot

- **A compile hit by the fill is never kept.** The memo keeps only successes (section 1), so a rerun computes it again.
- **Results kept before the fill** are kept under their keys, as every result is. A disabled compiler changes timing, not results.
- **The lifter's own `VirtualMachineError`s** are crashes, never decided refusals, since M5-F3b-f3: a typed `TOOL` outcome, not a kept verdict.
- **Untrusted sites of the tool JVM that turn a `Throwable` into a value are not audited.** kotlinc's own catch is one: it gives "do not compile", which is red but misleading. The follow-up reads every such site on the compile path, and makes a server failure the tool's failure (exit 2), never a compile problem.
- **The Gradle test JVMs can hide a fill.** Decision "M5-followups", item 2, and `docs/notes/m5-t8-f1-builder.md` record it: when a test ends with `VirtualMachineError`, Gradle's listener can throw while reporting it, the XML holds `<skipped/>`, and the row reads `ok`. That was M5-T1b's finding: a Kotlin twin test, in a CLI test JVM. Only `deepTest` got the judge (M5-T8-f1); t0's and the gate's Gradle steps "retain the same gap".
  - So a fill there may never show as a failure, and no rerun rule can read it.
  - This is the strongest reason to take kotlinc out of those JVMs by construction (D1).
- **The cut worlds of `cli loaded` review sets stay safe.** A JVM that does not take `JAVA_OPTS` "can see whole but cannot extend a trace" (`scripts/review-loaded-test.sh:299`): its classes are missing from the cut world, and the set falls back to whole.
  - A server without the trace argument would make every such set that compiles Kotlin run whole. That is safe, but a cost.
  - So the follow-up passes the tool JVM's own `-Xlog:class+load` argument (in the guard's set, and the trace's own form) to the server when the tool JVM has one.

## 7. The interim, and why it is the person's

- **CLAUDE.md fixes what a session does when its hook's t0 fails for a reason outside its task:** record it in `STATUS.md` and stop. It also fixes which red gates count: budget-only, and a busy host's limit. A failure of this shape is neither.
- **A rule that reruns it would add a third kind.** That is a change to CLAUDE.md's "Always" and to RUNBOOK's merge gate, and both are governance. So this decision does not make that rule: it is under "Needs a human", with the recommendation, in `STATUS.md` and decision "C1-codecache", item 4.
- **Until the person answers,** a failure of this shape is what CLAUDE.md says, as M6-P1-f1's builder did.
- **Why a rerun would not hide anything:**
  - it is the same tier on the same tree;
  - it is allowed only when every red line of the step is the `CodeCache` error;
  - the memo keeps no compile that the fill touched (section 6);
  - a second time on a branch is a red;
  - it ends when the follow-up merges.

  The one channel it cannot read, a Gradle test JVM's fill read as `ok`, is the same with or without the rule.

## 8. When the class is met before the follow-up merges

A cold Kotlin compile happens when the store lacks the kept compiles:
- a new or emptied store: a new role volume, an empty-store gate as in report (a), M6-T8's measurements;
- a change of the generator's output: M6-T6, `m6` in the seed set, which makes every generated program new;
- new Kotlin fixtures: the M6 F branches after the switch, and step 4's targeted cases;
- a change of kotlinc, its flags or the stdlib.

None of C1's merges up to step 3's end adds a Kotlin source or changes the generator, so their gates compile Kotlin only where their own store lacks the compiles (M6-P1-f1's case: a builder's store after a t0 that its limit had ended). Step 3 itself is outside the class (section 3). So C1-codecache-f1 merges after step 3's runs and before the first of these M6 merges, and the interim covers every gate until then.
