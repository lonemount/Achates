# M8-T5: the frame of the tool's launch, measured (2026-10-25)

Architect, M8-T5 session A, branch `M8-T5`, lane L1. The question of `plan/M8-tasks.md`, M8-T5, item 2: can the launch frame of the lifter's JVM be stated in `evidence-assumptions.md` section 5 (then "Deferred", row 10 stands and M8-T9 does not open), or not (then M8-T9 opens)? Background: `docs/reviews/M6-T2d-f1.md`, O8; `plan/M8.md`, "Carried from M7", item 10; decision "M8-plan", item 8.

## What the tool checks today

`frontend/lift/src/main/java/achates/lift/JvmVerifier.java`, `Self.measureProblem` (read on `main` at `956e83291`): two canary classes (one that does not verify must fail to link with a `VerifyError` cause, one sound must link; neither static initializer may run), then every element of `ManagementFactory.getRuntimeMXBean().getInputArguments()` must pass `ConstantExtraction.permitted` (`ConstantExtraction.java`: the closed list of L38.4, `-Xmx`/`-Xms`/`-Xss` quantities, `-XX:ActiveProcessorCount`, one `-Xlog:class+load` form, and `-D` of a closed property list), then the link-name measurement. Nothing reads how the `java` launcher was started.

## The measurement

Probe (`build/m8t5-launch/Probe.java`, not committed; its text is below), on the container's JDK, which is the pinned one (`/opt/java/openjdk`, `java -version`: Temurin-21.0.12.1+1, `versions.toml` `[java]`):

```java
import java.lang.management.ManagementFactory;
public class Probe {
  public static void main(String[] a) throws Exception {
    System.out.println("input=" + ManagementFactory.getRuntimeMXBean().getInputArguments());
    for (String k : new String[]{"sun.java.command","java.class.path","jdk.module.main","jdk.module.path"})
      System.out.println(k + "=" + System.getProperty(k));
    boolean exported = Object.class.getModule().isExported("sun.security.util", Probe.class.getModule());
    System.out.println("java.base exports sun.security.util to unnamed=" + exported);
  }
}
```

Manifest of `probe.jar`: `Main-Class: Probe`, `Add-Exports: java.base/sun.security.util`. Five launches, each with `-Xmx64m` so that the input arguments are never empty:

| Launch | `getInputArguments()` | `sun.java.command` | exports `sun.security.util` to the unnamed module |
|---|---|---|---|
| `java -cp out Probe` | `[-Xmx64m]` | `Probe` | false |
| `java -jar probe.jar` | `[-Xmx64m]` | `probe.jar` | **true** |
| `JDK_JAVA_OPTIONS=--add-exports=java.base/sun.security.util=ALL-UNNAMED java -cp out Probe` | `[--add-exports=…, -Xmx64m]` | `Probe` | true |
| `JAVA_TOOL_OPTIONS=--add-exports=… java -cp out Probe` | `[--add-exports=…, -Xmx64m]` | `Probe` | true |
| `java @args.txt -cp out Probe` (`args.txt` holds `--add-exports=…`) | `[--add-exports=…, -Xmx64m]` | `Probe` | true |

`jdk.module.main` and `jdk.module.path` were `null` in all five.

## What follows

- Every route that passes the option through the launcher's argument list (`JDK_JAVA_OPTIONS`, `JAVA_TOOL_OPTIONS`, an `@argfile`) shows the option in the input arguments, where `ConstantExtraction.permitted` refuses it (`--add-exports=…` matches no form of the list), so the tool stops.
- The one route that does not show is the main jar's manifest: `java -jar probe.jar` exports the package and the input arguments are the same as a class-path launch's. This is O8's gap, reproduced on the pinned JDK without `review/O8Sub`.
- The installed launcher (`frontend/cli/build/install/achates/bin/achates`, Gradle's application script, which `bin/achates` execs) runs `exec java … -classpath "$CLASSPATH" achates.cli.Main "$@"` with `DEFAULT_JVM_OPTS=""`; `JAVA_OPTS` and `ACHATES_OPTS` are appended to the argument list, so they show in the input arguments. It never uses `-jar` or `-m`.

So the frame can be stated as a condition of the tool's run: the pinned JDK's `java` launcher started the tool's JVM with a class path and a main class, as `bin/achates` does, not from a main jar and not as a module. `evidence-assumptions.md` section 5, *The launch*, states it; `soundness.md` section 1's bullet on the JVM that `achates extract` runs on names it. M8-T9 does not open (also the person's answer of 2026-10-24: M12-plan). What stays for M12: a check of the frame by the tool itself (`sun.java.command` names the main jar in the `-jar` form, as the table shows, but a property is not a frame check by construction; M12's design decides).

Not measured here: `Add-Opens`, `Launcher-Agent-Class` and `Enable-Native-Access` in a main jar's manifest. The promise text names the first two as attributes the launcher applies before `main` (the JDK's `java` tool documentation and JEP 261 list them), measures only `Add-Exports`, and says so.
