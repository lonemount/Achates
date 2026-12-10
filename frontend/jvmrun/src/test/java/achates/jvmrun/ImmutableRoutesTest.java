package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.*;
import achates.launch.LaunchPlants;
import achates.verify.MemoCache;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.TimeUnit;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("gate")
@Tag("solo")
class ImmutableRoutesTest {
  static Path scratch, home, baseline;
  static List<Path> fixture;
  @BeforeAll static void setup() throws Exception {
    Path scratchDirectory = Path.of(System.getProperty("achates.launch.scratch"));
    scratch = Files.createTempDirectory(Files.createDirectories(scratchDirectory), "immutable-routes-");
    home = Path.of(System.getProperty("java.home")).toRealPath();
    Path src = Files.createDirectory(scratch.resolve("fixture"));
    LaunchPlants.compile(src);
    Path classes = Files.createDirectory(scratch.resolve("classes"));
    Files.move(src.resolve("p"), classes.resolve("p"));
    fixture = List.of(classes, LaunchPlants.classesOf(LaunchPlants.class), LaunchPlants.classesOf(kotlin.jvm.internal.Intrinsics.class));
    Path archive = scratch.resolve("part2.tar.gz");
    // The exact historical sources are test inputs, including in checkouts without Git history.
    try (var in = ImmutableRoutesTest.class.getResourceAsStream("baselines/cdf3e972.tar.gz")) {
      assertNotNull(in, "missing immutable-routes baseline");
      Files.copy(in, archive);
    }
    Path sources = Files.createDirectory(scratch.resolve("part2-sources"));
    shell(List.of("/bin/tar", "-xf", archive.toString(), "-C", sources.toString()), "unpack");
    baseline = Files.createDirectory(scratch.resolve("part2-classes"));
    var args = new ArrayList<>(List.of("--release", "21", "-cp", System.getProperty("java.class.path"), "-d", baseline.toString()));
    try (var files = Files.walk(sources)) { args.addAll(files.filter(p -> p.toString().endsWith(".java")).map(Path::toString).toList()); }
    assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, args.toArray(String[]::new)));
    System.out.println("immutable routes scratch: " + scratch);
  }
  static void shell(List<String> command, String name) throws Exception {
    shell(command, name, scratch);
  }
  static void shell(List<String> command, String name, Path directory) throws Exception {
    Process p = new ProcessBuilder(command).directory(directory.toFile()).redirectErrorStream(true).redirectOutput(scratch.resolve(name + ".log").toFile()).start();
    assertTrue(p.waitFor(30, TimeUnit.SECONDS)); assertEquals(0, p.exitValue(), Files.readString(scratch.resolve(name + ".log")));
  }
  static Path copy(String name) throws Exception {
    Path copy = scratch.resolve(name); shell(List.of("/bin/cp", "-a", "--reflink=auto", home.toString(), copy.toString()), "copy-" + name); return copy;
  }
  record Result(int exit, String out, String err) {}
  static Result run(boolean old, Path executable, Path selected, String mode, Path store, Path copy, String name) throws Exception {
    String cp = (old ? baseline + java.io.File.pathSeparator : "") + System.getProperty("java.class.path");
    var command = new ArrayList<>(List.of(executable.toString(), "-Xmx512m", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC"));
    if (selected != null) command.add("-Djava.home=" + selected);
    command.addAll(List.of("-cp", cp, Parent.class.getName(), mode, store.toString(), copy.toString(), home.toString()));
    command.addAll(fixture.stream().map(Path::toString).toList());
    var pb = new ProcessBuilder(command).directory(scratch.toFile()).redirectOutput(scratch.resolve(name + ".out").toFile()).redirectError(scratch.resolve(name + ".err").toFile());
    pb.environment().clear(); pb.environment().putAll(LaunchPlants.ENVIRONMENT); pb.environment().put("ACHATES_CACHE", store.toString());
    Process p = pb.start();
    boolean ended = p.waitFor(30, TimeUnit.SECONDS);
    if (!ended) { p.descendants().forEach(ProcessHandle::destroyForcibly); p.destroyForcibly(); }
    assertTrue(ended, "probe did not end: " + name);
    return new Result(p.exitValue(), Files.readString(scratch.resolve(name + ".out")), Files.readString(scratch.resolve(name + ".err")));
  }
  static void refused(Result result, Path store) throws Exception {
    assertEquals(2, result.exit, result.out + result.err); assertEquals("", result.out);
    assertTrue(result.err.contains("JDK_IMAGE_WRITABLE"), result.err);
    if (Files.exists(store)) try (var files = Files.walk(store)) { assertEquals(0, files.filter(Files::isRegularFile).count()); }
  }
  @Test void s11TwoStarts() throws Exception {
    Path oldCopy = copy("two-starts-old");
    var old = run(true, oldCopy.resolve("bin/java"), null, "two", scratch.resolve("two-old-store"), oldCopy, "two-old");
    assertEquals(0, old.exit, old.err);
    assertTrue(old.out.contains("NullPointerException") && old.out.contains("ArrayIndexOutOfBoundsException"), old.out);
    Path branchCopy = copy("two-starts-branch"), store = scratch.resolve("two-branch-store");
    refused(run(false, branchCopy.resolve("bin/java"), null, "two", store, branchCopy, "two-branch"), store);
    System.out.println("S11 two starts: part2 RED NPE then AIOOB; branch GREEN refused before first start");
  }
  @Test void replacedSelectionStillLaunchesItsBoundRealHome() throws Exception {
    for (boolean old : List.of(true, false)) {
      Path copy = copy("retarget-" + old), link = Files.createSymbolicLink(scratch.resolve("selected-" + old), home);
      var result = run(old, home.resolve("bin/java"), link, "link", scratch.resolve("link-store-" + old), copy, "link-" + old);
      assertEquals(0, result.exit, result.err);
      List<String> lines = result.out.lines().toList();
      assertTrue(lines.get(0).contains("NullPointerException"), result.out);
      assertTrue(lines.get(1).contains(old ? "ArrayIndexOutOfBoundsException" : "NullPointerException"), result.out);
    }
    System.out.println("replaced selection: part2 RED redirects; branch GREEN two NPEs through bound real home");
  }
  @Test void aHomeOfLinksIsRefused() throws Exception {
    Path links = Files.createDirectory(scratch.resolve("links-home"));
    try (var files = Files.walk(home)) {
      for (Path file : files.toList()) {
        Path target = links.resolve(home.relativize(file));
        if (Files.isDirectory(file)) Files.createDirectories(target); else Files.createSymbolicLink(target, file);
      }
    }
    var old = run(true, home.resolve("bin/java"), null, "home", scratch.resolve("links-old-store"), links, "links-old");
    assertEquals(0, old.exit, old.err); assertTrue(old.out.contains("NullPointerException"));
    Path store = scratch.resolve("links-branch-store");
    Path toolStore = scratch.resolve("links-reference-store");
    var tool = run(false, home.resolve("bin/java"), null, "tool-check", toolStore, links, "links-reference");
    assertEquals(0, tool.exit, tool.err); assertEquals("", tool.out);
    var result = run(false, home.resolve("bin/java"), null, "home", store, links, "links-branch");
    assertEquals(2, result.exit, result.out + result.err); assertEquals("", result.out);
    assertTrue(result.err.contains("JDK_IMAGE_WRITABLE"), result.err);
    List<Path> expected;
    try (var files = Files.walk(toolStore)) {
      expected = files.filter(Files::isRegularFile).map(toolStore::relativize).sorted().toList();
    }
    assertEquals(1, expected.size(), "tool-only reference must hold exactly its image record");
    assertArrayEquals(achates.verify.JdkImage.pin().getBytes(java.nio.charset.StandardCharsets.US_ASCII),
        Files.readAllBytes(toolStore.resolve(expected.getFirst())), "reference bytes must be the pin");
    try (var files = Files.walk(store)) {
      assertEquals(expected, files.filter(Files::isRegularFile).map(store::relativize).sorted().toList(),
          "refused run must leave exactly the tool-only reference paths");
    }
    for (Path path : expected) assertArrayEquals(Files.readAllBytes(toolStore.resolve(path)),
        Files.readAllBytes(store.resolve(path)), "refused run must leave exactly the tool-only reference bytes: " + path);
    System.out.println("home of links: part2 RED accepted; branch GREEN refused");
  }
  @Test void writableHomeReturnsNoStoredResult() throws Exception {
    for (boolean old : List.of(true, false)) {
      Path store = scratch.resolve("replay-store-" + old);
      var seed = run(old, home.resolve("bin/java"), null, "stored", store, home, "seed-" + old);
      assertEquals(0, seed.exit, seed.err); assertTrue(seed.out.contains("cached=false"), seed.out);
      Path copy = copy("replay-copy-" + old);
      var result = run(old, copy.resolve("bin/java"), null, "stored", store, copy, "stored-" + old);
      if (old) { assertEquals(0, result.exit, result.err); assertTrue(result.out.contains("cached=true"), result.out); }
      else { assertEquals(2, result.exit); assertEquals("", result.out); assertTrue(result.err.contains("JDK_IMAGE_WRITABLE")); }
    }
    System.out.println("stored result under writable copy: part2 RED cached NPE; branch GREEN refused, no result returned");
  }
  public static final class Parent {
    private Parent() {}
    public static void main(String[] args) throws Exception {
      String mode = args[0]; Path store = Path.of(args[1]), copy = Path.of(args[2]), pinned = Path.of(args[3]);
      var cp = java.util.Arrays.stream(args).skip(4).map(Path::of).toList();
      if (mode.equals("tool-check")) { achates.verify.JdkImage.checkedTool(); return; }
      var runner = new JvmRunner(mode.equals("stored") ? new MemoCache(store) : null);
      try {
        if (mode.equals("home")) achates.verify.EvidenceJvm.command(copy, List.of());
        var first = runner.run(cp, "p.K#param(I)I", List.of(), List.of(LaunchPlants.INPUT), 5000, true);
        System.out.println(first.lines().getFirst() + (mode.equals("stored") ? " cached=" + first.cached() : ""));
        if (mode.equals("two") || mode.equals("link")) {
          Path script = copy.resolve("bin/replacement");
          Files.writeString(script, "#!/bin/sh\nexec " + pinned.resolve("bin/java") + " -XX:MaxJavaStackTraceDepth=4 \"$@\"\n");
          assertTrue(script.toFile().setExecutable(true));
          Files.move(script, copy.resolve("bin/java"), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
          if (mode.equals("link")) {
            Path link = Path.of(System.getProperty("java.home")); Files.delete(link); Files.createSymbolicLink(link, copy);
          }
          runner.close();
          System.out.println(runner.run(cp, "p.K#param(I)I", List.of(), List.of(LaunchPlants.INPUT), 5000, true).lines().getFirst());
        }
      } catch (RuntimeException failure) {
        if (!failure.getMessage().startsWith("JDK_IMAGE_")) throw failure;
        System.err.println(failure.getMessage()); System.exit(2);
      } finally {
        runner.close();
      }
    }
  }
}
