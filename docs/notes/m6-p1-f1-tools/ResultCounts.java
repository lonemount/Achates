import java.nio.file.*;
import java.util.regex.*;

/** Count the ordinary Gradle XML records, without rerunning tests. */
public final class ResultCounts {
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]);
    String[] modules = args.length > 1 ? java.util.Arrays.copyOfRange(args, 1, args.length)
        : new String[] {"verify", "jvmrun", "conformance", "fixture", "cli"};
    for (String module : modules) {
      for (String task : new String[] {"test", "gateTest"}) {
        Path dir = root.resolve("frontend/" + module + "/build/test-results/" + task);
        int tests = 0, failures = 0, errors = 0, skipped = 0;
        double wall = 0;
        if (!Files.isDirectory(dir)) {
          System.out.println(module + "/" + task + " no test records");
          continue;
        }
        try (var files = Files.list(dir)) {
          for (Path file : files.filter(p -> p.getFileName().toString().startsWith("TEST-") && p.toString().endsWith(".xml")).toList()) {
            String head = Files.readString(file).split("\n", 3)[1];
            Matcher m = Pattern.compile("(tests|failures|errors|skipped|time)=\"([^\"]+)\"").matcher(head);
            while (m.find()) switch (m.group(1)) {
              case "tests" -> tests += Integer.parseInt(m.group(2));
              case "failures" -> failures += Integer.parseInt(m.group(2));
              case "errors" -> errors += Integer.parseInt(m.group(2));
              case "skipped" -> skipped += Integer.parseInt(m.group(2));
              case "time" -> wall += Double.parseDouble(m.group(2));
              default -> throw new AssertionError();
            }
          }
        }
        System.out.printf("%s/%s tests=%d failures=%d errors=%d skipped=%d summed_test_wall=%.3f\n", module, task, tests, failures, errors, skipped, wall);
        if (failures + errors + skipped != 0) throw new AssertionError("unfinished acceptance");
      }
    }
  }
}
