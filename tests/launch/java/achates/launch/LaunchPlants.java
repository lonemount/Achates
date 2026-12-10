package achates.launch;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.File;
import java.lang.management.ManagementFactory;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Properties;
import java.util.concurrent.TimeUnit;
import java.util.stream.Stream;
import javax.tools.ToolProvider;

/** Shared plants, used by both real evidence launch paths. No environment variable carries the observer's path. */
public final class LaunchPlants {
  private LaunchPlants() {}

  public static final Map<String, String> ENVIRONMENT = Map.of("LANG", "C.UTF-8", "TZ", "UTC");
  public static final List<String> WORKER_OPTIONS = List.of("-Xmx512m", "-Xss1m", "-XX:+UseSerialGC",
      "-XX:TieredStopAtLevel=1", "-Xshare:off", "-XX:+DisableAttachMechanism");
  public static final List<String> BATCH_OPTIONS = List.of("-Xmx512m", "-XX:+UseSerialGC", "-Xshare:off", "-XX:+DisableAttachMechanism");
  public static final List<String> PROPERTIES = List.of("user.language", "user.country", "user.timezone", "file.encoding",
      "native.encoding", "sun.jnu.encoding", "stdout.encoding", "line.separator");
  public static final String INPUT = "{\"v\":\"achates-value/0.1\",\"args\":[1]}";
  public static final String THROWN = "{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang.NullPointerException\"}";

  public record Plant(String variable, String value) {
    @Override public String toString() { return variable + "=" + value; }
  }

  public static Stream<Plant> plants() {
    var plants = new ArrayList<Plant>();
    for (String name : List.of("JAVA_TOOL_OPTIONS", "JDK_JAVA_OPTIONS", "_JAVA_OPTIONS")) {
      plants.add(new Plant(name, "-XX:MaxJavaStackTraceDepth=4"));
      plants.add(new Plant(name, "-XX:-StackTraceInThrowable -Dachates.plant=1"));
    }
    for (String name : List.of("CLASSPATH", "LD_LIBRARY_PATH", "LD_PRELOAD", "JDK_ALTERNATE_VM", "_JAVA_SPLASH_FILE",
        "_JAVA_SPLASH_JAR", "JAVA_HOME", "_JVM_DWARF_PATH", "_ALT_JAVA_HOME_DIR")) {
      plants.add(new Plant(name, "/nonexistent/achates-plant"));
    }
    for (String name : List.of("_JAVA_LAUNCHER_DEBUG", "_JAVA_VERSION_SET", "_JAVA_SR_SIGNUM", "JDK_AOT_VM_OPTIONS",
        "JAVA_OPTS", "GLIBC_TUNABLES", "_JAVA_LAUNCHER_DEBUG_EXTRA", "ACHATES_UNDOCUMENTED_PLANT")) {
      plants.add(new Plant(name, "achates-plant-1"));
    }
    for (String name : List.of("LANG", "LC_ALL", "LC_CTYPE")) plants.add(new Plant(name, "C"));
    // Additional environment-shaped names in the pinned libjava/libjvm and java(1); the map excludes them on all platforms.
    for (String name : List.of("DYLD_LIBRARY_PATH", "DYLD_FALLBACK_LIBRARY_PATH", "DYLD_FRAMEWORK_PATH",
        "DYLD_FALLBACK_FRAMEWORK_PATH", "DYLD_INSERT_LIBRARIES", "LDR_PRELOAD", "LDR_PRELOAD64", "LIBPATH",
        "HOME", "TMP", "TMPDIR", "TEMP", "PATH", "HOSTTYPE", "MACHTYPE", "OSTYPE", "USERNAME",
        "LC_COLLATE", "LC_MESSAGES", "LC_MONETARY", "LC_NUMERIC", "LC_TIME", "MALLOC_ARENA_MAX", "MALLOC_ARENA_TEST",
        "MALLOC_CHECK_", "MALLOC_MMAP_MAX_", "MALLOC_MMAP_THRESHOLD_", "MALLOC_PERTURB_", "MALLOC_TOP_PAD_",
        "MALLOC_TRIM_THRESHOLD_", "JAVAHEAP")) plants.add(new Plant(name, "achates-plant-1"));
    plants.add(new Plant("TZ", "Pacific/Honolulu"));
    return plants.stream();
  }

  public static Path classesOf(Class<?> type) throws Exception {
    return Path.of(type.getProtectionDomain().getCodeSource().getLocation().toURI());
  }

