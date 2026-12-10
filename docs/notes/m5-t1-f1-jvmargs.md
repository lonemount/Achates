# M5-T1-f1: the tool JVM's arguments — the evidence (architect, 2026-10-11)

The evidence for decision "M5-T1-f1, the tool JVM's arguments" in `docs/decisions.md`. Branch `M5-T1-f1` at `ff715248` (`main` `36309747` merged). Host: two cores at the lowest priority, every command in the foreground.

## 1. The collisions on record

G0 (`docs/ir-spec.md` L12, "Every other link reads one measurement"; `JvmVerifier.Self.measure`) reads `RuntimeMXBean.getInputArguments()` against L38.4's closed list (`ConstantExtraction.permitted`) for every link that G6 does not decide, and D4 reads the same measurement. On `main` the list is read only by D4, at a method that reads a constant. So a JVM argument outside the list that `main` never saw now fails every lift.

| Who | The argument | Where it shows | Source |
|---|---|---|---|
| every module's `deepTest` (build-logic) | `-Dachates.deep.record=<module>/build/deep-record` | `:frontend:lift:deepTest` 4 of 4 fail (`RandomBranchTest`, `RandomProgramTest`); any deep test that lifts in its worker would too | `JavaModulePlugin` line 82 (`PathProperties`), read by `frontend/deepverdict`'s `Recorder` line 29 |
| `review/M4-T2a` | `-Dfuzz=3` (`--deep`: 40) | 63 FAIL lines | its `run.sh` line 58; read by its own `Review2a` |
| `review/M5-F3a` | `--add-modules=ALL-DEFAULT` | `tools/Plant5.java` | the source-file launcher (`java File.java`) adds it; `review/M5-F3b-f1/run.sh` line 13 already compiles its tool and runs `java -cp` for this reason |
| M5-T7d's step 2 (planned) | `-Dachates.lean.run=<entry point>` | `EvidenceJudgeTest`'s static-read control, on M5-T7d's branch | `git show M5-T7d:STATUS.md`, "M5-T7d, trusted JVM-property coordination"; `git show M5-T7d:plan/M5-tasks.md`, M5-T7d, "The build logic" and step 2 |

Triage's record: `docs/runs/M5.md`, "M5-T1-f1 — step 1a, second half", mismatches 7, 8 and 11.

## 2. The census of Gradle's test workers, by the build files

Which `Test` tasks' workers can run the lifter: those of the modules whose test class path holds `frontend/lift` (`frontend/lift`, `frontend/structure`, `frontend/cli`, and `frontend/emit` through `:frontend:cli`). The `-D` names each passes (`PathProperties` and `systemProperty` in the module's `build.gradle.kts`):

| Module | Names | In L38.4's list |
|---|---|---|
| `frontend/lift` | `achates.spec`, `achates.lift.reviewed`, `achates.lift.reviewed.m2` | all |
| `frontend/structure` | `achates.spec`, `achates.structure.reviewed.m2`, `achates.structure.reviewed.m3`, `achates.repo` | all |
| `frontend/emit` | `achates.spec`, `achates.lean.dir`, `achates.emit.m2`; `achates.emit.regenerate=true|false` | all |
| `frontend/cli` | `achates.lean.dir` | all |
| every module's `deepTest` | `achates.deep.record` | **no** |

