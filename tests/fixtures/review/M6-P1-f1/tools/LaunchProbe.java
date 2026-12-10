package achates.review;

import achates.verify.EvidenceJvm;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;

/**
 * A reviewer plant for task item (1): the one construction. It launches {@link EnvObserver} through
 * {@link EvidenceJvm#command}/{@link EvidenceJvm#process} from a parent that carries poisoned variables, and asserts
 *   (a) the executable is the absolute {@code bin/java} under the real {@code java.home} (never PATH, never a name),
 *   (b) the child's whole environment is exactly {@code {LANG=C.UTF-8, TZ=UTC}} — no inherited variable reaches it.
 * It would go red if the construction stopped clearing the environment or named {@code java} by anything but the path.
 *
 * <p>args: [0] the directory holding {@code achates/review/EnvObserver.class}.
 */
public final class LaunchProbe {
  public static void main(String[] args) throws Exception {
    Path classes = Path.of(args[0]);
    Map<String, String> parent = System.getenv();
    if (!"leaked".equals(parent.get("ACHATES_REVIEW_POISON"))
        || !"-XX:MaxJavaStackTraceDepth=4".equals(parent.get("JAVA_TOOL_OPTIONS"))) {
      System.err.println("FAIL the parent must carry the poison for this plant to mean anything: " + parent);
      System.exit(3);
    }
    Path out = Files.createTempFile("env-observer-", ".txt");
    List<String> command = EvidenceJvm.command(Path.of(System.getProperty("java.home")),
        List.of("-cp", classes.toString(), "achates.review.EnvObserver", out.toString()));
    boolean ok = true;
    Path exe = Path.of(command.get(0));
    Path want = Path.of(System.getProperty("java.home")).toRealPath().resolve("bin/java");
    if (!exe.isAbsolute() || !exe.equals(want)) {
      System.err.println("FAIL executable is not the absolute pinned bin/java: " + exe + " (want " + want + ")");
      ok = false;
    }
    Process p = EvidenceJvm.process(command).redirectErrorStream(true)
        .redirectOutput(ProcessBuilder.Redirect.DISCARD).start();
    if (!p.waitFor(60, TimeUnit.SECONDS)) { p.destroyForcibly(); System.err.println("FAIL observer timed out"); System.exit(3); }
    if (p.exitValue() != 0) { System.err.println("FAIL observer exited " + p.exitValue()); System.exit(3); }
    var env = new HashSet<>(Files.readAllLines(out).stream().filter(l -> l.startsWith("env ")).toList());
    if (!env.equals(Set.of("env LANG=C.UTF-8", "env TZ=UTC"))) {
      System.err.println("FAIL the child environment is not exactly {LANG=C.UTF-8, TZ=UTC}: " + env);
      ok = false;
    }
    System.out.println(ok ? "ok   launch-construction: exe=" + exe.getFileName() + " child-env=" + env
        : "FAIL launch-construction");
    System.exit(ok ? 0 : 1);
  }
}