  /** Generate exactly the reviewers' p.K, with an observer initializer added for the environment tests. */
  public static void compile(Path directory) throws Exception {
    Path source = directory.resolve("K.java");
    String file = directory.resolve("observed.properties").toString().replace("\\", "\\\\").replace("\"", "\\\"");
    Files.writeString(source, """
        package p;
        public final class K {
          static { achates.launch.LaunchPlants.Observer.capture("%s"); }
          public static int param(int x) {
            int[] b = null;
            kotlin.jvm.internal.Intrinsics.checkNotNullParameter(b, "b");
            return x;
          }
        }
        """.formatted(file));
    assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null,
        "--release", "21", "-g", "-cp", System.getProperty("java.class.path"), "-d", directory.toString(), source.toString()));
  }

  /** The caller's JVM inherits the plant; only its evidence child is supposed to discard it. */
  public static void runParent(Class<?> parent, Path directory, Plant plant, String... extra) throws Exception {
    Files.deleteIfExists(directory.resolve("observed.properties"));
    Files.deleteIfExists(directory.resolve("result.txt"));
    var command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
        "-server", "-Xmx128m", "-XX:+UseSerialGC", "-XX:TieredStopAtLevel=1", "-cp", System.getProperty("java.class.path"),
        parent.getName(), directory.toString()));
    command.addAll(List.of(extra));
    ProcessBuilder builder = new ProcessBuilder(command).redirectErrorStream(true)
        .redirectOutput(directory.resolve("parent.log").toFile());
    // An independent parent starts from known values, then the one plant; the tested runner sees it via System.getenv.
    builder.environment().clear();
    builder.environment().putAll(ENVIRONMENT);
    builder.environment().put(plant.variable(), plant.value());
    // The launcher consumes _JAVA_VERSION_SET before Java can observe it. An accompanying caller marker
    // makes the complete-map assertion discriminate inheritance even for that launcher-consumed variable.
    builder.environment().put("ACHATES_PLANT_WITNESS", plant.toString());
    Process process = builder.start();
    boolean ended = process.waitFor(30, TimeUnit.SECONDS);
    if (!ended) {
      process.descendants().forEach(ProcessHandle::destroyForcibly);
      process.destroyForcibly();
      process.waitFor();
    }
    assertTrue(ended, () -> "planted parent did not finish: " + plant);
    assertEquals(0, process.exitValue(), () -> plant + ": " + readLog(directory));
  }

  private static String readLog(Path directory) {
    try { return Files.readString(directory.resolve("parent.log")); }
    catch (java.io.IOException e) { return e.toString(); }
  }

  public static void assertObserved(Path directory, List<String> options) throws Exception {
    Properties actual = new Properties();
    try (var in = Files.newBufferedReader(directory.resolve("observed.properties"), StandardCharsets.UTF_8)) { actual.load(in); }
    var env = new java.util.TreeMap<String, String>();
    for (String key : actual.stringPropertyNames()) {
      if (key.startsWith("env.")) env.put(key.substring(4), actual.getProperty(key));
    }
    assertEquals(ENVIRONMENT, env, "the child must receive only the fixed map, including for unknown plant names");
    int size = Integer.parseInt(actual.getProperty("arg.count"));
    var args = new ArrayList<String>();
    for (int i = 0; i < size; i++) args.add(actual.getProperty("arg." + i));
    assertEquals(options, args, "no injected JVM option or system property");
    Map<String, String> defaults = Map.of("user.language", "en", "user.country", "<unset>", "user.timezone", "UTC",
        "file.encoding", "UTF-8", "native.encoding", "UTF-8", "sun.jnu.encoding", "UTF-8", "stdout.encoding", "UTF-8",
        "line.separator", "\n");
    for (String key : PROPERTIES) assertEquals(defaults.get(key), actual.getProperty("property." + key), key);
    assertEquals("éπ", actual.getProperty("utf8"));
  }

  public static String batchClasspath(Path directory) throws Exception {
    return directory + File.pathSeparator + System.getProperty("java.class.path");
  }

  /** Worker initializers and batch mains use the same observer. Values are escaped by Properties, including LF. */
  public static final class Observer {
    private Observer() {}
    public static void capture(String file) {
      Properties properties = new Properties();
      System.getenv().forEach((k, v) -> properties.setProperty("env." + k, v));
      List<String> options = ManagementFactory.getRuntimeMXBean().getInputArguments();
      properties.setProperty("arg.count", Integer.toString(options.size()));
      for (int i = 0; i < options.size(); i++) properties.setProperty("arg." + i, options.get(i));
      // Force initialization of the default zone, which lazily fills user.timezone.
      java.util.TimeZone.getDefault();
      for (String key : PROPERTIES) properties.setProperty("property." + key, System.getProperty(key, "<unset>"));
      properties.setProperty("utf8", "éπ");
      try (var out = Files.newBufferedWriter(Path.of(file), StandardCharsets.UTF_8)) { properties.store(out, null); }
      catch (java.io.IOException e) { throw new java.io.UncheckedIOException(e); }
    }

    public static void main(String[] args) throws Exception {
      capture(args[0]);
      try (var frames = achates.value.EvidenceFrames.child()) {
        for (long serial = 1; frames.read(serial) != null; serial++) {
          frames.write(serial, "éπ");
        }
      }
    }
  }
}
