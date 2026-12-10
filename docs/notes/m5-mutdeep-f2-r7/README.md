# M5-mutdeep-f2, round 7: the architect's probes P18 to P20

Decision "M5-mutdeep-f2, round 7's form" (`docs/decisions.md`). Not fixtures and not tests: evidence for the form, run once in the
foreground in the agent image. The reviewer of round 7 runs `probes7.sh` again (about 35 s; it writes only under its scratch argument,
nothing to `ACHATES_CACHE`, and runs no Gradle).

- `probes7.sh <scratch>`: P20 (a search of `mutation/RunCatalog.java` and `MutateCommand` for every process start and tool call), then
  P18 (every row of table C once, in exactly its row's environment), then P19 (javac's input family I by rule). Its record at `b759dfc0`
  is `probes7.out` (scratch `/tmp/f2r7/p18c`, masked as `<S>`; the checkout as `<checkout>`).
- `L7.java`: launched as table L launches RunCatalog (a private `D`, `--class-path D/cp`, `env -i` with `PATH` and the locale); from inside,
  it starts rows C2, C3 and C13's commands with the environment cleared and set, and runs javac as `plant` and the self-test do (C12, C13).
- `Keys7.java`: the running javac's keys and rule R, with the witnesses W and the non-members N that the builder's self-test copies.

What was learned by inspecting the JDK and the image (2026-10-11):
- javac's message bundle `com.sun.tools.javac.resources.compiler` is a class in `jdk.compiler`, a package that module does not export.
  `ResourceBundle.getBundle(name, Locale.ROOT, jdkCompilerModule)` fails with `MissingResourceException`. `Module.getResourceAsStream`
  of `com/sun/tools/javac/resources/compiler.class` works without `--add-exports`, since a `.class` resource of a named module is never
  encapsulated. Its constant pool's `compiler.err.` and `compiler.warn.` strings are exactly the bundle's keys (501 and 159 on
  JDK 21.0.12.1; the same list as the bundle's `keySet()` read with `--add-exports`).
- `JavaCompiler.getTask` reads no environment variable for its options; `JavaCompiler.run` reads `JDK_JAVAC_OPTIONS` (measured with
  `JDK_JAVAC_OPTIONS=-bogusoption`: `getTask` compiles, `run` exits 2 with "invalid flag").
- In the image the checkout's `bin/achates` rebuilds through `./gradlew`, whose wrapper and `scripts/gradle-env.sh` read `JAVA_HOME`,
  `JAVA_OPTS`, `GRADLE_OPTS`, `GRADLE_USER_HOME`, `HOME`, `ACHATES_CACHE`, `ACHATES_IN_CONTAINER`, `ACHATES_GRADLE_SHARED`,
  `ACHATES_GRADLE_SHARED_HOME`, `ACHATES_GRADLE_LOCKED`, `ACHATES_SHARED_BUILD_CACHE`, `ACHATES_GRADLE_BUILD_CACHE` and
  `GRADLE_RO_DEP_CACHE` (a search of the three files). The install's own start script needs only `JAVA_HOME` or a `java` on `PATH`.
- `diff` and `evidence` take fixture paths, so a short run of one method needs only that fixture built; without the path, `diff` refuses
  every fixture that `--built` lacks ("not-built", before any run).
