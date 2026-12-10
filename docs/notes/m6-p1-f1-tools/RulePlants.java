import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;

/** One disabled refusal per scratch build, all executed at the production rule functions. */
public final class RulePlants {
  record Plant(String name, String before, String after) {}
  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]).toAbsolutePath();
    Path out = Files.createDirectories(root.resolve("build/m6-p1-f1/round10-rule-plants"));
    String cp = Files.readString(root.resolve("build/m6-p1-f1/verify-test-classpath.txt"));
    String original = Files.readString(root.resolve("frontend/verify/src/main/java/achates/verify/JdkImage.java"));
    String row = "static void entryRule(Path home, Path path, Entry entry) {";
    var plants = new ArrayList<Plant>();
    for (var kind : List.of("DIRECTORY", "FILE")) {
      plants.add(new Plant(kind + "-owner", row, row + "\n    if (entry.kind() == Kind." + kind + " && entry.uid() == 1000) return;"));
      for (int mode : kind.equals("DIRECTORY") ? new int[] {0775, 0757, 01777} : new int[] {0664, 0646})
        plants.add(new Plant(kind + "-mode-" + Integer.toOctalString(mode), row,
            row + "\n    if (entry.kind() == Kind." + kind + " && entry.mode() == " + mode + ") return;"));
    }
    plants.add(new Plant("link-owner", row, row + "\n    if (entry.kind() == Kind.LINK && path.toString().equals(\"/image/link\") && entry.uid() == 1000) return;"));
    plants.add(new Plant("second-link-owner", row, row + "\n    if (entry.kind() == Kind.LINK && path.toString().equals(\"/end\") && entry.uid() == 1000) return;"));
    plants.add(new Plant("outside-directory", row, row + "\n    if (path.toString().equals(\"/writable\") && entry.kind() == Kind.DIRECTORY && entry.mode() == 0777) return;"));
    plants.add(new Plant("link-end-file", row, row + "\n    if (path.toString().equals(\"/end\") && entry.kind() == Kind.FILE && (entry.mode() == 0664 || entry.mode() == 0666)) return;"));
    for (int mode : new int[] {0010000, 0140000, 0020000, 0060000})
      plants.add(new Plant("other-" + Integer.toOctalString(mode), row, row + "\n    if (entry.kind() == Kind.OTHER && entry.mode() == " + mode + ") return;"));
    for (String map : List.of("uid_map", "gid_map")) {
      String anchor = "static void ownerMap(Path home, String name, String text) {";
      plants.add(new Plant(map, anchor, anchor + "\n    if (name.equals(\"" + map + "\")) return;"));
    }
    for (String store : List.of("fuse", "fuseblk", "fuse.sshfs")) {
      String anchor = "static void storeType(Path home, Path entry, String type) {";
      plants.add(new Plant(store, anchor, anchor + "\n    if (type.equals(\"" + store + "\")) return;"));
    }
    plants.add(new Plant("root-right", "effectiveUid == 0 || effectiveCapabilities.signum() != 0", "false || effectiveCapabilities.signum() != 0"));
    plants.add(new Plant("capability-right", "effectiveUid == 0 || effectiveCapabilities.signum() != 0", "effectiveUid == 0 || false"));
    plants.add(new Plant("missing-end", "throw new Writable(home, path + \" row=resolution\", e);", "if (e.getMessage().startsWith(\"missing \")) return Path.of(\"/end\");\n        throw new Writable(home, path + \" row=resolution\", e);"));
    plants.add(new Plant("link-loop", "if (++links[0] > 40) throw new IOException(\"too many symbolic links\");", "if (++links[0] > 40) return Path.of(\"/end\");"));
    // Restoring the literal link row also restores its lstat mode read; the directory/file rows stay identical.
    plants.add(new Plant("literal-link-mode", "int mode = kind == Kind.DIRECTORY || kind == Kind.FILE", "int mode = kind == Kind.DIRECTORY || kind == Kind.FILE || kind == Kind.LINK"));
    for (Plant plant : plants) {
      Path dir = Files.createDirectories(out.resolve(plant.name));
      Path classes = Files.createDirectories(dir.resolve("classes"));
      if (!original.contains(plant.before)) throw new AssertionError("missing plant anchor: " + plant.name);
      String changed = original.replace(plant.before, plant.after);
      if (plant.name.equals("literal-link-mode")) changed = changed.replace("(entry.kind() == Kind.DIRECTORY || entry.kind() == Kind.FILE) &&", "(entry.kind() == Kind.DIRECTORY || entry.kind() == Kind.FILE || entry.kind() == Kind.LINK) &&");
      Path source = Files.writeString(dir.resolve("JdkImage.java"), changed);
      if (ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-cp", cp, "-d", classes.toString(), source.toString()) != 0)
        throw new AssertionError("plant does not compile: " + plant.name);
      long start = System.nanoTime();
      var pb = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(), "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
          "-cp", classes + java.io.File.pathSeparator + cp, root.resolve("docs/notes/m6-p1-f1-tools/PlantJudge.java").toString(), "achates.verify.ImageRuleTest")
          .directory(root.toFile()).redirectErrorStream(true).redirectOutput(dir.resolve("red.log").toFile());
      pb.environment().put("ACHATES_CACHE", dir.resolve("store").toString());
      Process p = pb.start();
      if (!p.waitFor(30, TimeUnit.SECONDS)) { p.destroyForcibly(); throw new AssertionError("plant timed out: " + plant.name); }
      String log = Files.readString(dir.resolve("red.log"));
      if (p.exitValue() != 1 || !(log.contains("AssertionFailedError") || plant.name.equals("literal-link-mode") && log.contains("JDK_IMAGE_WRITABLE")))
        throw new AssertionError("not discriminating: " + plant.name + "\n" + log);
      System.out.printf("%s RED exit=%d wall=%.3f\n", plant.name, p.exitValue(), (System.nanoTime()-start)/1e9);
    }
  }
}
