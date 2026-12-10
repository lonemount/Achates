package achates.verify;

import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** The only construction of an evidence JVM's executable and environment (M6-P1-f1). */
public final class EvidenceJvm {
  /** One executable name, also used to validate the tool's /proc executable without launching it. */
  static Path executable(Path realHome) { return realHome.resolve("bin/java"); }
  private EvidenceJvm() {}

  /** UTF-8 native/console encodings and UTC defaults, independent of the runner's caller. */
  private static final Map<String, String> ENVIRONMENT = Map.of("LANG", "C.UTF-8", "TZ", "UTC");

  /** The caller fixes the arguments; the pinned executable is named by an absolute path, never PATH or JAVA_HOME. */
  public static List<String> command(Path jdkHome, List<String> arguments) {
    JdkImage.checkedTool();
    Path home = JdkImage.realHome(jdkHome);
    JdkImage.checked(home);
    var command = new ArrayList<String>(arguments.size() + 1);
    command.add(executable(home).toString());
    command.addAll(arguments);
    return List.copyOf(command);
  }

  /**
   * Also used for a JVM wrapped in /bin/sh to set an address-space limit. No inherited variable reaches either process.
   * Model executables and their build tools do not use this construction.
   */
  public static ProcessBuilder process(List<String> command) {
    var builder = new ProcessBuilder(command);
    builder.environment().clear();
    builder.environment().putAll(ENVIRONMENT);
    return builder;
  }
}
