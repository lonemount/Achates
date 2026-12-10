package achates.review;

import java.lang.management.ManagementFactory;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.TreeMap;

/**
 * The child of an evidence launch. Its environment is cleared by the construction, so it is told where to write by its
 * argument, never by a variable. It records the complete environment, {@code java.home} and its input arguments.
 */
public final class EnvObserver {
  public static void main(String[] args) throws Exception {
    var sb = new StringBuilder();
    new TreeMap<>(System.getenv()).forEach((k, v) -> sb.append("env ").append(k).append('=').append(v).append('\n'));
    sb.append("java.home=").append(System.getProperty("java.home")).append('\n');
    for (String a : ManagementFactory.getRuntimeMXBean().getInputArguments()) sb.append("arg ").append(a).append('\n');
    Files.writeString(Path.of(args[0]), sb.toString());
  }
}
