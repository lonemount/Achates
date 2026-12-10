import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/** Preserve the earlier and current plants' raw stops without changing or rerunning their code. */
public final class RouteStops {
  public static void main(String[] args) throws Exception {
    Path before = Path.of(args[0]), after = Path.of(args[1]), out = Files.createDirectories(Path.of(args[2]));
    for (String test : List.of("achates.jvmrun.ImmutableRoutesTest", "achates.cli.ImageRoutesTest", "achates.cli.ToolImageRoutesTest")) {
      var versions = new ArrayList<Map<String, String>>();
      for (int version = 0; version < 2; version++) {
        String xml = Files.readString((version == 0 ? before : after).resolve("TEST-" + test + ".xml"));
        var matcher = Pattern.compile("(?:image|immutable) routes scratch: ([^\\r\\n]+)").matcher(xml);
        if (!matcher.find()) throw new AssertionError("no scratch in " + test);
        Path scratch = Path.of(matcher.group(1));
        Path saved = Files.createDirectories(out.resolve((version == 0 ? "before-" : "after-") + test));
        var stops = new TreeMap<String, String>();
        try (var files = Files.list(scratch)) {
          for (Path file : files.filter(p -> p.toString().endsWith(".err")).sorted().toList()) {
            String name = file.getFileName().toString();
            String err = Files.readString(file);
            Files.copy(file, saved.resolve(name), StandardCopyOption.REPLACE_EXISTING);
            Path stdout = scratch.resolve(name.replaceFirst("\\.err$", ".out"));
            if (Files.exists(stdout)) Files.copy(stdout, saved.resolve(stdout.getFileName()), StandardCopyOption.REPLACE_EXISTING);
            String stop = err.lines().filter(line -> line.startsWith("JDK_IMAGE_")).findFirst().orElse("none");
            stops.put(name, stop);
          }
        }
        versions.add(stops);
      }
      System.out.println(test);
      var names = new TreeSet<>(versions.getFirst().keySet()); names.addAll(versions.getLast().keySet());
      for (String name : names) {
        String old = versions.getFirst().getOrDefault(name, "absent"), current = versions.getLast().getOrDefault(name, "absent");
        if (!old.equals("none") || !current.equals("none") || name.equals("link-false.err"))
          System.out.printf("%s\n  before: %s\n  after:  %s\n", name, old, current);
      }
    }
  }
}