Gradle adds `org.gradle.internal.worker.tmpdir`, `file.encoding`, `user.country`, `user.language`, `user.variant`, `-Xmx`, `-ea`; the plugin adds `-XX:TieredStopAtLevel=1` (not to `deepTest`), `-XX:+UseSerialGC`, `-XX:-UsePerfData`; `frontend/own` sets `maxHeapSize` (`-Xmx2g`). All are in the list (M5-T1a's measurement, `docs/notes/m5-t1a-text.md` section 4).

The other modules pass names outside the list (`frontend/ir`: `achates.ir.reviewed`, `achates.ir.goldens`, `achates.ir.resources`, `achates.ir.regenerate`; `frontend/coverage`: `achates.coverage.table`; `frontend/value`: `achates.vectors`, `.m3`, `.m4`; `frontend/license`: `achates.license.versions`, `.allowlist`; `frontend/adapter`: `achates.adapt.versions`; `generator`: `achates.coverage`). None of these modules has `frontend/lift` on its class path (their `build.gradle.kts` dependencies), so no lifter runs in their workers.

Outside Gradle: the CLI's start script and the gate's and `t0`'s `JAVA_OPTS` were measured at M5-T1a; step 1's `make t0` (1,869 IR documents equal) and triage's scratch `evidence --all` (12,211 pass) ran the lifter through them under G0. `achates mutate` starts `mutation/RunCatalog.java` with the source launcher, and `RunCatalog` lifts nothing in its own JVM (no `achates` import; it starts processes). So the only collision among the tree's own launchers is `deepTest`'s property.

## 3. The measurement: what reads a harness's channel

`m5-t1-f1-jvmargs/ScanJvmArgs.java`, compiled with `javac` and run with `java -cp` (2.0 s wall, 3.2 CPU s):

```
javac -d /tmp/scanjvm docs/notes/m5-t1-f1-jvmargs/ScanJvmArgs.java
L=frontend/cli/build/install/achates/lib
java -Xmx512m -XX:+UseSerialGC -cp /tmp/scanjvm ScanJvmArgs frontend/lift/build/classes/java/main frontend/ir/build/classes/java/main \
  $L/asm-9.10.1.jar $L/asm-tree-9.10.1.jar $L/asm-analysis-9.10.1.jar $L/asm-util-9.10.1.jar $L/jackson-core-2.22.3.jar
```

Output (JDK: Temurin 21.0.12.1+1, `/opt/java/openjdk`; the class directories built from this branch's step 1, `b9097b93`):

```
A image: 28458 resources, 140561459 bytes, hits 0 []
A java.home: 452 other files, hits 0 []
C image string constants [inputs, steps, org.gradle.internal.worker.tmpdir]: 0
C control java.system.class.loader: 1 [/modules/java.base/java/lang/ClassLoader.class]
B main: 106 classes, references 3 [achates/lift/JvmVerifier$Self.class -> java/lang/System.clearProperty, achates/lift/JvmVerifier$Self.class -> java/lang/System.getProperty, achates/lift/JvmVerifier$Self.class -> java/lang/management/RuntimeMXBean.getInputArguments]
B main: 111 classes, references 0
B asm-9.10.1.jar: 39 classes, references 0
B asm-tree-9.10.1.jar: 39 classes, references 0
B asm-analysis-9.10.1.jar: 15 classes, references 0
B asm-util-9.10.1.jar: 28 classes, references 0
B jackson-core-2.22.3.jar: 221 classes, references 2 [com/fasterxml/jackson/core/util/BufferRecyclers.class -> java/lang/System.getProperty, com/fasterxml/jackson/core/util/DefaultIndenter.class -> java/lang/System.getProperty]
```

- **A.** No resource of the pinned image (read decompressed through `jrt:/`) and no other file under `java.home` holds the bytes `achates` in any case. So the pinned JDK names no `achates.*` property and no `ACHATES_*` environment variable.
- **C.** No class of the image has a string constant equal to one of the list's three `-D` names without `achates`. The control shows the part finds a name the JDK does read (`java.system.class.loader`, in `ClassLoader`).
- **B.** The lifter's main runtime class path (`frontend/lift`, `frontend/ir`, ASM's four jars, `jackson-core`) refers to the JDK's readers of properties, the environment and the JVM's arguments (`System.getenv`, `getProperty`, `getProperties`, `setProperty`, `clearProperty`, `setProperties`; `Integer.getInteger`, `Long.getLong`, `Boolean.getBoolean`; `ProcessHandle.Info.arguments`, `commandLine`; `RuntimeMXBean.getInputArguments`, `getSystemProperties`) only at `JvmVerifier$Self`: the canary (a property of a fresh name that the canary's initializer would set, read and cleared; L12) and G0's read of the arguments. `jackson-core` reads two fixed names, `com.fasterxml.jackson.core.util.BufferRecyclers.trackReusableBuffers` and `line.separator` (`javap -c`): its buffer recycling and its pretty printer. Neither is a project name.

A JDK reads a property or a variable by a name it holds or by a name its caller gives. A says the image holds no project name, and B says the lifter gives none. So an environment variable named `ACHATES_<NAME>`, a program argument and a file that the lifter is not given reach no code that the lifter runs. The scan reads constant-pool references, so a reflective call by a name in a string would pass it unseen; the reviewer's reading of a trusted diff covers that, as for any trusted code.

A JDK pin change (`versions.toml [java]`) runs part A and C again; a dependency change of `frontend/lift` runs part B again, and the module test of step 1a3 holds part B on every `t0`.
