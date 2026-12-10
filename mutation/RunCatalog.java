import java.io.IOException;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URI;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.TreeMap;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.TimeUnit;
import java.util.jar.JarOutputStream;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.FileObject;
import javax.tools.ForwardingJavaFileManager;
import javax.tools.JavaFileManager;
import javax.tools.SimpleJavaFileObject;
import javax.tools.StandardLocation;
import javax.tools.StandardJavaFileManager;
import javax.tools.ToolProvider;
import com.sun.source.tree.IdentifierTree;
import com.sun.source.tree.MethodInvocationTree;
import com.sun.source.tree.MethodTree;
import com.sun.source.tree.ClassTree;
import com.sun.source.tree.NewClassTree;
import com.sun.source.util.JavacTask;
import com.sun.source.util.TreePathScanner;
import com.sun.source.util.Trees;

/**
 * Runs every entry of {@code mutation/catalog.toml} against the model and says whether the suites its {@code caught_by} names
 * catch it (M1-S1, M2-T10; PLAN §9.5, check 7). Source launch, no build step:
 *
 * <pre>
 *   java --class-path &lt;empty-dir&gt; mutation/RunCatalog.java [--root dir] [--catalog file] [--jobs n] [--only id,id] [--scratch dir] [--keep] [--splice docs/runs/M1.md] [--out file] [--no-memo] [--memo dir]
 *   java --class-path &lt;empty-dir&gt; mutation/RunCatalog.java --check-patches [--with-waiting] [--only id,id]
 *   java --class-path &lt;empty-dir&gt; mutation/RunCatalog.java --self-test
 * </pre>
 *
 * <p><b>Memo (M2-budget4).</b> An entry's verdict (caught, survived, does not compile, not applicable; never a harness error) is kept under the SHA-256
 * of the entry (every field), every file the checkout lists with {@code git ls-files -z -co --exclude-standard} (path and bytes, including
 * untracked files and all of {@code STATUS.md}, excluding ignored untracked files), and the tools (JDK, Lake, Lean, platform), in
 * {@code <memo>/mutation/}; {@code <memo>} is {@code --memo}, else {@code $ACHATES_CACHE}, else {@code <root>/.achates-cache}. A rerun of the catalog
 * runs the entries whose key is new, and only builds, controls and runs for those; the control of a suite kind is kept the same way. {@code --no-memo}
 * runs everything. With {@code --only} and {@code --splice} only the named entries' rows of the section are replaced (the totals are counted again
 * over all the rows); the rest of the section is as it was.
 *
 * {@code --self-test} runs the checks of the runner that need no build: the schema of the catalog (including the rewrite kinds), the
 * verdict on a run of a rewrite, the report of a rewrite, the splice into a run record. It exits 0, or 1 with the failing checks.
 *
 * For each entry (schema: plan/M1-tasks.md, M1-F4): {@code lean/} of the checkout, with its build, is copied to a scratch directory
 * outside the checkout; the definition that {@code target} names is replaced whole by {@code replacement} (renamed to the
 * unqualified name, since it sits in the namespace of the original); {@code lake build AchatesExec conformance} must succeed
 * (else "does not compile"); then the suites that {@code caught_by} names, cheapest first, and the entry is caught when any of
 * them fails (the first to fail is recorded):
 * <ul>
 *   <li>{@code conformance:<op>}: {@code achates conformance --root <copy> --ops <op> --profile smoke}, and when that passes
 *       {@code --profile quick}. A mismatch (exit 1) is a catch at that profile.</li>
 *   <li>{@code proofs:<module>}: {@code lake build <module>} in the copy (a module of {@code AchatesProof}); a build that fails is
 *       a catch.</li>
 *   <li>{@code diff:<profile>}: {@code achates diff --root <scratch root> --method all --profile <profile>} over the fixtures and
 *       the seed set, the scratch root being the copy of {@code lean/} with the checkout's other files linked in; exit 1 is a
 *       catch. A mutant's run has {@code --stop-at-first-mismatch} (it ends at the first mismatch, so a mutant whose methods run to the
 *       timeout costs seconds, not an hour); the control run of the unmutated copy has not, it runs every row.</li>
 * </ul>
 * An entry that names no suite goes to conformance. When every suite passes the entry has "survived".
 *
 * <p>An entry of kind {@code ir-rewrite} (component {@code lift} or {@code structure}) or {@code lean-rewrite} (component {@code emit}) has
 * a {@code rewrite} instead of {@code target} and {@code replacement} (M2-T11; {@code docs/notes/mutation.md} says what each does) and
 * is caught by {@code diff:<profile>} alone: {@code achates diff --ir-rewrite|--lean-rewrite <name>} plants it in the IR documents or
 * the generated Lean of the run, on a copy of {@code lean/}. A rewrite that matches nothing in the run is "not applicable", never "caught". The checkout is never
 * written. A control run per suite used, on the unmutated copy, must pass first: a suite that fails there proves nothing about
 * the mutants.
 *
 * <p>An entry of kind {@code java-patch} (M3-T18; component {@code lift}, {@code structure}, {@code own}, {@code emit}, {@code kotlin} or {@code ir}) is a patch of a
 * trusted Java module, {@code mutation/patches/<id>.patch}: applied to a scratch copy of {@code frontend/<component>/src/main/java}, compiled with the build's
 * options, and put in a copy of the CLI install in place of the module's jar; {@code diff:<profile>} and {@code evidence:all} run with that CLI after the same module,
 * built unpatched, has passed them. The verdicts add {@code stale} and a count {@code changed} ({@code docs/notes/mutation.md}, "Java patches"). {@code --check-patches}
 * applies, compiles and counts for each such entry and runs no suite; {@code --catalog} names another catalog.
 *
 * <p>{@code <op>} is the name of the target when a case file has it ({@code Java.ishl} gives {@code ishl}), else the operation the
 * entry's {@code caught_by} names ({@code conformance:idiv}), else {@code all}: a definition that is no operation
 * ({@code Java.checkDivisor}, {@code JExn.arithmeticException}) is given to every operation, the widest conformance can look.
 *
 * <p>Output: the Markdown section on standard output (or {@code --out}); with {@code --splice} it replaces the section
 * "## Mutant Testing" of that run record. Exit 0 when every mutant has a verdict (survivors are findings, not failures), 2 when
 * the control or a harness run fails.
 */
public class RunCatalog {
  record Mutant(String id, String component, String target, String kind, String replacement, String jvms, String caughtBy, String rewrite, String bug, String spec) {
    Mutant(String id, String component, String target, String kind, String replacement, String jvms, String caughtBy, String rewrite) {
      this(id, component, target, kind, replacement, jvms, caughtBy, rewrite, null, null);
    }

    /** A planted bug in the output of the lifter, the structurer or the emitter (M2-T11), not a replaced definition of the runtime. */
    boolean isRewrite() {
      return rewrite != null;
    }

    /** A planted bug in the source of a trusted Java component (M3-T18): the patch {@code mutation/patches/<id>.patch}, built in a scratch copy. */
    boolean isPatch() {
      return kind.equals("java-patch");
    }

    /** A planted bug in the Lean source of the validation check (C2-T2b): the patch {@code mutation/patches/<id>.patch}, built in the mutant's own scratch copy. */
    boolean isLeanPatch() {
      return kind.equals("lean-patch");
    }
  }

  /** A suite {@code caught_by} names: {@code kind} is conformance, proofs, diff or evidence, {@code arg} the op, the module, the profile or {@code all}. */
  record Suite(String kind, String arg) {
    String label() {
      return kind + ":" + arg;
    }
  }

  /** {@code changed} is the count of fixture parts a {@code java-patch} entry changes (M3-T18), {@code -1} for the other kinds. */
  record Attempt(String suite, String profile, int exit, long rows, long rowsToFirstMismatch, String first, String detection, String check) {}

  /** One suite unit whose own record classified it as a harness error; {@code judged} is evidence's matching judged record, when present. */
  record ErrorUnit(String suite, String unit, String status, List<String> results, String judged) {
    ErrorUnit { results = List.copyOf(results); }
  }

  record Verdict(Mutant m, String op, String status, String suite, String profile, int mismatches, String detail, double seconds, int changed,
      List<Attempt> attempts, List<ErrorUnit> errorUnits) {
    Verdict(Mutant m, String op, String status, String suite, String profile, int mismatches, String detail, double seconds, int changed, List<Attempt> attempts) {
      this(m, op, status, suite, profile, mismatches, detail, seconds, changed, attempts, List.of());
    }
    Verdict(Mutant m, String op, String status, String suite, String profile, int mismatches, String detail, double seconds, int changed) {
      this(m, op, status, suite, profile, mismatches, detail, seconds, changed, List.of(), List.of());
    }
    Verdict(Mutant m, String op, String status, String suite, String profile, int mismatches, String detail, double seconds) {
      this(m, op, status, suite, profile, mismatches, detail, seconds, -1);
    }

    Verdict withAttempts(List<Attempt> runs) {
      return new Verdict(m, op, status, suite, profile, mismatches, detail, seconds, changed, List.copyOf(runs), errorUnits);
    }

    Verdict withErrorUnits(List<ErrorUnit> units) {
      return new Verdict(m, op, status, suite, profile, mismatches, detail, seconds, changed, attempts, List.copyOf(units));
    }
  }

  /** Cheapest first. */
  static final List<String> SUITE_ORDER = List.of("conformance", "proofs", "diff");
  static final Pattern SUITE = Pattern.compile("\\b(conformance|diff|proofs|evidence|tvcheck|review):([A-Za-z0-9_.\\-]+)");

  static final Pattern ROW = Pattern.compile("^(\\S+)\\s+(\\S+)\\s+(\\d+)\\s+(\\d+)\\s+(\\d+)\\s+\\d+\\s+\\d+\\s*$");

  static Path root;
  static Path scratch;
  static Path cases;
  static boolean keep;
  static boolean ownsScratch;
  static String tier = "quick";
  static final List<String> COMPONENTS = List.of("runtime", "jdk", "lift", "structure", "own", "emit", "ir", "kotlin", "tvcheck");
  static List<String> caseOps = new ArrayList<>();
  static String sourceDigest;
  static Path resultStore;
  static Path toolchains;
  static Map<String, String> launchValues;
  static FrozenInput frozen;
  static Path checkout;
  static Path toolchain;
  static Path sharedFixtures;
  static String snapshotHead;
  static List<String> forbiddenReferences = List.of();
  static String lakeVersion;
  static final Map<Path, Map<String, String>> OWNER_ENVIRONMENTS = new HashMap<>();
  static Map<String, byte[]> installedArchives;
  static final Map<String, Map<String, byte[]>> installedEntries = new LinkedHashMap<>();
  static final Map<Path, byte[]> ENTRY_BYTES = new HashMap<>();

  static synchronized byte[] entryBytes(Path file) throws IOException {
    if (frozen == null) return Files.readAllBytes(file);
    byte[] bytes = ENTRY_BYTES.get(file);
    if (bytes == null) { bytes = Files.readAllBytes(file); ENTRY_BYTES.put(file, bytes); }
    return bytes;
  }

  static String entryText(Path file) throws IOException {
    return StandardCharsets.UTF_8.newDecoder().decode(java.nio.ByteBuffer.wrap(entryBytes(file))).toString();
  }

  static Path installedCli() { return frozen == null ? root.resolve("frontend/cli/build/install/achates") : frozen.cli(); }

  static Map<String, String> localEnvironment() {
    return launchValues == null ? Map.of("PATH", "/usr/local/bin:/usr/bin:/bin") : launchValues;
  }

  static Map<String, String> gitEnvironment() {
    Map<String, String> values = new LinkedHashMap<>(localEnvironment());
    values.put("GIT_CONFIG_NOSYSTEM", "1");
    values.put("GIT_CONFIG_GLOBAL", "/dev/null");
    return Map.copyOf(values);
  }

  static void requireBoundModes(String status) throws IOException {
    Matcher capability = Pattern.compile("(?m)^CapEff:\\s+([a-fA-F0-9]+)$").matcher(status);
    if (!capability.find() || new java.math.BigInteger(capability.group(1), 16).testBit(1)) {
      throw new IOException("SNAPSHOT_CAP_DAC_OVERRIDE: read-only modes must bind this process");
    }
  }

  static void phaseA(String catalog, String splice) throws Exception {
    requireBoundModes(Files.readString(Path.of("/proc/self/status")));
    checkout = root;
    forbiddenReferences = List.of(checkout.toString(), checkout.toRealPath().toString(), scratch.toString());
    Result listed = run(checkout, List.of("git", "ls-files", "-z", "-co", "--exclude-standard"), localEnvironment(), 120);
    if (listed.exit() != 0) throw new IOException("snapshot listing failed: " + listed.out());
    Result head = run(checkout, List.of("git", "rev-parse", "--short", "HEAD"), localEnvironment(), 60);
    if (head.exit() != 0 || !head.stdout().strip().matches("[a-f0-9]+")) throw new IOException("snapshot HEAD failed: " + head.out());
    snapshotHead = head.stdout().strip();
    List<String> paths = Stream.of(listed.stdout().split("\0")).filter(p -> !p.isEmpty()).toList();
    if (!paths.contains(safeRelative(catalog).toString()) || splice != null && !paths.contains(safeRelative(splice).toString())) {
      throw new IOException("snapshot must list the catalog and splice record");
    }
    frozen = freezeInputs(checkout, Path.of("frontend/cli/build/install/achates"), paths, scratch.resolve("shared"));
    System.err.println("mutation-snapshot\t" + frozen.digest());
    root = frozen.tree();
    Path source = root.resolve("mutation/RunCatalog.java");
    requireSourceDigest(source, sourceDigest);
    String pin = Files.readString(root.resolve("lean/lean-toolchain")).strip();
    if (!pin.matches("leanprover/lean4:v[0-9]+\\.[0-9]+\\.[0-9]+")) throw new IOException("unknown pinned toolchain: " + pin);
    toolchain = toolchains.resolve(pin.replace("/", "--").replace(":", "---"));
    if (!Files.isDirectory(toolchain)) throw new IOException("missing pinned toolchain: " + toolchain);
    Path control = scratch.resolve("control/root");
    copyLean(control);
    Map<String, String> environment = commandEnvironment(scratch.resolve("control"));
    Result cli = run(control, List.of(installedCli().resolve("bin/achates").toString(), "--version"), environment, 600);
    if (cli.exit() != 0 || !cli.stdout().strip().matches("achates [0-9]+\\.[0-9]+\\.[0-9]+")) throw new IOException("snapshot install check failed: " + cli.out());
    Result lake = run(root.resolve("lean"), lakeRoute(root, root.resolve("lean"), "--version"), environment, 60);
    String version = pin.substring(pin.indexOf(':') + 2);
    if (lake.exit() != 0 || !lake.stdout().strip().contains("(Lean version " + version + ")")) throw new IOException("pinned Lake version disagrees: " + lake.out());
    lakeVersion = lake.stdout().strip();
    sharedFixtures = scratch.resolve("shared/fixtures");
    installedArchives = new TreeMap<>();
    try (var jars = Files.list(installedCli().resolve("lib"))) {
      for (Path jar : jars.filter(p -> p.toString().endsWith(".jar")).sorted().toList()) {
        byte[] bytes = Files.readAllBytes(jar);
        String name = jar.getFileName().toString();
        installedArchives.put(name, bytes);
        installedEntries.put(name, jarEntries(bytes));
      }
    }
  }

  static void requireSourceDigest(Path source, String digest) throws Exception {
    if (!hex(MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(source))).equals(digest)) {
      throw new IOException("SNAPSHOT_SOURCE_CHANGED: " + source);
    }
  }

  static Path ownerOf(Path directory) throws IOException {
    Path path = directory.toAbsolutePath().normalize();
    if (path.startsWith(scratch.resolve("control")) || path.startsWith(scratch.resolve("shared"))) return scratch.resolve("control");
    for (String group : List.of("m", "standin")) {
      Path base = scratch.resolve(group);
      if (path.startsWith(base) && base.relativize(path).getNameCount() >= 1) return base.resolve(base.relativize(path).getName(0));
    }
    throw new IOException("command has no mutation owner: " + path);
  }

  static synchronized Map<String, String> commandEnvironment(Path owner) throws IOException {
    Map<String, String> found = OWNER_ENVIRONMENTS.get(owner);
    if (found != null) return found;
    makeOwnerDirectories(owner);
    Path store = owner.resolve("store");
    found = environmentForOwner(owner, store, toolchain, Path.of(System.getProperty("java.home")), localEnvironment());
    OWNER_ENVIRONMENTS.put(owner, found);
    return found;
  }

  static void makeOwnerDirectories(Path owner) throws IOException {
    Path env = owner.resolve("env");
    for (String name : List.of("home", "cache", "config", "tmp", "elan")) Files.createDirectories(env.resolve(name));
    readOnly(env.resolve("elan"));
  }

  static Map<String, String> environmentForOwner(Path owner, Path store, Path pinned, Path jdk, Map<String, String> locale) {
    Path env = owner.resolve("env");
    Map<String, String> values = new LinkedHashMap<>();
    values.put("PATH", pinned.resolve("bin") + ":" + jdk.resolve("bin") + ":/usr/local/bin:/usr/bin:/bin");
    values.put("JAVA_HOME", jdk.toString());
    values.put("ELAN_HOME", env.resolve("elan").toString());
    values.put("HOME", env.resolve("home").toString());
    values.put("XDG_CACHE_HOME", env.resolve("cache").toString());
    values.put("XDG_CONFIG_HOME", env.resolve("config").toString());
    values.put("TMPDIR", env.resolve("tmp").toString());
    values.put("GIT_CEILING_DIRECTORIES", owner.toString());
    values.put("ACHATES_CACHE", store.toString());
    values.put("ACHATES_NO_REBUILD", "1");
    locale.forEach((name, value) -> { if (name.equals("LANG") || name.startsWith("LC_")) values.put(name, value); });
    return Map.copyOf(values);
  }

  public static void main(String[] args) {
    int exit;
    try {
      exit = execute(args);
    } catch (Exception e) {
      System.err.println("RunCatalog: " + e.getMessage());
      exit = 2;
    } finally {
      if (ownsScratch && !keep && Files.isDirectory(scratch)) try {
        deleteTree(scratch);
      } catch (IOException e) {
        System.err.println("RunCatalog: cleaning scratch: " + e.getMessage());
      }
    }
    System.exit(exit);
  }

  static int execute(String[] args) throws Exception {
    checkLauncherClassPath();
    if (!List.of(args).contains("--root")) throw new IllegalArgumentException("--root is required");
    if (List.of(args).contains("--self-test")) {
      checkLaunch(true);
      if (List.of(args).contains("--list-commands")) return 0;
      for (int i = 0; i < args.length; i++) {
        if (args[i].equals("--root")) root = Path.of(args[++i]).toAbsolutePath().normalize();
        else if (args[i].equals("--result-store")) resultStore = Path.of(args[++i]).toAbsolutePath().normalize();
      }
      List<String> failed = selfTest();
      failed.forEach(f -> System.err.println("FAIL " + f));
      System.err.println(failed.isEmpty() ? "RunCatalog self-test: all checks pass" : "RunCatalog self-test: " + failed.size() + " check(s) fail");
      return failed.isEmpty() ? 0 : 1;
    }
    int jobs = 2;
    String targets = "all";
    String report = null;
    String only = null;
    String splice = null;
    String out = null;
    boolean noMemo = false;
    boolean checkPatches = false;
    boolean checkPlanting = false;
    boolean checkTv = false;
    boolean onePerPath = false;
    boolean listCommands = false;
    String memoArg = null;
    String catalog = "mutation/catalog.toml";
    for (int i = 0; i < args.length; i++) {
      switch (args[i]) {
        case "--no-memo" -> noMemo = true;
        case "--targets" -> targets = args[++i];
        case "--tier" -> tier = args[++i];
        case "--report" -> report = args[++i];
        case "--check-patches" -> checkPatches = true;
        case "--check-planting" -> checkPlanting = true;
        case "--check-tv" -> checkTv = true;
        case "--one-per-path" -> onePerPath = true;
        case "--list-commands" -> listCommands = true;
        case "--with-waiting" -> withWaiting = true;
        case "--memo" -> memoArg = args[++i];
        case "--catalog" -> catalog = args[++i];
        case "--root" -> root = Path.of(args[++i]).toAbsolutePath();
        case "--jobs" -> jobs = Integer.parseInt(args[++i]);
        case "--only" -> only = args[++i];
        case "--scratch" -> scratch = Path.of(args[++i]).toAbsolutePath();
        case "--keep" -> keep = true;
        case "--splice" -> splice = args[++i];
        case "--out" -> out = args[++i];
        case "--source-digest" -> sourceDigest = args[++i];
        case "--result-store" -> resultStore = Path.of(args[++i]).toAbsolutePath().normalize();
        case "--toolchains" -> toolchains = Path.of(args[++i]).toAbsolutePath().normalize();
        default -> throw new IllegalArgumentException("unknown argument " + args[i]);
      }
    }
    root = root.normalize();
    checkLaunch();
    if (jobs < 1) throw new IllegalArgumentException("--jobs must be positive");
    if (!List.of("quick", "deep").contains(tier)) throw new IllegalArgumentException("--tier must be quick or deep");
    if ((checkPlanting ? 1 : 0) + (checkPatches ? 1 : 0) + (checkTv ? 1 : 0) > 1)
      throw new IllegalArgumentException("--check-patches, --check-planting and --check-tv are mutually exclusive");
    if (onePerPath && !checkPlanting) throw new IllegalArgumentException("--one-per-path requires --check-planting");
    if (withWaiting && !checkPatches) {
      throw new IllegalArgumentException("--with-waiting goes with --check-patches");
    }
    if (listCommands) {
      List<Mutant> selected = select(parse(Files.readString(root.resolve(safeRelative(catalog)))), targets, only);
      try (var entries = Files.list(root.resolve("conformance/cases"))) {
        entries.map(p -> p.getFileName().toString()).filter(n -> n.endsWith(".case"))
            .forEach(n -> caseOps.add(n.substring(0, n.length() - 5)));
      }
      for (ListedCommand command : listedRunCommands(selected)) System.out.println(command.serialize());
      return 0;
    }
    if (scratch == null) {
      scratch = Files.createTempDirectory("achates-mutants-");
    } else {
      scratch = scratch.normalize();
      if (Files.exists(scratch)) try (Stream<Path> files = Files.list(scratch)) {
        if (files.findAny().isPresent()) throw new IllegalArgumentException("--scratch must be absent or empty: " + scratch);
      }
      Files.createDirectories(scratch);
    }
    scratch = scratch.toRealPath();
    ownsScratch = true;
    Path tvReport = checkTv ? (report == null ? root.resolve("build/mutation-tv.md") : Path.of(report).toAbsolutePath().normalize()) : null;
    phaseA(catalog, splice);
    List<Mutant> all = parse(Files.readString(root.resolve(safeRelative(catalog))));
    List<Mutant> mutants = select(all, targets, only);
    if (onePerPath) mutants = onePerPath(mutants);
    if (checkTv) {
      Path memoRoot = memoArg != null ? Path.of(memoArg).toAbsolutePath() : resultStore;
      int code = checkTv(mutants, tvReport, noMemo ? null : memoRoot.resolve("mutation-tv"));
      if (!keep) deleteTree(scratch);
      return code;
    }
    cases = root.resolve("conformance/cases");
    try (Stream<Path> s = Files.list(cases)) {
      s.map(p -> p.getFileName().toString()).filter(n -> n.endsWith(".case")).forEach(n -> caseOps.add(n.substring(0, n.length() - 5)));
    }
    if (checkPatches || checkPlanting) {
      int code = checkPlanting ? checkPlanting(mutants) : checkPatches(mutants);
      if (!keep) {
        deleteTree(scratch);
      }
      return code;
    }
    Path memoRoot = memoArg != null ? Path.of(memoArg).toAbsolutePath() : resultStore;
    memo = noMemo ? null : memoRoot.resolve("mutation");
    String codeAndTools = memo == null ? null : frozen.digest() + "\n" + tools() + "\ntier=" + tier;
    Map<String, Verdict> done = new HashMap<>();
    List<Mutant> todo = new ArrayList<>();
    for (Mutant m : mutants) {
      Verdict v = memo == null ? null : load(memo, memoKey(m, codeAndTools), m);
      if (v != null) {
        done.put(m.id(), v);
      } else {
        todo.add(m);
      }
    }
    System.err.println(done.size() + " of " + mutants.size() + " entries come from the memo, " + todo.size() + " to run");
    Controls controls;
    Set<String> controlled = new TreeSet<>();
    Set<String> needed = new TreeSet<>();
    for (Mutant m : mutants) {
      for (Suite su : suitesOf(m)) {
        String kind = controlKind(m, su);
        controlled.add(kind);
        if (!done.containsKey(m.id())) {
          needed.add(kind);
        }
      }
    }
    if (!todo.isEmpty()) {
      if (needed.stream().anyMatch(c -> c.startsWith("diff:") || c.equals("evidence"))) {
        // the differential reads the built fixtures of the checkout (memoized by `fixtures build`)
        Result b = buildFixtures();
        if (b.exit != 0) {
          System.err.println(b.out);
          System.err.println("`achates fixtures build` fails: the differential has nothing to run on, stopping");
          throw new IOException("fixtures build failed");
        }
      }
    }
    controls = control(controlled, needed, mutants, codeAndTools);
    String control = controls.text();
    System.err.println("control: " + control);
    if (!todo.isEmpty()) {
      preparePlants(todo);
      standins(todo);
      if (todo.stream().anyMatch(m -> m.kind().equals("replace-def") && Files.isRegularFile(proofPath(root, m)))) equivalenceControl();
    }
    // Jobs are mutants, not a jobs-by-jobs multiplication of model builds and processes.
    final int perRun = suiteJobs();
    final String stamp = codeAndTools;
    List<Verdict> verdicts = new ArrayList<>();
    try (ExecutorService pool = Executors.newFixedThreadPool(jobs)) {
    Map<String, Future<Verdict>> futures = new HashMap<>();
    for (Mutant m : todo) {
      futures.put(m.id(), pool.submit(() -> {
        Verdict v;
        try {
          v = equivalent(one(m, perRun));
        } catch (Exception e) {
          v = new Verdict(m, "", "harness error", "", "", 0, e.getMessage(), 0);
        }
        if (memo != null) store(memo, memoKey(m, stamp), v);
        // Disk usage is bounded too: keep only the control and the mutants currently running.
        if (!keep) {
          Path dir = scratch.resolve("m").resolve(m.id());
          if (Files.exists(dir)) deleteTree(dir);
        }
        return v;
      }));
    }
    for (Mutant m : mutants) {
      boolean fromMemo = done.containsKey(m.id());
      Verdict v = fromMemo ? done.get(m.id()) : futures.get(m.id()).get();
      System.err.printf("%-32s %s%s%s%n", v.m().id(), v.status(), v.suite().isEmpty() ? "" : " (" + v.suite() + (v.profile().isEmpty() ? "" : ", " + v.profile()) + ", " + v.mismatches() + ")", fromMemo ? " [memo]" : "");
      verdicts.add(v);
    }
    }

    if (report != null) {
      Path md = Path.of(report).toAbsolutePath().normalize();
      Files.createDirectories(md.getParent());
      Files.writeString(md, c1Markdown(verdicts, controls));
      Path json = jsonSibling(md);
      Files.writeString(json, c1Json(verdicts, controls));
      System.err.println("mutation reports: " + md + ", " + json);
    }

    boolean partial = only != null && splice != null;
    Path rec = splice == null ? null : root.resolve(safeRelative(splice));
    String section = null;
    if (partial) {
      section = renderPartial(Files.readString(rec), verdicts, all, control, done.size(), LocalDate.now().toString(), head());
    }
    if (section == null) {
      section = render(verdicts, all.size(), control);
    }
    if (splice != null) {
      Path destination = checkout.resolve(safeRelative(splice));
      Path beside = report != null ? Path.of(report).toAbsolutePath().resolveSibling("mutation-splice.md") : scratch.resolveSibling(scratch.getFileName() + "-splice.md");
      spliceRecord(rec, destination, section, beside);
    }
    if (out != null) {
      Files.writeString(Path.of(out), section);
    } else if (splice == null && report == null) {
      System.out.print(section);
    }
    if (!keep) {
      deleteTree(scratch);
    }
    boolean broken = verdicts.stream().anyMatch(v -> v.status().equals("harness error"));
    return broken ? 2 : 0;
  }

  // ---- the catalog

  /** The modules of {@code frontend/} whose source an entry of kind {@code java-patch} may patch. */
  static final List<String> PATCH_COMPONENTS = List.of("lift", "structure", "own", "emit", "kotlin", "ir");

  static List<Mutant> select(List<Mutant> all, String targets, String only) {
    List<String> components = targets.equals("all") ? COMPONENTS : List.of(targets.split(",", -1));
    for (String c : components) if (!COMPONENTS.contains(c)) throw new IllegalArgumentException("unknown --targets component: " + c);
    Set<String> ids = only == null ? null : new TreeSet<>(List.of(only.split(",", -1)));
    if (ids != null) for (String id : ids) {
      Mutant m = all.stream().filter(x -> x.id().equals(id)).findFirst().orElseThrow(() -> new IllegalArgumentException("unknown --only id: " + id));
      if (!components.contains(m.component())) throw new IllegalArgumentException("--only id " + id + " is outside --targets");
    }
    List<Mutant> selected = all.stream().filter(m -> components.contains(m.component()) && (ids == null || ids.contains(m.id()))).toList();
    if (selected.isEmpty()) throw new IllegalArgumentException("selection contains no catalog entries");
    return selected;
  }

  static List<Mutant> parse(String text) {
    List<Map<String, String>> entries = new ArrayList<>();
    Map<String, String> cur = null;
    String[] lines = text.split("\n", -1);
    for (int i = 0; i < lines.length; i++) {
      String line = lines[i];
      if (line.equals("[[mutant]]")) {
        cur = new HashMap<>();
        entries.add(cur);
      } else if (cur != null && line.matches("^[a-z_]+ = \"\"\"\\s*$")) {
        String key = line.substring(0, line.indexOf(' '));
        StringBuilder sb = new StringBuilder();
        for (i++; !lines[i].equals("\"\"\""); i++) {
          sb.append(lines[i]).append('\n');
        }
        cur.put(key, sb.toString());
      } else if (cur != null && line.matches("^[a-z_]+ = \".*\"\\s*$")) {
        String key = line.substring(0, line.indexOf(' '));
        String v = line.substring(line.indexOf('"') + 1, line.lastIndexOf('"'));
        cur.put(key, v.replace("\\\"", "\"").replace("\\\\", "\\"));
      } else if (!line.isBlank() && !line.startsWith("#")) {
        throw new IllegalArgumentException("catalog.toml line " + (i + 1) + " is not in the schema: " + line);
      }
    }
    List<Mutant> out = new ArrayList<>();
    Set<String> ids = new TreeSet<>();
    for (Map<String, String> e : entries) {
      if (!e.getOrDefault("id", "").matches("[a-z0-9]+(-[a-z0-9]+)*") || !ids.add(e.get("id"))) {
        throw new IllegalArgumentException("invalid or duplicate catalog id: " + e.get("id"));
      }
      for (String k : List.of("id", "component", "kind", "jvms", "caught_by")) {
        if (!e.containsKey(k) && !(k.equals("jvms") && List.of("java-patch", "lean-patch").contains(e.get("kind")))) {
          throw new IllegalArgumentException("entry " + e.get("id") + " has no " + k);
        }
      }
      String kind = e.get("kind");
      String component = e.get("component");
      switch (kind) {
        case "java-patch" -> {
          // a bug in a trusted component's source: the patch file is a builder's, the entry says what it does instead (decision "M3-mutkinds", item 1)
          String id = e.get("id");
          if (!id.matches("[a-z0-9]+(-[a-z0-9]+)*")) {
            throw new IllegalArgumentException("entry " + id + ": the id of a java-patch is lower-case words and digits joined by hyphens (it names the patch file)");
          }
          if (!PATCH_COMPONENTS.contains(component)) {
            throw new IllegalArgumentException("entry " + id + ": a java-patch has the component " + String.join(", ", PATCH_COMPONENTS) + ", not " + component);
          }
          for (String k : List.of("target", "replacement", "rewrite")) {
            if (e.containsKey(k)) {
              throw new IllegalArgumentException("entry " + id + ": a java-patch has no " + k + " (the patch is mutation/patches/" + id + ".patch)");
            }
          }
          for (String k : List.of("bug", "spec")) {
            if (!e.containsKey(k) || e.get(k).isBlank()) {
              throw new IllegalArgumentException("entry " + id + " has no " + k);
            }
          }
          Mutant m = new Mutant(id, component, "frontend/" + component, kind, "", e.getOrDefault("jvms", ""), e.get("caught_by"), null, e.get("bug"), e.get("spec"));
          List<Suite> named = catalogSuitesOf(m);
          if (named.isEmpty() || named.stream().anyMatch(su -> !(su.kind().equals("diff") && List.of("smoke", "quick").contains(su.arg())) && !su.label().equals("evidence:all"))) {
            throw new IllegalArgumentException("entry " + id + ": a java-patch is caught by `diff:smoke`, `diff:quick` or `evidence:all` alone, its `caught_by` names " + e.get("caught_by"));
          }
          out.add(m);
        }
        case "replace-def" -> {
          if (!List.of("runtime", "jdk").contains(component)) {
            throw new IllegalArgumentException("entry " + e.get("id") + ": a replace-def has the component runtime or jdk");
          }
          for (String k : List.of("target", "replacement")) {
            if (!e.containsKey(k)) {
              throw new IllegalArgumentException("entry " + e.get("id") + " has no " + k);
            }
          }
          out.add(new Mutant(e.get("id"), component, e.get("target"), kind, e.get("replacement"), e.get("jvms"), e.get("caught_by"), null));
        }
        case "ir-rewrite", "lean-rewrite" -> {
          // what a rewrite does is fixed by its name (docs/notes/mutation.md); the CLI refuses a name it does not know
          if (!(kind.equals("ir-rewrite") ? List.of("lift", "structure") : List.of("emit")).contains(component)) {
            throw new IllegalArgumentException("entry " + e.get("id") + ": " + kind + " has the component " + (kind.equals("ir-rewrite") ? "lift or structure" : "emit") + ", not " + component);
          }
          if (!e.containsKey("rewrite") || !e.get("rewrite").matches("[a-z]+(-[a-z]+)*")) {
            throw new IllegalArgumentException("entry " + e.get("id") + ": a " + kind + " names its rewrite (`rewrite = \"<name>\"`)");
          }
          Mutant m = new Mutant(e.get("id"), component, kind + ": " + e.get("rewrite"), kind, "", e.get("jvms"), e.get("caught_by"), e.get("rewrite"));
          List<Suite> named = catalogSuitesOf(m);
          if (named.isEmpty() || named.stream().anyMatch(su -> !su.kind().equals("diff"))) {
            throw new IllegalArgumentException("entry " + e.get("id") + ": a " + kind + " is caught by `diff:<profile>` (smoke or quick) alone, its `caught_by` names " + e.get("caught_by"));
          }
          out.add(m);
        }
        case "lean-patch" -> {
          // a bug in the validation check's Lean source (decision "C2-plan", item 4): the patch file is a builder's, the entry says what it does instead
          String id = e.get("id");
          if (!component.equals(TVCHECK)) {
            throw new IllegalArgumentException("entry " + id + ": a lean-patch has the component " + TVCHECK + ", not " + component);
          }
          for (String k : List.of("target", "replacement", "rewrite")) {
            if (e.containsKey(k)) {
              throw new IllegalArgumentException("entry " + id + ": a lean-patch has no " + k + " (the patch is mutation/patches/" + id + ".patch)");
            }
          }
          for (String k : List.of("bug", "spec")) {
            if (!e.containsKey(k) || e.get(k).isBlank()) {
              throw new IllegalArgumentException("entry " + id + " has no " + k);
            }
          }
          Mutant m = new Mutant(id, component, TV_SOURCE.substring(0, TV_SOURCE.length() - 1), kind, "", e.getOrDefault("jvms", ""), e.get("caught_by"), null, e.get("bug"), e.get("spec"));
          List<Suite> named = catalogSuitesOf(m);
          if (named.isEmpty() || named.stream().anyMatch(su -> !tvSuiteNamed(su))) {
            throw new IllegalArgumentException("entry " + id + ": a lean-patch is caught by `tvcheck:self-test`, `tvcheck:models` or `review:<set>` alone, its `caught_by` names " + e.get("caught_by"));
          }
          out.add(m);
        }
        default -> throw new IllegalArgumentException("entry " + e.get("id") + ": kind " + kind + " is not replace-def, ir-rewrite, lean-rewrite, java-patch or lean-patch");
      }
    }
    return out;
  }

  static String opOf(Mutant m) {
    String last = m.target().substring(m.target().lastIndexOf('.') + 1);
    if (caseOps.contains(last)) {
      return last;
    }
    Matcher c = Pattern.compile("^conformance:(\\w+)").matcher(m.caughtBy());
    if (c.find() && caseOps.contains(c.group(1))) {
      return c.group(1);
    }
    return "all";
  }

  /** The suites {@code caught_by} names, cheapest first; conformance on the target's operation when it names none. */
  static List<Suite> suitesOf(Mutant m) {
    List<Suite> catalog = catalogSuitesOf(m);
    if (tier.equals("quick")) return catalog;
    // The same suite kinds, with deep inputs; repeated smoke/quick diff tokens become one deep run.
    Map<String, Suite> effective = new LinkedHashMap<>();
    for (Suite su : catalog) {
      Suite deep = su.kind().equals("diff") ? new Suite("diff", "deep") : su;
      effective.putIfAbsent(deep.label(), deep);
    }
    return new ArrayList<>(effective.values());
  }

  static List<String> conformanceProfiles() {
    return tier.equals("deep") ? List.of("deep") : List.of("smoke", "quick");
  }

  static List<Suite> catalogSuitesOf(Mutant m) {
    Map<String, Suite> found = new java.util.LinkedHashMap<>();
    Matcher x = SUITE.matcher(m.caughtBy());
    while (x.find()) {
      // the operation of a conformance suite is the target's own when a case file has it (opOf), as in M1
      if (x.group(1).equals("evidence") && !m.isPatch() && !m.isLeanPatch()) {
        continue;   // only a java-patch has the suite `evidence:all`; elsewhere the word is prose (a lean-patch names it so that the schema refuses it)
      }
      if (List.of("tvcheck", "review").contains(x.group(1)) && !m.isLeanPatch()) {
        continue;   // only a lean-patch has the suites `tvcheck:<suite>` and `review:<set>`; elsewhere the words are prose
      }
      if (m.isLeanPatch() && !List.of("tvcheck", "review").contains(x.group(1))) {
        found.putIfAbsent(x.group(1) + ":" + x.group(2), new Suite(x.group(1), x.group(2)));   // kept, so that the schema refuses it (`tvSuiteNamed`)
        continue;
      }
      Suite su = x.group(1).equals("conformance") && !m.isRewrite() && !m.isPatch() ? new Suite("conformance", opOf(m)) : new Suite(x.group(1), x.group(2));
      found.putIfAbsent(su.label(), su);
    }
    List<Suite> out = new ArrayList<>(found.values());
    if (m.isRewrite() || m.isPatch() || m.isLeanPatch()) {
      return out;   // `diff:smoke` before `diff:quick` as written
    }
    if (out.isEmpty()) {
      out.add(new Suite("conformance", opOf(m)));
    }
    out.sort(java.util.Comparator.comparingInt(su -> SUITE_ORDER.indexOf(su.kind())));
    return out;
  }

  // ---- applying an entry

  /** What a scan of a runtime file finds: a declaration line, with the namespace it sits in and the name as written there. */
  private record Declared(int at, int indent, String modifiers, String keyword, String name, String qualified) {}

  private record LeanScope(String kind, String name) {}

  private static final Pattern DECLARATION = Pattern.compile("^(\\s*)((?:[a-z_]+ )*)(def|abbrev|inductive|structure|class) ([^\\s({\\[:]+)(?=[\\s({\\[:]|$)");

  record HitCount(String store, long read, long computed) {}

  record ControlLine(String kind, String text, List<HitCount> counts) {
    ControlLine { counts = List.copyOf(counts); }
    String display() {
      if (counts.isEmpty()) return text;
      return text + "; results " + counts.stream().map(c -> c.store() + ": " + c.read() + " read, " + c.computed() + " computed")
          .collect(java.util.stream.Collectors.joining("; "));
    }
  }

  record Controls(List<ControlLine> lines) {
    Controls { lines = List.copyOf(lines); }
    String text() { return lines.stream().map(ControlLine::display).collect(java.util.stream.Collectors.joining("; ")); }
  }

  record HitRead(long bracket, boolean open, String path, String layer, String sha) {
    String store() {
      int last = path.lastIndexOf('/');
      int before = last < 0 ? -1 : path.lastIndexOf('/', last - 1);
      return before < 0 ? "" : path.substring(0, before);
    }
  }
  record HitResult(String id, long bracket, String store, boolean flag, String sha) {}
  record HitUnit(String suite, String name, List<String> results) {}

  static long protocolNumber(String text) throws IOException {
    if (!text.matches("[0-9]+")) throw new IOException("invalid mutation protocol number: " + text);
    try { return Long.parseLong(text); } catch (NumberFormatException e) { throw new IOException("mutation protocol number overflows", e); }
  }

  static boolean protocolBoolean(String text) throws IOException {
    if (!Set.of("true", "false").contains(text)) throw new IOException("invalid mutation protocol boolean: " + text);
    return Boolean.parseBoolean(text);
  }

  static String protocolHash(String text) throws IOException {
    if (!text.matches("[0-9a-f]{64}")) throw new IOException("invalid mutation protocol digest");
    return text;
  }

  static String protocolUnescape(String text) throws IOException {
    StringBuilder value = new StringBuilder();
    for (int i = 0; i < text.length(); i++) {
      char c = text.charAt(i);
      if (c != '\\') {
        value.append(c);
        continue;
      }
      if (++i == text.length()) throw new IOException("unfinished mutation protocol escape");
      switch (text.charAt(i)) {
        case '\\' -> value.append('\\');
        case 't' -> value.append('\t');
        case 'n' -> value.append('\n');
        case 'r' -> value.append('\r');
        default -> throw new IOException("unknown mutation protocol escape");
      }
    }
    return value.toString();
  }

  /** The independent reader of the CLI's hit protocol, with the same matching rule as mutation/KReads.java. */
  static List<HitCount> hitCounts(String suite, Result result) throws IOException {
    Closing close = closing(suite, result);
    if (close == null) throw new IOException("control has no closing record: " + suite);
    List<HitRead> reads = new ArrayList<>();
    List<HitResult> results = new ArrayList<>();
    List<HitUnit> units = new ArrayList<>();
    for (String raw : result.stderr().split("\n")) {
      if (!raw.startsWith("mutation-read\t") && !raw.startsWith("mutation-hit\t") && !raw.startsWith("mutation-unit\t")) continue;
      String[] fields = raw.split("\t", -1);
      for (int i = 0; i < fields.length; i++) fields[i] = protocolUnescape(fields[i]);
      switch (fields[0]) {
        case "mutation-read" -> {
          if (fields.length != 6 || !Set.of("below", "above", "none").contains(fields[4])) throw new IOException("invalid mutation read record");
          reads.add(new HitRead(protocolNumber(fields[1]), protocolBoolean(fields[2]), fields[3], fields[4],
              fields[5].isEmpty() ? "" : protocolHash(fields[5])));
        }
        case "mutation-hit" -> {
          if (fields.length != 7 || !fields[1].matches("r[1-9][0-9]*") || !Set.of("conformance", "diff", "evidence").contains(fields[3]))
            throw new IOException("invalid mutation hit record");
          results.add(new HitResult(fields[1], protocolNumber(fields[2]), fields[3], protocolBoolean(fields[5]), protocolHash(fields[6])));
        }
        case "mutation-unit" -> {
          if (fields.length != 5 || !Set.of("conformance", "diff", "evidence").contains(fields[1]) || fields[2].isEmpty() || fields[3].isEmpty())
            throw new IOException("invalid mutation unit record");
          units.add(new HitUnit(fields[1], fields[2], fields[4].isEmpty() ? List.of() : List.of(fields[4].split(",", -1))));
        }
        default -> throw new IOException("unknown mutation protocol record");
      }
    }
    List<String> errors = new ArrayList<>();
    for (HitRead read : reads) {
      if (read.layer().equals("below") && Set.of("conformance", "diff", "evidence").contains(read.store())
          && (read.bracket() == 0 || !read.open())) errors.add("read outside an open bracket: " + read.path());
    }
    Set<Integer> consumed = new HashSet<>();
    Map<String, Boolean> shown = new LinkedHashMap<>();
    for (HitResult hit : results) {
      boolean matched = false;
      if (hit.flag() || hit.store().equals("evidence")) for (int i = 0; i < reads.size(); i++) {
        HitRead read = reads.get(i);
        if (read.bracket() == hit.bracket() && read.open() && read.layer().equals("below") && read.store().equals(hit.store())
            && read.sha().equals(hit.sha()) && consumed.add(i)) { matched = true; break; }
      }
      if (shown.putIfAbsent(hit.id(), matched) != null) errors.add("duplicate result: " + hit.id());
    }
    Set<String> unitNames = new HashSet<>();
    for (HitUnit unit : units) {
      if (!unit.suite().equals(suite)) errors.add("unit of another suite: " + unit.name());
      if (!unitNames.add(unit.name())) errors.add("duplicate unit: " + unit.name());
      for (String id : unit.results()) if (!shown.containsKey(id)) errors.add("unit names missing result: " + unit.name() + " " + id);
    }
    if (units.size() != close.units()) errors.add("unit count: " + units.size() + " != " + close.units());
    if (!errors.isEmpty()) throw new IOException("invalid mutation hit protocol: " + String.join("; ", errors));
    Map<String, long[]> counts = new TreeMap<>();
    for (HitResult hit : results) {
      long[] count = counts.computeIfAbsent(hit.store(), ignored -> new long[2]);
      if (Boolean.TRUE.equals(shown.get(hit.id()))) count[0]++; else count[1]++;
    }
    return counts.entrySet().stream().map(e -> new HitCount(e.getKey(), e.getValue()[0], e.getValue()[1])).toList();
  }

  static String encodeControl(ControlLine line) {
    String counts = line.counts().stream().map(c -> escape(c.store()) + "," + c.read() + "," + c.computed()).collect(java.util.stream.Collectors.joining(";"));
    return escape(line.kind()) + "\t" + escape(line.text()) + "\t" + counts + "\n";
  }

  static ControlLine decodeControl(String text) throws IOException {
    String row = text.endsWith("\n") ? text.substring(0, text.length() - 1) : text;
    String[] fields = row.split("\t", -1);
    if (fields.length != 3) throw new IOException("invalid kept control record");
    List<HitCount> counts = new ArrayList<>();
    if (!fields[2].isEmpty()) for (String count : fields[2].split(";", -1)) {
      String[] parts = count.split(",", -1);
      if (parts.length != 3) throw new IOException("invalid kept control count");
      counts.add(new HitCount(unescape(parts[0]), protocolNumber(parts[1]), protocolNumber(parts[2])));
    }
    return new ControlLine(unescape(fields[0]), unescape(fields[1]), counts);
  }

  /**
   * The declarations of one runtime file with their qualified names. The scopes are tracked as Lean reads them: {@code namespace A.B}
   * (one scope, two names), {@code section} and {@code mutual} each end at the next {@code end}; a line that opens inside a block
   * comment is not read. A {@code def} or {@code abbrev} is read at column 0 and, inside a {@code mutual} block, at any indentation
   * (its members are indented); an {@code inductive}, a {@code structure} and a {@code class} only at column 0. Indented
   * {@code def}s anywhere else (quotations of a macro, a {@code where} clause) are not declarations of the runtime.
   */
  private static List<Declared> scanLean(Path file, List<String> lines) {
    List<Declared> found = new ArrayList<>();
    List<LeanScope> scopes = new ArrayList<>();
    int comment = 0;
    for (int i = 0; i < lines.size(); i++) {
      String line = lines.get(i);
      if (comment == 0) {
        if (line.startsWith("namespace ")) {
          scopes.add(new LeanScope("namespace", line.substring("namespace ".length()).strip()));
        } else if (line.equals("section") || line.startsWith("section ")) {
          scopes.add(new LeanScope("section", ""));
        } else if (line.equals("mutual")) {
          scopes.add(new LeanScope("mutual", ""));
        } else if (line.equals("end") || line.startsWith("end ")) {
          if (scopes.isEmpty()) throw new IllegalStateException("`end` with nothing open in " + file);
          scopes.removeLast();
        } else {
          Matcher d = DECLARATION.matcher(line);
          int indent = line.length() - line.stripLeading().length();
          boolean inMutual = !scopes.isEmpty() && scopes.getLast().kind().equals("mutual");
          if (d.find() && (indent == 0 || inMutual && d.group(3).matches("def|abbrev"))) {
            String ns = String.join(".", scopes.stream().filter(s -> s.kind().equals("namespace")).map(LeanScope::name).toList());
            found.add(new Declared(i, indent, d.group(2), d.group(3), d.group(4), ns.isEmpty() ? d.group(4) : ns + "." + d.group(4)));
          }
        }
      }
      for (int k = 0; k + 1 < line.length(); k++) {
        char a = line.charAt(k), b = line.charAt(k + 1);
        if (a == '/' && b == '-') {
          comment++;
          k++;
        } else if (comment > 0 && a == '-' && b == '/') {
          comment--;
          k++;
        } else if (comment == 0 && a == '-' && b == '-') {
          break;
        }
      }
    }
    if (comment != 0) throw new IllegalStateException("unbalanced block comment in " + file);
    return found;
  }

  /**
   * Replaces the definition: the declaration whose qualified name is the target, and the lines after it that are indented deeper
   * than it (the documentation comment above stays, and so does a {@code termination_by} or {@code partial_fixpoint} clause at the
   * declaration's own indentation). The replacement's {@code def <target>} becomes the declaration as written, minus its qualifier
   * (<em>that is</em> {@code def <last>} in {@code namespace <prefix>}, {@code def Arr.load} in {@code namespace Sem}) and at its
   * indentation, so the replacement of a member of a {@code mutual} block is indented as its neighbours are.
   *
   * <p>An operation of the runtime is a {@code sealed def} (M3-D2spike; {@code docs/notes/sealed-tools.md}). The line is found with
   * any lower-case modifier words before {@code def}, and <em>those words stay</em>: the replacement of a {@code sealed def} is a
   * {@code sealed def}. A plain {@code def} would fail {@code AchatesProof.Sealed}, or bring back the kernel's failure in a package,
   * and the mutant would be killed for a reason that is not its behaviour. The keyword stays too, since an {@code abbrev} that became
   * a {@code def} would no longer unfold by itself. The catalog's text stays {@code def <target> ...}.
   *
   * <p>An {@code inductive}, a {@code structure} or a {@code class} is not a definition: its name is refused with that said, and
   * the members of a class are not declarations at all. The mutant is a definition that reads it.
   */
  static void apply(Path lean, Mutant m) throws IOException {
    Path hit = null;
    List<String> lines = null;
    Declared at = null;
    String notDefinition = null;
    try (Stream<Path> files = Files.walk(lean.resolve("AchatesExec"))) {
      for (Path f : (Iterable<Path>) files.filter(p -> p.toString().endsWith(".lean")).sorted()::iterator) {
        List<String> ls = Files.readAllLines(f, StandardCharsets.UTF_8);
        for (Declared d : scanLean(f, ls)) {
          if (!d.qualified().equals(m.target())) continue;
          if (!d.keyword().matches("def|abbrev")) {
            notDefinition = d.keyword();
          } else if (hit != null) {
            throw new IllegalStateException("two definitions of " + m.target());
          } else {
            hit = f;
            lines = ls;
            at = d;
          }
        }
      }
    }
    if (hit == null) {
      throw new IllegalStateException("no definition of " + m.target() + " in lean/AchatesExec"
          + (notDefinition == null ? "" : " (it is " + (notDefinition.equals("inductive") ? "an " : "a ") + notDefinition + ": plant a definition that reads it)"));
    }
    int end = at.at() + 1;
    while (end < lines.size() && !lines.get(end).isBlank() && lines.get(end).length() - lines.get(end).stripLeading().length() > at.indent()) {
      end++;
    }
    String repl = m.replacement().stripTrailing();
    String head = Stream.of("def ", "abbrev ").map(k -> k + m.target()).filter(repl::startsWith).findFirst().orElseThrow(
        () -> new IllegalStateException("the replacement of " + m.id() + " does not start with `def " + m.target() + "`"));
    repl = at.modifiers() + at.keyword() + " " + at.name() + repl.substring(head.length());
    String pad = " ".repeat(at.indent());
    List<String> out = new ArrayList<>(lines.subList(0, at.at()));
    for (String line : repl.split("\n", -1)) out.add(line.isEmpty() ? line : pad + line);
    out.addAll(lines.subList(end, lines.size()));
    Files.writeString(hit, String.join("\n", out) + "\n", StandardCharsets.UTF_8);
  }

  // ---- one mutant

  static Verdict one(Mutant m, int jobs) throws Exception {
    long t0 = System.nanoTime();
    if (m.isRewrite()) {
      return oneRewrite(m, jobs, t0);
    }
    if (m.isPatch()) {
      return onePatch(m, jobs, t0);
    }
    if (m.isLeanPatch()) {
      return oneTv(m, t0);
    }
    String op = opOf(m);
    List<Suite> suites = suitesOf(m);
    List<Attempt> attempts = new ArrayList<>();
    Path dir = scratch.resolve("m").resolve(m.id()).resolve("root");
    copyLean(dir);
    apply(dir.resolve("lean"), m);
    List<String> targets = new ArrayList<>(List.of("AchatesExec"));
    if (suites.stream().anyMatch(su -> su.kind().equals("conformance"))) {
      targets.add("conformance");
    }
    Result build = hiddenBuild(dir, targets, 900);
    if (build.exit != 0) {
      return buildVerdict(m, build, secs(t0));
    }
    for (Suite su : suites) {
      switch (su.kind()) {
        case "conformance" -> {
          for (String profile : conformanceProfiles()) {
            Result r = conformance(dir, su.arg(), profile, jobs);
            attempts.add(attempt(su, profile, r));
            Verdict v = judgeOne(m, su, profile, r, secs(t0));
            if (v != null) return v.withAttempts(attempts);
          }
        }
        case "proofs" -> {
          Result r = proofs(dir, su.arg());
          attempts.add(attempt(su, "", r));
          Verdict v = judgeOne(m, su, "", r, secs(t0));
          if (v != null) return v.withAttempts(attempts);
        }
        case "diff" -> {
          Result r = diff(dir, su.arg(), jobs, mutantDiff(List.of()));
          attempts.add(attempt(su, su.arg(), r));
          Verdict v = judgeOne(m, su, su.arg(), r, secs(t0));
          if (v != null) return v.withAttempts(attempts);
        }
        default -> throw new IllegalStateException(su.kind());
      }
    }
    return new Verdict(m, op, "survived", "", "", 0, "", secs(t0)).withAttempts(attempts);
  }

  static Verdict buildVerdict(Mutant m, Result r, double seconds) {
    Closing close = r.captured() ? closing("build", r) : null;
    boolean refused = r.captured() ? close != null && close.judgement().equals("refused") : lakeRefused(r.exit(), r.out());
    return new Verdict(m, opOf(m), refused ? "does not compile" : "harness error", "", "", 0, refused ? firstError(r.out()) : "L2: " + tail(r.out()), seconds);
  }

  /** A passing suite goes on; only its own reported failure can catch a replace-def. */
  static Verdict judgeOne(Mutant m, Suite su, String profile, Result r, double seconds) {
    Outcome outcome = suiteOutcome(su, r);
    if (outcome == Outcome.PASS) return null;
    String op = su.kind().equals("conformance") ? su.arg() : opOf(m);
    int mism = su.kind().equals("conformance") ? mismatches(r.out()) : su.kind().equals("diff") ? diffMismatches(r.out()) : 0;
    String detail = su.kind().equals("conformance") ? failing(r.out()) : su.kind().equals("diff") ? diffFailing(r.out()) : firstError(r.out());
    Verdict verdict = new Verdict(m, op, outcome == Outcome.FAIL ? "caught" : "harness error", su.label(), profile,
        outcome == Outcome.FAIL ? mism : 0, outcome == Outcome.FAIL ? detail : commandEvidence(su.label(), r), seconds);
    return outcome == Outcome.FAIL ? verdict : attachHarnessUnits(verdict, su.label(), r);
  }

  enum Outcome { PASS, FAIL, HARNESS_ERROR }

  /** The source launcher must have exactly one empty directory, never the checkout or CLASSPATH. */
  static void checkLauncherClassPath() throws IOException {
    String cp = System.getProperty("java.class.path", "");
    if (cp.isEmpty() || cp.contains(java.io.File.pathSeparator)) throw new IOException("launcher class path must name one empty directory");
    Path dir = Path.of(cp);
    if (!dir.isAbsolute() || !Files.isDirectory(dir, java.nio.file.LinkOption.NOFOLLOW_LINKS)) throw new IOException("launcher class path must name one empty directory");
    try (Stream<Path> entries = Files.list(dir)) {
      if (entries.findAny().isPresent()) throw new IOException("launcher class path must name one empty directory");
    }
  }

  static void checkLaunch() throws IOException {
    checkLaunch(false);
  }

  static void checkLaunch(boolean testing) throws IOException {
    launchValues = Map.copyOf(System.getenv());
    validateLaunch(Path.of(System.getProperty("java.class.path")), Path.of(System.getProperty("user.dir")),
        java.lang.management.ManagementFactory.getRuntimeMXBean().getInputArguments(), launchValues, sourceDigest, !testing);
    if (!testing && (resultStore == null || toolchains == null)) throw new IOException("launch must resolve the result store and toolchains");
  }

  static void validateLaunch(Path cp, Path directory, List<String> vmArguments, Map<String, String> environment, String digest) throws IOException {
    validateLaunch(cp, directory, vmArguments, environment, digest, true);
  }

  static void validateLaunch(Path cp, Path directory, List<String> vmArguments, Map<String, String> environment, String digest, boolean requireDigest) throws IOException {
    if (!cp.equals(directory.resolve("cp")) || !vmArguments.equals(List.of("--add-modules=ALL-DEFAULT"))) {
      throw new IOException("mutation launch must use its private directory and the source launcher's arguments only");
    }
    if (!"/usr/local/bin:/usr/bin:/bin".equals(environment.get("PATH"))
        || environment.keySet().stream().anyMatch(n -> !n.equals("PATH") && !n.equals("LANG") && !n.startsWith("LC_"))) {
      throw new IOException("mutation launch environment must be E_L");
    }
    if (requireDigest && (digest == null || !digest.matches("[a-f0-9]{64}"))) throw new IOException("mutation launch must give its source digest");
  }

  static final Pattern CONFORMANCE_CLOSING = Pattern.compile("^(\\d+) operation\\(s\\) run, (\\d+) failed$");
  static final Pattern DIFF_CLOSING = Pattern.compile("^(\\d+) method\\(s\\) in (\\d+) unit\\(s\\): (\\d+) pass, (\\d+) fail, (\\d+) not modeled, (\\d+) error\\(s\\); \\d+ row\\(s\\), \\d+ mismatch\\(es\\); \\d+ memoized$");
  static final Pattern EVIDENCE_CLOSING = Pattern.compile("^evidence: (\\d+) method\\(s\\) judged, (\\d+) pass, (\\d+) pending, (\\d+) fail, milestone M\\d+, \\d+ differential result\\(s\\) read$");
  static final Pattern DIFF_ERROR_DETAIL = Pattern.compile("^(\\S+) \\(([^\\r\\n]+)\\): error: (.*)$");
  static final Pattern EVIDENCE_MORE = Pattern.compile("^(?:\\.\\.\\.|…) \\d+ more$");
  static final Pattern EVIDENCE_DIFF_ERROR = Pattern.compile("the differential: error(?!: L1: )");

  static boolean codeErrorsOnly(String out, long errors) {
    Set<String> methods = new TreeSet<>();
    for (String line : out.split("\\R")) {
      Matcher x = DIFF_ERROR_DETAIL.matcher(line);
      if (!x.matches()) continue;
      if (!x.group(3).startsWith("L1: ") || !methods.add(x.group(1) + " (" + x.group(2) + ")")) return false;
    }
    return methods.size() == errors;
  }

  /** EvidenceJudge/MonitorRun's printed harness forms; MC7 will replace this reader with typed counts. */
  static boolean evidenceHarnessFailure(String detail) {
    if (EVIDENCE_DIFF_ERROR.matcher(detail).find() || detail.contains("has no result for it")
        || detail.contains("unknown evidence kind") || detail.contains("no witness") || detail.contains("no monitor witness")
        || detail.contains("the witness (none)") || detail.contains("witness '")) return true;
    return detail.contains("witness") && Stream.of("could not run", "did not finish", "interrupted", "threw", "ran no activation", "did not run for it",
        "a fixture call did not complete through an observed return or exception handler").anyMatch(detail::contains);
  }

  static boolean evidenceFailuresComplete(String out, long failed) {
    Set<String> methods = new TreeSet<>();
    for (String line : out.split("\\R")) {
      if (EVIDENCE_MORE.matcher(line.strip()).matches()) return false;
      if (EVIDENCE_ERROR.matcher(line).find()) return false;
      Matcher x = EVIDENCE_FAIL.matcher(line);
      if (!x.find()) continue;
      if (!methods.add(line.substring(0, x.end())) || evidenceHarnessFailure(line.substring(x.end()))) return false;
    }
    return methods.size() == failed;
  }

  static boolean conformanceHasError(String out) {
    for (String line : out.split("\\R")) {
      if (!line.startsWith("mutation-result\t")) continue;
      String[] fields = line.split("\t", -1);
      if (fields.length != 7 || fields[6].equals("error")) return true;
    }
    return false;
  }

  /** MC7's interim reader on main: an exit alone is never a suite judgement (M5-mutdeep-f5). */
  static Outcome suiteOutcome(Suite su, Result r) {
    if (internalFailure(r.out()) != null) return Outcome.HARNESS_ERROR;
    if (r.captured()) {
      Closing close = closing(su.kind().equals("proofs") ? "build" : su.kind(), r);
      if (close == null) return Outcome.HARNESS_ERROR;
      return switch (close.judgement()) {
        case "pass", "built" -> Outcome.PASS;
        case "fail", "refused" -> Outcome.FAIL;
        default -> Outcome.HARNESS_ERROR;
      };
    }
    if (r.out().contains("L2: `lake ")) return Outcome.HARNESS_ERROR;
    if (su.kind().equals("proofs")) {
      return r.exit() == 0 ? Outcome.PASS : lakeRefused(r.exit(), r.out()) ? Outcome.FAIL : Outcome.HARNESS_ERROR;
    }
    if (r.exit() != 0 && r.exit() != 1) return Outcome.HARNESS_ERROR;
    Pattern closing = switch (su.kind()) {
      case "conformance" -> CONFORMANCE_CLOSING;
      case "diff" -> DIFF_CLOSING;
      case "evidence" -> EVIDENCE_CLOSING;
      default -> throw new IllegalArgumentException("not a suite: " + su.kind());
    };
    Outcome outcome = Outcome.HARNESS_ERROR;
    boolean found = false;
    for (String line : r.out().split("\\R")) {
      Matcher x = closing.matcher(line);
      if (!x.matches()) continue;
      if (found) return Outcome.HARNESS_ERROR;
      found = true;
      try {
        long n = Long.parseLong(x.group(1));
        long bad;
        if (su.kind().equals("conformance")) {
          bad = Long.parseLong(x.group(2));
          if (bad > n || conformanceHasError(r.out())) return Outcome.HARNESS_ERROR;
        } else if (su.kind().equals("diff")) {
          long p = Long.parseLong(x.group(3));
          long fail = Long.parseLong(x.group(4));
          long missing = Long.parseLong(x.group(5));
          long errors = Long.parseLong(x.group(6));
          if (Long.parseLong(x.group(2)) < 1 || p > n || fail > n - p || missing > n - p - fail || errors != n - p - fail - missing) return Outcome.HARNESS_ERROR;
          if (!codeErrorsOnly(r.out(), errors)) return Outcome.HARNESS_ERROR;
          bad = n - p;
        } else {
          long p = Long.parseLong(x.group(2));
          long pending = Long.parseLong(x.group(3));
          bad = Long.parseLong(x.group(4));
          if (p > n || pending > n - p || bad != n - p - pending) return Outcome.HARNESS_ERROR;
          if (!evidenceFailuresComplete(r.out(), bad)) return Outcome.HARNESS_ERROR;
        }
        if (n < 1) return Outcome.HARNESS_ERROR;
        outcome = r.exit() == 0 && bad == 0 ? Outcome.PASS : r.exit() == 1 && bad > 0 ? Outcome.FAIL : Outcome.HARNESS_ERROR;
      } catch (NumberFormatException e) {
        return Outcome.HARNESS_ERROR;
      }
    }
    return outcome;
  }

  /** Controls stop with exit 2 on every outcome except a validated pass, before a memo is written. */
  static Result controlResult(Suite su, Result r) {
    return suiteOutcome(su, r) == Outcome.PASS ? r : new Result(2, r.out());
  }

  static final Pattern FAILED_MODULE = Pattern.compile("^✖ \\[\\d+/\\d+\\] Building [A-Za-z_][A-Za-z0-9_]*(?:\\.[A-Za-z_][A-Za-z0-9_]*)*(?: \\([^\\r\\n]*\\))?\\s*$");
  static final Pattern POSITIONED_ERROR = Pattern.compile("^error: .+\\.lean:\\d+:\\d+:.*$");

  // Kept identical to LeanBuild.lakeRefused until M5-mutdeep-f2 routes these builds through the CLI.
  static boolean lakeRefused(int exit, String log) {
    if (exit != 1 || log.contains("exited with code")) return false;
    int failed = 0;
    boolean inFailed = false;
    boolean positioned = false;
    for (String line : log.split("\\R")) {
      if (line.startsWith("✖") || line.matches("^[✔⚠ℹ] \\[.*")) {
        if (inFailed && !positioned) return false;
        inFailed = line.startsWith("✖");
        positioned = false;
        if (inFailed) {
          if (!FAILED_MODULE.matcher(line).matches()) return false;
          failed++;
        }
      } else if (line.equals("Some required targets logged failures:")) {
        if (inFailed && !positioned) return false;
        inFailed = false;
      } else if (line.startsWith("error:")) {
        if (inFailed && POSITIONED_ERROR.matcher(line).matches()) positioned = true;
        else if (!line.equals("error: build failed")) return false;
      }
    }
    return failed > 0 && (!inFailed || positioned);
  }

  /** The kind of control a suite of an entry needs: the differential per profile, a java-patch's suite per component, the other suites per kind. */
  static String controlKind(Mutant m, Suite su) {
    return su.kind().equals("diff") || tvSuite(su) ? su.label() : su.kind();
  }

  /** What the CLI says a rewrite matched ({@code --rewrite-report}): {@code rewrite=<kind>:<name> places=<n> units=<n> changed=<n> skipped=<n>}. */
  record Matched(String rewrite, int places, int units, int changed, int skipped) {}

  static final Pattern MATCHED = Pattern.compile("^rewrite=(\\S+) places=(\\d+) units=(\\d+) changed=(\\d+) skipped=(\\d+)\\s*$");

  /** The report line, or {@code null} when it is not one. */
  static Matched matched(String text) {
    Matcher x = MATCHED.matcher(text.strip());
    return x.matches() ? new Matched(x.group(1), Integer.parseInt(x.group(2)), Integer.parseInt(x.group(3)), Integer.parseInt(x.group(4)), Integer.parseInt(x.group(5))) : null;
  }

  static final Pattern DIFF_SUMMARY = Pattern.compile("(\\d+) pass, (\\d+) fail, (\\d+) not modeled, (\\d+) error\\(s\\); (\\d+) row\\(s\\), (\\d+) mismatch\\(es\\)");

  /**
   * A rewrite entry (M2-T11): {@code achates diff} on a scratch copy of {@code lean/} and the checkout's build outputs, with the rewrite planted
   * between the lifter and the emitter ({@code --ir-rewrite}) or in the generated Lean ({@code --lean-rewrite}). The checkout is not written.
   */
  static Verdict oneRewrite(Mutant m, int jobs, long t0) throws Exception {
    return oneRewrite(m, jobs, t0, suitesOf(m));
  }

  static Verdict oneRewrite(Mutant m, int jobs, long t0, List<Suite> suites) throws Exception {
    Path dir = scratch.resolve("m").resolve(m.id()).resolve("root");
    copyLean(dir);
    String option = m.kind().equals("ir-rewrite") ? "--ir-rewrite" : "--lean-rewrite";
    Verdict last = null;
    List<Attempt> attempts = new ArrayList<>();
    for (Suite su : suites) {
      Path report = dir.resolve("rewrite-" + su.arg() + ".report");
      Files.deleteIfExists(report);
      Result r = diff(dir, su.arg(), jobs, mutantDiff(List.of(option, m.rewrite(), "--rewrite-report", report.toString())));
      attempts.add(attempt(su, su.arg(), r));
      Matched hit = Files.isRegularFile(report) ? matched(Files.readString(report)) : null;
      last = judge(m, su, r, hit, secs(t0)).withAttempts(attempts);
      if (!last.status().equals("survived")) {
        return last;
      }
    }
    return last;
  }

  /** The verdict on one run of a rewrite entry: {@code hit} is what the rewrite matched, {@code null} when the run never got to say. */
  static Verdict judge(Mutant m, Suite su, Result r, Matched hit, double seconds) {
    String op = "\u2014";
    if (hit == null || suiteOutcome(su, r) == Outcome.HARNESS_ERROR) {
      return attachHarnessUnits(new Verdict(m, op, "harness error", su.label(), su.arg(), 0, commandEvidence(su.label(), r), seconds), su.label(), r);
    }
    if (partError(r.out()) != null && !DIFF_SUMMARY.matcher(r.out()).find()) {
      return attachHarnessUnits(new Verdict(m, op, "harness error", su.label(), su.arg(), 0, commandEvidence(su.label(), r), seconds), su.label(), r);
    }
    String problem = suiteProblem(m, su, r.out());
    if (problem != null) return new Verdict(m, op, "harness error", su.label(), su.arg(), 0, problem, seconds);
    if (hit.places() == 0) {
      // nothing in any document of the suite has its pattern: not a catch, and the unmutated run must have passed
      return r.exit() == 0 ? new Verdict(m, op, "not applicable", su.label(), su.arg(), 0, "", seconds)
          : new Verdict(m, op, "harness error", su.label(), su.arg(), 0, "no place, and the run fails: " + tail(r.out), seconds);
    }
    Matcher x = DIFF_SUMMARY.matcher(r.out);
    int fail = 0;
    int errors = 0;
    int mismatches = 0;
    while (x.find()) {
      fail = Integer.parseInt(x.group(2));
      errors = Integer.parseInt(x.group(4));
      mismatches = Integer.parseInt(x.group(6));
    }
    if (r.exit() == 0) {
      return new Verdict(m, op, "survived", "", su.arg(), 0, "", seconds);
    }
    if (r.exit() == 1 && fail > 0) {
      return new Verdict(m, op, "caught", su.label(), su.arg(), mismatches, diffFailing(r.out), seconds);
    }
    // a package that does not build, or a document the emitter refuses, is a broken rewrite or a broken emitter, never a catch
    if (r.exit() == 1 && (errors > 0 || r.out.contains("lean-emit-failed")) && (r.out.contains("L1: `lake build`") || r.out.contains("lean-emit-failed"))) {
      return new Verdict(m, op, "does not compile", su.label(), su.arg(), 0, firstError(r.out), seconds);
    }
    return attachHarnessUnits(new Verdict(m, op, "harness error", su.label(), su.arg(), 0, commandEvidence(su.label(), r), seconds), su.label(), r);
  }

  /**
   * One control per suite kind (per profile for the differential), on the unmutated copy. Each must pass: a suite that fails there
   * proves nothing about the mutants. A control that passed is kept under the kind, the code and the tools ({@code stamp}, {@code null}: no memo):
   * a kind in {@code kinds} with a kept control is not run again, and one that is not in {@code needed} (no entry of it is to run) is not run at all.
   */
  static Controls control(Set<String> kinds, Set<String> needed, List<Mutant> mutants, String stamp) throws Exception {
    Path dir = scratch.resolve("control/root");
    boolean copied = true;
    List<ControlLine> said = new ArrayList<>();
    for (String kind : kinds) {
      Set<String> modules = new TreeSet<>();   // every module any entry names
      for (Mutant m : mutants) {
        suitesOf(m).stream().filter(su -> su.kind().equals("proofs")).forEach(su -> modules.add(su.arg()));
      }
      String key = stamp == null ? null : sha("RunCatalog control 2", kind, kind.equals("proofs") ? String.join(",", modules) : "", stamp);
      Path kept = key == null ? null : entryPath(memo, key);
      if (kept != null && Files.isRegularFile(kept)) {
        said.add(decodeControl(Files.readString(kept)));
        continue;
      }
      if (!needed.contains(kind)) {
        continue;
      }
      if (!copied) {
        copyLean(dir);
        copied = true;
      }
      resetControlStore();
      Result r;
      String text = null;
      switch (kind.startsWith("diff:") ? "diff" : kind.startsWith("review:") ? "review" : kind) {
        case "tvcheck:self-test", "tvcheck:models", "review" -> {
          // the unplanted check, built in the control's root as scripts/tv-check.sh builds it, then the suite the entries name, on that build (C2-T2b)
          Suite su = kind.startsWith("review:") ? new Suite("review", kind.substring("review:".length())) : new Suite("tvcheck", kind.substring("tvcheck:".length()));
          String problem = tvSuiteProblem(su);
          if (problem != null) throw new IOException("unmutated control: " + problem);
          tvBase();   // the control's own build, once: the check, its self-test module and the proof suite
          Result ran = tvSuiteRun(dir, su);
          r = tvOutcome(su, ran) == Outcome.PASS ? ran : new Result(2, ran.out());
          if (r.exit() == 0) text = "unmutated copy, " + (kind.startsWith("review:") ? "`bash tests/fixtures/review/" + su.arg() + "/run.sh" + (tier.equals("deep") ? " --deep" : "") + "`"
              : su.label().equals(TV_SELF) ? "`scripts/tv-check.sh --self-test`" : "`scripts/tv-check.sh` over each model of the proof suite") + ": pass";
        }
        case "evidence" -> {
          r = controlResult(new Suite("evidence", "all"), patchSuite(installedCli().resolve("bin/achates"), dir, new Suite("evidence", "all"), 0, false));
          if (r.exit() == 0) text = "unmutated copy, `achates evidence --all --profile " + tier + "`: pass, " + tail(r.out());
        }
        case "conformance" -> {
          String profile = tier.equals("deep") ? "deep" : "quick";
          r = controlResult(new Suite("conformance", "all"), conformance(dir, "all", profile, 0));
          if (r.exit == 0) {
            int rows = 0;
            for (String l : r.out.split("\n")) {
              Matcher x = ROW.matcher(l);
              if (x.matches()) {
                rows += Integer.parseInt(x.group(3));
              }
            }
            text = "unmutated copy, `--ops all --profile " + profile + "`: pass, " + rows + " rows, 0 mismatches";
          }
        }
        case "proofs" -> {
          r = new Result(0, "");
          for (String mod : modules) {
            r = controlResult(new Suite("proofs", mod), proofs(dir, mod));
            if (r.exit != 0) {
              break;
            }
          }
          if (r.exit == 0) {
            text = "unmutated copy, `lake build " + String.join(" ", modules) + "`: pass";
          }
        }
        default -> {
          String profile = kind.substring("diff:".length());
          r = controlResult(new Suite("diff", profile), diff(dir, profile, 0));
          if (r.exit == 0) {
            text = "unmutated copy, `achates diff --method all --profile " + profile + "`: pass, " + diffMismatches(r.out) + " mismatches, " + tail(r.out);
          }
        }
      }
      if (r.exit != 0) {
        System.err.println(r.out);
        System.err.println("the unmutated copy fails the " + kind + " suite: it proves nothing, stopping");
        throw new IOException("unmutated control failed: " + kind);
      }
      List<HitCount> counts = kind.equals("proofs") || kind.startsWith("tvcheck:") || kind.startsWith("review:") ? List.of() : hitCounts(kind.startsWith("diff:") ? "diff" : kind, r);
      ControlLine line = new ControlLine(kind, text, counts);
      said.add(line);
      publishControlStore();
      if (key != null) {
        put(memo, key, encodeControl(line));
      }
    }
    return new Controls(said);
  }

  /** {@code lake build <module>} in the copy; the module must be one of {@code AchatesProof}'s files. */
  static Result proofs(Path dir, String module) throws Exception {
    if (!module.matches("AchatesProof(\\.[A-Za-z0-9_]+)*") || !Files.isRegularFile(dir.resolve("lean").resolve(module.replace('.', '/') + ".lean"))) {
      return new Result(2, "no module " + module + " in lean/ (a `proofs:<module>` names a module of AchatesProof)");
    }
    return hiddenBuild(dir, List.of(module), 1800);
  }

  static Result hiddenBuild(Path dir, List<String> targets, int timeoutSeconds) throws Exception {
    List<String> cmd = buildCommand(installedCli().resolve("bin/achates").toString(), dir.toString(), targets);
    Result result = run(dir, cmd, commandEnvironment(ownerOf(dir)), timeoutSeconds, CommandProgress.LAKE);
    return closing("build", result) != null ? result : new Result(2, result.out(), result.stdout(), result.stderr(), true);
  }

  /**
   * {@code achates diff} over the fixtures and the seed set, rooted at a directory with the copy's {@code lean/} and the checkout's
   * other files linked in (the memo store is the scratch one, so a mutant's results never meet the checkout's).
   */
  static Result diff(Path dir, String profile, int jobs) throws Exception {
    return diff(dir, profile, jobs, List.of());
  }

  /** As above; {@code extra} are more options of {@code achates diff} (a planted rewrite and where it reports). */
  static Result diff(Path dir, String profile, int jobs, List<String> extra) throws Exception {
    List<String> cmd = diffCommand(installedCli().resolve("bin/achates").toString(), dir.toString(), sharedFixtures.toString(), profile, jobs, lowerFor(ownerOf(dir)), extra);
    Result out = run(dir, cmd, commandEnvironment(ownerOf(dir)), 3600, CommandProgress.SUITE);
    if (keep) {
      Files.writeString(dir.resolve("diff-" + profile + extra.stream().filter(x -> x.startsWith("--") && !x.equals("--rewrite-report") && !x.equals(STOP)).findFirst().map(x -> "-rewrite").orElse("") + ".out"), out.out());
    }
    return out;
  }

  /**
   * A mutant's differential ends at its first mismatch (a mutant is caught there; a mutant whose methods run to the timeout would otherwise
   * cost an hour). The control run of the unmutated copy does not have it: it runs every row.
   */
  static final String STOP = "--stop-at-first-mismatch";

  /** The options of a mutant's differential: {@code options} and the stop. */
  static List<String> mutantDiff(List<String> options) {
    List<String> all = new ArrayList<>(options);
    all.add(STOP);
    return all;
  }

  static final Pattern DIFF_TOTAL = Pattern.compile("(\\d+) mismatch\\(es\\)");
  static final Pattern DIFF_BAD = Pattern.compile("^(fail|error|not-modeled)\\s+\\d+\\s+\\d+\\s+\\d+\\s+\\d+\\s+\\d+\\s+(\\S+)");

  static int diffMismatches(String out) {
    Matcher x = DIFF_TOTAL.matcher(out);
    int n = 0;
    while (x.find()) {
      n = Integer.parseInt(x.group(1));
    }
    return n;
  }

  /** The first methods that did not pass. */
  static String diffFailing(String out) {
    List<String> ids = new ArrayList<>();
    for (String l : out.split("\n")) {
      Matcher x = DIFF_BAD.matcher(l);
      if (x.find() && ids.size() < 3 && !ids.contains(x.group(2))) {
        ids.add(x.group(2));
      }
    }
    return String.join(", ", ids);
  }

  static Result conformance(Path dir, String op, String profile, int jobs) throws Exception {
    List<String> cmd = conformanceCommand(installedCli().resolve("bin/achates").toString(), dir.toString(), cases.toString(), op, profile, jobs, lowerFor(ownerOf(dir)));
    return run(dir, cmd, commandEnvironment(ownerOf(dir)), 1800, CommandProgress.SUITE);
  }

  static int mismatches(String out) {
    int n = 0;
    for (String l : out.split("\n")) {
      Matcher x = ROW.matcher(l);
      if (x.matches()) {
        n += Integer.parseInt(x.group(4)) + Integer.parseInt(x.group(5));
      }
    }
    return n;
  }

  /** The operations that failed, when more than one operation ran. */
  static String failing(String out) {
    List<String> ops = new ArrayList<>();
    for (String l : out.split("\n")) {
      Matcher x = ROW.matcher(l);
      if (x.matches() && !x.group(2).equals("pass") && !x.group(2).equals("ok")) {
        ops.add(x.group(1));
      }
    }
    return String.join(",", ops);
  }

  static String firstError(String out) {
    for (String l : out.split("\n")) {
      if (l.contains("error:")) {
        return l.strip().replaceFirst("^.*?error: ", "");
      }
    }
    return tail(out);
  }

  /** The last {@code n} non-empty lines of {@code out}, joined by ` | `, each cut to 200 characters: what a failed build says when its last line is only `error: build failed`. */
  static String lastLines(String out, int n) {
    List<String> lines = out.strip().lines().filter(l -> !l.isBlank()).map(l -> l.length() > 200 ? l.substring(0, 197) + "..." : l.strip()).toList();
    return String.join(" | ", lines.subList(Math.max(0, lines.size() - n), lines.size()));
  }

  static String tail(String out) {
    String[] ls = out.strip().split("\n");
    return ls.length == 0 ? "" : ls[ls.length - 1].strip();
  }

  /** Diagnostics retain the classifier's evidence, including part errors before a closing line. */
  static String commandEvidence(String command, Result r) {
    HarnessErrors units = harnessErrors(command, r);
    if (units != null) return units.detail();
    String evidence = internalFailure(r.out()) != null ? internalFailure(r.out()) : r.out().lines().filter(line -> PART_ERROR.matcher(line).matches()
        || DIFF_ERROR_DETAIL.matcher(line).matches() || line.contains("L2: ")).findFirst().orElse(tail(r.out()));
    return command + ", exit " + r.exit() + ": " + (evidence.isBlank() ? "no output" : evidence);
  }

  record HarnessErrors(String detail, List<ErrorUnit> units) {
    HarnessErrors { units = List.copyOf(units); }
  }

  /** The failed run's own records, never a control's or the last human diagnostic. */
  static HarnessErrors harnessErrors(String command, Result r) {
    String kind = command.split(":", 2)[0];
    Closing close = r.captured() ? closing(kind, r) : null;
    if (close == null || !close.judgement().equals("error")) return null;
    List<String> units = r.stderr().lines().filter(line -> {
      String[] fields = line.split("\t", -1);
      return fields.length == 5 && fields[0].equals("mutation-unit") && fields[1].equals(kind);
    }).toList();
    List<ErrorUnit> errors = new ArrayList<>();
    for (String line : units) {
      String[] fields = line.split("\t", -1);
      if (!fields[3].equals("error")) continue;
      String name = unescape(fields[2]);
      String judged = kind.equals("evidence") ? r.stderr().lines().filter(candidate -> {
        String[] jf = candidate.split("\t", -1);
        return jf.length == 4 && jf[0].equals("mutation-judged")
            && name.equals(unescape(jf[1]) + "|" + unescape(jf[2]));
      }).findFirst().orElse("") : "";
      errors.add(new ErrorUnit(unescape(fields[1]), name, unescape(fields[3]), fields[4].isEmpty() ? List.of() : Stream.of(fields[4].split(",", -1)).map(RunCatalog::unescape).toList(), judged));
    }
    if (errors.isEmpty()) return null;
    String first = units.stream().filter(line -> line.split("\t", -1)[3].equals("error")).findFirst().orElseThrow();
    String detail = errors.size() + " of " + units.size() + " units in error; first: " + first;
    if (kind.equals("evidence")) {
      String judged = errors.getFirst().judged();
      if (!judged.isEmpty()) detail += "; " + judged;
    }
    return new HarnessErrors(detail, errors);
  }

  static String harnessUnits(String command, Result r) {
    HarnessErrors errors = harnessErrors(command, r);
    return errors == null ? null : errors.detail();
  }

  static Verdict attachHarnessUnits(Verdict verdict, String command, Result result) {
    HarnessErrors errors = harnessErrors(command, result);
    return errors == null ? verdict : verdict.withErrorUnits(errors.units());
  }

  static double secs(long t0) {
    return (System.nanoTime() - t0) / 1e9;
  }

  static void copyLean(Path dir) throws Exception {
    if (frozen == null) throw new IOException("a root requires the frozen inputs");
    frozenRoot(frozen, dir, forbiddenReferences);
  }

  static void addLower(List<String> command, Path owner) {
    String lower = lowerFor(owner);
    if (lower != null) command.addAll(List.of("--cache-below", lower));
  }

  static String lowerFor(Path owner) {
    return owner.equals(scratch.resolve("control")) || owner.startsWith(scratch.resolve("m")) ? resultStore.toString() : null;
  }

  static Path controlStore() { return scratch.resolve("control/store"); }

  /** Each control line gets an empty upper, so the hit reader can distinguish shared-store reads from computations. */
  static void resetControlStore() throws IOException {
    Path store = controlStore();
    if (Files.exists(store)) deleteTree(store);
    Files.createDirectories(store);
  }

  /** Publish a passing control's computed entries with MemoCache's first-writer-wins, atomic-file rule. */
  static void publishControlStore() throws IOException {
    Path upper = controlStore();
    if (!Files.isDirectory(upper)) return;
    try (Stream<Path> entries = Files.walk(upper)) {
      for (Path source : entries.filter(Files::isRegularFile).toList()) {
        Path target = resultStore.resolve(upper.relativize(source));
        Files.createDirectories(target.getParent());
        Path temporary = Files.createTempFile(target.getParent(), ".tmp-control-", ".part");
        try {
          Files.write(temporary, Files.readAllBytes(source));
          try {
            Files.createLink(target, temporary);
          } catch (java.nio.file.FileAlreadyExistsException exists) {
            // Another first writer already published the immutable entry.
          } catch (UnsupportedOperationException | IOException noLink) {
            if (!Files.exists(target)) try {
              Files.move(temporary, target, java.nio.file.StandardCopyOption.ATOMIC_MOVE);
            } catch (java.nio.file.AtomicMoveNotSupportedException unsupported) {
              throw new IOException("result store supports neither links nor atomic renames: " + resultStore, unsupported);
            } catch (java.nio.file.FileAlreadyExistsException exists) {
              // Another first writer won the race.
            }
          }
        } finally {
          Files.deleteIfExists(temporary);
        }
      }
    }
  }

  // Item 1: pure argument builders shared by the live run and its listing.
  static List<String> buildCommand(String cli, String dir, List<String> targets) {
    List<String> words = new ArrayList<>(List.of(cli, "mutation-tool", "--root", dir));
    words.addAll(targets);
    return words;
  }

  static List<String> fixtureBuildCommand(String cli, String dir, String out, boolean waiting) {
    return fixtureBuildCommand(cli, dir, out, waiting, List.of());
  }

  static List<String> fixtureBuildCommand(String cli, String dir, String out, boolean waiting, List<String> fixtures) {
    List<String> words = new ArrayList<>(List.of(cli, "fixtures", "build", "--root", dir, "--out", out));
    if (waiting) words.add("--with-waiting");
    words.addAll(fixtures);
    return words;
  }

  static void ownerOptions(List<String> words, int jobs, String lower) {
    if (jobs > 0) words.addAll(List.of("--jobs", Integer.toString(jobs)));
    if (lower != null) words.addAll(List.of("--cache-below", lower));
  }

  static List<String> conformanceCommand(String cli, String dir, String cases, String op, String profile, int jobs, String lower) {
    List<String> words = new ArrayList<>(List.of(cli, "conformance", "--root", dir, "--cases", cases, "--ops", op, "--profile", profile, "--mutation-rows"));
    ownerOptions(words, jobs, lower);
    return words;
  }

  static List<String> diffCommand(String cli, String dir, String built, String profile, int jobs, String lower, List<String> extra) {
    List<String> words = new ArrayList<>(List.of(cli, "diff", "--root", dir, "--built", built, "--method", "all", "--profile", profile, "--mutation-rows"));
    ownerOptions(words, jobs, lower);
    words.addAll(extra);
    return words;
  }

  static List<String> patchSuiteCommand(String cli, String dir, String built, Suite suite, int jobs, boolean stop, String profile, String lower) {
    return patchSuiteCommand(cli, dir, built, suite, jobs, stop, profile, lower, List.of());
  }

  static List<String> patchSuiteCommand(String cli, String dir, String built, Suite suite, int jobs, boolean stop, String profile, String lower, List<String> extra) {
    List<String> words = new ArrayList<>(List.of(cli));
    if (suite.kind().equals("diff")) words.addAll(List.of("diff", "--method", "all", "--profile", suite.arg(), "--mutation-rows"));
    else if (suite.kind().equals("evidence")) words.addAll(List.of("evidence", "--all", "--profile", profile, "--show", Integer.toString(Integer.MAX_VALUE), "--mutation-rows"));
    else throw new IllegalArgumentException("no patch suite " + suite);
    words.addAll(List.of("--root", dir, "--built", built));
    ownerOptions(words, jobs, lower);
    if (stop && suite.kind().equals("diff")) words.add(STOP);
    words.addAll(extra);
    return words;
  }

  static List<String> dumpCommand(String cli, String dir, String built, String out, boolean waiting, String lower) {
    return dumpCommand(cli, dir, built, out, waiting, lower, List.of());
  }

  static List<String> dumpCommand(String cli, String dir, String built, String out, boolean waiting, String lower, List<String> extra) {
    List<String> words = new ArrayList<>(List.of(cli, "fixtures", "dump", "--root", dir, "--built", built, "--out", out));
    if (lower != null) words.addAll(List.of("--cache-below", lower));
    if (waiting) words.add("--with-waiting");
    words.addAll(extra);
    return words;
  }

  record ListedCommand(String role, String id, String suite, List<String> words, List<String> plantOptions) {
    ListedCommand { words = List.copyOf(words); plantOptions = List.copyOf(plantOptions); }
    String serialize() {
      return "{\"role\":" + json(role) + ",\"id\":" + json(id) + ",\"suite\":" + json(suite)
          + ",\"environment\":\"E_D\",\"words\":" + jsonWords(words) + ",\"plant_options\":" + jsonWords(plantOptions) + "}";
    }
  }

  static String jsonWords(List<String> words) {
    return "[" + words.stream().map(RunCatalog::json).collect(java.util.stream.Collectors.joining(",")) + "]";
  }

  static ListedCommand listed(String role, String id, String suite, List<String> words) {
    return new ListedCommand(role, id, suite, words, List.of());
  }

  /** All possible suite commands of a cold, successful path; a catch can end an entry early. Starts nothing. */
  static int suiteJobs() { return 1; }

  static List<ListedCommand> listedRunCommands(List<Mutant> mutants) { return listedCommands(mutants, suiteJobs()); }

  static List<ListedCommand> listedCommands(List<Mutant> mutants, int jobs) {
    List<ListedCommand> lines = new ArrayList<>();
    Set<String> controls = new TreeSet<>(), modules = new TreeSet<>(), components = new TreeSet<>();
    Map<String, Set<String>> standins = new LinkedHashMap<>();
    for (Mutant mutant : mutants) {
      if (mutant.isLeanPatch()) continue;   // listed by tvListing: no CLI suite, no result store
      if (mutant.isPatch()) components.add(mutant.component());
      for (Suite suite : suitesOf(mutant)) {
        controls.add(controlKind(mutant, suite));
        if (suite.kind().equals("proofs")) modules.add(suite.arg());
        else standins.computeIfAbsent(mutant.isPatch() ? "java-patch" : "runtime-rewrite", ignored -> new TreeSet<>()).add(suite.kind());
      }
    }
    if (controls.stream().anyMatch(c -> c.startsWith("diff:") || c.equals("evidence"))) {
      lines.add(listed("shared", "", "fixtures build", fixtureBuildCommand("<cli>", "<root>", "<built>", withWaiting)));
    }
    for (String kind : controls) {
      switch (kind.startsWith("diff:") ? "diff" : kind) {
        case "conformance" -> lines.add(listed("control", "", kind, conformanceCommand("<cli>", "<root>", "<cases>", "all", tier.equals("deep") ? "deep" : "quick", 0, null)));
        case "diff" -> lines.add(listed("control", "", kind, diffCommand("<cli>", "<root>", "<built>", kind.substring(5), 0, null, List.of())));
        case "evidence" -> lines.add(listed("control", "", kind, patchSuiteCommand("<cli>", "<root>", "<built>", new Suite("evidence", "all"), 0, false, tier, null)));
        case "proofs" -> { for (String module : modules) lines.add(listed("control", "", "proofs", buildCommand("<cli>", "<root>", List.of(module)))); }
        default -> throw new IllegalArgumentException("no control listing for " + kind);
      }
    }
    if (!components.isEmpty()) {
      lines.add(listed("shared", "", "fixtures dump", dumpCommand("<cli>", "<root>", "<built>", "<out>", withWaiting, null)));
      for (String component : PATCH_COMPONENTS) if (components.contains(component)) {
        lines.add(listed("mc2-dump", component, "fixtures dump", dumpCommand("<cli>", "<root>", "<built>", "<out>", withWaiting, null)));
      }
    }
    Set<String> smokeControls = new HashSet<>();
    for (var standin : standins.entrySet()) for (String kind : standin.getValue()) {
      if (smokeControls.add(kind)) lines.add(listed("mc2-control", "", kind, smokeCommand(kind)));
      lines.add(listed("mc2", standin.getKey(), kind, smokeCommand(kind)));
    }
    for (Mutant mutant : mutants) {
      if (mutant.isLeanPatch()) continue;
      if (mutant.isPatch()) lines.add(listed("mutant", mutant.id(), "fixtures dump", dumpCommand("<cli>", "<root>", "<built>", "<out>", withWaiting, "<below>")));
      for (Suite suite : suitesOf(mutant)) {
        if (mutant.isPatch()) {
          lines.add(listed("mutant", mutant.id(), suite.kind(), patchSuiteCommand("<cli>", "<root>", "<built>", suite, jobs, true, tier, "<below>")));
        } else if (suite.kind().equals("conformance")) {
          for (String profile : conformanceProfiles()) lines.add(listed("mutant", mutant.id(), suite.kind(), conformanceCommand("<cli>", "<root>", "<cases>", suite.arg(), profile, jobs, "<below>")));
        } else if (suite.kind().equals("proofs")) {
          lines.add(listed("mutant", mutant.id(), suite.kind(), buildCommand("<cli>", "<root>", List.of(suite.arg()))));
        } else if (suite.kind().equals("diff")) {
          List<String> plant = mutant.isRewrite() ? List.of(mutant.kind().equals("ir-rewrite") ? "--ir-rewrite" : "--lean-rewrite", mutant.rewrite(), "--rewrite-report", "<report>") : List.of();
          lines.add(new ListedCommand("mutant", mutant.id(), suite.kind(), diffCommand("<cli>", "<root>", "<built>", suite.arg(), jobs, "<below>", mutantDiff(plant)), plant));
        } else throw new IllegalArgumentException("no mutant listing for " + suite);
      }
    }
    List<Mutant> tv = mutants.stream().filter(Mutant::isLeanPatch).toList();
    if (!tv.isEmpty()) lines.addAll(tvListing(tv));
    return List.copyOf(lines);
  }

  static List<String> smokeCommand(String kind) {
    return switch (kind) {
      case "conformance" -> conformanceCommand("<cli>", "<root>", "<cases>", "all", "smoke", 0, null);
      case "diff", "evidence" -> patchSuiteCommand("<cli>", "<root>", "<built>", new Suite(kind, "smoke"), 0, false, "smoke", null);
      default -> throw new IllegalArgumentException("no smoke listing for " + kind);
    };
  }

  static Set<String> listedControlKinds(List<Mutant> all, String targets, String only) {
    return listedCommands(select(all, targets, only), 1).stream().filter(c -> c.role().equals("control") && !c.suite().equals("proofs"))
        .map(ListedCommand::suite).collect(java.util.stream.Collectors.toCollection(TreeSet::new));
  }

  // Item 2. Consume word vectors, never rendered shell commands. K0 supplies the gate vectors.
  static final Set<String> LINE_FLAGS = Set.of("--mutation-rows", "--stop-at-first-mismatch");
  static final Set<String> LINE_VALUES = Set.of("--root", "--built", "--cases", "--cache", "--cache-below", "--jobs", "--show",
      "--ir-rewrite", "--lean-rewrite", "--rewrite-report");

  static List<String> lineWithout(List<String> words, Set<String> flags, Set<String> values) throws IOException {
    List<String> rest = new ArrayList<>();
    for (int i = 0; i < words.size(); i++) {
      String word = words.get(i);
      if (flags.contains(word)) continue;
      if (values.contains(word)) {
        if (++i == words.size() || words.get(i).startsWith("--")) throw new IOException("option has no value: " + word);
      } else rest.add(word);
    }
    return List.copyOf(rest);
  }

  /** Only the amendment's exact nonkeeping forms are excluded; near forms go through the closed check. */
  static String nonkeepingLine(List<String> words) {
    if (words.equals(fixtureBuildCommand("<cli>", "<root>", "<built>", false))
        || words.equals(fixtureBuildCommand("<cli>", "<root>", "<built>", true))) return "fixture build";
    for (boolean waiting : List.of(false, true)) for (String below : new String[] {null, "<below>"}) {
      if (words.equals(dumpCommand("<cli>", "<root>", "<built>", "<out>", waiting, below))) return "dump";
    }
    if (words.size() >= 5 && words.subList(0, 4).equals(List.of("<cli>", "mutation-tool", "--root", "<root>"))
        && words.subList(4, words.size()).stream().allMatch(w -> !w.isEmpty() && !w.startsWith("--"))) return "proof build";
    return null;
  }

  static boolean controlLineMatches(List<String> words, List<List<String>> gate) throws IOException {
    if (words.size() < 2 || !words.getFirst().equals("<cli>")) return false;
    if (nonkeepingLine(words) != null) return true;
    List<String> rest = lineWithout(words.subList(1, words.size()), LINE_FLAGS, LINE_VALUES);
    if (rest.isEmpty()) return false;
    List<String> fixed = lineWithout(rest, Set.of(), Set.of("--ops", "--profile"));
    for (List<String> candidate : gate) {
      if (candidate.isEmpty() || !candidate.getFirst().equals(rest.getFirst())) continue;
      if (!fixed.equals(lineWithout(candidate, Set.of(), Set.of("--ops", "--profile")))) continue;
      if (rest.stream().filter(w -> w.startsWith("--")).allMatch(w -> w.equals("--ops") || w.equals("--profile") || candidate.contains(w))) return true;
    }
    return false;
  }

  static Map<String, Integer> controlLines(List<ListedCommand> lines, List<List<String>> gate, List<String> failed) throws IOException {
    if (gate.isEmpty()) throw new IOException("gate command listing is empty");
    Map<String, Integer> omitted = new TreeMap<>();
    for (ListedCommand line : lines) {
      if (line.role().equals("tvcheck")) continue;   // C2-T2b: the validation check's rows start no `achates` suite and read no result store; item 2 has nothing to match
      String form = nonkeepingLine(line.words());
      if (form != null) omitted.merge(form, 1, Integer::sum);
      else check(failed, "item 2 " + line.role() + "/" + line.id() + " " + jsonWords(line.words()), controlLineMatches(line.words(), gate));
    }
    return Map.copyOf(omitted);
  }

  static void commandListingChecks(List<String> failed) throws IOException {
    String savedTier = tier;
    Set<String> savedOps = new TreeSet<>(caseOps);
    try {
      try (var entries = Files.list(root.resolve("conformance/cases"))) {
        entries.map(p -> p.getFileName().toString()).filter(n -> n.endsWith(".case"))
            .forEach(n -> caseOps.add(n.substring(0, n.length() - 5)));
      }
      List<Mutant> all = parse(Files.readString(root.resolve("mutation/catalog.toml")));
      tier = "deep";
      check(failed, "P28 deep acceptance has every keeping control kind", listedControlKinds(all, "all", null)
          .equals(listedControlKinds(all, "runtime,structure,lift", "rt-ishl-mask6,ir-swap-arms,lift-icmp-operands-swapped")));
      tier = "quick";
      Set<String> quick = new TreeSet<>();
      quick.addAll(listedControlKinds(all, "runtime", "rt-ishl-mask6,rt-ishl-nomask,rt-ishl-mask4"));
      quick.addAll(listedControlKinds(all, "structure,own", "ir-break-outer,own-off-alias-store-params-borrowed"));
      quick.addAll(listedControlKinds(all, "lift", "lift-icmp-operands-swapped,lift-iushr-as-ishr"));
      check(failed, "P28 quick acceptance has every keeping control kind", quick.equals(listedControlKinds(all, "all", null)));
      var proof = listedCommands(select(all, "runtime", "rt-exn-arith-chain"), 1);
      check(failed, "the proof-only selection lists its actual hidden build", proof.size() == 2 && proof.stream().allMatch(c -> c.words().equals(buildCommand("<cli>", "<root>", List.of("AchatesProof.Runtime")))));
      check(failed, "the rewrite listing marks its plant words", listedCommands(select(all, "structure", "ir-break-outer"), 2).stream()
          .filter(c -> c.role().equals("mutant")).allMatch(c -> c.plantOptions().equals(List.of("--ir-rewrite", "break-outer", "--rewrite-report", "<report>"))));
      // P27/P47's word-vector cases. The production check takes K0's live listing, not these examples. The examples list a fixed copy of
      // the catalog (M12-F2b), so that an entry added to the live one moves none of the counts below.
      List<List<String>> examples = gateSuiteDeclaration(root.resolve("mutation/gate-suite-lines.tsv"));
      List<Mutant> fixed = parse(Files.readString(root.resolve("mutation/self-test-catalog.toml")));
      for (String profile : List.of("quick", "deep")) {
        tier = profile;
        Map<String, Integer> counts = controlLines(listedCommands(select(fixed, "all", null), 2), examples, failed);
        System.err.println("mutation-control-lines\t" + profile + "\t" + new TreeMap<>(counts));
        check(failed, "item 2 examples count each exact excluded form at " + profile,
            counts.equals(Map.of("fixture build", 1, "dump", 122, "proof build", 8)));
        List<Mutant> fixedTv = select(fixed, TVCHECK, null);
        check(failed, "the self-test catalog holds three entries of the kind lean-patch, and their rows, the role tvcheck, are the same at " + profile,
            fixedTv.size() == 3 && fixedTv.stream().allMatch(Mutant::isLeanPatch) && listedCommands(fixedTv, 2).stream().allMatch(c -> c.role().equals("tvcheck"))
                && listedCommands(fixedTv, 2).stream().filter(c -> c.id().isEmpty() && c.suite().startsWith("review:")).count() == 2
                && listedCommands(select(fixed, "all", null), 2).stream().filter(c -> c.role().equals("tvcheck")).count() == listedCommands(fixedTv, 2).size());
      }
      List<String> conform = conformanceCommand("<cli>", "<root>", "<cases>", "ishl", "smoke", 2, "<below>");
      for (String near : List.of("--profile=smoke", "--ops=ishl", "--jobs=2", "--profiles", "--methods")) {
        List<String> planted = new ArrayList<>(conform); planted.add(near);
        check(failed, "item 2 refuses the whole option word " + near, !controlLineMatches(planted, examples));
      }
      for (List<String> planted : List.of(
          List.of("<cli>", "mutation-tool", "--root", "<root>", "--check", "AchatesProof.Runtime"),
          List.of("<cli>", "mutation-tool", "--root", "<root>", "AchatesProof.Runtime", "--x", "1"),
          List.of("<cli>", "mutation-tool", "AchatesProof.Runtime"),
          List.of("<cli>", "fixtures", "dump", "--root", "<root>", "--built", "<built>", "--out", "<out>", "--profile", "deep"),
          dumpCommand("<cli>", "<root>", "<built>", "<out>", false, "/x"),
          List.of("<cli>", "fixtures", "build", "--root", "<root>", "--out", "<built>", "--jobs", "2"),
          List.of("<cli>", "fixtures", "golden", "--root", "<root>"), List.of("<cli>", "near-miss", "--seed", "1"))) {
        check(failed, "item 2 refuses a nonkeeping near form " + jsonWords(planted), !controlLineMatches(planted, examples));
      }
      check(failed, "item 2 stops on an empty gate listing", throwsIOException(() -> controlLines(List.of(), List.of(), failed)));
      check(failed, "item 2 stops on a missing option value", throwsIOException(() -> controlLineMatches(List.of("<cli>", "diff", "--root"), examples)));
    } finally { tier = savedTier; caseOps.clear(); caseOps.addAll(savedOps); }
  }

  static List<List<String>> gateSuiteDeclaration(Path file) throws IOException {
    List<List<String>> lines = new ArrayList<>();
    for (String line : Files.readAllLines(file)) {
      if (line.isBlank() || line.startsWith("#")) continue;
      List<String> words = List.of(line.split("\t", -1));
      if (!Set.of("conformance", "diff", "evidence").contains(words.getFirst()) || words.contains("")) throw new IOException("bad gate suite declaration: " + line);
      if (lines.contains(words)) throw new IOException("duplicate gate suite declaration: " + line);
      lines.add(words);
    }
    if (lines.isEmpty()) throw new IOException("empty gate suite declaration");
    return List.copyOf(lines);
  }

  /** Item 7's check inputs are a fresh, read-only MC5 snapshot; no check reads a checkout source. */
  static void structuralChecks(List<String> failed) throws Exception {
    Path directory = Files.createTempDirectory("catalog-structure-");
    try {
      List<String> units = List.of("RunCatalog", "ClassFiles", "References", "ControlCheck", "KeyCode", "ChangedPaths", "ShapeCode", "KeepCode", "StoreWalk", "NativeDomain",
          "NativeTrace", "TraceRecord", "TraceKinds");
      List<String> sources = new ArrayList<>();
      units.forEach(unit -> sources.add("mutation/" + unit + ".java"));
      sources.addAll(List.of("mutation/nests.txt",
          "mutation/brackets.tsv", "mutation/reflective-sites.tsv", "mutation/gate-suite-lines.tsv", "mutation/catalog.toml", "mutation/self-test-catalog.toml"));
      try (var files = Files.list(root.resolve("conformance/cases"))) {
        files.filter(p -> p.getFileName().toString().endsWith(".case")).sorted().forEach(p -> sources.add("conformance/cases/" + p.getFileName()));
      }
      FrozenInput input = freezeInputs(root, Path.of("frontend/cli/build/install/achates"), sources, directory.resolve("shared"));
      Path own = directory.resolve("owner"); makeOwnerDirectories(own);
      Path traces = Files.createDirectory(directory.resolve("traces"));
      Path jdk = Path.of(System.getProperty("java.home"));
      Map<String, String> environment = environmentForOwner(own, own.resolve("store"), jdk, jdk, localEnvironment());
      Path cp = Files.createDirectory(directory.resolve("checks")), empty = Files.createDirectory(directory.resolve("empty"));
      var compiler = ToolProvider.getSystemJavaCompiler();
      if (compiler == null) throw new IOException("no system compiler for structural checks");
      ByteArrayOutputStream output = new ByteArrayOutputStream();
      List<String> compilerArgs = new ArrayList<>(List.of("--release", "21", "--enable-preview", "--class-path", empty.toString(), "--source-path", empty.toString(), "-d", cp.toString()));
      units.forEach(unit -> compilerArgs.add(input.tree().resolve("mutation/" + unit + ".java").toString()));
      int compiled = compiler.run(null, output, output, compilerArgs.toArray(String[]::new));
      if (compiled != 0) throw new IOException("structural checks do not compile: " + output.toString(StandardCharsets.UTF_8));
      List<Path> jars;
      try (var files = Files.list(input.cli().resolve("lib"))) { jars = files.filter(p -> p.toString().endsWith(".jar")).sorted().toList(); }
      Path cli = jars.stream().filter(p -> p.getFileName().toString().matches("cli-[^/]*\\.jar")).findFirst().orElseThrow(() -> new IOException("no CLI jar"));
      String declared = String.join(",", Files.readAllLines(input.tree().resolve("mutation/nests.txt")));
      traceContext = new TraceContext(root, directory, traces, resultStore == null ? root.resolve(".achates-cache") : resultStore, input.cli().resolve("lib"),
          Set.of(input.tree().resolve("mutation/nests.txt"), input.tree().resolve("mutation/brackets.tsv"), input.tree().resolve("mutation/catalog.toml"),
              input.tree().resolve("mutation/gate-suite-lines.tsv"), input.tree().resolve("mutation/self-test-catalog.toml")));
      var reader = structuralCommand(own, environment, cp, "ClassFiles", List.of(cli.toString(), declared));
      check(failed, "item 6 reader returns its declared set", reader.exit() == 0 && reader.stdout().strip().equals("nests: " + declared.replace(',', ' ')));
      List<String> args = new ArrayList<>(List.of("check", cli.toString(), input.tree().resolve("mutation/nests.txt").toString(),
          input.tree().resolve("mutation/brackets.tsv").toString()));
      jars.forEach(p -> args.add(p.toString()));
      Result listing = structuralCommand(own, environment, cp, "References", args);
      check(failed, "item 7 flag/type and bracketed-call listings", listing.exit() == 0 && listing.stdout().contains("counts: ") && !listing.stdout().contains("refused"));
      args.set(0, "reflective");
      Result reflection = structuralCommand(own, environment, cp, "References", args);
      check(failed, "item 7 reflective call sites are the declared sites", reflection.exit() == 0
          && reflection.stdout().equals(Files.readString(input.tree().resolve("mutation/reflective-sites.tsv"))));
      List<List<String>> gate = gateSuiteDeclaration(input.tree().resolve("mutation/gate-suite-lines.tsv"));
      // The declaration's tie to all live routes is K0's; no source parsing is introduced here.
      check(failed, "item 2 gate declaration has the keeping suites", gate.stream().map(List::getFirst).collect(java.util.stream.Collectors.toSet()).equals(Set.of("conformance", "diff", "evidence")));
      Result controls = structuralCommand(own, environment, cp, "ControlCheck", List.of(input.tree().toString()));
      check(failed, "item 2 frozen control-line check uses the same builders", checkStatus(controls.exit()) == CheckStatus.PASS
          && controls.stdout().strip().equals("control check: 0 failures"));
      crashChecks(failed, own, environment, cp);
    } finally { traceContext = null; deleteTree(directory); }
  }

  record TraceContext(Path checkout, Path scratch, Path traces, Path shared, Path install, Set<Path> declared) {}
  static TraceContext traceContext;

  static List<String> structuralCheckCommand(Path cp, String main, List<String> arguments) {
    List<String> command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString()));
    if (Set.of("NativeDomain", "NativeTrace", "TraceKinds").contains(main)) command.addAll(List.of("--enable-preview", "--enable-native-access=ALL-UNNAMED"));
    // Like the tracer and judge, checks must not scan other JVMs' transient perf files.
    command.add("-XX:-UsePerfData");
    command.addAll(List.of("--class-path", cp.toString(), main));
    command.addAll(arguments);
    return List.copyOf(command);
  }

  /** C8: one starter, exact working directory/environment and one table-C row per check. */
  static Result structuralCommand(Path owner, Map<String, String> environment, Path cp, String main, List<String> arguments) throws Exception {
    List<String> command = structuralCheckCommand(cp, main, arguments);
    long start = System.nanoTime();
    CommandRow leaf = commandRow(command);
    if (traceContext == null) throw new IOException("check's trace context missing");
    Path record = traceContext.traces().resolve("trace-" + java.util.UUID.randomUUID() + ".tsv");
    List<String> traced = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--enable-preview",
        "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData", "--class-path", cp.toString(), "NativeTrace", "--record", record.toString(), "--"));
    traced.addAll(command);
    Result result = run(owner, traced, environment, 60);
    if (result.exit() != 0) System.err.print(result.out());
    System.err.printf("mutation-check\t%s\t%s\t%d\t%.3f%n", "NativeTrace/" + main, CommandRow.CHECK_TRACE, result.exit(), (System.nanoTime() - start) / 1e9);
    List<String> kinds = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--enable-preview",
        "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData", "--class-path", cp.toString(), "TraceKinds", "--record", record.toString(),
        "--co", traceContext.checkout().toString(), "--scratch", traceContext.scratch().toString(), "--traces", traceContext.traces().toString(), "--shared", traceContext.shared().toString(),
        "--jdk", System.getProperty("java.home"), "--b", traceContext.install().toString(), "--own", cp.toString(),
        "--allowed", traceAllowed(main, result.exit()), "--reader",
        result.exit() != 0 ? "any" : Set.of("ClassFiles", "References", "KeyCode", "KeepCode").contains(main) ? "present" : "absent"));
    for (Path declared : traceContext.declared()) kinds.addAll(List.of("--declared", declared.toString()));
    Result judged = run(owner, kinds, environment, 60);
    System.err.printf("mutation-check\t%s\t%s\t%d\t%.3f%n", "TraceKinds/" + main, CommandRow.CHECK_TRACE_KINDS, judged.exit(), (System.nanoTime() - start) / 1e9);
    System.err.print(judged.out());
    if (judged.exit() != 0) throw new IOException("check's trace differs from its table: " + main + ": " + judged.out());
    System.err.printf("mutation-check\t%s\t%s\t%d\t%.3f%n", main, leaf, result.exit(), (System.nanoTime() - start) / 1e9);
    return result;
  }

  /** The table is per check; a new input kind never inherits another check's permission. */
  static String traceAllowed(String main, int exit) throws IOException {
    String inputs = switch (main) {
      case "ClassFiles" -> "B-jars";
      case "References" -> "B-jars,declared";
      case "ControlCheck", "ChangedPaths" -> "declared";
      case "KeyCode", "ShapeCode", "KeepCode" -> "A-jars,B-jars,declared";
      case "StoreWalk" -> "store,scratch,declared";
      case "NativeDomain", "NativeTrace", "TraceKinds" -> "scratch,tmp";
      default -> throw new IOException("no trace table row for " + main);
    };
    return "own-code,directories,jdk,system," + inputs + (exit != 0 && !List.of(inputs.split(",")).contains("scratch") ? ",scratch" : "");
  }

  enum CheckStatus { PASS, RED, STOP }
  static CheckStatus checkStatus(int exit) { return exit == 0 ? CheckStatus.PASS : exit == 1 ? CheckStatus.RED : CheckStatus.STOP; }

  /** E1: every built check is exercised against a missing input, with every walker mode represented. */
  static void crashChecks(List<String> failed, Path owner, Map<String,String> environment, Path cp) throws Exception {
    Path missing = owner.resolve("missing-input");
    String absent = missing.toString();
    Map<String,List<String>> rows = new LinkedHashMap<>();
    rows.put("ClassFiles", List.of(absent,"ExtractionMemo"));
    rows.put("ControlCheck", List.of(absent));
    rows.put("KeyCode", List.of(absent,absent,absent));
    rows.put("ChangedPaths", List.of(absent,absent,absent));
    rows.put("ShapeCode", List.of(absent,absent,absent));
    rows.put("KeepCode", List.of(absent,absent,absent));
    rows.put("NativeDomain", List.of("--scratch",absent,"--store",absent,"--","/usr/bin/true"));
    rows.put("NativeTrace", List.of("--record",missing.resolve("record").toString(),"--","/usr/bin/true"));
    rows.put("TraceKinds", List.of("--record",absent,"--co",owner.toString(),"--scratch",owner.toString(),"--traces",absent,"--shared",absent,
        "--jdk",System.getProperty("java.home"),"--allowed","system","--reader","any"));
    for (var row : rows.entrySet()) {
      Result result = structuralCommand(owner,environment,cp,row.getKey(),row.getValue());
      check(failed,"E1 missing input stops " + row.getKey(),result.exit() == 2 && result.out().contains("STOP:"));
    }
    for (String kind : List.of("check","reflective")) {
      Result result = structuralCommand(owner,environment,cp,"References",List.of(kind,absent,absent,absent,absent));
      check(failed,"E1 missing input stops References/" + kind,result.exit() == 2 && result.out().contains("STOP:"));
    }
    for (String kind : List.of("list","empty","gate-memo","same","same-times","layout")) {
      Result result = structuralCommand(owner,environment,cp,"StoreWalk",List.of(kind,absent,absent));
      check(failed,"E1 missing input stops walker/" + kind,result.exit() == 2 && result.out().contains("STOP:"));
    }
    check(failed,"E1 only 0 passes",checkStatus(0) == CheckStatus.PASS && checkStatus(1) == CheckStatus.RED && checkStatus(2) == CheckStatus.STOP);
    for (int exit : List.of(-1,124,126,127,128,137,143,255)) check(failed,"E1 other exit stops " + exit,checkStatus(exit) == CheckStatus.STOP);
  }

  static Result buildFixtures() throws Exception {
    return buildFixtures(List.of());
  }

  static Result buildFixtures(List<String> fixtures) throws Exception {
    List<String> command = fixtureBuildCommand(installedCli().resolve("bin/achates").toString(), scratch.resolve("control/root").toString(), sharedFixtures.toString(), withWaiting, fixtures);
    Result result = run(scratch.resolve("control/root"), command, commandEnvironment(scratch.resolve("control")), 1800);
    if (result.exit() == 0) { requireRegularTree(sharedFixtures); readOnly(sharedFixtures); }
    return result;
  }

  // ---- java-patch (M3-T18; decision "M3-mutkinds"; docs/notes/mutation.md, "Java patches")

  static String patchPrefix(String component) {
    return component.equals(TVCHECK) ? TV_SOURCE : "frontend/" + component + "/src/main/java/";
  }

  /** The suffix of the files a patch for {@code component} may change: {@code .lean} for the validation check, else {@code .java}. */
  static String patchSuffix(String component) {
    return component.equals(TVCHECK) ? ".lean" : ".java";
  }

  /** {@code mutation/patches/<id>.patch} under {@code dir}. */
  static Path patchPath(Path dir, String id) {
    return dir.resolve("mutation/patches").resolve(id + ".patch");
  }

  /**
   * The patch of an entry under {@code dir}: {@code mutation/patches/<id>.patch} for a {@code java-patch}, {@code mutation/patches/tvcheck/<id>.patch} for a {@code lean-patch}. The
   * validation check's patches are in a directory of their own so that review/M3-T18's reading of the top level ("a patch with no java-patch entry") keeps reading the Java patches alone.
   */
  static Path patchPath(Path dir, Mutant m) {
    return m.isLeanPatch() ? dir.resolve(TV_PATCHES).resolve(m.id() + ".patch") : patchPath(dir, m.id());
  }

  static final Pattern PATCH_HEADER = Pattern.compile("^diff --git a/(\\S+) b/(\\S+)$");

  /**
   * What is wrong with a patch for {@code component}, as a list of reasons (empty when it is a patch the runner takes): a {@code git diff} that touches
   * existing {@code .java} files of {@code frontend/<component>/src/main/java} and adds, removes, renames or re-modes none. A hunk line starts with a space,
   * {@code +}, {@code -} or a backslash, so a line that starts with a word is a header.
   */
  static List<String> patchProblems(String component, String patch) {
    List<String> out = new ArrayList<>();
    String prefix = patchPrefix(component);
    int files = 0;
    for (String l : patch.split("\n", -1)) {
      if (l.startsWith("diff --git ")) {
        files++;
        Matcher x = PATCH_HEADER.matcher(l);
        if (!x.matches()) {
          out.add("a `diff --git` header the runner does not read");
        } else if (!x.group(1).equals(x.group(2))) {
          out.add("renames " + x.group(1));
        } else if (!x.group(1).startsWith(prefix) || !x.group(1).endsWith(patchSuffix(component)) || x.group(1).contains("..")) {
          out.add("touches " + x.group(1) + ", which is not a source of " + prefix);
        }
      } else if (l.matches("^(new file mode|deleted file mode|old mode|new mode|rename from|rename to|copy from|copy to|similarity index|dissimilarity index|GIT binary patch|Binary files).*")) {
        out.add("adds, removes, renames or re-modes a file (`" + l.replaceFirst("[ ,:].*$", "") + "`) or is binary");
      }
    }
    if (files == 0) {
      out.add("no `diff --git` header (a patch is the output of `git diff`)");
    }
    return out.stream().distinct().toList();
  }

  /** Applies {@code patch} to the tree under {@code tree} (paths as in the checkout): {@code null} when it applies, else why not. No fuzz; the text of the patch is not quoted. */
  static String applyPatch(Path tree, Path patch) throws Exception {
    Map<String, String> environment;
    if (frozen == null) {
      Path owner = tree.getParent();
      makeOwnerDirectories(owner);
      Path jdk = Path.of(System.getProperty("java.home"));
      environment = environmentForOwner(owner, owner.resolve("store"), jdk, jdk, localEnvironment());
    } else environment = commandEnvironment(ownerOf(tree));
    Result a = run(tree, List.of("git", "apply", "-p1", "--whitespace=nowarn", patch.toString()), environment, 120);
    if (a.exit == 0) {
      return null;
    }
    List<String> why = new ArrayList<>();
    for (String l : a.out.split("\n")) {
      if (l.matches("^error: (patch failed: \\S+|\\S+: patch does not apply|\\S+: No such file or directory)\\s*$")) {
        why.add(l.strip().replaceFirst("^error: ", ""));
      }
    }
    if (a.exit() != 1 || why.isEmpty() || why.stream().anyMatch(l -> l.endsWith("No such file or directory"))) throw new IOException("git apply harness failure: " + a.out());
    return String.join("; ", why.stream().limit(3).toList());
  }

  /** A module built for a run: its CLI (an install with the module's jar replaced), or why there is none ({@code status}: {@code stale} or {@code does not compile}). */
  record Planted(Path cli, String status, String detail) {}

  /**
   * Builds {@code frontend/<component>} from a scratch copy of its sources, with {@code patch} applied when it is not {@code null}, and returns the CLI of a copy of the
   * install in which that module's jar is the new one. All the module's main sources are compiled, with the Gradle build's options ({@code JavaModulePlugin}), against the
   * install's other jars; the jar keeps the installed jar's resources and manifest. The checkout, its build directories and its install are only read.
   */
  static Planted plant(String component, Path patch, Path work) throws Exception {
    Path from = root.resolve(patchPrefix(component));
    if (!Files.isDirectory(from)) {
      throw new IllegalStateException("no module frontend/" + component + " (no " + patchPrefix(component) + ")");
    }
    Path tree = work.resolve("tree");
    Path src = tree.resolve(patchPrefix(component));
    Files.createDirectories(src.getParent());
    copySafe(from, src);
    if (patch != null) {
      String why = applyPatch(tree, patch);
      if (why != null) {
        return new Planted(null, "stale", why);
      }
      Set<String> expected = new TreeSet<>();
      for (String line : entryText(patch).lines().toList()) {
        Matcher header = PATCH_HEADER.matcher(line);
        if (header.matches()) expected.add(header.group(1).substring(patchPrefix(component).length()));
      }
      if (!changedPaths(readTree(from), readTree(src)).equals(expected)) throw new IOException("PATCH_EFFECT: " + patch + ": changed paths differ from its headers");
    }
    checkReferences(src);
    Path installed = installedCli();
    Path lib = installed.resolve("lib");
    Path own;
    List<Path> libs = new ArrayList<>();
    try (Stream<Path> s = Files.list(lib)) {
      List<Path> all = s.filter(p -> p.toString().endsWith(".jar")).sorted().toList();
      List<Path> mine = all.stream().filter(p -> p.getFileName().toString().matches(Pattern.quote(component) + "-[0-9][^/]*\\.jar")).toList();
      if (mine.size() != 1) {
        throw new IllegalStateException("the install " + installed + " has " + mine.size() + " jars of the module " + component);
      }
      own = mine.get(0);
      libs.addAll(plantClassPath(all, own));
    }
    List<Path> sources;
    try (Stream<Path> s = Files.walk(src)) {
      sources = s.filter(p -> p.toString().endsWith(".java")).sorted().toList();
    }
    // Read everything before javac starts. Its file manager exposes no disk class/source/output path.
    Map<String, byte[]> sourceBytes = new TreeMap<>();
    for (Path source : sources) sourceBytes.put(src.relativize(source).toString().replace('\\', '/'), Files.readAllBytes(source));
    Set<String> inputKeys = javacInputKeys();
    Compilation compiled = compileMemory(sourceBytes, classPathEntries(libs));
    if (compiled.diagnostics().stream().anyMatch(d -> inputKeys.contains(d.getCode()))) {
      throw new IOException("javac input/output/location failure: " + compiled.diagnostics());
    }
    if (!compiled.ok()) {
      if (!javacRefused(compiled.diagnostics(), sourceBytes.keySet(), inputKeys)) {
        throw new IOException("javac input/output/location failure: " + compiled.diagnostics());
      }
      String first = "javac fails";
      for (Diagnostic<? extends JavaFileObject> d : compiled.diagnostics()) {
        if (d.getKind() == Diagnostic.Kind.ERROR || d.getKind() == Diagnostic.Kind.WARNING || d.getKind() == Diagnostic.Kind.MANDATORY_WARNING) {
          first = (d.getSource() == null ? "" : Path.of(d.getSource().getName()).getFileName() + ":" + d.getLineNumber() + ": ") + d.getMessage(null).split("\n")[0];
          break;
        }
      }
      return new Planted(null, "does not compile", first);
    }
    Path install = work.resolve("install");
    copySafe(installed, install);
    Path jar = install.resolve("lib").resolve(own.getFileName().toString());
    Files.delete(jar);
    writeMemoryJar(installedArchives.get(own.getFileName().toString()), compiled.classes(), jar);
    if (patch == null) requireInstalledEntries(component, own, jar);
    return new Planted(install.resolve("bin/achates"), "ok", "");
  }

  // Δ1 (the nineteenth note): compare the written jar by the entries the keys read, not zip bytes.
  static void requireInstalledEntries(String component, Path installed, Path rebuilt) throws IOException {
    Set<String> different = new TreeSet<>();
    Map<String, byte[]> before = moduleEntries(installed, different);
    Map<String, byte[]> after = moduleEntries(rebuilt, different);
    different.addAll(changedPaths(before, after));
    if (!different.isEmpty()) throw new IOException("unpatched rebuild " + component + ": " + different.size()
        + " differing or duplicate entries; first: " + different.iterator().next());
  }

  static Map<String, byte[]> moduleEntries(Path jar, Set<String> duplicates) throws IOException {
    Map<String, byte[]> entries = new TreeMap<>();
    Set<String> names = new HashSet<>();
    try (ZipFile zip = new ZipFile(jar.toFile())) {
      for (var list = zip.entries(); list.hasMoreElements();) {
        ZipEntry entry = list.nextElement();
        if (!names.add(entry.getName())) duplicates.add(entry.getName());
        if (!entry.isDirectory()) try (InputStream in = zip.getInputStream(entry)) {
          entries.putIfAbsent(entry.getName(), in.readAllBytes());
        }
      }
    }
    return entries;
  }

  static Set<String> changedPaths(Map<String, byte[]> before, Map<String, byte[]> after) {
    Set<String> names = new TreeSet<>(before.keySet());
    names.addAll(after.keySet());
    names.removeIf(n -> java.util.Arrays.equals(before.get(n), after.get(n)));
    return names;
  }

  static void copySafe(Path from, Path to) throws Exception {
    ByteProgress progress = new ByteProgress();
    byteWork(() -> { try (var source = secureDirectory(from)) { copyDirectory(source, from, to, progress); } return null; }, progress);
    requireRegularTree(to);
  }

  static void checkReferences(Path tree) throws IOException {
    for (var entry : readTree(tree).entrySet()) {
      String text = new String(entry.getValue(), StandardCharsets.UTF_8);
      for (String forbidden : forbiddenReferences) if (text.contains(forbidden)) throw new IOException("ROOT_EXTERNAL_REFERENCE: " + tree.resolve(entry.getKey()));
    }
  }

  // MC7, table C's C12: the runtime image is javac's only filesystem input.
  record Compilation(boolean ok, Map<String, byte[]> classes, List<Diagnostic<? extends JavaFileObject>> diagnostics) {}

  static final class MemoryFile extends SimpleJavaFileObject {
    final String path;
    final byte[] bytes;
    MemoryFile(String path, Kind kind, byte[] bytes) {
      super(URI.create("memory:///" + path), kind);
      this.path = path;
      this.bytes = bytes;
    }
    @Override public InputStream openInputStream() { return new ByteArrayInputStream(bytes); }
    @Override public CharSequence getCharContent(boolean ignoreEncodingErrors) {
      return new String(bytes, StandardCharsets.UTF_8);
    }
  }

  static Map<String, byte[]> readJars(List<Path> jars) throws IOException {
    Map<String, byte[]> files = new LinkedHashMap<>();
    for (Path jar : jars) {
      // The byte array is read whole before parsing; javac never opens the archive.
      byte[] bytes = Files.readAllBytes(jar);
      jarEntries(bytes).forEach(files::putIfAbsent);
    }
    return files;
  }

  /** The artifact ids of the install's third-party Kotlin jars: the compiler and what it brings, the standard library and the metadata reader. */
  static final Set<String> KOTLIN_THIRD_PARTY_ARTIFACTS = Set.of(
      "kotlin-build-tools-api", "kotlin-compiler-embeddable", "kotlin-daemon-embeddable", "kotlin-metadata-jvm",
      "kotlin-reflect", "kotlin-script-runtime", "kotlin-stdlib");

  /**
   * The third-party Kotlin jars that a planted module's main sources compile against, by module. {@code frontend/kotlin} declares
   * {@code kotlin-metadata-jvm} and its sources import {@code kotlin.Metadata}; no other module names a Kotlin library, so the class path of
   * every other module leaves all seven out.
   */
  static final Map<String, Set<String>> DECLARED_KOTLIN_LIBRARIES = Map.of("kotlin", Set.of("kotlin-metadata-jvm", "kotlin-stdlib"));

  static boolean isThirdPartyKotlinJar(Path path) {
    String name = path.getFileName().toString();
    for (String artifact : KOTLIN_THIRD_PARTY_ARTIFACTS) {
      if (isArtifactJar(name, artifact)) return true;
    }
    return false;
  }

  /** {@code <artifact>-<numeric version>.jar}: the artifact id exactly, so neither {@code kotlin-0.1.0.jar} nor a longer id that starts with it. */
  static boolean isArtifactJar(String name, String artifact) {
    String prefix = artifact + "-";
    return name.startsWith(prefix) && name.substring(prefix.length()).matches("[0-9][^/]*\\.jar");
  }

  /**
   * The jars a planted module compiles against: the install's, except the module's own jar and Kotlin's third-party jars, which stay when
   * the module declares them ({@link #DECLARED_KOTLIN_LIBRARIES}); Achates' own {@code kotlin-<v>.jar} always stays.
   */
  static List<Path> plantClassPath(List<Path> jars, Path own) {
    Set<String> declared = DECLARED_KOTLIN_LIBRARIES.getOrDefault(own.getFileName().toString().replaceFirst("-[0-9][^/]*\\.jar$", ""), Set.of());
    List<Path> others = jars.stream().filter(path -> !path.equals(own) && !isThirdPartyKotlinJar(path)).toList();
    return jars.stream().filter(path -> others.contains(path)
        || (!path.equals(own) && declared.stream().anyMatch(artifact -> isArtifactJar(path.getFileName().toString(), artifact)))).toList();
  }

  static Map<String, byte[]> jarEntries(byte[] bytes) throws IOException {
    Map<String, byte[]> entries = new LinkedHashMap<>();
    try (var zip = new java.util.zip.ZipInputStream(new ByteArrayInputStream(bytes))) {
      for (ZipEntry entry; (entry = zip.getNextEntry()) != null;) if (!entry.isDirectory()) entries.putIfAbsent(entry.getName(), zip.readAllBytes());
    }
    return entries;
  }

  static Map<String, byte[]> classPathEntries(List<Path> jars) throws IOException {
    Map<String, byte[]> entries = new LinkedHashMap<>();
    for (Path jar : jars) {
      Map<String, byte[]> archive = installedEntries.get(jar.getFileName().toString());
      if (archive == null) throw new IOException("jar not read by phase A: " + jar);
      archive.forEach(entries::putIfAbsent);
    }
    return entries;
  }

  static Compilation compileMemory(Map<String, byte[]> sources, Map<String, byte[]> classPath) throws IOException {
    JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
    if (javac == null) throw new IOException("no running javac");
    DiagnosticCollector<JavaFileObject> diags = new DiagnosticCollector<>();
    Map<String, ByteArrayOutputStream> outputs = new TreeMap<>();
    try (StandardJavaFileManager standard = javac.getStandardFileManager(diags, null, StandardCharsets.UTF_8)) {
      standard.setLocation(StandardLocation.CLASS_PATH, List.of());
      standard.setLocation(StandardLocation.SOURCE_PATH, List.of());
      standard.setLocation(StandardLocation.ANNOTATION_PROCESSOR_PATH, List.of());
      var inputs = new TreeMap<String, MemoryFile>();
      classPath.forEach((name, bytes) -> {
        if (name.endsWith(".class") && !name.startsWith("META-INF/")) inputs.put(name, new MemoryFile(name, JavaFileObject.Kind.CLASS, bytes));
      });
      JavaFileManager fm = new ForwardingJavaFileManager<StandardJavaFileManager>(standard) {
        @Override public Iterable<JavaFileObject> list(Location location, String pkg, Set<JavaFileObject.Kind> kinds, boolean recurse) throws IOException {
          if (location != StandardLocation.CLASS_PATH) return super.list(location, pkg, kinds, recurse);
          if (!kinds.contains(JavaFileObject.Kind.CLASS)) return List.of();
          String prefix = pkg.isEmpty() ? "" : pkg.replace('.', '/') + "/";
          return inputs.values().stream().filter(f -> f.path.startsWith(prefix)
              && (recurse || f.path.indexOf('/', prefix.length()) < 0)).map(f -> (JavaFileObject) f).toList();
        }
        @Override public String inferBinaryName(Location location, JavaFileObject file) {
          return file instanceof MemoryFile m ? m.path.substring(0, m.path.length() - m.getKind().extension.length()).replace('/', '.')
              : super.inferBinaryName(location, file);
        }
        @Override public JavaFileObject getJavaFileForInput(Location location, String name, JavaFileObject.Kind kind) throws IOException {
          return location == StandardLocation.CLASS_PATH ? inputs.get(name.replace('.', '/') + kind.extension)
              : super.getJavaFileForInput(location, name, kind);
        }
        @Override public FileObject getFileForInput(Location location, String pkg, String name) throws IOException {
          if (location == StandardLocation.CLASS_PATH) {
            String path = (pkg.isEmpty() ? "" : pkg.replace('.', '/') + "/") + name;
            byte[] bytes = classPath.get(path);
            return bytes == null ? null : new MemoryFile(path, JavaFileObject.Kind.OTHER, bytes);
          }
          return super.getFileForInput(location, pkg, name);
        }
        @Override public JavaFileObject getJavaFileForOutput(Location location, String name, JavaFileObject.Kind kind, FileObject sibling) throws IOException {
          if (location != StandardLocation.CLASS_OUTPUT || kind != JavaFileObject.Kind.CLASS) throw new IOException("unexpected javac output " + location + " " + name);
          String path = name.replace('.', '/') + kind.extension;
          return new SimpleJavaFileObject(URI.create("memory:///" + path), kind) {
            @Override public OutputStream openOutputStream() {
              ByteArrayOutputStream bytes = new ByteArrayOutputStream();
              if (outputs.putIfAbsent(path, bytes) != null) throw new IllegalStateException("duplicate javac output " + path);
              return bytes;
            }
          };
        }
        @Override public FileObject getFileForOutput(Location location, String pkg, String name, FileObject sibling) throws IOException {
          throw new IOException("unexpected javac resource output " + location + " " + name);
        }
      };
      var units = sources.entrySet().stream().map(e -> new MemoryFile(e.getKey(), JavaFileObject.Kind.SOURCE, e.getValue())).toList();
      // JavaModulePlugin's options plus Gradle 8.10's default -g (CompileOptions.debug); nineteenth note, Δ2.
      boolean ok = javac.getTask(null, fm, diags, List.of("--release", "21", "-encoding", "UTF-8", "-Xlint:all", "-Werror", "-proc:none", "-g"), null, units).call();
      Map<String, byte[]> classes = new TreeMap<>();
      outputs.forEach((path, bytes) -> classes.put(path, bytes.toByteArray()));
      return new Compilation(ok, classes, List.copyOf(diags.getDiagnostics()));
    }
  }

  static void writeMemoryJar(Path installed, Map<String, byte[]> classes, Path out) throws IOException {
    writeMemoryJar(Files.readAllBytes(installed), classes, out);
  }

  static void writeMemoryJar(byte[] archive, Map<String, byte[]> classes, Path out) throws IOException {
    if (archive == null) throw new IOException("jar not read by phase A");
    try (var zip = new java.util.zip.ZipInputStream(new ByteArrayInputStream(archive));
         JarOutputStream jar = new JarOutputStream(Files.newOutputStream(out))) {
      for (ZipEntry entry; (entry = zip.getNextEntry()) != null;) {
        if (entry.getName().endsWith(".class")) continue;
        jar.putNextEntry(new ZipEntry(entry.getName()));
        zip.transferTo(jar);
        jar.closeEntry();
      }
      for (var entry : new TreeMap<>(classes).entrySet()) {
        jar.putNextEntry(new ZipEntry(entry.getKey()));
        jar.write(entry.getValue());
        jar.closeEntry();
      }
    }
  }

  static Set<String> inputFamily;

  /** Rule R, round 7: read javac's own keys from the running module's class-file constant pool. */
  static Set<String> javacKeys(InputStream resource) throws IOException {
    if (resource == null) throw new IOException("javac diagnostic bundle is absent");
    try (DataInputStream in = new DataInputStream(resource)) {
      if (in.readInt() != 0xCAFEBABE) throw new IOException("javac bundle is not a class file");
      in.readUnsignedShort(); in.readUnsignedShort();
      int count = in.readUnsignedShort();
      Set<String> keys = new TreeSet<>();
      for (int i = 1; i < count; i++) {
        switch (in.readUnsignedByte()) {
          case 1 -> {
            String key = in.readUTF();
            if (key.startsWith("compiler.err.") || key.startsWith("compiler.warn.")) keys.add(key);
          }
          case 3, 4 -> in.skipNBytes(4);
          case 5, 6 -> { in.skipNBytes(8); i++; }
          case 7, 8, 16, 19, 20 -> in.skipNBytes(2);
          case 9, 10, 11, 12, 17, 18 -> in.skipNBytes(4);
          case 15 -> in.skipNBytes(3);
          default -> throw new IOException("unknown javac bundle constant-pool tag");
        }
      }
      if (keys.isEmpty()) throw new IOException("javac bundle has no diagnostic key");
      return keys;
    }
  }

  static final Set<String> INPUT_FIRST = Set.of("locn", "proc", "plugin");
  static final Set<String> INPUT_WORDS = Set.of("file", "files", "dir", "directory", "path", "archive", "zipfs", "jar", "classfile", "outdir", "output",
      "io", "read", "reading", "write", "writing", "bootclasspath", "sourcepath", "modulesourcepath", "processorpath", "version", "attr");

  static boolean inputKey(String key) {
    if (!key.startsWith("compiler.err.") && !key.startsWith("compiler.warn.")) return false;
    List<String> tokens = List.of(key.substring(key.indexOf('.', "compiler.".length()) + 1).split("[.-]"));
    if (INPUT_FIRST.contains(tokens.getFirst())) return true;
    if (tokens.size() > 1 && tokens.getFirst().equals("cant") && tokens.get(1).equals("access")) return true;
    for (int i = 0; i + 1 < tokens.size(); i++) if (tokens.get(i).equals("not") && tokens.get(i + 1).equals("found")) return true;
    return tokens.stream().anyMatch(INPUT_WORDS::contains);
  }

  static synchronized Set<String> javacInputKeys() throws IOException {
    if (inputFamily == null) {
      Module module = ModuleLayer.boot().findModule("jdk.compiler").orElseThrow(() -> new IOException("no jdk.compiler module"));
      Set<String> keys = javacKeys(module.getResourceAsStream("com/sun/tools/javac/resources/compiler.class"));
      inputFamily = Set.copyOf(keys.stream().filter(RunCatalog::inputKey).toList());
    }
    return inputFamily;
  }

  static boolean javacRefused(List<Diagnostic<? extends JavaFileObject>> diagnostics, Set<String> sources, Set<String> inputKeys) {
    boolean positioned = false;
    for (Diagnostic<? extends JavaFileObject> diagnostic : diagnostics) {
      if (inputKeys.contains(diagnostic.getCode())) return false;
      boolean atSource = diagnostic.getSource() instanceof MemoryFile source && sources.contains(source.path) && diagnostic.getLineNumber() >= 1;
      if (diagnostic.getKind() == Diagnostic.Kind.ERROR && !atSource && !diagnostic.getCode().equals("compiler.err.warnings.and.werror")) return false;
      if (atSource && (diagnostic.getKind() == Diagnostic.Kind.ERROR || diagnostic.getKind() == Diagnostic.Kind.WARNING
          || diagnostic.getKind() == Diagnostic.Kind.MANDATORY_WARNING)) positioned = true;
    }
    return positioned;
  }

  /** A jar of the compiled classes and of everything in {@code installed} that is not a class (resources, manifest). */
  static void writeJar(Path installed, Path classes, Path out) throws IOException {
    try (ZipFile z = new ZipFile(installed.toFile()); JarOutputStream o = new JarOutputStream(Files.newOutputStream(out))) {
      for (Enumeration<? extends ZipEntry> e = z.entries(); e.hasMoreElements();) {
        ZipEntry en = e.nextElement();
        if (en.getName().endsWith(".class")) {
          continue;
        }
        o.putNextEntry(new ZipEntry(en.getName()));
        if (!en.isDirectory()) {
          z.getInputStream(en).transferTo(o);
        }
        o.closeEntry();
      }
      List<Path> files;
      try (Stream<Path> s = Files.walk(classes)) {
        files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList();
      }
      for (Path p : files) {
        o.putNextEntry(new ZipEntry(classes.relativize(p).toString().replace('\\', '/')));
        Files.copy(p, o);
        o.closeEntry();
      }
    }
  }

  /** Set by {@code --with-waiting} of {@code --check-patches}: the fixtures that wait for a task count as active, in the dump. */
  static boolean withWaiting;

  /**
   * One suite of a {@code java-patch} entry with a CLI: {@code achates diff} or {@code achates evidence --all} on the scratch root, with the scratch memo store (the results are keyed
   * by the Lean, the manifest and the inputs of a unit, so a result a mutant reads is one it would compute). {@code stop} is a mutant's run; the control's runs every row.
   */
  static Result patchSuite(Path cli, Path r, Suite su, int jobs, boolean stop) throws Exception {
    return patchSuite(cli, r, su, jobs, stop, tier);
  }

  static Result patchSuite(Path cli, Path r, Suite su, int jobs, boolean stop, String evidenceProfile) throws Exception {
    return patchSuite(cli, r, su, jobs, stop, evidenceProfile, List.of());
  }

  static Result patchSuite(Path cli, Path r, Suite su, int jobs, boolean stop, String evidenceProfile, List<String> extra) throws Exception {
    List<String> cmd = patchSuiteCommand(cli.toString(), r.toString(), sharedFixtures.toString(), su, jobs, stop, evidenceProfile, lowerFor(ownerOf(r)), extra);
    return run(r, cmd, commandEnvironment(ownerOf(r)), 3600, CommandProgress.SUITE);
  }

  /** The control of a component: its module built from the unpatched sources by the same path, once for the run. */
  private static final Map<String, Planted> CONTROLS = new HashMap<>();
  private static final Map<String, Path> CONTROL_DUMPS = new HashMap<>();
  static Path baselineDump;

  static void preparePlants(List<Mutant> mutants) throws Exception {
    if (mutants.stream().noneMatch(Mutant::isPatch)) return;
    baselineDump = scratch.resolve("shared/dump");
    Result base = dump(installedCli().resolve("bin/achates"), baselineDump);
    if (closing("fixtures dump", base) == null || base.exit() != 0) throw new IOException("MC2 base dump failed: " + base.out());
    requireRegularTree(baselineDump);
    readOnly(baselineDump);
    for (String component : PATCH_COMPONENTS) if (mutants.stream().anyMatch(m -> m.isPatch() && m.component().equals(component))) {
      Path dump = patchControlDump(component);
      if (!equalTrees(baselineDump, dump)) throw new IOException("MC2 unpatched " + component + " dump differs from the frozen CLI");
      requireRegularTree(scratch.resolve("shared/plants").resolve(component));
      readOnly(scratch.resolve("shared/plants").resolve(component));
    }
  }

  static boolean equalTrees(Path before, Path after) throws IOException {
    Map<String, byte[]> a = readTree(before), b = readTree(after);
    return changedPaths(a, b).isEmpty();
  }

  static Result smoke(Path cli, Path directory, String kind) throws Exception {
    return switch (kind) {
      case "conformance" -> conformance(directory, "all", "smoke", 0);
      case "diff" -> patchSuite(cli, directory, new Suite("diff", "smoke"), 0, false);
      case "evidence" -> patchSuite(cli, directory, new Suite("evidence", "all"), 0, false, "smoke");
      default -> throw new IOException("MC2 has no smoke suite " + kind);
    };
  }

  static List<String> comparisonLines(String kind, Result result) {
    return result.out().lines().filter(l -> l.startsWith("mutation-close\t") || (kind.equals("evidence")
        ? l.startsWith("mutation-judged\t") || l.startsWith("evidence: ")
        : l.startsWith("mutation-result\t"))).toList();
  }

  static void compareStandin(String kind, Result control, Result standin, Path store) throws IOException {
    Suite suite = new Suite(kind, "all");
    List<String> lines = comparisonLines(kind, control);
    if (suiteOutcome(suite, control) != Outcome.PASS || suiteOutcome(suite, standin) != Outcome.PASS
        || lines.stream().noneMatch(l -> l.startsWith(kind.equals("evidence") ? "mutation-judged\t" : "mutation-result\t"))
        || !lines.equals(comparisonLines(kind, standin))) throw new IOException("MC2 " + kind + " stand-in failed or differs from MC1 smoke");
    requireRegularTree(store);
    try (var entries = Files.walk(store)) {
      for (Path file : entries.filter(p -> Files.isRegularFile(p, java.nio.file.LinkOption.NOFOLLOW_LINKS)).toList()) {
        Path key = resultStore.resolve(store.relativize(file));
        if (!Files.isRegularFile(key, java.nio.file.LinkOption.NOFOLLOW_LINKS)) throw new IOException("MC2 key missing after MC1: " + store.relativize(file));
      }
    }
  }

  static void standins(List<Mutant> mutants) throws Exception {
    Map<String, Set<String>> kinds = new LinkedHashMap<>();
    for (Mutant mutant : mutants) {
      if (mutant.isLeanPatch()) continue;   // the unplanted check built in the control's root is its control (C2-T2b)
      String shape = mutant.isPatch() ? "java-patch" : "runtime-rewrite";
      for (Suite suite : suitesOf(mutant)) if (!suite.kind().equals("proofs")) kinds.computeIfAbsent(shape, ignored -> new TreeSet<>()).add(suite.kind());
    }
    Map<String, Result> controls = new HashMap<>();
    Path controlRoot = scratch.resolve("control/root");
    for (var selection : kinds.entrySet()) {
      Path owner = scratch.resolve("standin").resolve(selection.getKey());
      Path directory = owner.resolve("root");
      copyLean(directory);
      Path cli = installedCli().resolve("bin/achates");
      if (selection.getKey().equals("java-patch")) {
        String component = PATCH_COMPONENTS.stream().filter(c -> mutants.stream().anyMatch(m -> m.isPatch() && m.component().equals(c))).findFirst().orElseThrow();
        Planted plant = plant(component, null, owner.resolve("plant"));
        if (plant.cli() == null) throw new IOException("MC2 stand-in does not build: " + plant.detail());
        cli = plant.cli();
      }
      for (String kind : selection.getValue()) {
        Result control = controls.get(kind);
        if (control == null) {
          resetControlStore();
          control = smoke(installedCli().resolve("bin/achates"), controlRoot, kind);
          if (suiteOutcome(new Suite(kind, "all"), control) != Outcome.PASS) throw new IOException("MC1 smoke failed: " + kind + ": " + control.out());
          publishControlStore();
          controls.put(kind, control);
        }
        Result result = smoke(cli, directory, kind);
        compareStandin(kind, control, result, owner.resolve("store"));
      }
    }
  }

  static synchronized Planted patchControl(String component) throws Exception {
    Planted p = CONTROLS.get(component);
    if (p == null) {
      p = plant(component, null, scratch.resolve("shared/plants").resolve(component));
      if (p.cli() == null) {
        throw new IllegalStateException("the unpatched module " + component + " does not build: " + p.detail());
      }
      CONTROLS.put(component, p);
    }
    return p;
  }

  /** What the control's CLI makes of every fixture ({@code fixtures dump}), once per component. */
  static synchronized Path patchControlDump(String component) throws Exception {
    Path d = CONTROL_DUMPS.get(component);
    if (d == null) {
      d = scratch.resolve("shared/plants").resolve(component).resolve("dump");
      Result r = dump(patchControl(component).cli(), d);
      if (r.exit != 0) {
        throw new IllegalStateException("`fixtures dump` fails for the control of " + component + ": " + tail(r.out));
      }
      DumpFailures failures = dumpFailures(component, d, true);
      if (failures.problem() != null) throw new IllegalStateException(failures.problem());
      CONTROL_DUMPS.put(component, d);
    }
    return d;
  }

  static Result dump(Path cli, Path to) throws Exception {
    return dump(cli, to, List.of());
  }

  static Result dump(Path cli, Path to, List<String> extra) throws Exception {
    Path owner = ownerOf(to);
    Path commandRoot = owner.resolve("root");
    List<String> cmd = dumpCommand(cli.toString(), commandRoot.toString(), sharedFixtures.toString(), to.toString(), withWaiting, lowerFor(owner), extra);
    Result result = run(commandRoot, cmd, commandEnvironment(owner), 1800);
    return closing("fixtures dump", result) != null ? result : new Result(2, result.out(), result.stdout(), result.stderr(), true);
  }

  /** The fixture a dumped file belongs to: {@code <compiler>/<stem>} of {@code <compiler>/<stem>.ir.json}, {@code .manifest.json}, {@code .error} or {@code <compiler>/<stem>/<Module>.lean}. */
  static String partOf(String rel) {
    for (String suffix : List.of(".ir.json", ".manifest.json", ".error")) {
      if (rel.endsWith(suffix)) {
        return rel.substring(0, rel.length() - suffix.length());
      }
    }
    return rel.contains("/") ? rel.substring(0, rel.lastIndexOf('/')) : rel;
  }

  /** The number of fixture parts with a file that differs between two dumps, or that only one of them has. */
  static int changedParts(Path control, Path mutant) throws IOException {
    return changedPartNames(control, mutant).size();
  }

  static Set<String> changedPartNames(Path control, Path mutant) throws IOException {
    Map<String, byte[]> a = readTree(control);
    Map<String, byte[]> b = readTree(mutant);
    Set<String> parts = new TreeSet<>();
    for (String k : new TreeSet<>(a.keySet())) {
      if (!b.containsKey(k) || !java.util.Arrays.equals(a.get(k), b.get(k))) {
        parts.add(partOf(k));
      }
    }
    for (String k : b.keySet()) {
      if (!a.containsKey(k)) {
        parts.add(partOf(k));
      }
    }
    return Set.copyOf(parts);
  }

  private static Map<String, byte[]> readTree(Path dir) throws IOException {
    Map<String, byte[]> out = new HashMap<>();
    if (!Files.isDirectory(dir)) {
      return out;
    }
    try (Stream<Path> s = Files.walk(dir)) {
      for (Path p : (Iterable<Path>) s.filter(Files::isRegularFile)::iterator) {
        out.put(dir.relativize(p).toString().replace('\\', '/'), Files.readAllBytes(p));
      }
    }
    return out;
  }

  static final Pattern EVIDENCE_FAIL = Pattern.compile("^(\\S+) \\[([a-z0-9]+)\\] (\\S+): ");
  static final Pattern EVIDENCE_ERROR = Pattern.compile("^(\\S+?):\\d+: ([a-z][a-z-]*): ");
  static final Pattern PART_ERROR = Pattern.compile("^([^:\\r\\n]*[/\\\\][^:\\r\\n]*):\\d+: (stop-mismatch|ir-extract-failed|lean-emit-failed|manifest-failed|document-mismatch|internal-error|internal-failure): (.*)$");
  static final Pattern INTERNAL_ERROR = Pattern.compile("^[a-z0-9]+: ([\\w.$]+) at ([\\w.$<>]+): .*$");
  static final Pattern EVIDENCE_SUMMARY = Pattern.compile("(?m)^evidence: \\d+ method\\(s\\) judged, .*\\d+ fail(?:,.*)?$");

  /** The root's type and recorded innermost frame decide F2/F3; unreadable types and nontrusted frames are F4. */
  static String internalComponent(String payload) {
    Matcher match = INTERNAL_ERROR.matcher(payload);
    if (!match.matches()) return null;
    try {
      Class<?> type = internalType(match.group(1));
      if (!RuntimeException.class.isAssignableFrom(type) || java.io.UncheckedIOException.class.isAssignableFrom(type)) return null;
    } catch (ClassNotFoundException | IOException | LinkageError e) {
      return null;
    }
    String frame = match.group(2);
    for (String component : List.of("ir", "lift", "structure", "own", "emit", "kotlin")) {
      if (frame.startsWith("achates." + component + ".")) return component;
    }
    return null;
  }

  /** Resolve private product exception classes too; inspecting a type never runs a class initializer. */
  static Class<?> internalType(String name) throws ClassNotFoundException, IOException {
    Path lib = installedCli().resolve("lib");
    List<java.net.URL> jars = new ArrayList<>();
    try (Stream<Path> files = Files.list(lib)) {
      for (Path jar : files.filter(path -> path.toString().endsWith(".jar")).sorted().toList()) jars.add(jar.toUri().toURL());
    }
    try (var loader = new java.net.URLClassLoader(jars.toArray(java.net.URL[]::new), ClassLoader.getPlatformClassLoader())) {
      return Class.forName(name, false, loader);
    }
  }

  record DumpFailures(List<String> other, String problem) {}

  static DumpFailures dumpFailures(String component, Path dump, boolean control) throws IOException {
    List<String> other = new ArrayList<>();
    for (var part : new TreeMap<>(readTree(dump)).entrySet()) {
      if (!part.getKey().endsWith(".error")) continue;
      for (String line : new String(part.getValue(), StandardCharsets.UTF_8).split("\\n")) {
        if (line.startsWith("internal-failure:")) return new DumpFailures(List.of(), (control ? "control dump has " : "harness error: ") + part.getKey() + ":1: " + line);
        if (!line.startsWith("internal-error:")) continue;
        String shown = part.getKey() + ":1: " + line;
        String from = line.startsWith("internal-error: ") ? internalComponent(line.substring("internal-error: ".length())) : null;
        if (control) return new DumpFailures(List.of(), "control dump has " + shown);
        if (from == null) return new DumpFailures(List.of(), "F4: " + shown);
        if (from.equals(component)) return new DumpFailures(List.of(), "F3: " + shown);
        other.add(shown);
      }
    }
    return new DumpFailures(List.copyOf(other), null);
  }

  static String partError(String out) {
    return out.lines().filter(line -> PART_ERROR.matcher(line).matches()).findFirst().orElse(null);
  }

  static String internalFailure(String out) {
    return out.lines().filter(line -> {
      Matcher match = PART_ERROR.matcher(line);
      return match.matches() && match.group(2).equals("internal-failure");
    }).findFirst().orElse(null);
  }

  static String suiteProblem(Mutant m, Suite suite, String out) {
    String internal = internalFailure(out);
    if (internal != null) return "harness error: " + internal;
    for (String line : out.split("\\n")) {
      Matcher match = PART_ERROR.matcher(line);
      if (!match.matches() || !match.group(2).equals("internal-error")) continue;
      String from = internalComponent(match.group(3));
      if (from == null || from.equals(m.component())) return (from == null ? "F4: " : "F3: ") + line;
    }
    if (partError(out) != null) return null;
    boolean summary = suite.kind().equals("diff") ? DIFF_SUMMARY.matcher(out).find() : EVIDENCE_SUMMARY.matcher(out).find();
    return summary ? null : "suite exits 1 without its summary or a part's error line: " + tail(out);
  }

  /** How a failing suite caught the entry (decision "M3-mutkinds", item 4): {@code heap violation}, {@code mismatch}, {@code verdict or reasons} or {@code error}. */
  static String howCaught(Suite su, String out) {
    if (partError(out) != null) return stopMismatch(out) ? "stop" : "error";
    if (su.kind().equals("diff")) {
      Matcher x = DIFF_SUMMARY.matcher(out);
      int mism = 0;
      int errors = 0;
      while (x.find()) {
        errors = Integer.parseInt(x.group(4));
        mism = Integer.parseInt(x.group(6));
      }
      boolean heap = out.lines().anyMatch(line -> line.stripLeading().startsWith("[heap-shape:"));
      return heap ? "heap violation" : mism > 0 ? "mismatch" : errors > 0 ? "error" : "—";
    }
    String failures = out.lines().filter(line -> EVIDENCE_FAIL.matcher(line).find()).collect(java.util.stream.Collectors.joining("\n"));
    if (failures.contains("the differential: error: L1: ")) return "error";
    if (failures.contains("the header says") || failures.contains("reason")) {
      return "verdict or reasons";
    }
    return failures.contains("heap") || failures.contains("monitor") ? "heap violation" : EVIDENCE_SUMMARY.matcher(out).find() ? "verdict or reasons" : "—";
  }

  static boolean stopMismatch(String out) {
    String line = partError(out);
    if (line == null) return false;
    Matcher part = PART_ERROR.matcher(line);
    return part.matches() && part.group(2).equals("stop-mismatch");
  }

  /** The first parts or methods that failed, as the suite names them. */
  static String failingOf(Suite su, String out) {
    String error = partError(out);
    if (error != null) return error;
    if (su.kind().equals("diff")) {
      return diffFailing(out);
    }
    List<String> ids = new ArrayList<>();
    for (String l : out.split("\n")) {
      Matcher x = EVIDENCE_FAIL.matcher(l);
      Matcher e = EVIDENCE_ERROR.matcher(l);
      String id = x.find() ? x.group(1) + " " + x.group(3) : e.find() ? e.group(1) + " " + e.group(2) : null;
      if (id != null && ids.size() < 3 && !ids.contains(id)) {
        ids.add(id);
      }
    }
    return String.join(", ", ids);
  }

  /**
   * The verdict on the runs of a {@code java-patch} entry (decision "M3-mutkinds", item 4): {@code runs} are the suites in order with their results, up to the first that
   * did not pass. A failing suite where nothing changed is a harness error; every suite passing is {@code survived} when something changed and {@code not applicable} when not.
   */
  static Verdict judgePatch(Mutant m, List<Suite> suites, List<Result> runs, int changed, double seconds) {
    for (int i = 0; i < runs.size(); i++) {
      Result r = runs.get(i);
      Suite su = suites.get(i);
      String profile = su.kind().equals("diff") ? su.arg() : "";
      Outcome outcome = suiteOutcome(su, r);
      if (outcome == Outcome.PASS) {
        continue;
      }
      if (outcome == Outcome.HARNESS_ERROR) {
        HarnessErrors units = harnessErrors(su.kind(), r);
        Verdict verdict = new Verdict(m, "—", "harness error", su.label(), profile, 0, units == null ? tail(r.out()) : units.detail(), seconds, changed);
        return units == null ? verdict : verdict.withErrorUnits(units.units());
      }
      if (changed == 0) {
        return new Verdict(m, "—", "harness error", su.label(), profile, 0, "a suite fails and no fixture part changed: " + tail(r.out()), seconds, changed);
      }
      String problem = suiteProblem(m, su, r.out());
      if (problem != null) return new Verdict(m, "—", "harness error", su.label(), profile, 0, problem, seconds, changed);
      if (howCaught(su, r.out()).equals("—")) return new Verdict(m, "—", "harness error", su.label(), profile, 0, "suite exits 1 without a reported failure: " + tail(r.out()), seconds, changed);
      return new Verdict(m, howCaught(su, r.out()), "caught", su.label(), profile, su.kind().equals("diff") ? diffMismatches(r.out()) : 0, failingOf(su, r.out()), seconds, changed);
    }
    return new Verdict(m, "—", changed == 0 ? "not applicable" : "survived", "", "", 0, "", seconds, changed);
  }

  /** The reasons a patch is not taken before anything is built, or {@code null}: the file is there and is a patch of the component. */
  static String patchRefusal(Mutant m) throws IOException {
    Path p = patchPath(root, m);
    String shown = (m.isLeanPatch() ? TV_PATCHES : "mutation/patches/") + m.id() + ".patch";
    if (!Files.isRegularFile(p)) {
      return "no patch: " + shown;
    }
    List<String> bad = patchProblems(m.component(), entryText(p));
    return bad.isEmpty() ? null : shown + " " + String.join("; ", bad);
  }

  /** A {@code java-patch} entry (M3-T18): the patch applied, the module built, the count {@code changed}, then the suites with the mutant's CLI. */
  static Verdict onePatch(Mutant m, int jobs, long t0) throws Exception {
    String refusal = patchRefusal(m);
    if (refusal != null) {
      return new Verdict(m, "—", "harness error", "", "", 0, refusal, secs(t0), -1);
    }
    Path work = scratch.resolve("m").resolve(m.id());
    Path runRoot = work.resolve("root");
    copyLean(runRoot);
    Planted p = plant(m.component(), patchPath(root, m.id()), work);
    if (p.cli() == null) {
      return new Verdict(m, "—", p.status(), "", "", 0, p.detail(), secs(t0), -1);
    }
    Result d = dump(p.cli(), work.resolve("dump"));
    if (d.exit != 0) {
      return new Verdict(m, "—", "harness error", "", "", 0, "`fixtures dump` fails with the mutant's CLI: " + tail(d.out), secs(t0), -1);
    }
    int changed = changedParts(patchControlDump(m.component()), work.resolve("dump"));
    DumpFailures failures = dumpFailures(m.component(), work.resolve("dump"), false);
    if (failures.problem() != null) return new Verdict(m, "—", "harness error", "", "", 0, failures.problem(), secs(t0), changed);
    List<Suite> suites = suitesOf(m);
    List<Result> runs = new ArrayList<>();
    for (Suite su : suites) {
      Result r = patchSuite(p.cli(), runRoot, su, jobs, true);
      runs.add(r);
      if (suiteOutcome(su, r) != Outcome.PASS) {
        break;
      }
    }
    List<Attempt> attempts = new ArrayList<>();
    for (int i = 0; i < runs.size(); i++) {
      Suite su = suites.get(i);
      attempts.add(attempt(su, su.kind().equals("diff") ? su.arg() : tier, runs.get(i)));
    }
    Verdict verdict = judgePatch(m, suites, runs, changed, secs(t0)).withAttempts(attempts);
    return manifestVerdict(verdict, patchControlDump(m.component()), work.resolve("dump"));
  }

  /** Item 9: only the frozen snapshot's golden-backed, byte-verified control parts are an oracle. */
  static Verdict manifestVerdict(Verdict verdict, Path control, Path mutant) throws IOException {
    if (!verdict.m().isPatch() || !verdict.status().equals("survived") || verdict.changed() <= 0) return verdict;
    Set<String> parts = new TreeSet<>();
    try (Stream<Path> files = Files.walk(control)) {
      for (Path file : files.filter(Files::isRegularFile).filter(p -> p.toString().endsWith(".ir.json")).toList()) {
        parts.add(partOf(control.relativize(file).toString().replace('\\', '/')));
      }
    }
    List<String> caught = new ArrayList<>();
    for (String part : parts) {
      Path irGolden = root.resolve("tests/fixtures/expected/ir/" + part + ".ir.json");
      Path manifestGolden = root.resolve("tests/fixtures/expected/manifest/" + part + ".manifest.json");
      if (!Files.isRegularFile(irGolden) || !Files.isRegularFile(manifestGolden)) continue;
      Path aIr = control.resolve(part + ".ir.json"), aManifest = control.resolve(part + ".manifest.json");
      if (!Files.isRegularFile(aManifest) || Files.mismatch(aIr, irGolden) != -1 || Files.mismatch(aManifest, manifestGolden) != -1) continue;
      Path bIr = mutant.resolve(part + ".ir.json"), bManifest = mutant.resolve(part + ".manifest.json");
      if (Files.isRegularFile(bIr) && Files.isRegularFile(bManifest)
          && Files.mismatch(aIr, bIr) == -1 && Files.mismatch(aManifest, bManifest) != -1) caught.add(part);
    }
    if (caught.isEmpty()) return verdict;
    String first = caught.getFirst();
    List<Attempt> attempts = new ArrayList<>(verdict.attempts());
    attempts.add(new Attempt("manifest", "", 1, -1, -1, first, "manifest", "golden"));
    return new Verdict(verdict.m(), "manifest", "caught", "manifest", "", 0,
        caught.size() + " part(s) with equal IR and a different manifest; first: " + first,
        verdict.seconds(), verdict.changed(), attempts);
  }

  /**
   * The control of a kind {@code jp:<component>:<suite>}: the component built from its unpatched sources, the suite run in full; it must pass. {@code out} of the result is the
   * line the record says on success.
   */
  static Result patchControlRun(String kind) throws Exception {
    String[] k = kind.split(":", 3);
    String component = k[1];
    patchControlDump(component); // a failing unit in the rebuilt control stops before any mutant's suites
    Suite su = k[2].startsWith("evidence") ? new Suite("evidence", "all") : new Suite("diff", k[2].substring("diff:".length()));
    Result r = controlResult(su, patchSuite(installedCli().resolve("bin/achates"), scratch.resolve("control/root"), su, 0, false));
    if (r.exit != 0) {
      return r;
    }
    String what = su.kind().equals("diff") ? "`achates diff --method all --profile " + su.arg() + "`: pass, " + diffMismatches(r.out()) + " mismatches, " + tail(r.out())
        : "`achates evidence --all`: pass, " + tail(r.out());
    return new Result(0, "unmutated " + component + " (its module rebuilt from its sources), " + what);
  }

  /** Catalog order, after target/id selection; no sorting or grouping changes which entry is first. */
  // ---- lean-patch (C2-T2b; decision "C2-plan", item 4; docs/mutation.md, "The tvcheck component")

  /** The component of the validation check, and the one tree a patch of kind {@code lean-patch} may change. */
  static final String TVCHECK = "tvcheck";
  static final String TV_SOURCE = "lean/AchatesProof/TvCheck/";
  static final String TV_PATCHES = "mutation/patches/tvcheck/";
  /** What {@code scripts/tv-check.sh} builds before each start; its {@code --self-test} builds one module more. */
  static final List<String> TV_BUILD = List.of("AchatesProof", "AchatesProof.TvCheck.Main");
  static final String TV_SELF_TEST_MODULE = "AchatesProof.TvCheck.InputTests";
  /** What the check over the models needs built beside the check: the proof suite, whose packages it reads built ({@code package.build}). */
  static final String TV_MODELS_MODULE = "ProofRegression";
  static final String TV_SELF = "tvcheck:self-test";
  static final String TV_MODELS = "tvcheck:models";
  /** The checks a caught entry of the kind names: the suite whose failure the report read. */
  static final String TV_CHECK_SELF = "validation self-test";
  static final String TV_CHECK_MODELS = "model validation";
  static final String TV_CHECK_REVIEW = "review set";
  /** The limit of one command of a suite of the validation check, in seconds without progress (a suite has no progress line: its whole run). */
  static final int TV_SECONDS = 3600;

  /** Whether the suite is one of the validation check's kind of suites (a control or a mutant runs it in a root, not with a CLI). */
  static boolean tvSuite(Suite su) {
    return su.kind().equals("tvcheck") || su.kind().equals("review");
  }

  /** The suites an entry of kind {@code lean-patch} may name: the check's self-test, the check over the proof suite's models, a review set. */
  static boolean tvSuiteNamed(Suite su) {
    return su.label().equals(TV_SELF) || su.label().equals(TV_MODELS)
        || su.kind().equals("review") && su.arg().matches("[A-Za-z0-9][A-Za-z0-9_.\\-]*") && !su.arg().contains("..");
  }

  /**
   * Makes {@code bin/achates} of a root run the snapshot's installed CLI. The script finds its install beside its own real path, and the frozen tree holds no build output, so a root
   * whose {@code bin} and {@code frontend} are links into the tree has none: the self-test of the check and the review sets run {@code $root/bin/achates}. The root gets a real
   * {@code bin} with a copy of the tree's files and a real {@code frontend/cli/build/install} whose {@code achates} is the install; every other entry of {@code frontend} and
   * {@code frontend/cli} stays a link into the tree. Nothing is written in the tree or in the install.
   */
  static void linkInstall(Path rootDir, Path tree, Path cli) throws IOException {
    Files.deleteIfExists(rootDir.resolve("bin"));
    Files.createDirectory(rootDir.resolve("bin"));
    try (Stream<Path> files = Files.list(tree.resolve("bin"))) {
      for (Path file : files.sorted().toList()) Files.copy(file, rootDir.resolve("bin").resolve(file.getFileName()), java.nio.file.StandardCopyOption.COPY_ATTRIBUTES);
    }
    Files.deleteIfExists(rootDir.resolve("frontend"));
    Files.createDirectory(rootDir.resolve("frontend"));
    try (Stream<Path> entries = Files.list(tree.resolve("frontend"))) {
      for (Path entry : entries.sorted().toList()) if (!entry.getFileName().toString().equals("cli")) Files.createSymbolicLink(rootDir.resolve("frontend").resolve(entry.getFileName()), entry);
    }
    Files.createDirectory(rootDir.resolve("frontend/cli"));
    try (Stream<Path> entries = Files.list(tree.resolve("frontend/cli"))) {
      for (Path entry : entries.sorted().toList()) if (!entry.getFileName().toString().equals("build")) Files.createSymbolicLink(rootDir.resolve("frontend/cli").resolve(entry.getFileName()), entry);
    }
    Files.createDirectories(rootDir.resolve("frontend/cli/build/install"));
    Files.createSymbolicLink(rootDir.resolve("frontend/cli/build/install/achates"), cli);
  }

  /** What the control builds once for every entry of the kind: the check, the self-test's module, the proof suite whose models the check reads, and the conformance runner (review/M12-T7b reads its module in the root's build, as the gate's lake step leaves it). */
  static final List<String> TV_BASE = List.of("AchatesProof", "AchatesProof.TvCheck.Main", "AchatesProof.TvCheck.InputTests", "ProofRegression", "conformance");
  private static boolean tvBaseBuilt;
  private static boolean tvBaseLinked;

  /**
   * The control's build of {@link #TV_BASE}, made once per invocation in the control's root from the snapshot and kept as it was built, before any suite runs there
   * ({@code shared/tv-lake}): the {@code lean/.lake} each mutant's root starts from. A cold build of {@code AchatesProof} is some twenty minutes; a root that starts from this
   * copy rebuilds, by Lake's own content traces, the modules its patch changes and those that import them. The copy holds regular files only, and nothing is run in it.
   */
  static synchronized Path tvBase() throws Exception {
    Path kept = scratch.resolve("shared/tv-lake");
    if (!tvBaseBuilt) {
      Path controlRoot = scratch.resolve("control/root");
      if (!tvBaseLinked) {
        linkInstall(controlRoot, frozen.tree(), frozen.cli());
        tvBaseLinked = true;
      }
      Result built = hiddenBuild(controlRoot, TV_BASE, TV_SECONDS);
      if (built.exit() != 0) throw new IOException("the unmutated validation check and proof suite do not build (exit " + built.exit() + "), so no control and no mutant can run: " + lastLines(built.out(), 12));
      copySafe(controlRoot.resolve("lean/.lake"), kept);
      tvBaseBuilt = true;
    }
    return kept;
  }

  static List<String> tvBuildTargets(boolean selfTest) {
    List<String> targets = new ArrayList<>(TV_BUILD);
    if (selfTest) targets.add(TV_SELF_TEST_MODULE);
    return List.copyOf(targets);
  }

  static boolean tvSelfTest(List<Suite> suites) {
    return suites.stream().anyMatch(su -> su.label().equals(TV_SELF));
  }

  /** The logical lines of a shell script: a line that ends in a backslash joins the next, and a line that starts with {@code #} is no line. */
  static List<String> logicalLines(String text) {
    List<String> out = new ArrayList<>();
    StringBuilder open = null;
    for (String raw : text.split("\n", -1)) {
      String line = raw.strip();
      if (open == null && line.startsWith("#")) continue;
      if (open == null) open = new StringBuilder();
      if (line.endsWith("\\")) {
        open.append(line, 0, line.length() - 1).append(' ');
        continue;
      }
      out.add(open.append(line).toString().strip());
      open = null;
    }
    if (open != null) out.add(open.toString().strip());
    return out;
  }

  static final Pattern TV_ROOT_ARGUMENT = Pattern.compile("^root=\"\\$\\(cd \"\\$\\{1:-.*\\}\" && pwd\\)\"$");
  static final Pattern TV_CHECK_VARIABLE = Pattern.compile("^([A-Za-z_][A-Za-z0-9_]*)=\"\\$root/scripts/tv-check\\.sh\"$");

  /**
   * The rule that says which review sets a {@code review:<set>} suite may name (C2-T2b; {@code docs/mutation.md}): a set whose plants are packages for the validation check and
   * that can run against a mutant's build. It reads the logical lines of the set's {@code run.sh}, comments left out, and takes the set when (1) the script takes the repository
   * root as its argument and runs on no other ({@code root="$(cd "${1:-...}" && pwd)"}), so that it can be given the mutant's root, and (2) a line starts the root's own check on a
   * package: {@code --package} beside {@code $root/scripts/tv-check.sh}, {@code $root/lean/AchatesProof/TvCheck/Main.lean}, or a variable the script set to the first.
   * A set that copies the checkout and plants into the copy, or runs a check of its own, does not meet (2).
   */
  static boolean tvReviewScript(String script) {
    List<String> lines = logicalLines(script);
    Set<String> variables = new TreeSet<>();
    for (String line : lines) {
      Matcher v = TV_CHECK_VARIABLE.matcher(line);
      if (v.matches()) variables.add(v.group(1));
    }
    boolean takesRoot = false, runsCheck = false;
    for (String line : lines) {
      if (TV_ROOT_ARGUMENT.matcher(line).matches()) takesRoot = true;
      if (line.contains("--package") && (line.contains("$root/scripts/tv-check.sh") || line.contains("$root/lean/AchatesProof/TvCheck/Main.lean")
          || variables.stream().anyMatch(v -> line.contains("\"$" + v + "\"") || line.contains("${" + v + "}")))) runsCheck = true;
    }
    return takesRoot && runsCheck;
  }

  /** The sets of {@code tests/fixtures/review} under {@code tree} that {@link #tvReviewScript} takes, by name. */
  static List<String> tvReviewSets(Path tree) throws IOException {
    Path dir = tree.resolve("tests/fixtures/review");
    if (!Files.isDirectory(dir)) return List.of();
    List<String> sets = new ArrayList<>();
    try (Stream<Path> found = Files.list(dir)) {
      for (Path set : found.sorted().toList()) {
        Path script = set.resolve("run.sh");
        if (Files.isRegularFile(script, java.nio.file.LinkOption.NOFOLLOW_LINKS) && tvReviewScript(Files.readString(script))) sets.add(set.getFileName().toString());
      }
    }
    return List.copyOf(sets);
  }

  /** Why a suite of the validation check cannot run in this checkout, or {@code null}: a review set the rule does not take. */
  static String tvSuiteProblem(Suite su) throws IOException {
    if (!su.kind().equals("review")) return null;
    return tvReviewSets(root).contains(su.arg()) ? null : "review:" + su.arg() + " names no set the rule takes (tests/fixtures/review/" + su.arg() + "/run.sh: root argument and `--package` on the root's own check)";
  }

  /** The models of the proof suite, as {@code make proofs}' step 6 reads them: each {@code lean/ProofRegression/Models/**}{@code /SOURCE}, in path order. */
  static List<String> tvModelSources(Path dir) throws IOException {
    Path models = dir.resolve("lean/ProofRegression/Models");
    if (!Files.isDirectory(models)) return List.of();
    try (Stream<Path> files = Files.walk(models)) {
      return files.filter(p -> p.getFileName().toString().equals("SOURCE") && Files.isRegularFile(p, java.nio.file.LinkOption.NOFOLLOW_LINKS))
          .map(p -> dir.relativize(p).toString().replace('\\', '/')).sorted().toList();
    }
  }

  /**
   * The check over each model of the proof suite (step 6 of {@code make proofs}), in {@code dir}: exit 0 when each is validated, else the first that is not. The check refuses
   * a package that is not built ({@code package.build}), so the suite builds {@code ProofRegression} in the root first, as step 5 of {@code make proofs} does; that build is
   * the harness's (the suite imports nothing of the check), and a failed one is exit 2.
   */
  static Result tvModels(Path dir, Map<String, String> environment) throws Exception {
    List<String> sources = tvModelSources(dir);
    if (sources.isEmpty()) return new Result(2, "the proof suite has no generated model to validate");
    List<List<String>> checks = new ArrayList<>();
    for (String source : sources) {
      List<String> lines = Files.readAllLines(dir.resolve(source));
      String ir = lines.stream().filter(l -> l.startsWith("ir ")).map(l -> l.substring(3)).findFirst().orElse("");
      String manifest = lines.stream().filter(l -> l.startsWith("manifest ")).map(l -> l.substring(9)).findFirst().orElse("");
      if (ir.isEmpty() || manifest.isEmpty() || !Files.isRegularFile(dir.resolve(ir)) || !Files.isRegularFile(dir.resolve(manifest))) {
        return new Result(2, source + " does not name its golden manifest and IR");
      }
      checks.add(List.of(source, dir.resolve(source).getParent().toString(), dir.resolve(manifest).toString(), dir.resolve(ir).toString()));
    }
    Result built = hiddenBuild(dir, List.of(TV_MODELS_MODULE), TV_SECONDS);
    if (built.exit() != 0) return new Result(2, "the build of the proof suite failed: " + tail(built.out()));
    StringBuilder out = new StringBuilder();
    for (List<String> c : checks) {
      Result r = run(dir, List.of(dir.resolve("scripts/tv-check.sh").toString(), "--package", c.get(1), "--manifest", c.get(2), "--ir", c.get(3)), environment, TV_SECONDS, CommandProgress.LAKE);
      out.append("model ").append(c.get(0), 0, c.get(0).length() - "/SOURCE".length()).append(": exit ").append(r.exit()).append('\n').append(r.out());
      if (r.exit() != 0) return new Result(r.exit(), out.toString());
      if (!out.toString().endsWith("\n")) out.append('\n');
    }
    return new Result(0, out.toString());
  }

  /** One suite of the validation check in the root {@code dir} (a mutant's or the control's), whose check is built there: the suite's own exit and output. */
  static Result tvSuiteRun(Path dir, Suite su) throws Exception {
    Map<String, String> environment = commandEnvironment(ownerOf(dir));
    switch (su.kind()) {
      case "tvcheck" -> {
        if (su.label().equals(TV_SELF)) return run(dir, List.of(dir.resolve("scripts/tv-check.sh").toString(), "--self-test"), environment, TV_SECONDS, CommandProgress.LAKE);
        if (su.label().equals(TV_MODELS)) return tvModels(dir, environment);
      }
      case "review" -> {
        List<String> command = new ArrayList<>(List.of("/usr/bin/bash", dir.resolve("tests/fixtures/review").resolve(su.arg()).resolve("run.sh").toString()));
        if (tier.equals("deep")) command.add("--deep");
        command.add(dir.toString());
        return run(dir, command, environment, TV_SECONDS, CommandProgress.LAKE);
      }
      default -> { }
    }
    throw new IllegalArgumentException("not a suite of the validation check: " + su);
  }

  static final Pattern TV_REFUSED = Pattern.compile("(?m)^refused\t([^\t\n]*)\t([^\t\n]*)\t.*$");
  static final Pattern TV_FAIL_LINE = Pattern.compile("(?m)^FAIL\\b.*$");
  /** What the wrapper says when the check, run by it, did not do what its self-test requires (an honest package refused, a plant's refusal not passed on): its exit is 3, as a failed build's. */
  static final Pattern TV_WRAPPER_FAIL = Pattern.compile("(?m)^tv-check self-test FAIL: the wrapper .*$");
  static final Pattern TV_SELF_OK = Pattern.compile("(?m)^tv-check self-test: ok \\(.*$");

  /**
   * The suite's own reading, from its exit and its output alone: exit 0 is a pass (the self-test also says its closing line); exit 1 with the check's marked refusal line
   * ({@code refused<TAB>method<TAB>rule<TAB>...}) or, for a review set, a {@code FAIL} line, is a failure; every other end is the harness's, never a catch.
   */
  static Outcome tvOutcome(Suite su, Result r) {
    if (r.exit() == 0) return su.label().equals(TV_SELF) && !TV_SELF_OK.matcher(r.out()).find() ? Outcome.HARNESS_ERROR : Outcome.PASS;
    // the wrapper's own exit 3 is a failed build, except where it says that the check did not do what the self-test requires of it
    if (r.exit() == 3 && su.label().equals(TV_SELF)) return tvFailureLine(su, r) != null ? Outcome.FAIL : Outcome.HARNESS_ERROR;
    if (r.exit() != 1) return Outcome.HARNESS_ERROR;
    return tvFailureLine(su, r) != null ? Outcome.FAIL : Outcome.HARNESS_ERROR;
  }

  /** The line that says why the suite failed: a review set's {@code FAIL} line, the check's marked refusal, or, in the self-test, the wrapper's own assertion; else {@code null}. */
  static Matcher tvFailureLine(Suite su, Result r) {
    Pattern p = su.kind().equals("review") ? TV_FAIL_LINE : su.label().equals(TV_SELF) && r.exit() == 3 ? TV_WRAPPER_FAIL : TV_REFUSED;
    Matcher x = p.matcher(r.out());
    return x.find() ? x : null;
  }

  /** The line that failed the suite, tabs as spaces, or the last line of the output when the suite has none. */
  static String tvFirstFailure(Suite su, Result r) {
    Matcher x = tvFailureLine(su, r);
    String line = x != null ? x.group() : tail(r.out());
    line = line.replace('\t', ' ');
    return line.length() > 300 ? line.substring(0, 297) + "..." : line;
  }

  /** The rule of the check's refusal, or {@code —}: the operation column of a catch. */
  static String tvRule(Suite su, Result r) {
    if (su.kind().equals("review")) return "—";
    Matcher x = tvFailureLine(su, r);
    if (x == null) return "—";
    if (x.pattern() == TV_WRAPPER_FAIL) return "self-test.wrapper";
    return !x.group(2).isEmpty() ? x.group(2) : "—";
  }

  static Attempt tvAttempt(Suite su, Result r, Outcome outcome) {
    String check = outcome != Outcome.FAIL ? "" : su.kind().equals("review") ? TV_CHECK_REVIEW : su.label().equals(TV_SELF) ? TV_CHECK_SELF : TV_CHECK_MODELS;
    return new Attempt(su.label(), "", r.exit(), -1, -1, outcome == Outcome.FAIL ? tvFirstFailure(su, r) : "", outcome == Outcome.PASS ? "" : outcome == Outcome.FAIL ? "oracle" : "error", check);
  }

  /** The verdict for a suite that ended in neither a pass nor a refusal: the harness's, with the exit and the last line. */
  static Verdict tvHarnessError(Mutant m, Suite su, Result r, double seconds) {
    return new Verdict(m, "—", "harness error", su.label(), "", 0, "suite " + su.label() + " ended with exit " + r.exit() + " and neither a pass nor a refusal: " + tail(r.out()), seconds, -1);
  }

  /** A build of the planted check that fails: L1 is a refusal of the Lean source ({@code does not compile}), every other failure L2, the harness's ({@link #buildVerdict}'s rule). */
  static Verdict tvBuildVerdict(Mutant m, Result r, double seconds) {
    Closing close = r.captured() ? closing("build", r) : null;
    boolean refused = r.captured() ? close != null && close.judgement().equals("refused") : lakeRefused(r.exit(), r.out());
    return new Verdict(m, "—", refused ? "does not compile" : "harness error", "", "", 0, refused ? firstError(r.out()) : "L2: " + lastLines(r.out(), 6), seconds, -1);
  }

  /** The mutant's root with its patch applied and the check built, or the verdict that ends the entry before any suite ({@code refused}). */
  record TvPlanted(Path root, Verdict refused) {}

  static TvPlanted tvPlanted(Mutant m, long t0) throws Exception {
    String refusal = patchRefusal(m);
    if (refusal != null) return new TvPlanted(null, new Verdict(m, "—", "harness error", "", "", 0, refusal, secs(t0), -1));
    List<Suite> suites = suitesOf(m);
    for (Suite su : suites) {
      String problem = tvSuiteProblem(su);
      if (problem != null) return new TvPlanted(null, new Verdict(m, "—", "harness error", su.label(), "", 0, problem, secs(t0), -1));
    }
    Path runRoot = scratch.resolve("m").resolve(m.id()).resolve("root");
    copyLean(runRoot);
    linkInstall(runRoot, frozen.tree(), frozen.cli());
    copySafe(tvBase(), runRoot.resolve("lean/.lake"));   // the control's build: Lake rebuilds the modules the patch changes and the ones that import them, by its own traces
    Path patch = patchPath(root, m);
    String why = applyPatch(runRoot, patch);
    if (why != null) return new TvPlanted(null, new Verdict(m, "—", "stale", "", "", 0, why, secs(t0), -1));
    Set<String> expected = new TreeSet<>();
    for (String line : entryText(patch).lines().toList()) {
      Matcher header = PATCH_HEADER.matcher(line);
      if (header.matches()) expected.add(header.group(1).substring(TV_SOURCE.length()));
    }
    if (!changedPaths(readTree(root.resolve(TV_SOURCE)), readTree(runRoot.resolve(TV_SOURCE))).equals(expected)) {
      throw new IOException("PATCH_EFFECT: " + patch + ": changed paths differ from its headers");
    }
    Result build = hiddenBuild(runRoot, tvBuildTargets(tvSelfTest(suites)), TV_SECONDS);
    if (build.exit() != 0) return new TvPlanted(null, tvBuildVerdict(m, build, secs(t0)));
    return new TvPlanted(runRoot, null);
  }

  /** An entry of kind {@code lean-patch}: the patch applied in the mutant's own copy, the check built there, then each suite its {@code caught_by} names, in order, to the first that fails. */
  static Verdict oneTv(Mutant m, long t0) throws Exception {
    TvPlanted planted = tvPlanted(m, t0);
    if (planted.refused() != null) return planted.refused();
    List<Attempt> attempts = new ArrayList<>();
    for (Suite su : suitesOf(m)) {
      Result r = tvSuiteRun(planted.root(), su);
      Outcome outcome = tvOutcome(su, r);
      attempts.add(tvAttempt(su, r, outcome));
      if (outcome == Outcome.FAIL) return new Verdict(m, tvRule(su, r), "caught", su.label(), "", 0, tvFirstFailure(su, r), secs(t0), -1).withAttempts(attempts);
      if (outcome == Outcome.HARNESS_ERROR) return tvHarnessError(m, su, r, secs(t0)).withAttempts(attempts);
    }
    return new Verdict(m, "—", "survived", "", "", 0, "", secs(t0), -1).withAttempts(attempts);
  }

  /** The planting preflight of an entry of the kind: the patch applies, the check builds, and the first suite the entry names runs; a catch is kept nowhere. */
  static Verdict checkTvPlant(Mutant m, long started) throws Exception {
    TvPlanted planted = tvPlanted(m, started);
    if (planted.refused() != null) return planted.refused();
    Suite su = plantingSuite(m);
    Result r = tvSuiteRun(planted.root(), su);
    return switch (tvOutcome(su, r)) {
      case FAIL -> new Verdict(m, tvRule(su, r), "caught", su.label(), "", 0, tvFirstFailure(su, r), secs(started), -1);
      case PASS -> new Verdict(m, "—", "survived", su.label(), "", 0, "", secs(started), -1);
      case HARNESS_ERROR -> tvHarnessError(m, su, r, secs(started));
    };
  }

  /** {@code --check-patches} for an entry of the kind: the patch applies and the check builds with it; no suite. Returns whether the entry is bad. */
  static boolean checkTvPatch(Mutant m) throws Exception {
    long t0 = System.nanoTime();
    TvPlanted planted = tvPlanted(m, t0);
    String line = planted.refused() == null ? "applies, builds" : planted.refused().status() + ": " + planted.refused().detail();
    System.out.printf("%-40s %s (%.0f s)%n", m.id(), line, secs(t0));
    Path directory = scratch.resolve("m").resolve(m.id());
    if (!keep && Files.exists(directory)) deleteTree(directory);
    return planted.refused() != null;
  }

  /** The rows {@code --list-commands} gives the entries of the kind: no {@code achates} suite and no result store, so the role {@code tvcheck} (the K checks read none of them). */
  static List<ListedCommand> tvListing(List<Mutant> entries) {
    List<ListedCommand> lines = new ArrayList<>();
    Set<String> controls = new TreeSet<>();
    for (Mutant m : entries) for (Suite su : suitesOf(m)) controls.add(su.label());
    lines.add(listed("tvcheck", "", "build", buildCommand("<cli>", "<root>", TV_BASE)));
    for (String kind : controls) lines.addAll(tvSuiteRows("", kind));
    for (Mutant m : entries) {
      lines.add(listed("tvcheck", m.id(), "build", buildCommand("<cli>", "<root>", tvBuildTargets(tvSelfTest(suitesOf(m))))));
      for (Suite su : suitesOf(m)) lines.addAll(tvSuiteRows(m.id(), su.label()));
    }
    return lines;
  }

  static List<ListedCommand> tvSuiteRows(String id, String label) {
    if (label.equals(TV_SELF)) return List.of(listed("tvcheck", id, label, List.of("<root>/scripts/tv-check.sh", "--self-test")));
    if (label.equals(TV_MODELS)) {
      ListedCommand check = listed("tvcheck", id, label, List.of("<root>/scripts/tv-check.sh", "--package", "<package>", "--manifest", "<manifest>", "--ir", "<ir>"));
      return id.isEmpty() ? List.of(check) : List.of(listed("tvcheck", id, label, buildCommand("<cli>", "<root>", List.of(TV_MODELS_MODULE))), check);   // the control's base holds the proof suite
    }
    List<String> words = new ArrayList<>(List.of("/usr/bin/bash", "<root>/tests/fixtures/review/" + label.substring("review:".length()) + "/run.sh"));
    if (tier.equals("deep")) words.add("--deep");
    words.add("<root>");
    return List.of(listed("tvcheck", id, label, words));
  }

  static List<Mutant> onePerPath(List<Mutant> mutants) {
    Set<List<String>> seen = new HashSet<>();
    return mutants.stream().filter(m -> seen.add(List.of(m.kind(), m.component()))).toList();
  }

  static Suite plantingSuite(Mutant m) {
    Matcher declared = SUITE.matcher(m.caughtBy());
    Suite first = suitesOf(m).getFirst();
    while (declared.find()) {
      if (declared.group(1).equals("evidence") && !m.isPatch()) continue;
      if (List.of("tvcheck", "review").contains(declared.group(1)) && !m.isLeanPatch()) continue;
      first = new Suite(declared.group(1), declared.group(1).equals("conformance") ? opOf(m) : declared.group(2));
      break;
    }
    return first.kind().equals("diff") ? new Suite("diff", "smoke") : first;
  }

  /** A local reading only: never stored, spliced, proved equivalent, or used as a C1 catch. */
  static boolean plantingFailed(Verdict v) {
    return !List.of("caught", "survived", "not applicable").contains(v.status());
  }

  /** The translation-validation criterion's stable per-entry record. */
  record TvRecord(Mutant m, String tv, String diff, String semDiff, String status, String survivor, String detail) {
    String line() {
      return String.join("\t", "mutation-tv", m.id(), "tv=" + tv, "diff=" + diff, "sem-diff=" + semDiff,
          "status=" + status, "survivor=" + (survivor.isEmpty() ? "-" : survivor), "detail=" + escape(detail));
    }
  }

  record TvAttempt(String outcome, String detail) {}

  static boolean tvEligible(Mutant m) {
    return m.component().equals("emit") || m.component().equals("own") || m.target().startsWith("Sem.");
  }

  static boolean tvSemantics(Mutant m) {
    return m.kind().equals("replace-def") && m.target().startsWith("Sem.");
  }

  static String encodeTv(TvRecord r) {
    return "id=" + escape(r.m().id()) + "\ntv=" + escape(r.tv()) + "\ndiff=" + escape(r.diff()) + "\nsem-diff=" + escape(r.semDiff())
        + "\nstatus=" + escape(r.status()) + "\nsurvivor=" + escape(r.survivor()) + "\ndetail=" + escape(r.detail()) + "\n";
  }

  static TvRecord decodeTv(Mutant m, String text) {
    Map<String, String> fields = new HashMap<>();
    for (String line : text.split("\n")) {
      int at = line.indexOf('=');
      if (at > 0) fields.put(line.substring(0, at), unescape(line.substring(at + 1)));
    }
    if (!m.id().equals(fields.get("id")) || !Set.of("caught", "survived", "not applicable").contains(fields.get("status"))
        || !Set.of("caught", "missed", "not-run").contains(fields.get("tv"))
        || !Set.of("caught", "missed", "not-run").contains(fields.get("diff"))
        || !Set.of("caught", "missed", "not-run").contains(fields.get("sem-diff"))
        || fields.get("survivor") == null || fields.get("detail") == null) return null;
    return new TvRecord(m, fields.get("tv"), fields.get("diff"), fields.get("sem-diff"), fields.get("status"), fields.get("survivor"), fields.get("detail"));
  }

  static String tvMemoKey(Mutant m) throws Exception {
    return sha("RunCatalog tv 1", frozen.digest(), tools(), tier, m.id(), m.component(), m.target(), m.kind(), m.replacement(),
        String.valueOf(m.rewrite()), m.isPatch() ? patchDigest(root, m) : "");
  }

  static TvRecord loadTv(Path memoDir, String key, Mutant m) {
    try {
      Path file = entryPath(memoDir, key);
      return Files.isRegularFile(file) ? decodeTv(m, Files.readString(file)) : null;
    } catch (IOException e) {
      return null;
    }
  }

  /** Fixture parts that supply the checked proof suite's models (one SOURCE per package model). */
  static Set<String> tvSuiteParts() throws IOException {
    Path models = root.resolve("lean/ProofRegression/Models");
    Set<String> parts = new TreeSet<>();
    try (Stream<Path> files = Files.walk(models)) {
      for (Path source : files.filter(p -> p.getFileName().toString().equals("SOURCE")).sorted().toList()) {
        String ir = Files.readString(source).lines().filter(line -> line.startsWith("ir ")).map(line -> line.substring(3)).findFirst().orElse("");
        String prefix = "tests/fixtures/expected/ir/", suffix = ".ir.json";
        if (!ir.startsWith(prefix) || !ir.endsWith(suffix)) throw new IOException("invalid proof model SOURCE: " + source + ": " + ir);
        String part = ir.substring(prefix.length(), ir.length() - suffix.length());
        parts.add(part);
      }
    }
    if (parts.isEmpty()) throw new IOException("the proof suite names no fixture parts");
    return Set.copyOf(parts);
  }

  static void requireTvSuiteDump(Path dump, Set<String> parts) throws IOException {
    for (String part : parts) {
      if (!Files.isRegularFile(dump.resolve(part).resolve("Tv.lean"))) throw new IOException("proof suite part has no dumped Tv.lean: " + part);
    }
  }

  /** The proof suite's source fixtures, relative to any scratch root, with javac/ecj copies coalesced. */
  static List<String> tvFixturePaths(Set<String> parts) throws IOException {
    Set<String> paths = new TreeSet<>();
    for (String part : parts) {
      int slash = part.indexOf('/');
      String stem = slash < 0 ? "" : part.substring(slash + 1);
      String suffix = stem.startsWith("kotlin/") ? ".kt" : stem.startsWith("java/") ? ".java" : "";
      if (suffix.isEmpty()) throw new IOException("proof suite part has no Java or Kotlin source kind: " + part);
      String path = "tests/fixtures/" + stem + suffix;
      if (!Files.isRegularFile(root.resolve(path))) throw new IOException("proof suite source fixture is absent: " + path);
      paths.add(path);
    }
    return List.copyOf(paths);
  }

  static void writeTvPackage(Path source, Path pkg, Path lean) throws IOException {
    String library = lean.toAbsolutePath().normalize().toString();
    if (library.contains("\\") || library.contains("\"") || !Files.isRegularFile(source.resolve("Tv.lean")))
      throw new IOException("Tv package has an unsafe library path or no Tv.lean: " + source);
    Files.createDirectories(pkg);
    try (Stream<Path> files = Files.list(source)) {
      for (Path file : files.filter(Files::isRegularFile).filter(p -> p.toString().endsWith(".lean")).sorted().toList())
        Files.copy(file, pkg.resolve(file.getFileName()));
    }
    Files.writeString(pkg.resolve("lakefile.toml"), """
        name = "AchatesMutationTv"
        defaultTargets = ["MutationTv"]

        [[require]]
        name = "Achates"
        path = "%s"

        [[lean_lib]]
        name = "MutationTv"
        roots = ["Types", "Consts", "Funs", "Ir", "Tv", "Bridge", "Main"]
        """.formatted(library));
    Files.copy(lean.resolve("lean-toolchain"), pkg.resolve("lean-toolchain"));
  }

  static Result tvCheck(Path lean, Path pkg) throws Exception {
    List<String> command = List.of(installedCli().resolve("bin/achates").toString(), "mutation-tool", "--root", lean.getParent().toString(),
        "--package", pkg.toString(), "--check", pkg.resolve("Tv.lean").toString());
    Result result = run(pkg, command, commandEnvironment(ownerOf(pkg)), 1800, CommandProgress.LAKE);
    return closing("check", result) == null ? new Result(2, result.out(), result.stdout(), result.stderr(), true) : result;
  }

  static TvAttempt tvModules(Path baseline, Path mutant, Set<String> parts, Path controlLean, Path mutantLean, Path work) throws Exception {
    int tried = 0;
    int headers = 0;
    for (String part : new TreeSet<>(parts)) {
      Path source = mutant.resolve(part);
      if (!Files.isRegularFile(source.resolve("Tv.lean"))) continue;
      if (Files.readString(source.resolve("Tv.lean")).lines().noneMatch(line -> line.startsWith("theorem "))) {
        headers++;
        continue;
      }
      tried++;
      Path mutantPackage = work.resolve("tv/mutant/p" + tried);
      writeTvPackage(source, mutantPackage, mutantLean);
      Result result = tvCheck(mutantLean, mutantPackage);
      Closing close = closing("check", result);
      if (close != null && close.judgement().equals("checked") && result.exit() == 0) continue;
      if (close == null || !close.judgement().equals("refused") || result.exit() != 1)
        return new TvAttempt("error", part + ": mutant Tv check is not a positioned theorem refusal: " + tail(result.out()));
      Path controlSource = baseline.resolve(part);
      if (!Files.isRegularFile(controlSource.resolve("Tv.lean")))
        return new TvAttempt("error", part + ": no control Tv.lean");
      Path controlPackage = work.resolve("tv/control/p" + tried);
      writeTvPackage(controlSource, controlPackage, controlLean);
      Result control = tvCheck(controlLean, controlPackage);
      Closing controlClose = closing("check", control);
      if (controlClose == null || !controlClose.judgement().equals("checked") || control.exit() != 0)
        return new TvAttempt("error", part + ": the unmutated Tv module does not build: " + tail(control.out()));
      return new TvAttempt("caught", part + " (the mutant's Tv.lean is refused; its control builds)");
    }
    return new TvAttempt("missed", tried + " reached theorem-bearing Tv module(s) build; " + headers + " header-only module(s) have no kill criterion");
  }

  static Boolean tvDiffControl;
  static Boolean tvSemDiffControl;

  static void requireTvFallbackControl(boolean semantics, List<String> fixtures) throws Exception {
    Boolean known = semantics ? tvSemDiffControl : tvDiffControl;
    if (known != null) {
      if (!known) throw new IOException((semantics ? "sem-diff" : "diff") + " control failed");
      return;
    }
    List<String> options = new ArrayList<>(List.of("--generated", "0"));
    if (semantics) options.add("--sem");
    options.addAll(fixtures);
    Result result = diff(scratch.resolve("control/root"), tier, 0, options);
    boolean pass = suiteOutcome(new Suite("diff", tier), result) == Outcome.PASS;
    if (semantics) tvSemDiffControl = pass; else tvDiffControl = pass;
    if (!pass) throw new IOException("unmutated " + (semantics ? "sem-diff" : "diff") + " control fails: " + tail(result.out()));
  }

  static String survivorClass(Mutant m, int changed) {
    if (changed == 0) return "unreached construct";
    if (m.component().equals("own")) return "checker over-listing (sound)";
    return "gap";
  }

  static TvRecord oneTv(Mutant m, Path baseline, Set<String> suiteParts) throws Exception {
    Path work = scratch.resolve("m").resolve(m.id());
    Path runRoot = work.resolve("root");
    copyLean(runRoot);
    Path mutantDump = work.resolve("dump");
    Path mutantLean = runRoot.resolve("lean");
    Path controlLean = scratch.resolve("control/root/lean");
    Path cli = installedCli().resolve("bin/achates");
    Set<String> reached;
    int changed;
    boolean semantics = tvSemantics(m);
    List<String> fixtures = tvFixturePaths(suiteParts);
    List<String> plant = List.of();
    if (m.isPatch()) {
      String refusal = patchRefusal(m);
      if (refusal != null) return new TvRecord(m, "not-run", "not-run", "not-run", "harness error", "", refusal);
      Planted compiled = plant(m.component(), patchPath(root, m.id()), work);
      if (compiled.cli() == null)
        return new TvRecord(m, "not-run", "not-run", "not-run", "harness error", "", compiled.status() + ": " + compiled.detail());
      cli = compiled.cli();
      List<String> dumpOptions = new ArrayList<>(List.of("--generated", "0"));
      dumpOptions.addAll(fixtures);
      Result dumped = dump(cli, mutantDump, dumpOptions);
      if (dumped.exit() != 0) return new TvRecord(m, "not-run", "not-run", "not-run", "harness error", "", "mutant dump: " + tail(dumped.out()));
      reached = changedPartNames(baseline, mutantDump);
      reached = reached.stream().filter(suiteParts::contains).collect(java.util.stream.Collectors.toUnmodifiableSet());
      changed = reached.size();
    } else if (m.isRewrite()) {
      String option = m.kind().equals("ir-rewrite") ? "--ir-rewrite" : "--lean-rewrite";
      Path report = work.resolve("rewrite.report");
      plant = List.of(option, m.rewrite(), "--rewrite-report", report.toString());
      List<String> dumpOptions = new ArrayList<>(List.of("--generated", "0"));
      dumpOptions.addAll(plant);
      dumpOptions.addAll(fixtures);
      Result dumped = dump(cli, mutantDump, dumpOptions);
      if (dumped.exit() != 0) return new TvRecord(m, "not-run", "not-run", "not-run", "harness error", "", "rewrite dump: " + tail(dumped.out()));
      Matched hit = Files.isRegularFile(report) ? matched(Files.readString(report)) : null;
      if (hit == null) return new TvRecord(m, "not-run", "not-run", "not-run", "harness error", "", "rewrite wrote no valid match report");
      reached = changedPartNames(baseline, mutantDump);
      reached = reached.stream().filter(suiteParts::contains).collect(java.util.stream.Collectors.toUnmodifiableSet());
      changed = hit.places() == 0 ? 0 : reached.size();
    } else if (semantics) {
      apply(mutantLean, m);
      mutantDump = baseline;
      reached = suiteParts;
      changed = reached.size();
    } else {
      return new TvRecord(m, "not-run", "not-run", "not-run", "not applicable", "unreached construct", "entry is outside emit, own and Sem");
    }
    TvAttempt tv = tvModules(baseline, mutantDump, reached, controlLean, mutantLean, work);
    if (tv.outcome().equals("error")) return new TvRecord(m, "not-run", "not-run", "not-run", "harness error", "", tv.detail());
    if (tv.outcome().equals("caught"))
      return new TvRecord(m, "caught", "not-run", "not-run", "caught", "", tv.detail());
    requireTvFallbackControl(semantics, fixtures);
    List<String> extra = new ArrayList<>(plant);
    extra.addAll(List.of("--generated", "0"));
    if (semantics) extra.add("--sem");
    extra.addAll(fixtures);
    Result fallback = m.isPatch()
        ? patchSuite(cli, runRoot, new Suite("diff", tier), 1, true, tier, extra)
        : diff(runRoot, tier, 1, mutantDiff(extra));
    Outcome outcome = suiteOutcome(new Suite("diff", tier), fallback);
    String diff = semantics ? "not-run" : outcome == Outcome.FAIL ? "caught" : "missed";
    String semDiff = semantics ? outcome == Outcome.FAIL ? "caught" : "missed" : "not-run";
    if (outcome == Outcome.HARNESS_ERROR)
      return new TvRecord(m, "missed", diff, semDiff, "harness error", "", "fallback is not a judged differential: " + tail(fallback.out()));
    if (outcome == Outcome.FAIL)
      return new TvRecord(m, "missed", diff, semDiff, "caught", "", tv.detail() + "; " + (semantics ? "sem-diff" : "diff") + ": " + diffFailing(fallback.out()));
    return new TvRecord(m, "missed", diff, semDiff, changed == 0 ? "not applicable" : "survived", survivorClass(m, changed), tv.detail());
  }

  static void writeTvReport(Path report, List<TvRecord> records) throws IOException {
    Files.createDirectories(report.toAbsolutePath().normalize().getParent());
    StringBuilder md = new StringBuilder("# Translation-validation mutation record\n\n");
    md.append("`tv` builds the reached fixture packages' `Tv` modules first; uncaught entries use `diff` or `sem-diff`.\n\n");
    md.append("| Entry | Component | tv | diff | sem-diff | Result | Survivor class | Detail |\n");
    md.append("|---|---|---:|---:|---:|---|---|---|\n");
    for (TvRecord r : records) md.append("| `").append(r.m().id()).append("` | ").append(r.m().component()).append(" | ")
        .append(r.tv()).append(" | ").append(r.diff()).append(" | ").append(r.semDiff()).append(" | ").append(r.status()).append(" | ")
        .append(r.survivor().isEmpty() ? "—" : r.survivor()).append(" | ").append(r.detail().replace("|", "\\|").replace("\n", " ")).append(" |\n");
    Files.writeString(report, md.toString());
    StringBuilder jsonReport = new StringBuilder("{\"schema\":\"achates-mutation-tv/1\",\"tier\":").append(json(tier)).append(",\"entries\":[");
    for (int i = 0; i < records.size(); i++) {
      TvRecord r = records.get(i);
      if (i > 0) jsonReport.append(',');
      jsonReport.append("{\"id\":").append(json(r.m().id())).append(",\"component\":").append(json(r.m().component()))
          .append(",\"tv\":").append(json(r.tv())).append(",\"diff\":").append(json(r.diff())).append(",\"sem_diff\":").append(json(r.semDiff()))
          .append(",\"status\":").append(json(r.status())).append(",\"survivor_class\":").append(json(r.survivor())).append(",\"detail\":").append(json(r.detail())).append('}');
    }
    Files.writeString(jsonSibling(report), jsonReport.append("]}\n").toString());
  }

  /** {@code --check-tv}: one memoized TV/differential catcher record for every selected emit, own and Sem entry. */
  static int checkTv(List<Mutant> selected, Path report, Path memoDir) throws Exception {
    List<Mutant> mutants = selected.stream().filter(RunCatalog::tvEligible).toList();
    Map<String, TvRecord> records = new LinkedHashMap<>();
    Map<String, String> keys = new HashMap<>();
    List<Mutant> todo = new ArrayList<>();
    for (Mutant m : mutants) {
      String key = tvMemoKey(m);
      keys.put(m.id(), key);
      TvRecord kept = memoDir == null ? null : loadTv(memoDir, key, m);
      if (kept == null) todo.add(m); else records.put(m.id(), kept);
    }
    System.err.println(records.size() + " of " + mutants.size() + " tv records come from the memo, " + todo.size() + " to run");
    Path baseline = scratch.resolve("shared/tv-dump");
    Set<String> suiteParts = Set.of();
    if (!todo.isEmpty()) {
      suiteParts = tvSuiteParts();
      List<String> fixturePaths = tvFixturePaths(suiteParts);
      Result built = buildFixtures(fixturePaths);
      if (built.exit() != 0) throw new IOException("tv fixtures build failed: " + tail(built.out()));
      List<String> dumpOptions = new ArrayList<>(List.of("--generated", "0"));
      dumpOptions.addAll(fixturePaths);
      Result dumped = dump(installedCli().resolve("bin/achates"), baseline, dumpOptions);
      if (dumped.exit() != 0) throw new IOException("tv control dump failed: " + tail(dumped.out()));
      requireRegularTree(baseline);
      requireTvSuiteDump(baseline, suiteParts);
      readOnly(baseline);
    }
    boolean bad = false;
    for (Mutant m : todo) {
      TvRecord record;
      try {
        System.err.println("tv " + m.id() + " (" + m.component() + ")");
        record = oneTv(m, baseline, suiteParts);
      } catch (Exception e) {
        record = new TvRecord(m, "not-run", "not-run", "not-run", "harness error", "", e.getClass().getSimpleName() + ": " + e.getMessage());
      }
      records.put(m.id(), record);
      bad |= record.status().equals("harness error");
      if (memoDir != null && !record.status().equals("harness error")) put(memoDir, keys.get(m.id()), encodeTv(record));
      if (!keep) {
        Path directory = scratch.resolve("m").resolve(m.id());
        if (Files.exists(directory)) deleteTree(directory);
      }
    }
    List<TvRecord> ordered = mutants.stream().map(m -> records.get(m.id())).toList();
    ordered.forEach(r -> System.out.println(r.line()));
    writeTvReport(report.toAbsolutePath().normalize(), ordered);
    return bad ? 2 : 0;
  }

  /** The run's planting paths, without suite controls or mutation memo lookup/write. */
  static int checkPlanting(List<Mutant> mutants) throws Exception {
    if (!mutants.stream().allMatch(Mutant::isLeanPatch)) {   // the validation check's entries read no built fixture (C2-T2b)
      Result fixtures = buildFixtures();
      if (fixtures.exit() != 0) throw new IOException(commandEvidence("planting fixtures build", fixtures));
    }
    preparePlants(mutants);
    boolean bad = false;
    for (Mutant m : mutants) {
      long started = System.nanoTime();
      String step = m.isLeanPatch() ? "apply/build/suite:first" : m.isPatch() ? "apply/compile/dump" : m.isRewrite() ? "rewrite/diff:smoke" : "apply/build/suite:smoke";
      System.err.println("planting " + m.id() + " (" + m.kind() + ", " + m.component() + ")");
      try {
        Verdict v;
        if (m.isLeanPatch()) {
          v = checkTvPlant(m, started);
        } else if (m.isPatch()) {
          v = checkPatch(m, baselineDump, started);
        } else if (m.isRewrite()) {
          // diff extracts and rewrites every active fixture document before running any method.
          v = oneRewrite(m, 1, started, List.of(plantingSuite(m)));
        } else {
          Path dir = scratch.resolve("m").resolve(m.id()).resolve("root");
          copyLean(dir);
          apply(dir.resolve("lean"), m);
          Suite su = plantingSuite(m);
          List<String> targets = new ArrayList<>(List.of("AchatesExec"));
          if (su.kind().equals("conformance")) targets.add("conformance");
          Result build = hiddenBuild(dir, targets, 900);
          if (build.exit() != 0) {
            v = buildVerdict(m, build, secs(started)); // f5: L1 or L2, never exit alone
          } else {
            Result r = switch (su.kind()) {
              case "conformance" -> conformance(dir, su.arg(), "smoke", 1);
              case "diff" -> diff(dir, "smoke", 1, mutantDiff(List.of()));
              case "proofs" -> proofs(dir, su.arg());
              default -> throw new IllegalStateException("no planting suite " + su);
            };
            String problem = su.kind().equals("diff") ? suiteProblem(m, su, r.out()) : null;
            v = problem == null ? judgeOne(m, su, "smoke", r, secs(started))
                : new Verdict(m, opOf(m), "harness error", su.label(), "smoke", 0, problem, secs(started));
            if (v == null) v = new Verdict(m, opOf(m), "survived", su.label(), "smoke", 0, "", secs(started));
          }
        }
        bad |= plantingFailed(v);
        System.out.printf("planting %-40s %s: step=%s status=%s: %s (%.1f s)%n", m.id(),
            plantingFailed(v) ? "FAILED" : v.status().equals("not applicable") ? "not applicable" : "ok", step, v.status(), v.detail(), secs(started));
      } catch (Exception e) {
        bad = true;
        System.out.printf("planting %-40s FAILED: step=%s status=harness error: %s: %s (%.1f s)%n", m.id(), step, e.getClass().getName(), e.getMessage(), secs(started));
      }
      if (!keep) {
        Path dir = scratch.resolve("m").resolve(m.id());
        if (Files.exists(dir)) deleteTree(dir);
      }
    }
    return bad ? 2 : 0;
  }

  /** Apply, compile, dump and compare. A supplied baseline avoids rebuilding or running a suite control in the preflight. */
  static Verdict checkPatch(Mutant m, Path baseline, long started) throws Exception {
    String refusal = patchRefusal(m);
    if (refusal != null) return new Verdict(m, "—", "harness error", "", "", 0, refusal, secs(started));
    Path work = scratch.resolve("m").resolve(m.id());
    copyLean(work.resolve("root"));
    Planted p = plant(m.component(), patchPath(root, m.id()), work);
    if (p.cli() == null) return new Verdict(m, "—", p.status(), "", "", 0, p.detail(), secs(started));
    Result d = dump(p.cli(), work.resolve("dump"));
    if (d.exit() != 0) return new Verdict(m, "—", "harness error", "", "", 0, commandEvidence("fixtures dump", d), secs(started));
    int changed = changedParts(baseline == null ? patchControlDump(m.component()) : baseline, work.resolve("dump"));
    DumpFailures failures = dumpFailures(m.component(), work.resolve("dump"), false);
    if (failures.problem() != null) return new Verdict(m, "—", "harness error", "", "", 0, failures.problem(), secs(started), changed);
    String line = "applies, compiles, changed " + changed;
    if (!failures.other().isEmpty()) line += " (" + failures.other().size() + " ended by another component: " + failures.other().getFirst() + ")";
    return new Verdict(m, "—", changed == 0 ? "not applicable" : "survived", "", "", 0, line, secs(started), changed);
  }

  /** {@code --check-patches [--with-waiting]}: each {@code java-patch} entry's patch applies, the module compiles, and {@code changed} is counted; no suite. Exit 0 when every entry does. */
  static int checkPatches(List<Mutant> mutants) throws Exception {
    boolean bad = false;
    if (mutants.stream().anyMatch(Mutant::isPatch)) {
      Result build = buildFixtures();
      if (build.exit() != 0) throw new IOException("fixtures build failed: " + build.out());
      preparePlants(mutants);
    }
    for (Mutant m : mutants) {
      if (m.isLeanPatch()) {
        bad |= checkTvPatch(m);
        continue;
      }
      if (!m.isPatch()) {
        continue;
      }
      long t0 = System.nanoTime();
      String refusal = patchRefusal(m);
      String line;
      if (refusal != null) {
        line = refusal;
        bad = true;
      } else {
        Path work = scratch.resolve("m").resolve(m.id());
        copyLean(work.resolve("root"));
        Planted p = plant(m.component(), patchPath(root, m.id()), work);
        if (p.cli() == null) {
          line = p.status() + ": " + p.detail();
          bad = true;
        } else {
          Result d = dump(p.cli(), work.resolve("dump"));
          if (d.exit != 0) {
            line = "`fixtures dump` fails with the mutant's CLI: " + tail(d.out);
            bad = true;
          } else {
            int changed = changedParts(patchControlDump(m.component()), work.resolve("dump"));
            DumpFailures failures = dumpFailures(m.component(), work.resolve("dump"), false);
            if (failures.problem() != null) {
              line = failures.problem();
              bad = true;
            } else {
              line = "applies, compiles, changed " + changed + (changed == 0 ? " (no fixture part is changed" + (withWaiting ? "" : "; the fixtures that wait are not counted without --with-waiting") + ")" : "");
              if (!failures.other().isEmpty()) line += " (" + failures.other().size() + " ended by another component: " + failures.other().getFirst() + ")";
              bad |= changed == 0 && withWaiting;
            }
          }
        }
      }
      System.out.printf("%-40s %s (%.0f s)%n", m.id(), line, secs(t0));
      if (!keep) {
        Path directory = scratch.resolve("m").resolve(m.id());
        if (Files.exists(directory)) deleteTree(directory);
      }
    }
    return bad ? 1 : 0;
  }

  // ---- the memo (M2-budget4)

  /** Where verdicts and controls are kept, or {@code null} with {@code --no-memo}. */
  static Path memo;

  /** The verdicts worth keeping: a harness error may be the machine's. */
  static final Set<String> KEPT = Set.of("caught", "survived", "does not compile", "not applicable", "equivalent");

  static String sha(String... parts) throws Exception {
    MessageDigest d = MessageDigest.getInstance("SHA-256");
    for (String p : parts) {
      d.update(p.getBytes(StandardCharsets.UTF_8));
      d.update((byte) 0);
    }
    return hex(d.digest());
  }

  static String hex(byte[] b) {
    StringBuilder sb = new StringBuilder();
    for (byte x : b) {
      sb.append(String.format("%02x", x));
    }
    return sb.toString();
  }

  /** The hash of the files (path and content; a path that is not a file counts as gone). */
  static String hashFiles(Path dir, List<String> rels) throws Exception {
    MessageDigest all = MessageDigest.getInstance("SHA-256");
    for (String rel : rels.stream().sorted().toList()) {
      Path f = dir.resolve(rel);
      all.update(rel.getBytes(StandardCharsets.UTF_8));
      all.update((byte) 0);
      all.update(Files.isRegularFile(f) ? MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(f)) : new byte[] {'g', 'o', 'n', 'e'});
    }
    return hex(all.digest());
  }

  /** Every checkout-listed file's path and bytes, including all of {@code STATUS.md}; no pathspec or separate STATUS parser. */
  static String codeKey(Path dir) throws Exception {
    Result ls = run(dir, List.of("git", "ls-files", "-z", "-co", "--exclude-standard"), Map.of(), 120);
    if (ls.exit != 0) {
      throw new IOException("git ls-files fails: " + ls.out);
    }
    List<String> files = new ArrayList<>();
    for (String f : ls.out.split("\0")) {
      if (!f.isEmpty()) {
        files.add(f);
      }
    }
    return sha("files", hashFiles(dir, files));
  }

  /** The tools: the JDK that runs this and the children, the platform, Lake and the Lean it brings. */
  static String tools() throws Exception {
    if (lakeVersion == null) throw new IOException("phase A must read the pinned Lake version");
    MessageDigest installed = MessageDigest.getInstance("SHA-256");
      for (var jar : new TreeMap<>(installedEntries).entrySet()) {
        installed.update(jar.getKey().getBytes(StandardCharsets.UTF_8));
        installed.update((byte) 0);
          for (var entry : new TreeMap<>(jar.getValue()).entrySet()) {
            installed.update(entry.getKey().getBytes(StandardCharsets.UTF_8));
            installed.update((byte) 0);
            installed.update(MessageDigest.getInstance("SHA-256").digest(entry.getValue()));
          }
      }
    MessageDigest image = MessageDigest.getInstance("SHA-256");
    try (var input = Files.newInputStream(Path.of(System.getProperty("java.home"), "lib/modules"))) {
      byte[] buffer = new byte[65536];
      int n;
      while ((n = input.read(buffer)) >= 0) image.update(buffer, 0, n);
    }
    return String.join("\n", System.getProperty("java.vm.version"), System.getProperty("java.vendor"), System.getProperty("os.name") + " " + System.getProperty("os.arch"),
        lakeVersion, "installed=" + hex(installed.digest()), "jdk-image=" + hex(image.digest()),
        "launch=" + new TreeMap<>(localEnvironment()));
  }

  /** The key of an entry's verdict: the entry, the code and the tools ({@code stamp}). */
  static String memoKey(Mutant m, String stamp) throws Exception {
    return sha("RunCatalog verdict 2", tier, m.id(), m.component(), m.target(), m.kind(), m.replacement(), m.jvms(), m.caughtBy(), String.valueOf(m.rewrite()), String.valueOf(m.bug()), String.valueOf(m.spec()),
        m.isPatch() || m.isLeanPatch() ? patchDigest(root, m) : "", proofDigest(root, m), stamp);
  }

  /** The SHA-256 of an entry's patch file under {@code dir}, or {@code no patch}: a verdict is kept under the bytes of the patch it was made with. */
  static String patchDigest(Path dir, Mutant m) throws Exception {
    Path p = patchPath(dir, m);
    return Files.isRegularFile(p) ? hex(MessageDigest.getInstance("SHA-256").digest(entryBytes(p))) : "no patch";
  }

  static Path entryPath(Path dir, String key) {
    return dir.resolve(key.substring(0, 2)).resolve(key);
  }

  static String escape(String s) {
    return s.replace("\\", "\\\\").replace("\n", "\\n").replace("\r", "\\r").replace("\t", "\\t");
  }

  static String unescape(String s) {
    StringBuilder sb = new StringBuilder();
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      if (c == '\\' && i + 1 < s.length()) {
        char n = s.charAt(++i);
        sb.append(n == 'n' ? '\n' : n == 'r' ? '\r' : n == 't' ? '\t' : n);
      } else {
        sb.append(c);
      }
    }
    return sb.toString();
  }

  static String encode(Verdict v) {
    StringBuilder text = new StringBuilder("status=" + escape(v.status()) + "\nop=" + escape(v.op()) + "\nsuite=" + escape(v.suite()) + "\nprofile=" + escape(v.profile()) + "\nmismatches=" + v.mismatches()
        + "\nseconds=" + v.seconds() + "\nchanged=" + v.changed() + "\ndetail=" + escape(v.detail()) + "\nattempts=" + v.attempts().size() + "\n");
    for (int i = 0; i < v.attempts().size(); i++) {
      Attempt a = v.attempts().get(i);
      text.append("attempt.").append(i).append('=').append(escape(String.join("\t", escape(a.suite()), escape(a.profile()), String.valueOf(a.exit()),
          String.valueOf(a.rows()), String.valueOf(a.rowsToFirstMismatch()), escape(a.first()), escape(a.detection()), escape(a.check())))).append('\n');
    }
    return text.toString();
  }

  /** The verdict an entry holds, or {@code null} when it is not one. */
  static Verdict decode(Mutant m, String text) {
    Map<String, String> kv = new HashMap<>();
    for (String l : text.split("\n")) {
      int eq = l.indexOf('=');
      if (eq > 0) {
        kv.put(l.substring(0, eq), unescape(l.substring(eq + 1)));
      }
    }
    try {
      if (!KEPT.contains(kv.get("status")) || kv.get("op") == null || kv.get("suite") == null || kv.get("profile") == null || kv.get("detail") == null) {
        return null;
      }
      List<Attempt> attempts = new ArrayList<>();
      int count = Integer.parseInt(kv.getOrDefault("attempts", "0"));
      if (count < 0 || count > 100) return null;
      for (int i = 0; i < count; i++) {
        String[] a = kv.get("attempt." + i).split("\t", -1);
        if (a.length != 8) return null;
        attempts.add(new Attempt(unescape(a[0]), unescape(a[1]), Integer.parseInt(a[2]), Long.parseLong(a[3]), Long.parseLong(a[4]), unescape(a[5]), unescape(a[6]), unescape(a[7])));
      }
      return new Verdict(m, kv.get("op"), kv.get("status"), kv.get("suite"), kv.get("profile"), Integer.parseInt(kv.get("mismatches")), kv.get("detail"), Double.parseDouble(kv.get("seconds")),
          kv.containsKey("changed") ? Integer.parseInt(kv.get("changed")) : -1, attempts);
    } catch (RuntimeException e) {
      return null;
    }
  }

  static Verdict load(Path dir, String key, Mutant m) {
    try {
      Path p = entryPath(dir, key);
      return Files.isRegularFile(p) ? decode(m, Files.readString(p)) : null;
    } catch (IOException e) {
      return null;
    }
  }

  /** Writes a text to the entry, through a temporary name (a reader never sees half of it). */
  static void put(Path dir, String key, String text) throws IOException {
    Path p = entryPath(dir, key);
    Files.createDirectories(p.getParent());
    Path tmp = p.resolveSibling(key + ".tmp" + ProcessHandle.current().pid() + "-" + Thread.currentThread().threadId());
    Files.writeString(tmp, text);
    Files.move(tmp, p, java.nio.file.StandardCopyOption.REPLACE_EXISTING, java.nio.file.StandardCopyOption.ATOMIC_MOVE);
  }

  static void store(Path dir, String key, Verdict v) throws IOException {
    if (KEPT.contains(v.status())) {
      put(dir, key, encode(v));
    }
  }

  /** The head of the checkout, short. */
  static String head() throws Exception {
    if (snapshotHead == null) throw new IOException("phase A must read HEAD");
    return snapshotHead;
  }

  /** The cells of a table row, or {@code null} when the line is not a row of the table of mutants. */
  static String[] cells(String line) {
    if (!line.startsWith("| ") || !line.endsWith(" |")) {
      return null;
    }
    String[] c = line.substring(2, line.length() - 2).split("(?<!\\\\)\\|", -1);
    for (int i = 0; i < c.length; i++) {
      c[i] = c[i].strip();
    }
    return c.length == 9 && !c[0].equals("Mutant ID") && !c[0].startsWith("---") ? c : null;
  }

  /** The verdict a row says, as far as the totals and the notes need it (the mismatches and the seconds are the row's own text). */
  static Verdict fromRow(Mutant m, String[] c) {
    String r = c[4];
    String status = r.startsWith("caught") ? "caught" : r.startsWith("**survived**") ? "survived" : r.startsWith("**does not compile**") ? "does not compile"
        : r.startsWith("**not applicable**") ? "not applicable" : r.startsWith("**stale**") ? "stale" : r.startsWith("**equivalent**") ? "equivalent" : "harness error";
    String detail = r.contains("**: ") ? r.substring(r.indexOf("**: ") + 4).replace("\\|", "|") : "";
    return new Verdict(m, c[2], status, c[5].equals("\u2014") ? "" : c[5].replace("`", ""), c[6].equals("\u2014") ? "" : c[6], 0, detail, 0);
  }

  static final String RERUN = "Rerun (`--only`) on ";

  /**
   * The section after a run of some entries ({@code --only} with {@code --splice}): the record's rows for the entries that ran are replaced by the new
   * ones, every other row, the notes and the control are as they were, and the totals are counted again over the rows. {@code null} when the record
   * has no table to update (the caller writes the whole section).
   */
  static String renderPartial(String record, List<Verdict> now, List<Mutant> catalog, String control, int fromMemo, String date, String head) {
    int from = record.indexOf("## Mutant Testing");
    if (from < 0) {
      return null;
    }
    int to = record.indexOf("\n## ", from + 1);
    String old = record.substring(from, to < 0 ? record.length() : to + 1);
    Map<String, Mutant> byId = new LinkedHashMap<>();
    catalog.forEach(m -> byId.put(m.id(), m));
    Map<String, Row> oldRows = new HashMap<>();
    String dateLine = null;
    String oldControl = null;
    String oldRerun = null;
    for (String l : old.split("\n")) {
      String[] c = cells(l);
      if (c != null && byId.containsKey(c[0])) {
        oldRows.put(c[0], new Row(fromRow(byId.get(c[0]), c), l));
      } else if (l.startsWith("Date ") && dateLine == null) {
        dateLine = l;
      } else if (l.startsWith("Control: ") && oldControl == null) {
        oldControl = l.substring("Control: ".length()).replaceFirst("\\.$", "");
      } else if (l.startsWith(RERUN) && oldRerun == null) {
        oldRerun = l;
      }
    }
    if (oldRows.isEmpty() || dateLine == null || oldControl == null) {
      return null;
    }
    Map<String, Verdict> nowById = new HashMap<>();
    now.forEach(v -> nowById.put(v.m().id(), v));
    List<Row> rows = new ArrayList<>();
    for (Mutant m : catalog) {
      if (nowById.containsKey(m.id())) {
        rows.add(new Row(nowById.get(m.id()), rowLine(nowById.get(m.id()))));
      } else if (oldRows.containsKey(m.id())) {
        rows.add(oldRows.get(m.id()));
      }
    }
    Set<String> ids = new java.util.HashSet<>(nowById.keySet());
    if (oldRerun != null && oldRerun.contains("`: ") && oldRerun.contains(". Their rows")) {
      Matcher x = Pattern.compile("`([^`]+)`").matcher(oldRerun.substring(oldRerun.indexOf("`: ") + 3, oldRerun.indexOf(". Their rows")));
      while (x.find()) {
        ids.add(x.group(1));
      }
    }
    String named = catalog.stream().map(Mutant::id).filter(ids::contains).map(i -> "`" + i + "`").collect(java.util.stream.Collectors.joining(", "));
    String rerun = RERUN + date + ", commit `" + head + "`: " + named + ". Their rows are from the reruns, the others from the run of the line above; the control of the latest rerun: "
        + control + (fromMemo > 0 ? ". " + fromMemo + " of its entries came from the memo (their Time is that of the run that made them)" : "") + ".";
    return section(rows, oldControl, dateLine, rerun);
  }

  // ---- the record

  static String render(List<Verdict> vs, int catalogSize, String control) throws Exception {
    List<Row> rows = new ArrayList<>();
    for (Verdict v : vs) {
      rows.add(new Row(v, rowLine(v)));
    }
    String date = "Date " + LocalDate.now() + ", commit `" + head() + "` (the entries of `mutation/catalog.toml`, " + catalogSize + " of them, " + vs.size() + " run), "
        + lakeVersion.split("\n")[0] + ".";
    return section(rows, control, date, null);
  }

  /** A row of the table with the verdict it says (for a row read back, the part of the verdict the totals and the notes use). */
  record Row(Verdict v, String line) {}

  static String rowLine(Verdict v) {
    String changed = v.changed() < 0 ? "" : " (changed " + v.changed() + ")";
    String result = switch (v.status()) {
      case "caught" -> v.m().isPatch() || v.m().isLeanPatch() ? "caught: " + v.op() + changed : "caught";
      case "survived" -> "**survived**" + changed;
      case "does not compile" -> "**does not compile**: " + v.detail().replace("|", "\\|");
      case "stale" -> "**stale**: " + v.detail().replace("|", "\\|");
      case "not applicable" -> "**not applicable**" + changed;
      case "equivalent" -> "**equivalent**: " + v.detail().replace("|", "\\|");
      default -> "**harness error**: " + v.detail().replace("|", "\\|");
    };
    String mism = !v.status().equals("caught") ? "\u2014" : v.suite().startsWith("proofs:") ? "build fails: " + v.detail().replace("|", "\\|")
        : v.suite().startsWith("evidence:") || v.suite().startsWith("tvcheck:") || v.suite().startsWith("review:") ? "fails: " + v.detail().replace("|", "\\|")
        : v.mismatches() + (v.detail().isEmpty() ? "" : " (" + v.detail() + ")");
    String caughtBy = v.m().caughtBy().length() > 60 ? v.m().caughtBy().substring(0, 57) + "..." : v.m().caughtBy();
    return String.format("| %s | `%s` | %s | %s | %s | %s | %s | %s | %.0f s |", v.m().id(), v.m().target(), v.op(), caughtBy.replace("|", "\\|"),
        result, v.suite().isEmpty() ? "\u2014" : "`" + v.suite() + "`", v.profile().isEmpty() ? "\u2014" : v.profile(), mism, v.seconds());
  }

  /** The section: the notes, the control, the totals counted over the rows, the table. {@code rerun} is a paragraph after the date line, or {@code null}. */
  static String section(List<Row> rows, String control, String dateLine, String rerun) {
    List<Verdict> vs = rows.stream().map(Row::v).toList();
    long caught = vs.stream().filter(v -> v.status().equals("caught")).count();
    long conf = vs.stream().filter(v -> v.status().equals("caught") && v.suite().startsWith("conformance:")).count();
    long proofs = vs.stream().filter(v -> v.status().equals("caught") && v.suite().startsWith("proofs:")).count();
    long diff = vs.stream().filter(v -> v.status().equals("caught") && v.suite().startsWith("diff:")).count();
    List<Verdict> survived = vs.stream().filter(v -> v.status().equals("survived")).toList();
    long nocompile = vs.stream().filter(v -> v.status().equals("does not compile")).count();
    List<Verdict> notApplicable = vs.stream().filter(v -> v.status().equals("not applicable")).toList();
    long errors = vs.stream().filter(v -> v.status().equals("harness error")).count();
    long equivalent = vs.stream().filter(v -> v.status().equals("equivalent")).count();
    List<Verdict> stale = vs.stream().filter(v -> v.status().equals("stale")).toList();
    StringBuilder sb = new StringBuilder();
    sb.append("## Mutant Testing\n\n");
    sb.append("Produced by `java mutation/RunCatalog.java --splice docs/runs/<milestone>.md`; do not edit by hand, run it again.\n");
    sb.append(dateLine).append("\n\n");
    if (rerun != null) {
      sb.append(rerun).append("\n\n");
    }
    sb.append("For each entry: `lean/` is copied to a scratch directory outside the worktree, the definition named by `target` is replaced by `replacement`, ")
        .append("and `lake build AchatesExec` (with `conformance` when that suite is named) runs in the copy. Then the suites the entry's `caught_by` names run, cheapest first, ")
        .append("and the entry is caught when one of them fails; the table says which one did:\n\n")
        .append("- `conformance:<op>`: `achates conformance --root <copy> --ops <op> --profile smoke`, and when that passes `--profile quick`. ")
        .append("`<op>` is the target's operation; a definition that is no operation (`Java.checkDivisor`, `JExn.arithmeticException`) ")
        .append("is given the operation its `caught_by` names, else `all`.\n")
        .append("- `proofs:<module>`: `lake build <module>` in the copy; a build that fails is a catch.\n")
        .append("- `diff:<profile>`: `achates diff --method all --profile <profile>` over the fixtures and the generated seed set, run on the copy; a failing method is a catch. A mutant's run ends at its first mismatch (`--stop-at-first-mismatch`), so its mismatch count is that of the rows that ran; the control run of the unmutated copy runs every row.\n\n")
        .append("An entry that names no suite is run through conformance.\n\n")
        .append("An entry of kind `ir-rewrite` or `lean-rewrite` (M2-T11) plants a bug in the output of the structurer or of the emitter instead of replacing a definition: ")
        .append("`achates diff --ir-rewrite <name>` rewrites every IR document between the lifter and the emitter, `--lean-rewrite <name>` the generated Lean before it is built ")
        .append("(`docs/notes/mutation.md` fixes what each rewrite matches), on a copy of `lean/` and the checkout's build outputs; the suite is the `diff:<profile>` its `caught_by` names. ")
        .append("A rewrite that matches no place in any document of the run is **not applicable**, which is a coverage gap for the test writer and never a catch; ")
        .append("a package of the mutated Lean that does not build is \"does not compile\", never a catch.\n\n")
        .append("An entry of kind `java-patch` (M3-T18) plants a bug in the source of a trusted Java component: `mutation/patches/<id>.patch` is applied to a scratch copy of `frontend/<component>/src/main/java`, ")
        .append("the module is compiled with the build's options and its jar replaced in a copy of the CLI install, and `diff:<profile>` or `evidence:all` runs with that CLI on a scratch root and memo store, ")
        .append("after the same module built from the unpatched sources has passed it. `changed` is the number of fixture parts whose IR document, manifest or Lean differs from the control's, or whose extraction now fails; ")
        .append("*caught* says how (mismatch, heap violation, verdict or reasons, error). A patch that no longer applies is **stale** (a finding for a builder, never a catch or a survivor); ")
        .append("with `changed` 0 and every suite passing the entry is **not applicable**, a gap for the test writer. No patch text is printed (`docs/notes/mutation.md`, \"Java patches\").\n\n");
    sb.append("Control: ").append(control).append(".\n\n");
    sb.append("**").append(vs.size()).append(" mutants: ").append(caught).append(" caught (conformance ").append(conf).append(", proofs ").append(proofs)
        .append(", diff ").append(diff).append("), ").append(survived.size()).append(" survived, ").append(nocompile).append(" do not compile");
    if (!notApplicable.isEmpty()) {
      sb.append(", ").append(notApplicable.size()).append(" not applicable");
    }
    if (!stale.isEmpty()) {
      sb.append(", ").append(stale.size()).append(" stale");
    }
    if (errors > 0) {
      sb.append(", ").append(errors).append(" harness errors");
    }
    if (equivalent > 0) sb.append(", ").append(equivalent).append(" equivalent");
    sb.append(".**\n\n");
    sb.append("| Mutant ID | Target | Op | Catalog `caught_by` | Result | Caught by | Profile | Mismatches | Time |\n");
    sb.append("|---|---|---|---|---|---|---|---|---|\n");
    for (Row r : rows) {
      sb.append(r.line()).append('\n');
    }
    sb.append('\n');
    if (survived.isEmpty() && nocompile == 0 && notApplicable.isEmpty() && stale.isEmpty()) {
      sb.append("No survivors.\n\n");
    } else {
      for (Verdict v : vs) {
        if (v.status().equals("survived")) {
          sb.append("Survivor `").append(v.m().id()).append("` (`").append(v.m().target()).append("`, ").append(v.m().jvms())
              .append("): passed every suite it names (").append(suitesOf(v.m()).stream().map(Suite::label).collect(java.util.stream.Collectors.joining(", ")))
              .append("); the catalog expected `").append(v.m().caughtBy()).append("`.\n");
        }
        if (v.status().equals("stale")) {
          sb.append("Stale `").append(v.m().id()).append("`: the patch does not apply to the tree (").append(v.detail()).append("): a trusted change moved the code; the patch is a builder's to refresh.\n");
        }
        if (v.status().equals("not applicable") && v.m().isPatch()) {
          sb.append("Not applicable `").append(v.m().id()).append("` (`").append(v.m().target())
              .append("`): the patch changes no fixture part (changed 0) and every suite passes: no fixture reaches the bug (a gap in the fixtures).\n");
        } else if (v.status().equals("not applicable")) {
          sb.append("Not applicable `").append(v.m().id()).append("` (`").append(v.m().target()).append("`, ").append(v.m().jvms())
              .append("): the rewrite matched no place in any document of `").append(v.suite()).append("`: no fixture or generated program has its pattern, so the suite was not tried against it (a gap in the fixtures).\n");
        }
        if (v.status().equals("does not compile")) {
          sb.append("Does not compile `").append(v.m().id()).append("`: ").append(v.detail()).append("\n");
        }
      }
      sb.append('\n');
    }
    return sb.toString();
  }

  static String splice(String record, String section) {
    int from = record.indexOf("## Mutant Testing");
    if (from < 0) {
      throw new IllegalStateException("the record has no `## Mutant Testing` section to replace");
    }
    int to = record.indexOf("\n## ", from + 1);
    return record.substring(0, from) + section + (to < 0 ? "" : record.substring(to + 1));
  }

  /** Write only if the checkout still has the frozen record; retain the section separately otherwise. */
  static void spliceRecord(Path record, Path destination, String section, Path beside) throws IOException {
    String original = Files.readString(record);
    if (!java.util.Arrays.equals(Files.readAllBytes(destination), Files.readAllBytes(record))) {
      Files.writeString(beside, section);
      throw new IOException("SPLICE_CHANGED: " + destination + "; section written to " + beside);
    }
    Files.writeString(destination, splice(original, section));
  }

  // ---- the self-test

  private static final String SELF_CATALOG = """
      [[mutant]]
      id = "rt-x"
      component = "runtime"
      target = "Java.ishl"
      kind = "replace-def"
      replacement = \"\"\"
      def Java.ishl (a s : JInt) : JInt := a
      \"\"\"
      jvms = "§6.5 ishl"
      caught_by = "conformance:ishl"

      [[mutant]]
      id = "ir-break-outer"
      component = "structure"
      kind = "ir-rewrite"
      rewrite = "break-outer"
      jvms = "§6.5 goto"
      caught_by = "diff:smoke, then diff:quick; tests/fixtures/java/tricky/NestedLoops.java"

      [[mutant]]
      id = "lean-tuple-swap"
      component = "emit"
      kind = "lean-rewrite"
      rewrite = "tuple-swap"
      jvms = "none"
      caught_by = "diff:quick"

      [[mutant]]
      id = "own-x"
      component = "own"
      kind = "java-patch"
      bug = "The checker accepts a store of a row of a parameter into a slot."
      spec = "docs/ownership.md section 6, rule: params-borrowed"
      caught_by = "diff:smoke, then diff:quick; evidence:all; OwnStoreRowAlias"
      """;

  private static void check(List<String> failed, String what, boolean ok) {
    if (!ok) {
      failed.add(what);
    }
  }

  private static boolean refused(String catalog) {
    try {
      parse(catalog);
      return false;
    } catch (IllegalArgumentException e) {
      return true;
    }
  }

  /** Checks of the runner without mutant builds or suites. Returns the ones that fail. */
  static List<String> selfTest() {
    List<String> f = new ArrayList<>();
    try { structuralChecks(f); }
    catch (Exception e) { f.add("structural checks stopped: " + e); }
    try { commandProgressChecks(f); }
    catch (Exception e) { f.add("command progress checks ran into " + e); }
    closingChecks(f);
    try { beforeRunChecks(f); manifestChecks(f); documentChecks(f); }
    catch (Exception e) { f.add("C1-S5-f1 checks stopped: " + e); }
    try { standinChecks(f); }
    catch (Exception e) { f.add("stand-in checks ran into " + e); }
    try { ownerEnvironmentChecks(f); }
    catch (Exception e) { f.add("owner environment checks ran into " + e); }
    try { sourceChecks(f); }
    catch (Exception e) { f.add("source boundary checks ran into " + e); }
    try {
      frozenInputChecks(f);
    } catch (Exception e) {
      f.add("MC5 frozen-input checks ran into " + e);
    }
    try { parallelOwnerChecks(f); }
    catch (Exception e) { f.add("MC5 parallel-owner checks ran into " + e); }
    try { blockedOpenChecks(f); }
    catch (Exception e) { f.add("MC5 blocked-open checks ran into " + e); }
    try {
      javacMemoryChecks(f);
      installedEntryChecks(f);
      plantClassPathChecks(f);
    } catch (Exception e) {
      f.add("the in-memory javac and rule R checks ran into " + e);
    }
    List<Mutant> ms = parse(SELF_CATALOG);
    check(f, "four entries", ms.size() == 4);
    check(f, "a replace-def is not a rewrite", !ms.get(0).isRewrite() && ms.get(0).target().equals("Java.ishl"));
    check(f, "an ir-rewrite is one, with its name and component", ms.get(1).isRewrite() && ms.get(1).rewrite().equals("break-outer") && ms.get(1).component().equals("structure"));
    check(f, "a lean-rewrite is one", ms.get(2).isRewrite() && ms.get(2).kind().equals("lean-rewrite") && ms.get(2).rewrite().equals("tuple-swap"));
    Mutant sem = new Mutant("sem-probe", "runtime", "Sem.runStmt", "replace-def", "def Sem.runStmt := x", "", "diff:quick", null);
    check(f, "tv selects emit, own and Sem entries only", tvEligible(ms.get(2)) && tvEligible(sem) && !tvEligible(ms.get(0)) && !tvEligible(ms.get(1)));
    TvRecord tv = new TvRecord(ms.get(2), "missed", "caught", "not-run", "caught", "", "fixture | detail\nline");
    check(f, "tv records round-trip every catcher and detail", tv.equals(decodeTv(ms.get(2), encodeTv(tv))));
    check(f, "tv survivor classes distinguish sound checker over-listing, reach and gaps",
        survivorClass(new Mutant("own", "own", "frontend/own", "java-patch", "", "", "diff:quick", null), 1).equals("checker over-listing (sound)")
            && survivorClass(ms.get(2), 0).equals("unreached construct") && survivorClass(ms.get(2), 1).equals("gap"));
    check(f, "a rewrite entry's suites are its diff suites in the order written", suitesOf(ms.get(1)).equals(List.of(new Suite("diff", "smoke"), new Suite("diff", "quick"))));
    check(f, "a rewrite entry with one suite", suitesOf(ms.get(2)).equals(List.of(new Suite("diff", "quick"))));
    String ir = SELF_CATALOG.substring(SELF_CATALOG.indexOf("[[mutant]]\nid = \"ir-break-outer\""), SELF_CATALOG.indexOf("[[mutant]]\nid = \"lean-tuple-swap\""));
    check(f, "the ir entry alone is valid", !refused(ir));
    check(f, "an ir-rewrite without a rewrite is refused", refused(ir.replace("rewrite = \"break-outer\"\n", "")));
    check(f, "an ir-rewrite of the emitter's component is refused", refused(ir.replace("component = \"structure\"", "component = \"emit\"")));
    check(f, "an ir-rewrite of the runtime component is refused", refused(ir.replace("component = \"structure\"", "component = \"runtime\"")));
    check(f, "a rewrite caught by conformance is refused", refused(ir.replace("diff:smoke, then diff:quick", "conformance:ishl")));
    check(f, "a rewrite caught by a proof is refused", refused(ir.replace("diff:smoke, then diff:quick", "proofs:AchatesProof.Runtime")));
    check(f, "a rewrite with no suite is refused", refused(ir.replace("diff:smoke, then diff:quick; ", "")));
    check(f, "an unknown kind is refused", refused(ir.replace("ir-rewrite", "ir-mangle")));
    check(f, "a lean-rewrite of the lifter's component is refused", refused(SELF_CATALOG.replace("component = \"emit\"", "component = \"lift\"")));
    check(f, "a replace-def without a target is refused", refused(SELF_CATALOG.replace("target = \"Java.ishl\"\n", "")));
    try {
      javaPatchChecks(f, ms, ir);
    } catch (Exception e) {
      f.add("the java-patch checks ran into " + e);
    }
    try {
      leanPatchChecks(f);
    } catch (Exception e) {
      f.add("the lean-patch checks ran into " + e);
    }

    Mutant m = ms.get(1);
    Suite quick = new Suite("diff", "quick");
    String summary = "diff, profile quick\n12 method(s) in 3 unit(s): %d pass, %d fail, 0 not modeled, %d error(s); 900 row(s), %d mismatch(es); 0 memoized\n";
    check(f, "the report line is read", new Matched("ir-rewrite:break-outer", 4, 2, 1, 0).equals(matched("rewrite=ir-rewrite:break-outer places=4 units=2 changed=1 skipped=0\n")));
    check(f, "a line that is not a report is not one", matched("error: no such option") == null && matched("") == null);
    check(f, "no report: harness error", judge(m, quick, new Result(2, "usage"), null, 1).status().equals("harness error"));
    check(f, "no place and a passing run: not applicable", judge(m, quick, new Result(0, String.format(summary, 12, 0, 0, 0)), new Matched("x", 0, 0, 0, 0), 1).status().equals("not applicable"));
    check(f, "no place and a failing run: harness error, never a catch", judge(m, quick, new Result(1, String.format(summary, 11, 1, 0, 3)), new Matched("x", 0, 0, 0, 0), 1).status().equals("harness error"));
    check(f, "places and a passing run: survived", judge(m, quick, new Result(0, String.format(summary, 12, 0, 0, 0)), new Matched("x", 4, 2, 1, 0), 1).status().equals("survived"));
    Verdict caught = judge(m, quick, new Result(1, String.format(summary, 9, 3, 0, 40)), new Matched("x", 4, 2, 1, 0), 1);
    check(f, "places and a failing method: caught, with its mismatches", caught.status().equals("caught") && caught.mismatches() == 40 && caught.suite().equals("diff:quick"));
    String lake = "p.A#f(I)I (c/p): error: L1: `lake build` failed in /scratch: error: type mismatch\n" + String.format(summary, 11, 0, 1, 0);
    check(f, "places and a package that does not build: does not compile, never caught", judge(m, quick, new Result(1, lake), new Matched("x", 4, 2, 1, 0), 1).status().equals("does not compile"));
    check(f, "a failure with a mismatch beside an error is a catch", judge(m, quick, new Result(1, lake.replace(String.format(summary, 11, 0, 1, 0), String.format(summary, 9, 2, 1, 5))), new Matched("x", 4, 2, 1, 0), 1).status().equals("caught"));
    check(f, "places and an exit of 2: harness error", judge(m, quick, new Result(2, "usage"), new Matched("x", 4, 2, 1, 0), 1).status().equals("harness error"));
    check(f, "places and no summary on exit 1: harness error", judge(m, quick, new Result(1, "boom"), new Matched("x", 4, 2, 1, 0), 1).status().equals("harness error"));
    check(f, "planting a rewrite that drops a document component fails before any run",
        plantingFailed(judge(m, quick, new Result(1, "tests/fixtures/java/p/A.java:1: ir-extract-failed: javac: V-CST-1\n45 error(s) before any run\n"),
            new Matched("ir-rewrite:drop-else", 2, 1, 1, 0), 1)));
    check(f, "planting never accepts a package build without f5's L1",
        plantingFailed(judge(m, quick, new Result(1, lake.replace("L1: ", "")), new Matched("x", 4, 2, 1, 0), 1)));
    check(f, "planting accepts no-op and oracle failures without keeping catches", !plantingFailed(caught)
        && !plantingFailed(new Verdict(m, "—", "not applicable", "", "", 0, "", 1)));
    check(f, "one-per-path keeps the first entry of each kind and component in catalog order",
        onePerPath(List.of(ms.get(2), ms.get(1), ms.get(0), ms.get(1), ms.get(3), ms.get(0))).equals(List.of(ms.get(2), ms.get(1), ms.get(0), ms.get(3))));
    check(f, "planting takes only the first declared suite, at smoke", plantingSuite(ms.get(2)).equals(new Suite("diff", "smoke"))
        && plantingSuite(ms.get(0)).equals(new Suite("conformance", "all")));

    try {
      suiteReadingChecks(f, ms);
    } catch (Exception e) {
      f.add("the suite and Lake reading checks ran into " + e);
    }

    check(f, "a mutant's differential stops at its first mismatch, the control's does not", mutantDiff(List.of("--ir-rewrite", "x")).equals(List.of("--ir-rewrite", "x", STOP))
        && mutantDiff(List.of()).equals(List.of(STOP)));
    check(f, "a patch differential keeps its selected fixture paths after the stopping option",
        patchSuiteCommand("cli", "root", "built", new Suite("diff", "quick"), 1, true, "quick", null,
            List.of("--generated", "0", "tests/fixtures/java/tricky/AlgoAdler.java"))
            .equals(List.of("cli", "diff", "--method", "all", "--profile", "quick", "--mutation-rows", "--root", "root", "--built", "built",
                "--jobs", "1", STOP, "--generated", "0", "tests/fixtures/java/tricky/AlgoAdler.java")));

    String record = "# R\n\n## Mutant Testing\nold\n\n## Next\ntext\n";
    check(f, "the splice replaces the section only", splice(record, "## Mutant Testing\nnew\n\n").equals("# R\n\n## Mutant Testing\nnew\n\n## Next\ntext\n"));
    try {
      memoChecks(f, ms);
    } catch (Exception e) {
      f.add("the memo checks ran into " + e);
    }
    try {
      applyChecks(f, ms.get(0));
      applyFormChecks(f);
    } catch (Exception e) {
      f.add("the apply checks ran into " + e);
    }
    try {
      c1Checks(f, ms);
    } catch (Exception e) {
      f.add("the C1 report checks ran into " + e);
    }
    return f;
  }

  // W and N copied verbatim from docs/notes/m5-mutdeep-f2-r7/Keys7.java, as round 8 requires.
  static final List<String> JAVAC_W = List.of(
      "compiler.err.cant.access", "compiler.err.cant.read.file", "compiler.err.error.reading.file", "compiler.err.io.exception",
      "compiler.err.file.not.found", "compiler.err.file.not.file", "compiler.err.file.not.directory", "compiler.err.bad.file.name",
      "compiler.err.class.cant.write", "compiler.err.error.writing.file", "compiler.err.no.output.dir", "compiler.err.source.cant.overwrite.input.file",
      "compiler.err.locn.bad.module-info", "compiler.err.locn.cant.get.module.name.for.jar", "compiler.err.locn.cant.read.directory",
      "compiler.err.locn.cant.read.file", "compiler.err.locn.invalid.arg.for.xpatch", "compiler.err.locn.module-info.not.allowed.on.patch.path",
      "compiler.err.module.not.found", "compiler.err.module.not.found.in.module.source.path", "compiler.err.module.not.found.on.module.source.path",
      "compiler.err.plugin.not.found", "compiler.err.preview.feature.disabled.classfile", "compiler.err.processorpath.no.processormodulepath",
      "compiler.warn.path.element.not.found", "compiler.warn.dir.path.element.not.found", "compiler.warn.dir.path.element.not.directory",
      "compiler.warn.invalid.path", "compiler.warn.invalid.archive.file", "compiler.warn.unexpected.archive.file", "compiler.warn.big.major.version",
      "compiler.warn.file.from.future", "compiler.warn.invalid.utf8.in.classfile", "compiler.warn.output.file.clash",
      "compiler.warn.outdir.is.in.exploded.module", "compiler.warn.locn.unknown.file.on.module.path", "compiler.warn.module.not.found",
      "compiler.warn.preview.feature.use.classfile",
      "compiler.err.multi-module.outdir.cannot.be.exploded.module", "compiler.err.invalid.path", "compiler.err.no.zipfs.for.archive",
      "compiler.err.duplicate.module.on.path", "compiler.err.file.sb.on.source.or.patch.path.for.module", "compiler.err.file.patched.and.msp",
      "compiler.err.not.in.module.on.module.source.path", "compiler.err.no.source.files", "compiler.warn.source.no.bootclasspath",
      "compiler.warn.source.no.system.modules.path");
  static final List<String> JAVAC_N = List.of(
      "compiler.err.warnings.and.werror", "compiler.err.cant.resolve.location", "compiler.err.cant.resolve.location.args", "compiler.err.doesnt.exist",
      "compiler.err.prob.found.req", "compiler.err.cant.apply.symbol", "compiler.err.already.defined", "compiler.err.expected",
      "compiler.err.not.def.public.cant.access", "compiler.err.report.access", "compiler.err.var.might.not.have.been.initialized",
      "compiler.err.missing.ret.stmt", "compiler.err.unreported.exception.need.to.catch.or.throw", "compiler.warn.possible.loss.of.precision",
      "compiler.warn.unchecked.assign", "compiler.warn.has.been.deprecated", "compiler.warn.redundant.cast");

  record TestDiagnostic(Diagnostic.Kind kind, String code, JavaFileObject source, long line) implements Diagnostic<JavaFileObject> {
    @Override public Diagnostic.Kind getKind() { return kind; }
    @Override public String getCode() { return code; }
    @Override public JavaFileObject getSource() { return source; }
    @Override public long getLineNumber() { return line; }
    @Override public long getPosition() { return line < 1 ? NOPOS : 0; }
    @Override public long getStartPosition() { return getPosition(); }
    @Override public long getEndPosition() { return getPosition(); }
    @Override public long getColumnNumber() { return line < 1 ? NOPOS : 1; }
    @Override public String getMessage(java.util.Locale locale) { return code; }
  }

  static void javacMemoryChecks(List<String> failures) throws Exception {
    Module module = ModuleLayer.boot().findModule("jdk.compiler").orElseThrow();
    Set<String> keys = javacKeys(module.getResourceAsStream("com/sun/tools/javac/resources/compiler.class"));
    Set<String> family = javacInputKeys();
    check(failures, "rule R's witnesses W are the running javac's input keys", JAVAC_W.size() == 48 && keys.containsAll(JAVAC_W) && family.containsAll(JAVAC_W));
    check(failures, "rule R's witnesses N are keys outside the input family", JAVAC_N.size() == 17 && keys.containsAll(JAVAC_N) && JAVAC_N.stream().noneMatch(family::contains));
    System.err.println("javac input family I: " + family.size() + " of " + keys.size() + " keys");
    new TreeSet<>(family).forEach(key -> System.err.println("  " + key));
    boolean absent = false;
    try { javacKeys(null); } catch (IOException expected) { absent = true; }
    check(failures, "a missing javac bundle is a harness error", absent);
    for (byte[] broken : List.of(new byte[0], new byte[] {0, 1, 2, 3},
        new byte[] {(byte) 0xca, (byte) 0xfe, (byte) 0xba, (byte) 0xbe, 0, 0, 0, 65, 0, 1})) {
      boolean refused = false;
      try { javacKeys(new ByteArrayInputStream(broken)); } catch (IOException expected) { refused = true; }
      check(failures, "a broken or keyless javac bundle is a harness error", refused);
    }
    byte[] source = "package p; public final class A { public static int f() { return unknown; } }".getBytes(StandardCharsets.UTF_8);
    var files = Map.of("p/A.java", source);
    Compilation bad = compileMemory(files, Map.of());
    check(failures, "a positioned refusal of source text is does not compile", !bad.ok() && javacRefused(bad.diagnostics(), files.keySet(), family));
    MemoryFile at = new MemoryFile("p/A.java", JavaFileObject.Kind.SOURCE, source);
    for (String key : family) for (Diagnostic.Kind kind : List.of(Diagnostic.Kind.ERROR, Diagnostic.Kind.WARNING, Diagnostic.Kind.MANDATORY_WARNING, Diagnostic.Kind.NOTE)) {
      check(failures, "input family diagnostic is a harness error even at a source position: " + kind + " " + key,
          !javacRefused(List.of(new TestDiagnostic(kind, key, at, 1)), files.keySet(), family));
    }
    check(failures, "a nonpositioned error is a harness error", !javacRefused(List.of(new TestDiagnostic(Diagnostic.Kind.ERROR, "compiler.err.cant.resolve.location", null, -1)), files.keySet(), family));
    check(failures, "a diagnostic outside the plant is a harness error", !javacRefused(List.of(new TestDiagnostic(Diagnostic.Kind.ERROR, "compiler.err.cant.resolve.location", at, 1)), Set.of("Other.java"), family));
    var warning = compileMemory(Map.of("p/W.java", "package p; public class W { public int f(int x) { return (int)x; } }".getBytes(StandardCharsets.UTF_8)), Map.of());
    check(failures, "a positioned Werror warning is does not compile", !warning.ok() && javacRefused(warning.diagnostics(), Set.of("p/W.java"), family));
    var library = compileMemory(Map.of("p/B.java", "package p; public final class B { public static int f() { return 7; } }".getBytes(StandardCharsets.UTF_8)), Map.of());
    var user = compileMemory(Map.of("p/U.java", "package p; public final class U { public static int f() { return B.f(); } }".getBytes(StandardCharsets.UTF_8)), library.classes());
    check(failures, "javac reads a classpath and sources held only in memory", library.ok() && user.ok() && user.classes().keySet().equals(Set.of("p/U.class")));
    Path temp = Files.createTempDirectory("catalog-javac-");
    try {
      Path installed = temp.resolve("module.jar");
      try (JarOutputStream jar = new JarOutputStream(Files.newOutputStream(installed))) {
        jar.putNextEntry(new ZipEntry("p/B.class")); jar.write(library.classes().get("p/B.class")); jar.closeEntry();
        jar.putNextEntry(new ZipEntry("resource.txt")); jar.write("kept".getBytes(StandardCharsets.UTF_8)); jar.closeEntry();
      }
      Map<String, byte[]> memory = readJars(List.of(installed));
      Files.delete(installed);
      var readAfterDelete = compileMemory(Map.of("p/U.java", "package p; public final class U { public static int f() { return B.f(); } }".getBytes(StandardCharsets.UTF_8)), memory);
      check(failures, "javac never reopens a jar after the runner's read", readAfterDelete.ok());
      boolean io = false;
      try { readJars(List.of(installed)); } catch (IOException expected) { io = true; }
      check(failures, "a failing jar read is a harness error before javac", io);
      // Restore the resource-bearing original solely for the runner's final jar write.
      try (JarOutputStream jar = new JarOutputStream(Files.newOutputStream(installed))) {
        for (var entry : memory.entrySet()) {
          jar.putNextEntry(new ZipEntry(entry.getKey())); jar.write(entry.getValue()); jar.closeEntry();
        }
      }
      Path planted = temp.resolve("planted.jar");
      writeMemoryJar(installed, user.classes(), planted);
      Map<String, byte[]> plantedBytes = readJars(List.of(planted));
      check(failures, "the runner writes classes only in its jar and preserves resources",
          plantedBytes.keySet().equals(Set.of("p/U.class", "resource.txt")) && new String(plantedBytes.get("resource.txt"), StandardCharsets.UTF_8).equals("kept"));
      try (var paths = Files.walk(temp)) { check(failures, "javac creates no class file on disk", paths.noneMatch(p -> p.toString().endsWith(".class"))); }
    } finally { deleteTree(temp); }
  }

  static void installedEntryChecks(List<String> failures) throws Exception {
    Path temp = Files.createTempDirectory("catalog-entries-");
    try {
      Path original = temp.resolve("original.jar");
      try (JarOutputStream jar = new JarOutputStream(Files.newOutputStream(original))) {
        for (String name : List.of("a.txt", "b.txt")) {
          jar.putNextEntry(new ZipEntry(name)); jar.write(7); jar.closeEntry();
        }
      }
      for (String kind : List.of("equal", "byte", "missing", "added", "duplicate")) {
        Path rebuilt = temp.resolve(kind + ".jar");
        try (JarOutputStream jar = new JarOutputStream(Files.newOutputStream(rebuilt))) {
          jar.putNextEntry(new ZipEntry("directory/")); jar.closeEntry();
          for (String name : List.of("b.txt", "a.txt", "c.txt")) {
            if (name.equals("b.txt") && kind.equals("missing") || name.equals("c.txt") && !kind.equals("added")) continue;
            ZipEntry entry = new ZipEntry(name); entry.setTime(0);
            jar.putNextEntry(entry); jar.write(kind.equals("byte") && name.equals("a.txt") ? 8 : 7); jar.closeEntry();
          }
        }
        if (kind.equals("duplicate")) {
          byte[] bytes = Files.readAllBytes(rebuilt);
          byte[] name = "b.txt".getBytes(StandardCharsets.UTF_8);
          int replaced = 0;
          // Both local and central names: ZipFile must see the duplicate, not a malformed header.
          for (int at = 0; at <= bytes.length - name.length; at++) {
            if (java.util.Arrays.equals(bytes, at, at + name.length, name, 0, name.length)) { bytes[at] = 'a'; replaced++; }
          }
          if (replaced != 2) throw new IOException("duplicate entry setup: " + replaced + " names");
          Files.write(rebuilt, bytes);
        }
        for (boolean reverse : List.of(false, true)) {
          String message = null;
          try { requireInstalledEntries("probe", reverse ? rebuilt : original, reverse ? original : rebuilt); }
          catch (IOException expected) { message = expected.getMessage(); }
          String entry = switch (kind) { case "missing" -> "b.txt"; case "added" -> "c.txt"; default -> "a.txt"; };
          // The duplicate also removes b.txt, so both names must count.
          String expected = "unpatched rebuild probe: " + (kind.equals("duplicate") ? 2 : 1)
              + " differing or duplicate entries; first: " + entry;
          check(failures, "Δ1 " + kind + " entries, reverse=" + reverse,
              kind.equals("equal") ? message == null : expected.equals(message));
        }
      }
    } finally { deleteTree(temp); }
  }

  static void plantClassPathChecks(List<String> failures) {
    Path lib = Path.of("install/lib");
    List<Path> jars = List.of("ir-0.1.0.jar", "kotlin-0.1.0.jar", "kotlin-build-tools-api-2.4.20.jar",
        "kotlin-compiler-embeddable-2.4.20.jar", "kotlin-daemon-embeddable-2.4.20.jar", "kotlin-metadata-jvm-2.4.20.jar",
        "kotlin-reader-0.1.0.jar", "kotlin-reflect-1.6.10.jar", "kotlin-script-runtime-2.4.20.jar", "kotlin-stdlib-2.4.20.jar",
        "kotlinx-coroutines-core-jvm-1.8.0.jar", "lift-0.1.0.jar").stream().map(lib::resolve).sorted().toList();
    check(failures, "a planted lift keeps Achates' kotlin jars and leaves out its own jar and all of Kotlin's third-party jars",
        names(plantClassPath(jars, lib.resolve("lift-0.1.0.jar")))
            .equals(List.of("ir-0.1.0.jar", "kotlin-0.1.0.jar", "kotlin-reader-0.1.0.jar", "kotlinx-coroutines-core-jvm-1.8.0.jar")));
    check(failures, "a planted kotlin keeps kotlin-stdlib and kotlin-metadata-jvm and leaves out its own jar and the Kotlin compiler's jars",
        names(plantClassPath(jars, lib.resolve("kotlin-0.1.0.jar")))
            .equals(List.of("ir-0.1.0.jar", "kotlin-metadata-jvm-2.4.20.jar", "kotlin-reader-0.1.0.jar", "kotlin-stdlib-2.4.20.jar",
                "kotlinx-coroutines-core-jvm-1.8.0.jar", "lift-0.1.0.jar")));
  }

  private static List<String> names(List<Path> paths) {
    return paths.stream().map(path -> path.getFileName().toString()).toList();
  }

  /** A patch of {@code frontend/own} that {@link #patchProblems} takes. */
  private static final String SELF_PATCH = """
      diff --git a/frontend/own/src/main/java/achates/own/A.java b/frontend/own/src/main/java/achates/own/A.java
      --- a/frontend/own/src/main/java/achates/own/A.java
      +++ b/frontend/own/src/main/java/achates/own/A.java
      @@ -1,3 +1,3 @@
       class A {
      -  int x = 1;
      +  int x = 2;
       }
      """;

  /** F7/N17: exercise the readers used by replace-defs, rewrites, Java patches and all controls. */
  static void suiteReadingChecks(List<String> f, List<Mutant> ms) throws Exception {
    Mutant runtime = ms.get(0);
    Mutant rewrite = ms.get(1);
    Mutant patch = ms.get(3);
    Matched hit = new Matched("x", 1, 1, 1, 0);
    List<Suite> suites = List.of(new Suite("conformance", "ishl"), new Suite("diff", "quick"), new Suite("evidence", "all"));
    List<String> good = List.of("1 operation(s) run, 0 failed\n",
        "1 method(s) in 1 unit(s): 1 pass, 0 fail, 0 not modeled, 0 error(s); 1 row(s), 0 mismatch(es); 0 memoized\n",
        "evidence: 1 method(s) judged, 1 pass, 0 pending, 0 fail, milestone M5, 1 differential result(s) read\n");
    List<String> bad = List.of("1 operation(s) run, 1 failed\n",
        "fail 1 1 0 0 1 p.A#f(I)I\n1 method(s) in 1 unit(s): 0 pass, 1 fail, 0 not modeled, 0 error(s); 1 row(s), 1 mismatch(es); 0 memoized\n",
        "a [javac] p.A#f(I)I: the header says ACCEPT, the manifest says REJECTED (X)\nevidence: 1 method(s) judged, 0 pass, 0 pending, 1 fail, milestone M5, 1 differential result(s) read\n");
    for (int i = 0; i < suites.size(); i++) {
      Suite su = suites.get(i);
      Result pass = new Result(0, good.get(i));
      Result fail = new Result(1, bad.get(i));
      check(f, su.label() + " passes only with its nonempty summary", suiteOutcome(su, pass) == Outcome.PASS && controlResult(su, pass).exit() == 0);
      check(f, su.label() + " fails only with its summary and a failed judgement", suiteOutcome(su, fail) == Outcome.FAIL && controlResult(su, fail).exit() == 2);
      if (!su.kind().equals("evidence")) {
        check(f, su.label() + " replace-def pass goes on; failure catches", judgeOne(runtime, su, "quick", pass, 1) == null
            && judgeOne(runtime, su, "quick", fail, 1).status().equals("caught"));
      }
      if (!su.kind().equals("conformance")) {
        check(f, su.label() + " Java patch pass survives; failure catches", judgePatch(patch, List.of(su), List.of(pass), 1, 1).status().equals("survived")
            && judgePatch(patch, List.of(su), List.of(fail), 1, 1).status().equals("caught"));
      }
      List<Result> broken = List.of(new Result(1, "Error occurred during initialization of VM\nCould not allocate compressed class space\n"),
          new Result(1, "java.lang.IllegalStateException: picocli exception\n\tat achates.cli.Main.main(Main.java:1)\n"),
          new Result(0, ""), new Result(1, good.get(i)), new Result(0, bad.get(i)), new Result(2, bad.get(i)), new Result(124, bad.get(i)),
          new Result(0, good.get(i).replace("1 operation(s)", "0 operation(s)").replace("1 method(s)", "0 method(s)").replace("1 unit(s)", "0 unit(s)").replace("1 pass", "0 pass")),
          new Result(1, bad.get(i) + "L2: `lake build` failed in /pack:\nerror: Lean exited with code 139\n"),
          new Result(0, good.get(i) + "L2: `lake build` failed in /pack:\n"), new Result(0, good.get(i) + good.get(i)),
          new Result(1, bad.get(i).replace("1 method(s)", "999999999999999999999999 method(s)").replace("1 operation(s)", "999999999999999999999999 operation(s)")));
      int n = 0;
      for (Result r : broken) {
        String name = su.label() + " invalid judgement " + ++n;
        check(f, name + " is a harness error and control exit 2", suiteOutcome(su, r) == Outcome.HARNESS_ERROR && controlResult(su, r).exit() == 2);
        if (!su.kind().equals("evidence")) check(f, name + " cannot catch or pass a replace-def", judgeOne(runtime, su, "quick", r, 1).status().equals("harness error"));
        if (!su.kind().equals("conformance")) check(f, name + " cannot catch or pass a Java patch", judgePatch(patch, List.of(su), List.of(r), 1, 1).status().equals("harness error"));
        if (su.kind().equals("diff")) {
          check(f, name + " cannot catch or pass a rewrite", judge(rewrite, su, r, hit, 1).status().equals("harness error")
              && judge(rewrite, su, r, new Matched("x", 0, 0, 0, 0), 1).status().equals("harness error"));
        }
      }
    }
    Suite diff = suites.get(1);
    String erred = "error 1 0 0 0 0 p.A#f(I)I\n1 method(s) in 1 unit(s): 0 pass, 0 fail, 0 not modeled, 1 error(s); 0 row(s), 0 mismatch(es); 0 memoized\n";
    Result packL1 = new Result(1, "p.A#f(I)I (unit): error: L1: `lake build` failed in /pack: type mismatch\n" + erred);
    check(f, "every differential error has the pack's L1: error catch; control exit 2", suiteOutcome(diff, packL1) == Outcome.FAIL
        && judgeOne(runtime, diff, "quick", packL1, 1).status().equals("caught") && controlResult(diff, packL1).exit() == 2
        && judgePatch(patch, List.of(diff), List.of(packL1), 1, 1).status().equals("caught") && judgePatch(patch, List.of(diff), List.of(packL1), 1, 1).op().equals("error"));
    for (String detail : List.of("the worker JVM died (exit 137)", "cannot start the worker JVM", "JVM crashed", "model timeout", "")) {
      Result r = new Result(1, (detail.isEmpty() ? "" : "p.A#f(I)I (unit): error: " + detail + "\n") + erred);
      harnessJudgementChecks(f, "method error " + detail, runtime, rewrite, patch, diff, r);
    }
    harnessJudgementChecks(f, "bare L1 is not a method's detail", runtime, rewrite, patch, diff, new Result(1, "L1: `lake build` failed\n" + erred));
    harnessJudgementChecks(f, "duplicate L1 cannot cover two methods", runtime, rewrite, patch, diff,
        new Result(1, packL1.out().replace(erred, "p.A#f(I)I (unit): error: L1: refused\n" + erred.replace("1 method(s)", "2 method(s)").replace("1 error(s)", "2 error(s)"))));
    harnessJudgementChecks(f, "one missing L1 among two errors", runtime, rewrite, patch, diff,
        new Result(1, packL1.out().replace("1 method(s)", "2 method(s)").replace("1 error(s)", "2 error(s)")));
    harnessJudgementChecks(f, "a mismatch beside a worker error is still the harness's", runtime, rewrite, patch, diff,
        new Result(1, erred.replace("1 method(s)", "2 method(s)").replace("0 fail", "1 fail")));
    for (String detail : List.of("1 JVM timeout(s), 0 model timeout(s), 0 crash(es)", "0 JVM timeout(s), 1 model timeout(s), 0 crash(es)",
        "0 JVM timeout(s), 0 model timeout(s), 1 crash(es)")) {
      Result r = new Result(1, "  p.A#f(I)I (unit): " + detail + ": a timeout is never a pass (D13)\n" + bad.get(1));
      check(f, "failed input row remains a catch: " + detail, suiteOutcome(diff, r) == Outcome.FAIL
          && judgeOne(runtime, diff, "quick", r, 1).status().equals("caught") && judge(rewrite, diff, r, hit, 1).status().equals("caught")
          && judgePatch(patch, List.of(diff), List.of(r), 1, 1).status().equals("caught"));
    }
    Suite conf = suites.get(0);
    for (String cause : List.of("the JVM side crashed", "the Lean runner failed")) {
      Result r = new Result(1, "ishl: " + cause + "\nmutation-result\tishl\t\t0\t-1\terror\terror\n" + bad.get(0));
      harnessJudgementChecks(f, "conformance error " + cause, runtime, rewrite, patch, conf, r);
    }
    Suite evidence = suites.get(2);
    for (String detail : List.of("diff+monitor: the differential: error: the worker JVM died (exit 137)",
        "diff+monitor: the differential: error: cannot start the worker JVM", "diff+monitor: the differential has no result for it",
        "monitor: the witness p.A#w: could not run: java.io.IOException", "monitor: the witness p.A#w: did not finish in 20 s",
        "monitor: the witness p.A#w: interrupted", "monitor: the witness p.A#w: threw java.lang.IllegalStateException",
        "monitor: the witness p.A#w ran no activation of the method (a call from another method does not count)",
        "monitor: the witness p.A#w did not run for it", "monitor: the witness (none): the part has no monitor witness",
        "static-write: no witness", "shared-vs-copied: witness p.A#w: could not run: java.io.IOException",
        "shared-vs-copied: witness p.A#w: ran no activation of the method in one or both runs", "other: unknown evidence kind other",
        "monitor: the witness (none): witness 'A#w': the build has no class 'A'",
        "static-write: witness 'A#w': no static method of that name (section 8)",
        "static-write: witness 'A#w': several static methods of that name (section 8)",
        "shared-vs-copied: witness 'A#w' has descriptor ()V; a shared-vs-copied witness is 'static int run(boolean shared)' (section 8)",
        "monitor: the witness p.A#w: a fixture call did not complete through an observed return or exception handler",
        "the header says ACCEPT, the manifest says REJECTED (X); monitor: the witness p.A#w: did not finish in 20 s")) {
      Result r = new Result(1, "a [javac] p.A#f(I)I: " + detail + "\n" + bad.get(2).substring(bad.get(2).indexOf("evidence:")));
      harnessJudgementChecks(f, "evidence harness form " + detail, runtime, rewrite, patch, evidence, r);
    }
    for (String more : List.of("... 1 more", "… 1 more")) harnessJudgementChecks(f, "hidden evidence failure " + more, runtime, rewrite, patch, evidence,
        new Result(1, bad.get(2) + more + "\n"));
    harnessJudgementChecks(f, "missing failed evidence method", runtime, rewrite, patch, evidence,
        new Result(1, bad.get(2).substring(bad.get(2).indexOf("evidence:"))));
    harnessJudgementChecks(f, "a resolver error beside a failed evidence method", runtime, rewrite, patch, evidence,
        new Result(1, "tests/fixtures/java/a/F.java:1: no-method: selector 'A#missing' matches no method\n" + bad.get(2)));
    Result evidenceL1 = new Result(1, bad.get(2).replace("the header says ACCEPT, the manifest says REJECTED (X)", "diff+monitor: the differential: error: L1: `lake build` failed in /pack: type mismatch"));
    Verdict evidenceCatch = judgePatch(patch, List.of(evidence), List.of(evidenceL1), 1, 1);
    check(f, "evidence's L1 remains a code failure with error detection", suiteOutcome(evidence, evidenceL1) == Outcome.FAIL
        && evidenceCatch.status().equals("caught") && evidenceCatch.op().equals("error") && attempt(evidence, "quick", evidenceL1).detection().equals("error"));
    launcherChecks(f);
    Path reports = root.resolve("frontend/cli/src/test/resources/achates/cli/lake-reports");
    Suite proof = new Suite("proofs", "AchatesProof.Array");
    for (String line : Files.readAllLines(reports.resolve("cases.tsv"))) {
      String[] c = line.split("\t");
      Result r = new Result(Integer.parseInt(c[1]), Files.readString(reports.resolve(c[0])));
      boolean l1 = c[2].equals("L1");
      check(f, "recorded Lake report " + c[0], lakeRefused(r.exit(), r.out()) == l1);
      if (r.exit() == 0) {
        check(f, "a recorded built proof passes", judgeOne(runtime, proof, "", r, 1) == null && controlResult(proof, r).exit() == 0);
      } else {
        check(f, c[0] + " is refused only on L1; never a failed control pass", buildVerdict(runtime, r, 1).status().equals(l1 ? "does not compile" : "harness error")
            && judgeOne(runtime, proof, "", r, 1).status().equals(l1 ? "caught" : "harness error") && controlResult(proof, r).exit() == 2);
      }
    }
    String type = Files.readString(reports.resolve("round4-2.log"));
    for (Result r : List.of(new Result(124, type), new Result(143, type), new Result(137, type), new Result(139, type),
        new Result(1, type + "✖ [3/3] Building P.Other\n"), new Result(1, "✖ [3/3] Building P.Other\n" + type),
        new Result(1, type + "✖ [3/3] Building P.Other:c.o\nerror: P/Other.lean:1:0: x\n"),
        new Result(1, type + "error: disk full\n"), new Result(1, type.replace("Building", "Compiling")), new Result(1, "error: P/Bad.lean:1:17: x\n"))) {
      check(f, "Lake limit/signal or an unknown/incomplete failed job is never kept: " + r.exit() + "/" + tail(r.out()), !lakeRefused(r.exit(), r.out())
          && buildVerdict(runtime, r, 1).status().equals("harness error") && judgeOne(runtime, proof, "", r, 1).status().equals("harness error"));
    }
  }

  static void harnessJudgementChecks(List<String> f, String name, Mutant runtime, Mutant rewrite, Mutant patch, Suite su, Result r) {
    check(f, name + " is a harness error and control exit 2", suiteOutcome(su, r) == Outcome.HARNESS_ERROR && controlResult(su, r).exit() == 2);
    if (su.kind().equals("evidence")) {
      check(f, name + " cannot catch a Java patch", judgePatch(patch, List.of(su), List.of(r), 1, 1).status().equals("harness error"));
    } else {
      check(f, name + " cannot catch a replace-def", judgeOne(runtime, su, "quick", r, 1).status().equals("harness error"));
      if (su.kind().equals("diff")) check(f, name + " cannot catch a rewrite or Java patch", judge(rewrite, su, r, new Matched("x", 1, 1, 1, 0), 1).status().equals("harness error")
          && judgePatch(patch, List.of(su), List.of(r), 1, 1).status().equals("harness error"));
    }
  }

  static void launcherChecks(List<String> f) throws Exception {
    Path dir = Files.createTempDirectory("achates-launcher-check-");
    try {
      Path empty = Files.createDirectory(dir.resolve("empty"));
      Path nonempty = Files.createDirectory(dir.resolve("nonempty"));
      Files.writeString(nonempty.resolve("entry"), "not empty");
      String digest = "a".repeat(64);
      Map<String, String> launch = Map.of("PATH", "/usr/local/bin:/usr/bin:/bin", "LANG", "C", "LC_ALL", "C");
      validateLaunch(dir.resolve("cp"), dir, List.of("--add-modules=ALL-DEFAULT"), launch, digest);
      check(f, "MC5 launch rejects an absent source digest", throwsIOException(() -> validateLaunch(dir.resolve("cp"), dir, List.of("--add-modules=ALL-DEFAULT"), launch, null)));
      check(f, "MC5 launch rejects another working directory", throwsIOException(() -> validateLaunch(dir.resolve("cp"), dir.resolve("other"), List.of("--add-modules=ALL-DEFAULT"), launch, digest)));
      check(f, "MC5 launch rejects an extra JVM argument", throwsIOException(() -> validateLaunch(dir.resolve("cp"), dir, List.of("--add-modules=ALL-DEFAULT", "-Dbad=1"), launch, digest)));
      check(f, "MC5 launch rejects another PATH value", throwsIOException(() -> validateLaunch(dir.resolve("cp"), dir, List.of("--add-modules=ALL-DEFAULT"), Map.of("PATH", "/bad"), digest)));
      for (String name : List.of("HOME", "CLASSPATH", "JAVA_OPTS", "ACHATES_CACHE", "ELAN_HOME", "GIT_CONFIG_GLOBAL")) {
        Map<String, String> bad = new HashMap<>(launch);
        bad.put(name, "plant");
        check(f, "MC5 launch rejects inherited " + name, throwsIOException(() -> validateLaunch(dir.resolve("cp"), dir, List.of("--add-modules=ALL-DEFAULT"), bad, digest)));
      }
      String javaCommand = Path.of(System.getProperty("java.home"), "bin/java").toString();
      String source = root.resolve("mutation/RunCatalog.java").toString();
      for (String cp : List.of(".", nonempty.toString(), empty + java.io.File.pathSeparator + nonempty, dir.resolve("missing").toString())) {
        // Even the deliberately invalid "." class path belongs to the stand-in, never the checkout.
        Result r = run(dir, List.of(javaCommand, "--class-path", cp, source, "--self-test"), Map.of(), 60);
        check(f, "another launcher class path stops before self-test: " + cp, r.exit() == 2 && r.out().contains("launcher class path must name one empty directory")
            && !r.out().contains("self-test:"));
      }
    } finally {
      deleteTree(dir);
    }
  }

  private static final String SELF_TV_ENTRY = """
      [[mutant]]
      id = "tvcheck-x"
      component = "tvcheck"
      kind = "lean-patch"
      bug = "The check accepts a theorem whose assumes list has one word left out."
      spec = "docs/promise/soundness.md section 6.1, the statement the check builds"
      caught_by = "tvcheck:self-test; tvcheck:models; review:M12-T7b"
      """;

  private static final String SELF_TV_PATCH = """
      diff --git a/lean/AchatesProof/TvCheck/Check.lean b/lean/AchatesProof/TvCheck/Check.lean
      --- a/lean/AchatesProof/TvCheck/Check.lean
      +++ b/lean/AchatesProof/TvCheck/Check.lean
      @@ -1,2 +1,2 @@
      -import AchatesProof.TvCheck.Source
      +import AchatesProof.TvCheck.Replay
      """;

  /**
   * The checks of the {@code lean-patch} kind of the component {@code tvcheck} (C2-T2b) that run no build: the schema, the patch's form, the review-set rule, the readings of made-up
   * suite results, the report's names, the listing, the rows of table C and the memo.
   */
  private static void leanPatchChecks(List<String> f) throws Exception {
    List<Mutant> parsed = parse(SELF_TV_ENTRY);
    Mutant tv = parsed.get(0);
    List<Suite> named = List.of(new Suite("tvcheck", "self-test"), new Suite("tvcheck", "models"), new Suite("review", "M12-T7b"));
    check(f, "a lean-patch is one, of the component tvcheck, with its bug, its spec and its suites in the order written",
        tv.isLeanPatch() && !tv.isPatch() && !tv.isRewrite() && tv.component().equals("tvcheck") && tv.target().equals("lean/AchatesProof/TvCheck")
            && tv.bug().startsWith("The check accepts") && tv.spec().contains("soundness.md") && suitesOf(tv).equals(named) && plantingSuite(tv).equals(named.get(0)));
    String savedTier = tier;
    try {
      tier = "deep";
      check(f, "the suites of a lean-patch are the same at deep: no profile changes them", suitesOf(tv).equals(named));
    } finally { tier = savedTier; }
    check(f, "the lean-patch entry is valid with or without jvms", !refused(SELF_TV_ENTRY) && !refused(SELF_TV_ENTRY.replace("caught_by", "jvms = \"none\"\ncaught_by")));
    check(f, "each suite alone names a valid entry", !refused(SELF_TV_ENTRY.replace("tvcheck:self-test; tvcheck:models; review:M12-T7b", "tvcheck:models"))
        && !refused(SELF_TV_ENTRY.replace("tvcheck:self-test; tvcheck:models; review:M12-T7b", "review:M12-T7b"))
        && !refused(SELF_TV_ENTRY.replace("tvcheck:self-test; tvcheck:models; review:M12-T7b", "tvcheck:self-test, then review:M12-T7c")));
    for (String c : List.of("runtime", "jdk", "lift", "structure", "own", "emit", "ir", "kotlin", "checker", "cli")) {
      check(f, "a lean-patch of the component " + c + " is refused", refused(SELF_TV_ENTRY.replace("component = \"tvcheck\"", "component = \"" + c + "\"")));
    }
    check(f, "no other kind has the component tvcheck", refused(SELF_TV_ENTRY.replace("lean-patch", "java-patch")) && refused(SELF_TV_ENTRY.replace("lean-patch", "replace-def\ntarget = \"Java.ishl\"\nreplacement = \"x\""))
        && refused(SELF_TV_ENTRY.replace("lean-patch", "ir-rewrite\nrewrite = \"break-outer\"")) && refused(SELF_TV_ENTRY.replace("lean-patch", "lean-rewrite\nrewrite = \"tuple-swap\"")));
    check(f, "a lean-patch with a target, a replacement or a rewrite is refused", refused(SELF_TV_ENTRY.replace("kind", "target = \"Java.ishl\"\nkind")) && refused(SELF_TV_ENTRY.replace("kind", "replacement = \"x\"\nkind"))
        && refused(SELF_TV_ENTRY.replace("kind", "rewrite = \"break-outer\"\nkind")));
    check(f, "a lean-patch without a bug or a spec is refused", refused(SELF_TV_ENTRY.replaceAll("bug = [^\n]*\n", "")) && refused(SELF_TV_ENTRY.replaceAll("spec = [^\n]*\n", ""))
        && refused(SELF_TV_ENTRY.replaceAll("bug = [^\n]*\n", "bug = \" \"\n")));
    for (String other : List.of("diff:smoke", "diff:quick", "evidence:all", "conformance:ishl", "proofs:AchatesProof.Array", "tvcheck:other", "tvcheck:self-test-all", "review:a..b")) {
      check(f, "a lean-patch caught by " + other + " is refused", refused(SELF_TV_ENTRY.replace("tvcheck:self-test; tvcheck:models; review:M12-T7b", "tvcheck:self-test; " + other)));
    }
    check(f, "a lean-patch with no suite is refused", refused(SELF_TV_ENTRY.replace("tvcheck:self-test; tvcheck:models; review:M12-T7b", "the validation check")));
    check(f, "the id of a lean-patch is words and digits joined by hyphens, as it names a file", refused(SELF_TV_ENTRY.replace("tvcheck-x", "Tvcheck-x")) && refused(SELF_TV_ENTRY.replace("tvcheck-x", "tvcheck_x"))
        && refused(SELF_TV_ENTRY.replace("tvcheck-x", "../tvcheck-x")));
    Mutant prose = parse(SELF_CATALOG.replace("caught_by = \"diff:quick\"", "caught_by = \"diff:quick; tvcheck:self-test; review:M12-T7b\"")).get(2);
    check(f, "the words tvcheck: and review: in the caught_by of another kind are prose, not suites", prose.kind().equals("lean-rewrite") && suitesOf(prose).equals(List.of(new Suite("diff", "quick"))));
    check(f, "all holds the component tvcheck, and a selection of it is its entries alone", select(parse(SELF_CATALOG + "\n" + SELF_TV_ENTRY), "all", null).stream().anyMatch(m -> m.id().equals("tvcheck-x"))
        && select(parse(SELF_CATALOG + "\n" + SELF_TV_ENTRY), TVCHECK, null).stream().map(Mutant::id).toList().equals(List.of("tvcheck-x"))
        && refused(SELF_CATALOG) == false && throwsIllegalArgument(() -> select(parse(SELF_CATALOG), TVCHECK, null))
        && throwsIllegalArgument(() -> select(parse(SELF_CATALOG + "\n" + SELF_TV_ENTRY), "tvcheck", "rt-x")));

    // the patch's place and form
    Path some = Path.of("/some/root");
    check(f, "the patch of a lean-patch is in mutation/patches/tvcheck, apart from the top level that review/M3-T18 reads as the Java patches, and a java-patch's is where it was",
        patchPath(some, tv).equals(some.resolve("mutation/patches/tvcheck/tvcheck-x.patch")) && patchPath(some, parse(SELF_CATALOG).get(3)).equals(some.resolve("mutation/patches/own-x.patch"))
            && patchRefusal(tv).equals("no patch: mutation/patches/tvcheck/tvcheck-x.patch"));
    check(f, "a patch of the check's own Lean sources is taken", patchProblems(TVCHECK, SELF_TV_PATCH).isEmpty());
    check(f, "a patch of a Java module's source is not a patch of the check", !patchProblems(TVCHECK, SELF_PATCH).isEmpty() && !patchProblems("own", SELF_TV_PATCH).isEmpty());
    check(f, "a patch of another Lean source is refused", !patchProblems(TVCHECK, SELF_TV_PATCH.replace("TvCheck/Check.lean", "Tv/Tactic.lean")).isEmpty()
        && !patchProblems(TVCHECK, SELF_TV_PATCH.replace("lean/AchatesProof/TvCheck/Check.lean", "lean/AchatesExec/Sem.lean")).isEmpty()
        && !patchProblems(TVCHECK, SELF_TV_PATCH.replace("TvCheck/Check.lean", "TvCheck/../Tv/Tactic.lean")).isEmpty());
    check(f, "a patch of a file of the check that is not Lean source is refused", !patchProblems(TVCHECK, SELF_TV_PATCH.replace("Check.lean", "Check.olean")).isEmpty()
        && !patchProblems(TVCHECK, SELF_TV_PATCH.replace("Check.lean", "NOTES.md")).isEmpty());
    check(f, "a patch that adds, removes, renames or re-modes a file of the check is refused", !patchProblems(TVCHECK, SELF_TV_PATCH.replace("--- a/", "new file mode 100644\n--- a/")).isEmpty()
        && !patchProblems(TVCHECK, SELF_TV_PATCH.replace("--- a/", "deleted file mode 100644\n--- a/")).isEmpty()
        && !patchProblems(TVCHECK, SELF_TV_PATCH.replace("b/lean/AchatesProof/TvCheck/Check.lean", "b/lean/AchatesProof/TvCheck/Other.lean")).isEmpty()
        && !patchProblems(TVCHECK, SELF_TV_PATCH.replace("--- a/", "old mode 100644\nnew mode 100755\n--- a/")).isEmpty());
    check(f, "a text that is no git diff is not a patch", !patchProblems(TVCHECK, "import X\n").isEmpty());

    // the rule over the review sets' run.sh
    String takes = "root=\"$(cd \"${1:-$(dirname \"$0\")/../../../..}\" && pwd)\"\n";
    String direct = "check() {\n  ( cd \"$root\" && bash scripts/lake.sh --root \"$root\" -C \"$root/lean\" env lean --run \"$root/lean/AchatesProof/TvCheck/Main.lean\" \\\n      --package \"$2\" --manifest \"$3\" --ir \"$4\" ) > out\n}\n";
    String viaVariable = "tv_check=\"$root/scripts/tv-check.sh\"\n\"$tv_check\" --package \"$p\" --manifest \"$m\" --ir \"$i\"\n";
    String viaWrapper = "bash \"$root/scripts/tv-check.sh\" --package \"$p\" --manifest \"$m\" --ir \"$i\"\n";
    check(f, "a review set that takes the root and runs the root's check on a package is taken", tvReviewScript("#!/usr/bin/env bash\n" + takes + direct) && tvReviewScript(takes + viaVariable)
        && tvReviewScript("root=\"$(cd \"${1:-.}\" && pwd)\"\n" + viaWrapper));
    check(f, "a review set that does not take the root as its argument is not", !tvReviewScript("root=\"$PWD\"\n" + direct) && !tvReviewScript(direct) && !tvReviewScript("root=\"$(cd \"$HOME\" && pwd)\"\n" + direct));
    check(f, "a review set that runs the check of a copy it made, or without a package, or only in a comment, is not", !tvReviewScript(takes + "bash \"$co/scripts/tv-check.sh\" --package \"$p\"\n")
        && !tvReviewScript(takes + "bash \"$root/scripts/tv-check.sh\" --self-test\n") && !tvReviewScript(takes + "# bash \"$root/scripts/tv-check.sh\" --package p\n")
        && !tvReviewScript(takes + "tv_check=\"$co/scripts/tv-check.sh\"\n\"$tv_check\" --package \"$p\"\n") && !tvReviewScript(takes + "echo --package\n"));
    List<String> sets = tvReviewSets(root);
    check(f, "the rule takes sets of the checkout, each with its run.sh, M12-T7b among them", !sets.isEmpty() && sets.contains("M12-T7b") && sets.stream().allMatch(s -> Files.isRegularFile(root.resolve("tests/fixtures/review").resolve(s).resolve("run.sh")))
        && sets.equals(sets.stream().sorted().toList()));
    check(f, "a review suite names a set the rule takes, else the entry is not run", tvSuiteProblem(new Suite("review", "M12-T7b")) == null && tvSuiteProblem(new Suite("review", "M0-nothing")) != null
        && tvSuiteProblem(new Suite("tvcheck", "models")) == null);

    // what a suite's own exit and output say
    Suite self = new Suite("tvcheck", "self-test"), models = new Suite("tvcheck", "models"), set = new Suite("review", "M12-T7b");
    String ok = "self-test honest p1-swapped-function: ok\ntv-check self-test: ok (22 plants and 22 honest forms); /work\n";
    String refusal = "stage1.run\n" + "refused\tp.A#f(I)I\tstatement.term\tthe theorem is not the method's\n";
    check(f, "a self-test that exits 0 and says its closing line passes, and without it is the harness's", tvOutcome(self, new Result(0, ok)) == Outcome.PASS
        && tvOutcome(self, new Result(0, "self-test honest p1-swapped-function: ok\n")) == Outcome.HARNESS_ERROR && tvOutcome(self, new Result(0, "")) == Outcome.HARNESS_ERROR);
    check(f, "an exit 0 of the models or a set passes", tvOutcome(models, new Result(0, "model m: exit 0\n")) == Outcome.PASS && tvOutcome(set, new Result(0, "PASS: x\n")) == Outcome.PASS);
    check(f, "an exit 1 with the check's marked refusal line fails the suite, with its rule and its line", tvOutcome(models, new Result(1, refusal)) == Outcome.FAIL && tvOutcome(self, new Result(1, refusal)) == Outcome.FAIL
        && tvRule(models, new Result(1, refusal)).equals("statement.term") && tvFirstFailure(models, new Result(1, refusal)).equals("refused p.A#f(I)I statement.term the theorem is not the method's"));
    check(f, "an exit 1 with no marked refusal line is the harness's: a crash of the planted check is no catch", tvOutcome(models, new Result(1, "uncaught exception: stack overflow\n")) == Outcome.HARNESS_ERROR
        && tvOutcome(models, new Result(1, "")) == Outcome.HARNESS_ERROR && tvOutcome(models, new Result(1, "x refused\tm\tr\td\n")) == Outcome.HARNESS_ERROR && tvOutcome(models, new Result(1, " refused\tm\tr\td\n")) == Outcome.HARNESS_ERROR);
    check(f, "a review set fails on a FAIL line at an exit of 1, and on its own precondition's message it does not", tvOutcome(set, new Result(1, "ok   a\nFAIL F1: the check validated a false theorem\n")) == Outcome.FAIL
        && tvOutcome(set, new Result(1, "M12-T7b review: FAIL bin/achates does not run\n")) == Outcome.HARNESS_ERROR && tvOutcome(set, new Result(1, "")) == Outcome.HARNESS_ERROR
        && tvFirstFailure(set, new Result(1, "ok   a\nFAIL F1: the check validated a false theorem\n")).equals("FAIL F1: the check validated a false theorem") && tvRule(set, new Result(1, "FAIL x\n")).equals("—"));
    String wrapper = refusal + "tv-check self-test FAIL: the wrapper refused the honest package (exit 1)\n";
    check(f, "the self-test's wrapper ends with exit 3 and says what the check did wrong: a failure of the suite, with the wrapper's line and not an earlier refusal",
        tvOutcome(self, new Result(3, wrapper)) == Outcome.FAIL && tvFirstFailure(self, new Result(3, wrapper)).equals("tv-check self-test FAIL: the wrapper refused the honest package (exit 1)")
            && tvRule(self, new Result(3, wrapper)).equals("self-test.wrapper"));
    check(f, "the wrapper's exit 3 for a build that failed, or beside another suite, is the harness's", tvOutcome(self, new Result(3, "tv-check self-test FAIL: cannot build the honest package\n")) == Outcome.HARNESS_ERROR
        && tvOutcome(self, new Result(3, "scripts/tv-check.sh: the build of the validation program failed (above): no program started, no verdict\n")) == Outcome.HARNESS_ERROR
        && tvOutcome(models, new Result(3, wrapper)) == Outcome.HARNESS_ERROR && tvOutcome(set, new Result(3, "FAIL x\n")) == Outcome.HARNESS_ERROR);
    for (int exit : List.of(2, 3, 4, 124, 137)) {
      check(f, "an exit of " + exit + " is the harness's whatever the output says", tvOutcome(models, new Result(exit, refusal)) == Outcome.HARNESS_ERROR && tvOutcome(self, new Result(exit, ok)) == Outcome.HARNESS_ERROR
          && tvOutcome(set, new Result(exit, "FAIL x\n")) == Outcome.HARNESS_ERROR);
    }
    check(f, "a long failing line is cut", tvFirstFailure(models, new Result(1, "refused\tm\tr\t" + "x".repeat(400) + "\n")).length() == 300);

    // the report names the suite that caught the entry
    Verdict catchSelf = new Verdict(tv, "statement.term", "caught", self.label(), "", 0, "refused p statement.term x", 5.0, -1).withAttempts(List.of(
        tvAttempt(models, new Result(0, ""), Outcome.PASS), tvAttempt(self, new Result(1, refusal), Outcome.FAIL)));
    Verdict catchSet = new Verdict(tv, "—", "caught", set.label(), "", 0, "FAIL F1", 5.0, -1).withAttempts(List.of(tvAttempt(set, new Result(1, "FAIL F1\n"), Outcome.FAIL)));
    Verdict catchModels = new Verdict(tv, "statement.term", "caught", models.label(), "", 0, "x", 5.0, -1).withAttempts(List.of(tvAttempt(models, new Result(1, refusal), Outcome.FAIL)));
    check(f, "a caught entry names the check of the suite that failed", caughtCheck(catchSelf).equals("validation self-test") && caughtCheck(catchSet).equals("review set") && caughtCheck(catchModels).equals("model validation"));
    check(f, "a suite that passed or ended in error names no check", caughtCheck(new Verdict(tv, "—", "harness error", models.label(), "", 0, "", 1.0, -1).withAttempts(List.of(tvAttempt(models, new Result(3, ""), Outcome.HARNESS_ERROR)))).isEmpty()
        && tvAttempt(models, new Result(0, ""), Outcome.PASS).check().isEmpty() && tvAttempt(models, new Result(0, ""), Outcome.PASS).detection().isEmpty()
        && tvAttempt(models, new Result(1, refusal), Outcome.FAIL).detection().equals("oracle") && tvAttempt(models, new Result(3, ""), Outcome.HARNESS_ERROR).detection().equals("error"));
    String md = c1Markdown(List.of(catchSelf, catchSet, catchModels), "control");
    String json = c1Json(List.of(catchSelf), "control");
    check(f, "the Markdown counts each of the three checks and the tvcheck row", md.contains("| validation self-test | 1 |") && md.contains("| model validation | 1 |") && md.contains("| review set | 1 |")
        && md.contains("| tvcheck | 3 | 3 | 0 |"));
    check(f, "the JSON entry has the suite, the check and the kind", json.contains("\"caught_by\":\"tvcheck:self-test\"") && json.contains("\"caught_check\":\"validation self-test\"")
        && json.contains("\"kind\":\"lean-patch\"") && json.contains("\"component\":\"tvcheck\"") && json.contains("{\"component\":\"tvcheck\",\"selected\":1"));
    check(f, "the legacy row names the rule of the catch and the suite", rowLine(catchSelf).contains("caught: statement.term") && rowLine(catchSelf).contains("`tvcheck:self-test`") && rowLine(catchSelf).contains("fails: refused p statement.term x"));

    // the listing: no CLI suite, no store: the role tvcheck
    List<ListedCommand> listing = listedCommands(parse(SELF_TV_ENTRY), 2);
    List<String> rows = listing.stream().map(l -> l.role() + "/" + l.id() + "/" + l.suite()).toList();
    check(f, "the listing has the control's build and suites, then the entry's, all of the role tvcheck", listing.stream().allMatch(l -> l.role().equals("tvcheck"))
        && rows.equals(List.of("tvcheck//build", "tvcheck//review:M12-T7b", "tvcheck//tvcheck:models", "tvcheck//tvcheck:self-test", "tvcheck/tvcheck-x/build",
            "tvcheck/tvcheck-x/tvcheck:self-test", "tvcheck/tvcheck-x/tvcheck:models", "tvcheck/tvcheck-x/tvcheck:models", "tvcheck/tvcheck-x/review:M12-T7b")));
    List<ListedCommand> withoutSelf = listedCommands(parse(SELF_TV_ENTRY.replace("tvcheck:self-test; ", "")), 2);
    check(f, "the listed builds: the control's, once, of the check, its self-test module and the proof suite; an entry's, the one scripts/tv-check.sh makes, the self-test's module added when it names the self-test",
        listing.get(0).words().equals(buildCommand("<cli>", "<root>", TV_BASE)) && listing.stream().filter(l -> l.id().isEmpty() && l.suite().equals("build")).count() == 1
            && listing.stream().filter(l -> l.id().equals("tvcheck-x") && l.suite().equals("build")).allMatch(l -> l.words().equals(buildCommand("<cli>", "<root>", List.of("AchatesProof", "AchatesProof.TvCheck.Main", "AchatesProof.TvCheck.InputTests"))))
            && withoutSelf.stream().filter(l -> l.id().equals("tvcheck-x") && l.suite().equals("build")).allMatch(l -> l.words().equals(buildCommand("<cli>", "<root>", List.of("AchatesProof", "AchatesProof.TvCheck.Main")))));
    check(f, "the listed suites are the check's self-test, the check on a package and the set's script with the root", listing.stream().anyMatch(l -> l.words().equals(List.of("<root>/scripts/tv-check.sh", "--self-test")))
        && listing.stream().anyMatch(l -> l.words().equals(List.of("<root>/scripts/tv-check.sh", "--package", "<package>", "--manifest", "<manifest>", "--ir", "<ir>")))
        && listing.stream().anyMatch(l -> l.words().equals(List.of("/usr/bin/bash", "<root>/tests/fixtures/review/M12-T7b/run.sh", "<root>"))));
    try {
      tier = "deep";
      check(f, "at deep the set's script is given --deep", listedCommands(parse(SELF_TV_ENTRY), 2).stream().anyMatch(l -> l.words().equals(List.of("/usr/bin/bash", "<root>/tests/fixtures/review/M12-T7b/run.sh", "--deep", "<root>"))));
    } finally { tier = savedTier; }
    check(f, "the listing of the kind needs no patch and keeps no control kind of the CLI's suites", listedControlKinds(parse(SELF_TV_ENTRY), "tvcheck", null).isEmpty()
        && listing.get(0).serialize().startsWith("{\"role\":\"tvcheck\",\"id\":\"\",\"suite\":\"build\""));
    check(f, "a selection of other kinds lists no row of the role tvcheck", listedCommands(parse(SELF_CATALOG), 2).stream().noneMatch(l -> l.role().equals("tvcheck")));

    // table C
    check(f, "MC7 table C has the validation check's self-test, its run on a package and a review set's script", commandRow(List.of("/r/scripts/tv-check.sh", "--self-test")) == CommandRow.TV_CHECK
        && commandRow(List.of("/r/scripts/tv-check.sh", "--package", "/p", "--manifest", "/m", "--ir", "/i")) == CommandRow.TV_CHECK
        && commandRow(List.of("/usr/bin/bash", "/r/tests/fixtures/review/M12-T7b/run.sh", "/r")) == CommandRow.REVIEW
        && commandRow(List.of("/usr/bin/bash", "/r/tests/fixtures/review/M12-T7b/run.sh", "--deep", "/r")) == CommandRow.REVIEW);
    check(f, "MC7 table C refuses the check with another operation or a short line, and a script that is no review set's", throwsIOException(() -> commandRow(List.of("/r/scripts/tv-check.sh", "--self-test", "x")))
        && throwsIOException(() -> commandRow(List.of("/r/scripts/tv-check.sh", "--package", "/p", "--manifest", "/m"))) && throwsIOException(() -> commandRow(List.of("/r/scripts/tv-check.sh", "--ir", "/i")))
        && throwsIOException(() -> commandRow(List.of("/r/scripts/gate.sh", "--self-test"))) && throwsIOException(() -> commandRow(List.of("/usr/bin/bash", "/r/scripts/tv-check.sh", "--self-test")))
        && throwsIOException(() -> commandRow(List.of("/usr/bin/bash", "/r/tests/fixtures/review/M12-T7b/other.sh", "/r"))) && throwsIOException(() -> commandRow(List.of("/usr/bin/bash", "/r/tests/fixtures/review/M12-T7b/run.sh")))
        && throwsIOException(() -> commandRow(List.of("/usr/bin/bash", "/r/tests/fixtures/review/M12-T7b/run.sh", "--shallow", "/r"))) && throwsIOException(() -> commandRow(List.of("/bin/bash", "/r/tests/fixtures/review/M12-T7b/run.sh", "/r")))
        && throwsIOException(() -> commandRow(List.of("/usr/bin/bash", "/r/tests/fixtures/review/../x/run.sh/../run.sh.sh", "/r"))));

    // the root's bin/achates: it finds its install beside its own real path, and the frozen tree has none
    Path link = Files.createTempDirectory("achates-tvcheck-link-");
    try {
      Path tree = Files.createDirectories(link.resolve("tree/bin"));
      Files.writeString(tree.resolve("achates"), "#!/usr/bin/env bash\necho hi\n");
      check(f, "the stand-in script is executable", tree.resolve("achates").toFile().setExecutable(true));
      Files.createDirectories(link.resolve("tree/frontend/cli/src"));
      Files.createDirectories(link.resolve("tree/frontend/other"));
      Files.writeString(link.resolve("tree/frontend/cli/build.gradle.kts"), "x");
      Path cli = Files.createDirectories(link.resolve("cli/bin"));
      Path rootDir = Files.createDirectories(link.resolve("root"));
      Files.createSymbolicLink(rootDir.resolve("bin"), link.resolve("tree/bin"));   // the links frozenRoot makes
      Files.createSymbolicLink(rootDir.resolve("frontend"), link.resolve("tree/frontend"));
      linkInstall(rootDir, link.resolve("tree"), link.resolve("cli"));
      Path script = rootDir.resolve("bin/achates");
      check(f, "a root's bin is its own directory, with a copy of the tree's script: executable, the same bytes, and its real path is in the root",
          !Files.isSymbolicLink(rootDir.resolve("bin")) && Files.isRegularFile(script, java.nio.file.LinkOption.NOFOLLOW_LINKS) && Files.isExecutable(script)
              && Files.readString(script).equals(Files.readString(tree.resolve("achates"))) && script.toRealPath().startsWith(rootDir.toRealPath()));
      check(f, "a root's frontend and frontend/cli are its own directories, every other entry a link into the tree",
          !Files.isSymbolicLink(rootDir.resolve("frontend")) && !Files.isSymbolicLink(rootDir.resolve("frontend/cli")) && Files.isSymbolicLink(rootDir.resolve("frontend/other"))
              && Files.isSymbolicLink(rootDir.resolve("frontend/cli/src")) && Files.isSymbolicLink(rootDir.resolve("frontend/cli/build.gradle.kts"))
              && rootDir.resolve("frontend/other").toRealPath().equals(link.resolve("tree/frontend/other").toRealPath()));
      check(f, "the install of the root is the snapshot's, by a link, and nothing is added to the tree",
          Files.isSymbolicLink(rootDir.resolve("frontend/cli/build/install/achates")) && Files.isDirectory(rootDir.resolve("frontend/cli/build/install/achates/bin"))
              && rootDir.resolve("frontend/cli/build/install/achates").toRealPath().equals(cli.getParent().toRealPath())
              && !Files.exists(link.resolve("tree/frontend/cli/build")) && !Files.exists(link.resolve("tree/bin/other")));
    } finally { deleteTree(link); }

    // the proof suite's models, as the check reads them
    Path dir = Files.createTempDirectory("achates-tvcheck-models-");
    try {
      check(f, "a root with no Models directory has no model sources", tvModelSources(dir).isEmpty());
      for (String model : List.of("java/b/Two", "java/a/One", "kotlin/c/Three")) {
        Path source = dir.resolve("lean/ProofRegression/Models").resolve(model).resolve("SOURCE");
        Files.createDirectories(source.getParent());
        Files.writeString(source, "ir tests/x.ir.json\nmanifest tests/x.manifest.json\n");
      }
      Files.writeString(dir.resolve("lean/ProofRegression/Models/java/a/One/Types.lean"), "x");
      check(f, "the model sources are the SOURCE files under Models, in path order", tvModelSources(dir).equals(List.of("lean/ProofRegression/Models/java/a/One/SOURCE",
          "lean/ProofRegression/Models/java/b/Two/SOURCE", "lean/ProofRegression/Models/kotlin/c/Three/SOURCE")));
      Path one = dir.resolve("lean/ProofRegression/Models/java/a/One/SOURCE");
      Files.writeString(one, "ir tests/x.ir.json\n");
      Result noManifest = tvModels(dir, Map.of());
      check(f, "a model whose SOURCE names no golden manifest, or a golden that is not there, stops the suite with exit 2, no check run", noManifest.exit() == 2 && noManifest.out().contains("does not name its golden manifest and IR"));
      deleteTree(dir.resolve("lean"));
      check(f, "a root with no model is an exit 2, not a pass", tvModels(dir, Map.of()).exit() == 2 && tvOutcome(models, tvModels(dir, Map.of())) == Outcome.HARNESS_ERROR);

      // the memo: the patch's bytes are in the key; a verdict of the kind is kept and read back
      Path pf = patchPath(dir, tv);
      Files.createDirectories(pf.getParent());
      check(f, "without a patch file the digest says so", patchDigest(dir, tv).equals("no patch"));
      Files.writeString(pf, SELF_TV_PATCH);
      String digest = patchDigest(dir, tv);
      Files.writeString(pf, SELF_TV_PATCH + " ");
      check(f, "the digest is of the patch's bytes", !digest.equals("no patch") && !digest.equals(patchDigest(dir, tv)) && digest.length() == 64);
      Mutant otherBug = new Mutant(tv.id(), tv.component(), tv.target(), tv.kind(), tv.replacement(), tv.jvms(), tv.caughtBy(), null, "another bug", tv.spec());
      Mutant otherSuites = new Mutant(tv.id(), tv.component(), tv.target(), tv.kind(), tv.replacement(), tv.jvms(), "tvcheck:models", null, tv.bug(), tv.spec());
      check(f, "the key changes with the bug, the spec and the suites of the entry", !memoKey(tv, "stamp").equals(memoKey(otherBug, "stamp")) && !memoKey(tv, "stamp").equals(memoKey(otherSuites, "stamp")));
      Path m = dir.resolve("mutation");
      store(m, "ef" + "0".repeat(62), catchSelf);
      Verdict back = load(m, "ef" + "0".repeat(62), tv);
      check(f, "a verdict of the kind is read back with its rule and its suite", back != null && back.status().equals("caught") && back.suite().equals("tvcheck:self-test") && back.op().equals("statement.term") && back.changed() == -1);
      store(m, "12" + "0".repeat(62), new Verdict(tv, "—", "stale", "", "", 0, "patch failed: Check.lean", 1.0, -1));
      store(m, "34" + "0".repeat(62), new Verdict(tv, "—", "harness error", "tvcheck:models", "", 0, "exit 3", 1.0, -1));
      check(f, "a stale patch and a harness error are not kept", load(m, "12" + "0".repeat(62), tv) == null && load(m, "34" + "0".repeat(62), tv) == null);
      check(f, "a failed build of the planted check is classified as for the runtime entries: L1 does not compile, anything else the harness's", tvBuildVerdict(tv, new Result(1, "\u2716 [3/10] Building AchatesProof.TvCheck.Check\nerror: /w/lean/AchatesProof/TvCheck/Check.lean:4:2: unknown identifier 'x'\nSome required targets logged failures:\n- AchatesProof.TvCheck.Check\nerror: build failed\n"), 1).status().equals("does not compile")
          && tvBuildVerdict(tv, new Result(1, "error: build failed\n"), 1).status().equals("harness error")
          && tvBuildVerdict(tv, new Result(2, "x"), 1).status().equals("harness error") && tvBuildVerdict(tv, new Result(2, "x"), 1).detail().startsWith("L2: "));
      check(f, "what a failed build says is its last lines, the empty ones left out and each cut: not only `error: build failed`", lastLines("a\n\nb\nc\n", 2).equals("b | c") && lastLines("only", 5).equals("only")
          && lastLines("x".repeat(300) + "\n", 1).length() == 200 && lastLines("", 3).isEmpty()
          && tvBuildVerdict(tv, new Result(2, "e1\ne2\nerror: build failed\n"), 1).detail().equals("L2: e1 | e2 | error: build failed"));
    } finally { deleteTree(dir); }
  }

  private static boolean throwsIllegalArgument(java.util.concurrent.Callable<?> call) {
    try {
      call.call();
      return false;
    } catch (IllegalArgumentException e) {
      return true;
    } catch (Exception e) {
      return false;
    }
  }

  /** The checks of the {@code java-patch} kind (M3-T18) that run no build: the schema, the patch files, the verdicts on made-up runs, the count {@code changed}, the stale patch, the memo. */
  private static void javaPatchChecks(List<String> f, List<Mutant> ms, String ir) throws Exception {
    Mutant jp = ms.get(3);
    String entry = SELF_CATALOG.substring(SELF_CATALOG.indexOf("[[mutant]]\nid = \"own-x\""));
    check(f, "a java-patch is one, with its component, its bug and its suites in the order written", jp.isPatch() && jp.component().equals("own") && jp.target().equals("frontend/own")
        && jp.bug().startsWith("The checker accepts") && jp.spec().contains("params-borrowed") && !jp.isRewrite()
        && suitesOf(jp).equals(List.of(new Suite("diff", "smoke"), new Suite("diff", "quick"), new Suite("evidence", "all"))));
    check(f, "the java-patch entry alone is valid, with or without jvms", !refused(entry) && !refused(entry.replace("caught_by", "jvms = \"§6.5 aastore\"\ncaught_by")));
    for (String c : List.of("lift", "structure", "emit", "kotlin", "ir")) {
      check(f, "a java-patch of the component " + c + " is valid", !refused(entry.replace("component = \"own\"", "component = \"" + c + "\"")));
    }
    check(f, "a java-patch of the runtime, the checker, the cli or no component is refused", refused(entry.replace("component = \"own\"", "component = \"runtime\""))
        && refused(entry.replace("component = \"own\"", "component = \"checker\"")) && refused(entry.replace("component = \"own\"", "component = \"cli\"")));
    check(f, "a java-patch with a target, a replacement or a rewrite is refused", refused(entry.replace("kind", "target = \"Java.ishl\"\nkind")) && refused(entry.replace("kind", "replacement = \"x\"\nkind"))
        && refused(entry.replace("kind", "rewrite = \"break-outer\"\nkind")));
    check(f, "a java-patch without a bug or a spec is refused", refused(entry.replaceAll("bug = [^\n]*\n", "")) && refused(entry.replaceAll("spec = [^\n]*\n", "")) && refused(entry.replaceAll("bug = [^\n]*\n", "bug = \" \"\n")));
    check(f, "a java-patch named by a conformance, a proof or an unknown suite is refused", refused(entry.replace("evidence:all", "conformance:ishl")) && refused(entry.replace("evidence:all", "proofs:AchatesProof.Array"))
        && refused(entry.replace("diff:quick", "diff:deep")) && refused(entry.replace("evidence:all", "evidence:one")));
    check(f, "a java-patch with no suite is refused", refused(entry.replace("diff:smoke, then diff:quick; evidence:all; ", "")));
    check(f, "the id of a java-patch is words and digits joined by hyphens, as it names a file", refused(entry.replace("own-x", "Own-x")) && refused(entry.replace("own-x", "own_x")) && refused(entry.replace("own-x", "../own-x")));
    check(f, "the word evidence in the caught_by of another kind is prose, not a suite", !refused(ir.replace("diff:smoke, then diff:quick", "diff:smoke, evidence:all")) && suitesOf(parse(ir.replace("diff:smoke, then diff:quick", "diff:smoke, evidence:all")).get(0)).equals(List.of(new Suite("diff", "smoke"))));

    check(f, "a patch of the component's main sources is taken", patchProblems("own", SELF_PATCH).isEmpty());
    check(f, "a patch of another module is refused", !patchProblems("lift", SELF_PATCH).isEmpty());
    String path = "frontend/own/src/main/java/achates/own/A.java";
    check(f, "a patch of tests, resources, a non-java file or a path with .. is refused", !patchProblems("own", SELF_PATCH.replace("src/main/java", "src/test/java")).isEmpty()
        && !patchProblems("own", SELF_PATCH.replace("src/main/java/achates/own/A.java", "src/main/resources/a.txt")).isEmpty() && !patchProblems("own", SELF_PATCH.replace(path, "frontend/own/src/main/java/../../../../lift/src/main/java/A.java")).isEmpty()
        && !patchProblems("own", SELF_PATCH.replace(path, "frontend/own/src/main/java/achates/own/A.txt")).isEmpty());
    check(f, "a patch that adds, removes, renames or re-modes a file, or is binary, is refused", !patchProblems("own", SELF_PATCH.replace("--- a/", "new file mode 100644\n--- a/")).isEmpty()
        && !patchProblems("own", SELF_PATCH.replace("--- a/", "deleted file mode 100644\n--- a/")).isEmpty() && !patchProblems("own", SELF_PATCH.replace("--- a/", "old mode 100644\nnew mode 100755\n--- a/")).isEmpty()
        && !patchProblems("own", SELF_PATCH.replace("b/frontend", "b/frontend/own/src/main/java/achates/own/B.java\nrename from x\nrename to y\n#b/frontend")).isEmpty()
        && !patchProblems("own", SELF_PATCH.replace("--- a/", "GIT binary patch\n--- a/")).isEmpty());
    check(f, "a patch whose one file renames, and a second file outside, are refused", !patchProblems("own", SELF_PATCH.replaceFirst("b/frontend/own/src/main/java/achates/own/A.java", "b/frontend/own/src/main/java/achates/own/C.java")).isEmpty()
        && !patchProblems("own", SELF_PATCH + SELF_PATCH.replace("own/src", "lift/src").replace("achates/own", "achates/lift")).isEmpty());
    check(f, "a text with no diff header is no patch", !patchProblems("own", "").isEmpty() && !patchProblems("own", "--- a/x\n+++ b/x\n@@ -1 +1 @@\n-a\n+b\n").isEmpty());

    // the verdicts on made-up runs
    List<Suite> suites = suitesOf(jp);
    Result pass = new Result(0, "diff, profile quick\n3 method(s) in 1 unit(s): 3 pass, 0 fail, 0 not modeled, 0 error(s); 9 row(s), 0 mismatch(es); 0 memoized\n");
    String failed = "fail 3 4 5 6 7 p.A#f(I)I\n3 method(s) in 1 unit(s): 2 pass, 1 fail, 0 not modeled, 0 error(s); 9 row(s), 4 mismatch(es); 0 memoized\n";
    String erred = "error 3 4 5 6 7 p.A#f(I)I\n3 method(s) in 1 unit(s): 2 pass, 0 fail, 0 not modeled, 1 error(s); 9 row(s), 0 mismatch(es); 0 memoized\n";
    Result evidencePass = new Result(0, "evidence: 3 method(s) judged, 3 pass, 0 pending, 0 fail, milestone M5, 3 differential result(s) read\n");
    String evidenceFailed = "evidence: 3 method(s) judged, 2 pass, 0 pending, 1 fail, milestone M5, 3 differential result(s) read\n";
    check(f, "every suite passes and nothing changed: not applicable", judgePatch(jp, suites, List.of(pass, pass, evidencePass), 0, 1).status().equals("not applicable"));
    check(f, "every suite passes and something changed: survived, with the count", judgePatch(jp, suites, List.of(pass, pass, evidencePass), 3, 1).status().equals("survived") && judgePatch(jp, suites, List.of(pass, pass, evidencePass), 3, 1).changed() == 3);
    Verdict mismatch = judgePatch(jp, suites, List.of(new Result(1, failed)), 3, 1);
    check(f, "a failing differential where something changed: caught by a mismatch, at its profile", mismatch.status().equals("caught") && mismatch.op().equals("mismatch") && mismatch.suite().equals("diff:smoke")
        && mismatch.profile().equals("smoke") && mismatch.mismatches() == 4 && mismatch.detail().equals("p.A#f(I)I") && mismatch.changed() == 3);
    Verdict heap = judgePatch(jp, suites, List.of(pass, new Result(1, "fail 3 4 5 6 7 p.A#f(I)I\n  [heap-shape: m[0] and m[1] are one object]\n" + failed)), 2, 1);
    check(f, "a heap violation in the differential is said so, and the suite that passed first is not the catch", heap.status().equals("caught") && heap.op().equals("heap violation") && heap.suite().equals("diff:quick"));
    check(f, "a differential's unclassified error is never caught", judgePatch(jp, suites, List.of(new Result(1, erred)), 1, 1).status().equals("harness error"));
    Verdict verdict = judgePatch(jp, suites, List.of(pass, pass, new Result(1, "ownership.A [javac] p.A#f(I)I: the header says ACCEPT, the manifest says REJECTED (X)\n" + evidenceFailed)), 2, 1);
    check(f, "a failing evidence run on a header against a manifest: caught by the verdict or reasons", verdict.status().equals("caught") && verdict.op().equals("verdict or reasons") && verdict.suite().equals("evidence:all") && verdict.profile().isEmpty());
    check(f, "an evidence run that cannot extract before any run: harness error without a summary", judgePatch(jp, suites, List.of(pass, pass, new Result(1, "tests/fixtures/java/a/F.java:1: ir-extract-failed: javac: x\nachates evidence: 1 error(s) before any run\n")), 2, 1).status().equals("harness error"));
    check(f, "an evidence run that fails on the monitor: caught by a heap violation", judgePatch(jp, suites, List.of(pass, pass, new Result(1, "f [javac] p.A#f(I)I: monitor: one object in two places\n" + evidenceFailed)), 2, 1).op().equals("heap violation"));
    check(f, "a failing suite where nothing changed is a harness error, never a catch", judgePatch(jp, suites, List.of(new Result(1, failed)), 0, 1).status().equals("harness error"));
    check(f, "a suite that exits with neither 0 nor 1 is a harness error", judgePatch(jp, suites, List.of(new Result(2, "usage")), 3, 1).status().equals("harness error") && judgePatch(jp, suites, List.of(pass, new Result(124, "timeout")), 3, 1).status().equals("harness error"));

    // changed: the fixture parts whose files differ
    Path dir = Files.createTempDirectory("catalog-patch-");
    try {
      Path a = dir.resolve("a");
      Path b = dir.resolve("b");
      for (Path d : List.of(a, b)) {
        Files.createDirectories(d.resolve("javac/java/x/F"));
        Files.writeString(d.resolve("javac/java/x/F.ir.json"), "ir");
        Files.writeString(d.resolve("javac/java/x/F.manifest.json"), "m");
        Files.writeString(d.resolve("javac/java/x/F/Funs.lean"), "lean");
        Files.writeString(d.resolve("javac/java/x/F/Types.lean"), "types");
        Files.writeString(d.resolve("javac/java/x/G.ir.json"), "g");
      }
      check(f, "equal dumps change nothing", changedParts(a, b) == 0);
      Path stopControl = Files.createDirectories(dir.resolve("stop-control"));
      Path stopMutant = Files.createDirectories(dir.resolve("stop-mutant/assembler/java/spec"));
      Files.writeString(stopMutant.resolve("Stop.error"), "stop-mismatch: assembler: expected the stop spec.Bad CF2; got a document of 1 method(s)\n");
      check(f, "a stop mismatch in the dump contributes only a changed part",
          changedParts(stopControl, dir.resolve("stop-mutant")) == 1 && dumpFailures("lift", dir.resolve("stop-mutant"), false).problem() == null);
      Files.writeString(b.resolve("javac/java/x/F/Funs.lean"), "other");
      Files.writeString(b.resolve("javac/java/x/F/Types.lean"), "other types");
      check(f, "two modules of one fixture are one part", changedParts(a, b) == 1);
      Files.writeString(b.resolve("javac/java/x/F.manifest.json"), "other");
      check(f, "so are a manifest and its modules", changedParts(a, b) == 1);
      Files.delete(b.resolve("javac/java/x/G.ir.json"));
      Files.createDirectories(b.resolve("ecj/java/x"));
      Files.writeString(b.resolve("ecj/java/x/H.error"), "ir-extract-failed: x");
      check(f, "a file only one dump has is a change: a document that is gone, an extraction that now fails", changedParts(a, b) == 3);
      check(f, "a part is the fixture of the compiler: the same fixture under another compiler is another part", partOf("javac/java/x/F.ir.json").equals("javac/java/x/F") && partOf("javac/java/x/F/Funs.lean").equals("javac/java/x/F")
          && partOf("ecj/java/x/F.error").equals("ecj/java/x/F") && partOf("javac/java/x/F.manifest.json").equals("javac/java/x/F"));

      String internal = "internal-error: javac: java.lang.IllegalStateException at achates.emit.Flow.refuseFrozenWrite: frozen write";
      Path error = b.resolve("javac/java/x/F.error");
      Files.writeString(error, internal + "\n");
      DumpFailures guard = dumpFailures("own", b, false);
      check(f, "F2 at the dump is a changed part and names the other component's check", changedParts(a, b) == 3 && guard.problem() == null && guard.other().equals(List.of("javac/java/x/F.error:1: " + internal)));
      check(f, "F3 at the dump is never a catch", dumpFailures("emit", b, false).problem().startsWith("F3: "));
      String crash = "internal-failure: javac: arbitrary payload";
      Files.writeString(error, crash + "\n");
      check(f, "an internal-failure dump is a harness error for every component and control",
          dumpFailures("lift", b, false).problem() != null && dumpFailures("emit", b, true).problem() != null);
      String crashRun = "tests/fixtures/java/x/F.java:1: " + crash + "\n"
          + "1 method(s) in 1 unit(s): 0 pass, 1 fail, 0 not modeled, 0 error(s); 1 row(s), 1 mismatch(es); 0 memoized\n";
      check(f, "an internal-failure beside a mismatch is a harness error, never kept",
          suiteOutcome(new Suite("diff", "smoke"), new Result(1, crashRun)) == Outcome.HARNESS_ERROR
              && !KEPT.contains(judge(ms.get(1), new Suite("diff", "smoke"), new Result(1, crashRun), new Matched("x", 1, 1, 1, 0), 1).status()));
      Verdict crashAfterDecided = judge(ms.get(1), new Suite("diff", "smoke"), new Result(1,
          "tests/fixtures/java/x/A.java:1: ir-extract-failed: javac: CF2: duplicate method\n" + crashRun),
          new Matched("x", 1, 1, 1, 0), 1);
      check(f, "a rewrite's harness error names the internal-failure after a decided part",
          crashAfterDecided.status().equals("harness error")
              && crashAfterDecided.detail().equals("diff:smoke, exit 1: tests/fixtures/java/x/F.java:1: " + crash));
      Files.writeString(error, internal + "\n");
      check(f, "a constructor frame is the stopping component's frame", internalComponent("javac: java.lang.IllegalStateException at achates.emit.Heap.<init>: missing allocation").equals("emit"));
      // A private RuntimeException need not be in the runner's own classpath. Stand-in jar metadata is enough.
      Path savedRoot = root;
      Path typeRoot = dir.resolve("type-root");
      Path typeSource = dir.resolve("type-src/achates/own/PrivateFailure.java");
      Path typeClasses = dir.resolve("type-classes");
      Files.createDirectories(typeSource.getParent());
      Files.createDirectories(typeClasses);
      Files.writeString(typeSource, "package achates.own; public class PrivateFailure extends RuntimeException { private static final long serialVersionUID = 1L; static { if (true) throw new AssertionError(\"must not initialize\"); } }");
      Path shadowSource = dir.resolve("type-src/RunCatalog.java");
      Files.writeString(shadowSource, "public class RunCatalog extends RuntimeException { static { if (true) throw new AssertionError(\"must not initialize\"); } }");
      check(f, "the private exception and runner-shadow stand-ins compile", ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-d", typeClasses.toString(), typeSource.toString(), shadowSource.toString()) == 0);
      Path typeJar = typeRoot.resolve("frontend/cli/build/install/achates/lib/private.jar");
      Files.createDirectories(typeJar.getParent());
      try (JarOutputStream jar = new JarOutputStream(Files.newOutputStream(typeJar))) {
        jar.putNextEntry(new ZipEntry("achates/own/PrivateFailure.class"));
        jar.write(Files.readAllBytes(typeClasses.resolve("achates/own/PrivateFailure.class")));
        jar.closeEntry();
        jar.putNextEntry(new ZipEntry("RunCatalog.class"));
        jar.write(Files.readAllBytes(typeClasses.resolve("RunCatalog.class")));
        jar.closeEntry();
      }
      try {
        root = typeRoot;
        check(f, "private runtime roots use installed metadata without initializing the class", "own".equals(internalComponent("javac: achates.own.PrivateFailure at achates.own.MethodAnalysis.take: limit")));
        Class<?> installed = internalType("RunCatalog");
        check(f, "an exception name shared with the source launch resolves only from the install", installed != RunCatalog.class && RuntimeException.class.isAssignableFrom(installed)
            && installed.getClassLoader().getParent() == ClassLoader.getPlatformClassLoader()
            && installed.getProtectionDomain().getCodeSource().getLocation().equals(typeJar.toUri().toURL()));
        boolean absent = false;
        try { internalType("RunCatalog$Outcome"); } catch (ClassNotFoundException expected) { absent = true; }
        check(f, "a type available only from the source launch is never read", absent);
      } finally {
        root = savedRoot;
      }
      check(f, "a control's internal-error stops the control", dumpFailures("own", b, true).problem().startsWith("control dump has "));
      String line = "tests/fixtures/java/x/F.java:1: " + internal + "\n";
      Verdict f2 = judgePatch(jp, suites, List.of(new Result(1, line + failed)), 1, 1);
      check(f, "F2 in a suite is caught by error with the whole part line", f2.status().equals("caught") && f2.op().equals("error") && f2.detail().equals(line.strip()) && attempt(suites.getFirst(), "smoke", new Result(1, line)).detection().equals("error"));
      check(f, "F3 reached only by generated programs is also a harness error", judgePatch(jp, suites, List.of(new Result(1, line.replace("achates.emit.", "achates.own.") + failed)), 1, 1).status().equals("harness error"));
      String errorRoot = internal.replace("java.lang.IllegalStateException", "java.lang.OutOfMemoryError");
      Files.writeString(error, errorRoot + "\n");
      check(f, "F4 with an Error root is never a dump catch", dumpFailures("own", b, false).problem().startsWith("F4: "));
      check(f, "F4 with an Error root is never a suite catch", judgePatch(jp, suites, List.of(new Result(1, line.replace("java.lang.IllegalStateException", "java.lang.OutOfMemoryError") + failed)), 1, 1).status().equals("harness error"));
      check(f, "F4 without a trusted frame or a runtime root is never a catch", internalComponent("javac: java.io.IOException at achates.emit.Flow.emit: x") == null && internalComponent("javac: java.lang.IllegalStateException at achates.cli.GoldenIr.extract: x") == null);
      String trace = "java.lang.IllegalStateException: mismatch, reason, monitor, before any run\n\tat achates.emit.Flow.emit(Flow.java:1)\n";
      check(f, "F4: a stack trace alone is never a diff or evidence catch", judgePatch(jp, suites, List.of(new Result(1, trace)), 1, 1).status().equals("harness error")
          && judgePatch(jp, suites, List.of(pass, pass, new Result(1, trace)), 1, 1).status().equals("harness error"));
      check(f, "stack trace words do not select the evidence oracle", howCaught(new Suite("evidence", "all"), trace).equals("—"));
      check(f, "a stack trace's message cannot masquerade as a part line", partError("java.lang.OutOfMemoryError: " + line) == null);

      // a patch that applies, and one that is stale
      Path tree = dir.resolve("tree");
      Path src = tree.resolve("frontend/own/src/main/java/achates/own/A.java");
      Files.createDirectories(src.getParent());
      Files.writeString(src, "class A {\n  int x = 1;\n}\n");
      Path patch = dir.resolve("p.patch");
      Files.writeString(patch, SELF_PATCH);
      check(f, "a patch that applies is applied, without fuzz", applyPatch(tree, patch) == null && Files.readString(src).equals("class A {\n  int x = 2;\n}\n"));
      Files.writeString(src, "class A {\n  int x = 7;\n}\n");
      String why = applyPatch(tree, patch);
      check(f, "a patch whose context moved is stale, and what is said names the file and not the text", why != null && why.contains("A.java") && !why.contains("int x") && Files.readString(src).equals("class A {\n  int x = 7;\n}\n"));
      Files.writeString(src, "class A {\n  int x = 1;\n}\n");
      Files.delete(src);
      check(f, "a patch of a missing source is a harness error under MC7", throwsIOException(() -> applyPatch(tree, patch)));

      // the memo: the patch's bytes are in the key
      Path pf = patchPath(dir, jp.id());
      Files.createDirectories(pf.getParent());
      check(f, "without a patch file the digest says so", patchDigest(dir, jp).equals("no patch"));
      Files.writeString(pf, SELF_PATCH);
      String one = patchDigest(dir, jp);
      Files.writeString(pf, SELF_PATCH + " ");
      check(f, "the digest is of the patch's bytes", !one.equals("no patch") && !one.equals(patchDigest(dir, jp)) && one.length() == 64);
      Mutant other = new Mutant(jp.id(), jp.component(), jp.target(), jp.kind(), jp.replacement(), jp.jvms(), jp.caughtBy(), null, "another bug", jp.spec());
      check(f, "the key changes with the bug and the spec of the entry", !memoKey(jp, "stamp").equals(memoKey(other, "stamp"))
          && !memoKey(jp, "stamp").equals(memoKey(new Mutant(jp.id(), jp.component(), jp.target(), jp.kind(), jp.replacement(), jp.jvms(), jp.caughtBy(), null, jp.bug(), "another spec"), "stamp")));
      Path m = dir.resolve("mutation");
      Verdict caught = new Verdict(jp, "heap violation", "caught", "diff:smoke", "smoke", 4, "p.A#f(I)I", 7.0, 3);
      store(m, "ab" + "0".repeat(62), caught);
      Verdict back = load(m, "ab" + "0".repeat(62), jp);
      check(f, "a java-patch verdict is read back with its count and its way of being caught", back != null && back.changed() == 3 && back.op().equals("heap violation") && back.suite().equals("diff:smoke") && back.status().equals("caught"));
      store(m, "cd" + "0".repeat(62), new Verdict(jp, "\u2014", "stale", "", "", 0, "patch failed: A.java:3", 1.0, -1));
      check(f, "a stale patch is not kept", load(m, "cd" + "0".repeat(62), jp) == null);
    } finally {
      deleteTree(dir);
    }

    // the record
    Verdict stale = new Verdict(jp, "\u2014", "stale", "", "", 0, "patch failed: A.java:3", 1.0, -1);
    String rowCaught = rowLine(new Verdict(jp, "heap violation", "caught", "diff:smoke", "smoke", 4, "p.A#f(I)I", 7.0, 3));
    check(f, "a caught row says how and the count, and is read back as caught", rowCaught.contains("caught: heap violation (changed 3)") && fromRow(jp, cells(rowCaught)).status().equals("caught"));
    check(f, "a row of a survivor and of a not applicable entry say the count", rowLine(new Verdict(jp, "\u2014", "survived", "", "", 0, "", 1.0, 5)).contains("**survived** (changed 5)")
        && rowLine(new Verdict(jp, "\u2014", "not applicable", "", "", 0, "", 1.0, 0)).contains("**not applicable** (changed 0)"));
    String rowStale = rowLine(stale);
    check(f, "a stale row is read back as stale", rowStale.contains("**stale**: patch failed: A.java:3") && fromRow(jp, cells(rowStale)).status().equals("stale"));
    String section = section(List.of(new Row(stale, rowStale)), "a control", "Date x.", null);
    check(f, "a stale entry is counted, named, and is no survivor", section.contains("0 caught (conformance 0, proofs 0, diff 0), 0 survived, 0 do not compile, 1 stale.") && section.contains("Stale `own-x`") && !section.contains("No survivors")
        && !section.contains("Survivor"));
    check(f, "the record names the kind and prints no patch", section.contains("`java-patch`") && !section.contains("int x") && !section.contains("diff --git"));
  }

  /** A scratch runtime: a {@code sealed def} with a documentation comment and a body of two lines, a plain {@code def}, and a neighbour of the same last name outside the namespace. */
  private static final String SELF_RUNTIME = """
      namespace Java

      /-- the shift. -/
      sealed def ishl (a s : JInt) : JInt :=
        a <<< (s &&& 31#32).toNat

      sealed def ishr (a s : JInt) : JInt := a >>> s.toNat

      end Java

      namespace Other
      def ishl (a : Nat) : Nat := a
      end Other

      namespace JExn
      def arithmeticException : JExn := .arith
      end JExn
      """;

  /** The checks of {@link #apply} on a scratch tree (M3-T17): a {@code sealed def} is replaced and stays sealed, a plain one is replaced as before, a missing one is refused. */
  private static void applyChecks(List<String> f, Mutant ishl) throws Exception {
    Path dir = Files.createTempDirectory("catalog-apply-");
    try {
      Path file = dir.resolve("AchatesExec/Java/Prim.lean");
      Files.createDirectories(file.getParent());
      Files.writeString(file, SELF_RUNTIME, StandardCharsets.UTF_8);
      apply(dir, ishl);
      String after = Files.readString(file, StandardCharsets.UTF_8);
      check(f, "a sealed def is replaced and stays a sealed def", after.contains("/-- the shift. -/\nsealed def ishl (a s : JInt) : JInt := a\n")
          && !after.contains("31#32") && !after.contains("\ndef ishl (a s : JInt) : JInt := a\n  ") && after.indexOf("sealed def ishl") == after.lastIndexOf("sealed def ishl"));
      check(f, "the neighbours of a replaced sealed def stay as they were", after.contains("sealed def ishr (a s : JInt) : JInt := a >>> s.toNat\n")
          && after.contains("namespace Other\ndef ishl (a : Nat) : Nat := a\nend Other\n") && after.contains("def arithmeticException : JExn := .arith\n"));
      Mutant exn = new Mutant("rt-exn", "runtime", "JExn.arithmeticException", "replace-def", "def JExn.arithmeticException : JExn := .div\n", "none", "conformance:idiv", null);
      apply(dir, exn);
      String plain = Files.readString(file, StandardCharsets.UTF_8);
      check(f, "a plain def is replaced as a plain def", plain.contains("\ndef arithmeticException : JExn := .div\n") && !plain.contains("sealed def arithmeticException"));
      Mutant none = new Mutant("rt-none", "runtime", "Java.imul", "replace-def", "def Java.imul (a b : JInt) : JInt := a\n", "none", "conformance:imul", null);
      check(f, "a target with no definition is refused", throwsIllegalState(() -> apply(dir, none)));
      Mutant outside = new Mutant("rt-other", "runtime", "Java.ishl", "replace-def", "def Other.ishl (a : Nat) : Nat := a\n", "none", "conformance:ishl", null);
      check(f, "a replacement that names another target is refused", throwsIllegalState(() -> apply(dir, outside)));
    } finally {
      deleteTree(dir);
    }
  }

  /**
   * A scratch runtime with one of each declaration form of {@code lean/AchatesExec/Sem} (M12-F2b): a definition in a nested namespace
   * written with its qualifier ({@code def Arr.load} in {@code namespace Sem}), one in {@code namespace Sem.Fn} and one in a
   * {@code namespace Abs} inside {@code namespace Sem}, two members of a {@code mutual} block (each with its clause at the members'
   * indentation, and a documentation comment whose second line is at column 0), two {@code abbrev}s, an {@code inductive}, a
   * {@code class} with a member, and two places that read like declarations and are not: a block comment and a macro's quotation.
   */
  private static final String SELF_FORMS = """
      namespace Sem
      open Ir

      /-- a definition in a nested namespace, written with its qualifier. -/
      def Arr.load (a : Arr) (i : JInt) : Option Val :=
        a.values[i.toNat]?

      def Arr.store (a : Arr) (i : JInt) (v : Val) : Option Arr := some a

      /- a comment: nothing in it is declared,
      def Hidden.fake (x : Nat) : Nat := x
      end Sem
      -/

      macro "quoted" : command => `(command|
        def quoted : Nat := 0)

      mutual
        /-- the statements.
      A continuation at column 0. -/
        def runStmts (s : St) (body : List Stmt) : Nat :=
          match body with
          | [] => 0
          | stmt :: rest => runStmt s stmt + runStmts s rest
        partial_fixpoint

        /-- one statement. -/
        def runStmt (s : St) (stmt : Stmt) : Nat :=
          match stmt with
          | .block body => runStmts s body
          | _ => 1
        termination_by structural stmt
      end

      abbrev eval := evalE

      abbrev exec := runStmts

      inductive Reach (h : Heap) (root : Nat) : Nat → Prop where
        | refl : Reach h root root

      class Abs (α : Type) where
        abs : Doc → Heap → Val → Option α

      namespace Abs
      sealed def abstract (h : Heap) (v : Val) : Option Nat := none
      end Abs

      end Sem

      namespace Sem.Fn
      def apply (x : Nat) : Nat := x
      end Sem.Fn
      """;

  private static Mutant formMutant(String target, String replacement) {
    return new Mutant("form-" + target, "runtime", target, "replace-def", replacement, "none", "proofs:AchatesProof.SemTest", null);
  }

  /** The scratch runtime of {@link #SELF_FORMS} after the entry is applied, or the refusal's message. */
  private static String appliedForm(Path dir, String target, String replacement) throws Exception {
    Path file = dir.resolve("AchatesExec/Sem/Run.lean");
    Files.createDirectories(file.getParent());
    Files.writeString(file, SELF_FORMS, StandardCharsets.UTF_8);
    try {
      apply(dir, formMutant(target, replacement));
    } catch (IllegalStateException e) {
      return "refused: " + e.getMessage();
    }
    return Files.readString(file, StandardCharsets.UTF_8);
  }

  /** The checks of {@link #apply} on each declaration form of the runtime's semantics (M12-F2b). */
  private static void applyFormChecks(List<String> f) throws Exception {
    Path dir = Files.createTempDirectory("catalog-apply-forms-");
    try {
      String runStmts = SELF_FORMS.substring(SELF_FORMS.indexOf("  /-- the statements."), SELF_FORMS.indexOf("  /-- one statement."));
      String last = appliedForm(dir, "Sem.runStmt", "def Sem.runStmt (s : St) (stmt : Stmt) : Nat :=\n  match stmt with\n  | .block body => runStmts s body\n  | _ => 2\n");
      check(f, "the last member of a mutual block is replaced at the members' indentation, its clause and the block's end stay",
          last.contains("  /-- one statement. -/\n  def runStmt (s : St) (stmt : Stmt) : Nat :=\n    match stmt with\n    | .block body => runStmts s body\n    | _ => 2\n  termination_by structural stmt\nend\n")
              && !last.contains("| _ => 1") && last.indexOf("def runStmt (") == last.lastIndexOf("def runStmt ("));
      check(f, "the other member of that block is not touched", last.contains(runStmts) && last.contains("abbrev eval := evalE\n"));
      String first = appliedForm(dir, "Sem.runStmts", "def Sem.runStmts (s : St) (body : List Stmt) : Nat :=\n  match body with\n  | [] => 0\n  | stmt :: rest => runStmts s rest\n");
      check(f, "the first member of a mutual block is replaced: its documentation comment and clause stay, and the blank line before the next member",
          first.contains("  /-- the statements.\nA continuation at column 0. -/\n  def runStmts (s : St) (body : List Stmt) : Nat :=\n    match body with\n    | [] => 0\n    | stmt :: rest => runStmts s rest\n  partial_fixpoint\n\n  /-- one statement. -/\n")
              && !first.contains("runStmt s stmt + "));
      String nested = appliedForm(dir, "Sem.Arr.load", "def Sem.Arr.load (a : Arr) (i : JInt) : Option Val :=\n  none\n");
      check(f, "a definition written with its qualifier in the enclosing namespace is replaced as written, and its neighbour stays",
          nested.contains("-/\ndef Arr.load (a : Arr) (i : JInt) : Option Val :=\n  none\n\ndef Arr.store (a : Arr) (i : JInt) (v : Val) : Option Arr := some a\n")
              && !nested.contains("a.values[i.toNat]?") && nested.contains("def Hidden.fake (x : Nat) : Nat := x\n"));
      String fn = appliedForm(dir, "Sem.Fn.apply", "def Sem.Fn.apply (x : Nat) : Nat := 0\n");
      check(f, "a definition in `namespace Sem.Fn` is found by its qualified name", fn.contains("namespace Sem.Fn\ndef apply (x : Nat) : Nat := 0\nend Sem.Fn\n"));
      String inner = appliedForm(dir, "Sem.Abs.abstract", "def Sem.Abs.abstract (h : Heap) (v : Val) : Option Nat := some 0\n");
      check(f, "a sealed def in a namespace inside a namespace is found and stays sealed", inner.contains("namespace Abs\nsealed def abstract (h : Heap) (v : Val) : Option Nat := some 0\nend Abs\n"));
      String alias = appliedForm(dir, "Sem.eval", "def Sem.eval := evalC\n");
      check(f, "an abbrev is replaced as an abbrev, and its neighbour stays", alias.contains("\nabbrev eval := evalC\n\nabbrev exec := runStmts\n"));
      String written = appliedForm(dir, "Sem.exec", "abbrev Sem.exec := runStmt\n");
      check(f, "a replacement may be written as an abbrev", written.contains("\nabbrev eval := evalE\n\nabbrev exec := runStmt\n"));
      String inductive = appliedForm(dir, "Sem.Reach", "def Sem.Reach := 0\n");
      check(f, "an inductive is refused, and the refusal says it is one", inductive.startsWith("refused: no definition of Sem.Reach in lean/AchatesExec") && inductive.contains("an inductive"));
      check(f, "a class is refused, and the refusal says it is one", appliedForm(dir, "Sem.Abs", "def Sem.Abs := 0\n").contains("a class"));
      String member = appliedForm(dir, "Sem.Abs.abs", "def Sem.Abs.abs := 0\n");
      check(f, "a member of a class is refused", member.startsWith("refused: no definition of Sem.Abs.abs in lean/AchatesExec") && !member.contains("(it is"));
      check(f, "a definition inside a block comment is not one", appliedForm(dir, "Sem.Hidden.fake", "def Sem.Hidden.fake (x : Nat) : Nat := 0\n").startsWith("refused: no definition of Sem.Hidden.fake"));
      check(f, "an indented def outside a mutual block is not one", appliedForm(dir, "Sem.quoted", "def Sem.quoted : Nat := 1\n").startsWith("refused: no definition of Sem.quoted"));
      check(f, "a member of a mutual block is not found in another namespace", appliedForm(dir, "Other.runStmt", "def Other.runStmt (s : St) (stmt : Stmt) : Nat := 0\n").startsWith("refused: no definition of Other.runStmt"));
      Path file = dir.resolve("AchatesExec/Sem/Run.lean");
      Files.writeString(file, SELF_FORMS + "\n/- never closed\n", StandardCharsets.UTF_8);
      Mutant any = formMutant("Sem.Arr.load", "def Sem.Arr.load (a : Arr) (i : JInt) : Option Val :=\n  none\n");
      check(f, "a file whose block comment never closes is refused, not read as far as it goes", throwsIllegalState(() -> apply(dir, any)));
      Files.writeString(file, SELF_FORMS + "\nend Sem\n", StandardCharsets.UTF_8);
      check(f, "a file with an end that closes nothing is refused", throwsIllegalState(() -> apply(dir, any)));
    } finally {
      deleteTree(dir);
    }
  }

  private interface Action {
    void run() throws Exception;
  }

  private static boolean throwsIllegalState(Action a) {
    try {
      a.run();
      return false;
    } catch (IllegalStateException e) {
      return true;
    } catch (Exception e) {
      return false;
    }
  }

  private static boolean throwsIOException(Action action) {
    try { action.run(); return false; }
    catch (IOException e) { return true; }
    catch (Exception e) { return false; }
  }

  /** F5's key probes in an independent checkout, without building or running any mutant. */
  private static void checkoutKeyChecks(List<String> failed) throws Exception {
    Path dir = Files.createTempDirectory("catalog-key-");
    Map<String, String> gitEnv = gitEnvironment();
    try {
      Result init = run(dir, List.of("git", "init", "-q", "--template="), gitEnv, 60);
      if (init.exit() != 0) throw new IOException("self-test git init failed: " + init.out());
      String status = "**Milestone:** M5\nbody one\n";
      Files.writeString(dir.resolve("STATUS.md"), status);
      Files.writeString(dir.resolve(".gitignore"), "ignored/\n");
      String baseline = codeKey(dir);
      check(failed, "the checkout key is stable on unchanged listed files", baseline.equals(codeKey(dir)));

      Path pin = dir.resolve("corpora/regression/review.Bools#unused(ZI)I.ndjson");
      Files.createDirectories(pin.getParent());
      Files.writeString(pin, "[false,17]\n[true,-17]\n");
      String untracked = codeKey(dir);
      check(failed, "an untracked regression pin changes the checkout key", !baseline.equals(untracked));
      Result add = run(dir, List.of("git", "add", "--", "STATUS.md", ".gitignore", "corpora"), gitEnv, 60);
      if (add.exit() != 0) throw new IOException("self-test git add failed: " + add.out());
      Result commit = run(dir, List.of("git", "-c", "user.name=Key self-test", "-c", "user.email=key@example.invalid",
          "-c", "commit.gpgsign=false", "commit", "-qm", "key inputs"), gitEnv, 60);
      if (commit.exit() != 0) throw new IOException("self-test git commit failed: " + commit.out());
      check(failed, "a committed regression pin stays in the key with the same bytes", !baseline.equals(codeKey(dir)) && untracked.equals(codeKey(dir)));
      Files.writeString(pin, "[false,18]\n[true,-17]\n");
      check(failed, "changed tracked pin bytes change the checkout key", !untracked.equals(codeKey(dir)));
      Files.writeString(pin, "[false,17]\n[true,-17]\n");

      Files.writeString(dir.resolve("STATUS.md"), "A paragraph naming `**Milestone:** M6`.\n" + status);
      check(failed, "a milestone token in a paragraph above the token line changes the key", !untracked.equals(codeKey(dir)));
      Files.writeString(dir.resolve("STATUS.md"), "**Milestone:**  M5\nbody one\n");
      String spaced = codeKey(dir);
      check(failed, "two spaces in the milestone token line change the key", !untracked.equals(spaced));
      Files.writeString(dir.resolve("STATUS.md"), "**Milestone:**  M6\nbody one\n");
      check(failed, "the milestone changes the key even after two spaces", !spaced.equals(codeKey(dir)));
      Files.writeString(dir.resolve("STATUS.md"), status.replace("body one", "body two"));
      check(failed, "the entire STATUS body changes the key", !untracked.equals(codeKey(dir)));
      Files.writeString(dir.resolve("STATUS.md"), status);

      for (String rel : List.of("docs/key.md", "plan/key.md", "another root/file with space\nand newline.txt")) {
        Path file = dir.resolve(rel);
        Files.createDirectories(file.getParent());
        Files.writeString(file, "one\n");
        String added = codeKey(dir);
        check(failed, "a listed file changes the key: " + rel, !untracked.equals(added));
        Files.writeString(file, "two\n");
        check(failed, "listed file bytes change the key: " + rel, !added.equals(codeKey(dir)));
        Files.delete(file);
        check(failed, "removing an untracked file restores the key: " + rel, untracked.equals(codeKey(dir)));
      }
      Files.createDirectories(dir.resolve("ignored"));
      Files.writeString(dir.resolve("ignored/output"), "ignored bytes\n");
      check(failed, "an ignored untracked file leaves the checkout key unchanged", untracked.equals(codeKey(dir)));
    } finally {
      deleteTree(dir);
    }
  }

  /** The checks of the memo and of the partial splice (M2-budget4). */
  private static void memoChecks(List<String> f, List<Mutant> ms) throws Exception {
    Mutant a = ms.get(0);
    Mutant b = ms.get(1);
    Mutant c = ms.get(2);
    // keys: the entry, the code and the tools each change them
    String k = memoKey(a, "stamp");
    check(f, "the key of an entry is the same twice", k.equals(memoKey(a, "stamp")));
    check(f, "the key changes with the code and tools, and with each field of the entry", !k.equals(memoKey(a, "other"))
        && !k.equals(memoKey(new Mutant(a.id(), a.component(), a.target(), a.kind(), a.replacement() + " ", a.jvms(), a.caughtBy(), null), "stamp"))
        && !k.equals(memoKey(new Mutant(a.id(), a.component(), a.target(), a.kind(), a.replacement(), a.jvms(), a.caughtBy() + "x", null), "stamp"))
        && !k.equals(memoKey(new Mutant(a.id(), a.component(), "Java.ishr", a.kind(), a.replacement(), a.jvms(), a.caughtBy(), null), "stamp"))
        && !memoKey(b, "stamp").equals(memoKey(new Mutant(b.id(), b.component(), b.target(), b.kind(), b.replacement(), b.jvms(), b.caughtBy(), "other-rewrite"), "stamp"))
        && !memoKey(b, "stamp").equals(memoKey(c, "stamp")));
    Path dir = Files.createTempDirectory("catalog-memo-");
    try {
      Files.writeString(dir.resolve("a.txt"), "one");
      String h = hashFiles(dir, List.of("a.txt"));
      check(f, "the hash of the code is the files' content, path and presence", h.equals(hashFiles(dir, List.of("a.txt"))) && !h.equals(hashFiles(dir, List.of("a.txt", "missing.txt")))
          && !h.equals(hashFiles(dir, List.of("b.txt"))));
      Files.writeString(dir.resolve("a.txt"), "two");
      check(f, "a changed file changes the hash", !h.equals(hashFiles(dir, List.of("a.txt"))));
      // the verdict store: a pass, a catch with awkward text, never a harness error
      Verdict caught = new Verdict(a, "ishl", "caught", "conformance:ishl", "smoke", 21, "line one\nline | two\\ tail", 6.0);
      Path m = dir.resolve("mutation");
      store(m, k, caught);
      Verdict back = load(m, k, a);
      check(f, "a verdict is read back as it was stored", back != null && back.status().equals("caught") && back.suite().equals("conformance:ishl") && back.profile().equals("smoke")
          && back.mismatches() == 21 && back.detail().equals(caught.detail()) && back.op().equals("ishl") && back.seconds() == 6.0);
      store(m, memoKey(b, "stamp"), new Verdict(b, "\u2014", "harness error", "diff:quick", "quick", 0, "boom", 1.0));
      check(f, "a harness error is not kept", load(m, memoKey(b, "stamp"), b) == null && load(m, memoKey(c, "stamp"), c) == null);
      Files.createDirectories(entryPath(m, memoKey(c, "stamp")).getParent());
      Files.writeString(entryPath(m, memoKey(c, "stamp")), "garbage");
      check(f, "an entry that is not a verdict is not one", load(m, memoKey(c, "stamp"), c) == null);
    } finally {
      deleteTree(dir);
    }
    checkoutKeyChecks(f);
    // the partial splice: only the rows of the entries that ran change; the totals are counted again
    List<Row> rows = new ArrayList<>();
    Verdict va = new Verdict(a, "ishl", "caught", "conformance:ishl", "smoke", 21, "ishl", 6.0);
    Verdict vb = new Verdict(b, "\u2014", "caught", "diff:smoke", "smoke", 4, "p.A#f(I)I", 48.0);
    Verdict vc = new Verdict(c, "\u2014", "caught", "diff:quick", "quick", 6, "p.B#g(I)I", 46.0);
    for (Verdict v : List.of(va, vb, vc)) {
      rows.add(new Row(v, rowLine(v)));
    }
    String old = "# R\n\n" + section(rows, "the old control", "Date 2026-01-01, commit `aaaaaaa` (old).", null) + "## Next\ntext\n";
    Verdict vb2 = new Verdict(b, "\u2014", "survived", "", "smoke", 0, "", 2.0);
    String part = renderPartial(old, List.of(vb2), ms, "the new control", 0, "2026-02-02", "bbbbbbb");
    check(f, "a partial section is made from a record with a table", part != null);
    if (part != null) {
      List<String> oldLines = List.of(old.split("\n"));
      List<String> newLines = List.of(part.split("\n"));
      String rowA = rowLine(va);
      String rowB = rowLine(vb2);
      check(f, "the partial section changes the row of the entry that ran", newLines.contains(rowB) && !newLines.contains(rowLine(vb)));
      check(f, "the rows of the others, the date line and the control are as they were", newLines.contains(rowA) && newLines.contains(rowLine(vc))
          && newLines.contains("Date 2026-01-01, commit `aaaaaaa` (old).") && newLines.contains("Control: the old control.") && !part.contains("the new control.\n\n**"));
      check(f, "the totals are counted over all the rows", part.contains("**3 mutants: 2 caught (conformance 1, proofs 0, diff 1), 1 survived, 0 do not compile.**"));
      check(f, "the rerun is noted, with the control of the rerun", part.contains(RERUN + "2026-02-02, commit `bbbbbbb`: `ir-break-outer`. Their rows") && part.contains("the new control"));
      check(f, "the survivor is named", part.contains("Survivor `ir-break-outer`"));
      check(f, "the order of the rows is the catalog's", part.indexOf("| rt-x |") < part.indexOf("| ir-break-outer |") && part.indexOf("| ir-break-outer |") < part.indexOf("| lean-tuple-swap |"));
      String again = renderPartial("# R\n\n" + part + "## Next\ntext\n", List.of(new Verdict(c, "\u2014", "caught", "diff:quick", "quick", 7, "p.B#g(I)I", 9.0)), ms, "c3", 1, "2026-03-03", "ccccccc");
      check(f, "a second rerun names both, and counts the entries it took from the memo", again != null && again.contains("commit `ccccccc`: `ir-break-outer`, `lean-tuple-swap`. Their rows")
          && again.contains("1 of its entries came from the memo") && again.contains(rowB) && again.indexOf(RERUN) == again.lastIndexOf(RERUN));
      check(f, "the partial section is spliced into the record in place of the old one", splice(old, part).startsWith("# R\n\n## Mutant Testing\n") && splice(old, part).endsWith("## Next\ntext\n")
          && oldLines.size() > 0);
    }
    check(f, "a record with no table is not updated in part", renderPartial("# R\n\n## Mutant Testing\nold\n\n## Next\ntext\n", List.of(vb), ms, "x", 0, "d", "h") == null
        && renderPartial("# R\n", List.of(vb), ms, "x", 0, "d", "h") == null);
  }

  // ---- processes and files
  private static void c1Checks(List<String> failed, List<Mutant> ms) throws Exception {
    Mutant runtime = ms.getFirst();
    check(failed, "jdk replacements use the runtime schema", parse(SELF_CATALOG.replace("component = \"runtime\"", "component = \"jdk\"")).getFirst().component().equals("jdk"));
    check(failed, "duplicate ids are refused", refused(SELF_CATALOG + SELF_CATALOG));
    check(failed, "select components and ids together", select(ms, "runtime,emit", runtime.id()).equals(List.of(runtime)));
    check(failed, "select all in catalog order", select(ms, "all", null).equals(ms));
    for (String[] selection : List.of(new String[] {"runtim", null}, new String[] {"runtime", "unknown"},
        new String[] {"emit", runtime.id()}, new String[] {"jdk", null}, new String[] {"runtime", ""})) {
      boolean refused = false;
      try { select(ms, selection[0], selection[1]); } catch (IllegalArgumentException e) { refused = true; }
      check(failed, "bad selection is refused: " + java.util.Arrays.toString(selection), refused);
    }
    String before = tier;
    try {
      tier = "quick";
      String quickKey = memoKey(runtime, "stamp");
      check(failed, "quick keeps smoke then quick conformance", conformanceProfiles().equals(List.of("smoke", "quick")));
      tier = "deep";
      check(failed, "deep runs deep conformance and de-duplicates differential suites",
          conformanceProfiles().equals(List.of("deep")) && suitesOf(ms.get(1)).equals(List.of(new Suite("diff", "deep"))));
      check(failed, "deep keeps Java-patch suites valid while parsing", parse(SELF_CATALOG).size() == 4);
      check(failed, "quick and deep do not share a verdict", !quickKey.equals(memoKey(runtime, "stamp")));
    } finally { tier = before; }
    Suite conf = new Suite("conformance", "ishl");
    String rows = "mutation-result\tiadd\t\t10\t-1\t\tpass\nmutation-result\tishl\t\t20\t3\toracle\tfail\n";
    Attempt observation = attempt(conf, "quick", new Result(1, rows));
    check(failed, "first mismatch counts the ordered prefix, not the whole failing batch",
        observation.rows() == 30 && observation.rowsToFirstMismatch() == 13 && observation.first().equals("ishl") && observation.detection().equals("oracle"));
    Attempt error = attempt(new Suite("diff", "quick"), "quick", new Result(1, "mutation-result\tA#f()I\tu\t8\t2\terror\tfail\n"));
    check(failed, "error rows are separate from oracle catches", error.detection().equals("error") && error.rowsToFirstMismatch() == 2);
    check(failed, "proof failures have no input prefix", attempt(new Suite("proofs", "AchatesProof.Runtime"), "", new Result(1, "error: goal")).rowsToFirstMismatch() == -1);
    check(failed, "evidence header catches are oracles", attempt(new Suite("evidence", "all"), "quick", new Result(1, "the header says ACCEPT")).detection().equals("oracle"));
    Attempt checked = attempt(conf, "quick", captured(1, rows, "mutation-check\tconformance\tishl\tverdict comparison\n"));
    check(failed, "a caught attempt reads its named check from the suite record", checked.check().equals("verdict comparison"));
    String digest = "0".repeat(64);
    Result hits = captured(0, "mutation-close\tdiff\tpass\t0\t2\t2\t0\t0\t\n",
        "mutation-read\t1\ttrue\tdiff/00/" + digest + "\tbelow\t" + digest + "\n"
            + "mutation-hit\tr1\t1\tdiff\tfirst\ttrue\t" + digest + "\n"
            + "mutation-hit\tr2\t2\tdiff\tsecond\ttrue\t" + digest + "\n"
            + "mutation-unit\tdiff\tu1\tpass\tr1\nmutation-unit\tdiff\tu2\tpass\tr2\n");
    check(failed, "the independent hit reader counts shared reads and computations per sub-store",
        hitCounts("diff", hits).equals(List.of(new HitCount("diff", 1, 1))));
    ControlLine proofControl = new ControlLine("proofs", "unmutated proof control", List.of());
    check(failed, "a kept control with no result sub-store round-trips", proofControl.equals(decodeControl(encodeControl(proofControl))));
    for (String record : List.of("mutation-result\tx\t\t1\t2\toracle\tfail\n", "mutation-result\tx\t\t-1\t-1\t\tpass\n", "mutation-result\tbad\n")) {
      boolean refused = false;
      try { attempt(conf, "quick", new Result(1, record)); } catch (IllegalArgumentException e) { refused = true; }
      check(failed, "malformed counts cannot enter a report", refused);
    }
    Verdict caught = new Verdict(runtime, "ishl", "caught", conf.label(), "quick", 1, "a | b\n\"c\"\t", 1).withAttempts(List.of(checked));
    Verdict back = decode(runtime, encode(caught));
    check(failed, "counts and detection round-trip through the memo", caught.equals(back));
    List<Verdict> statuses = new ArrayList<>();
    statuses.add(caught);
    for (String status : STATUSES) if (!status.equals("caught")) statuses.add(new Verdict(runtime, "ishl", status, "", "", 0, "", 0));
    check(failed, "the denominator keeps invalid plants and excludes checked equivalence", Math.abs(killRate(statuses) - 100.0 / 6) < 1e-9);
    Controls measured = new Controls(List.of(new ControlLine("conformance", "control\t\"x\"", List.of(new HitCount("conformance", 7, 3)))));
    String md = c1Markdown(statuses, measured);
    String machine = c1Json(statuses, measured);
    check(failed, "reports preserve every status and the selected tier", STATUSES.stream().allMatch(md::contains) && machine.contains("\"tier\":\"" + tier + "\"")
        && machine.contains("\"denominator\":6") && machine.contains("\"rows_to_first_mismatch\":13") && machine.contains("\"detection\":\"oracle\""));
    check(failed, "control result counts are printed and structured in both reports",
        md.contains("conformance: 7 read, 3 computed") && machine.contains("\"store\":\"conformance\",\"read\":7,\"computed\":3"));
    check(failed, "the check that caught is named in JSON and every specified check is counted in Markdown",
        machine.contains("\"caught_check\":\"verdict comparison\"") && MUTATION_CHECKS.stream().allMatch(check -> md.contains("| " + check + " |")));
    List<ErrorUnit> errorUnits = new ArrayList<>();
    for (int i = 0; i < 21; i++) errorUnits.add(new ErrorUnit("evidence", "u" + i, "error", List.of("r" + i), "mutation-judged\\tunit" + i));
    String bounded = c1Json(List.of(new Verdict(runtime, "", "harness error", "evidence:all", "quick", 0, "21 units in error; first: u0", 1)
        .withErrorUnits(errorUnits)), measured);
    check(failed, "JSON keeps recorded error units to its bound and emits a remainder row",
        bounded.contains("\"unit\":\"u0\"") && bounded.contains("\"unit\":\"u19\"") && !bounded.contains("\"unit\":\"u20\"")
            && bounded.contains("\"remaining\":1") && bounded.contains("mutation-judged\\\\tunit0"));
    check(failed, "Markdown and JSON escape awkward details", md.contains("a \\| b") && machine.contains("a | b\\n\\\"c\\\"\\t"));
    check(failed, "JSON uses invariant decimal punctuation", machine.contains("16.666667") && json("\u0001\\\"").equals("\"\\u0001\\\\\\\"\""));
    check(failed, "machine report sits beside the Markdown", jsonSibling(Path.of("/tmp/r.md")).equals(Path.of("/tmp/r.json")));
    String term = equivalenceSource(runtime, "by\n  exact rfl\n");
    check(failed, "the proof goal compares the original target with the catalog replacement",
        term.contains("theorem equivalent : @_root_.Java.ishl = @candidate :=") && term.contains("def candidate (a s : JInt)"));
    String name = "'Java.MutationEquivalence.equivalent' ";
    check(failed, "a proof must have a checked axiom listing", checkedAxioms(name + "does not depend on any axioms", runtime)
        && checkedAxioms(name + "depends on axioms: [propext, Quot.sound]", runtime) && !checkedAxioms("", runtime));
    check(failed, "a sorry or an added axiom never exempts a survivor", !checkedAxioms(name + "depends on axioms: [sorryAx]", runtime)
        && !checkedAxioms(name + "depends on axioms: [userAxiom]", runtime)
        && !checkedAxioms(name + "does not depend on any axioms\n" + name + "depends on axioms: [sorryAx]", runtime));
    Path dir = Files.createTempDirectory("mutation-proof-key-");
    try {
      Files.createDirectories(proofPath(dir, runtime).getParent());
      String absent = proofDigest(dir, runtime);
      Files.writeString(proofPath(dir, runtime), "by exact rfl");
      String first = proofDigest(dir, runtime);
      Files.writeString(proofPath(dir, runtime), "by simp");
      check(failed, "equivalence proof presence and bytes affect a key", !absent.equals(first) && !first.equals(proofDigest(dir, runtime)));
    } finally { deleteTree(dir); }
  }
  // ---- exact Lean equivalence of a surviving replacement (M5-T5)

  static Path proofPath(Path dir, Mutant m) {
    return dir.resolve("mutation/equivalent").resolve(m.id() + ".lean");
  }

  static String proofDigest(Path dir, Mutant m) throws Exception {
    Path proof = proofPath(dir, m);
    return m.kind().equals("replace-def") && Files.isRegularFile(proof) ? sha(entryText(proof)) : "no proof";
  }

  /** A prover supplies only the proof term: the runner supplies the definitions and the equality to prove. */
  static String equivalenceSource(Mutant m, String proof) {
    if (!m.kind().equals("replace-def") || !m.target().matches("[A-Za-z_][A-Za-z0-9_]*(\\.[A-Za-z_][A-Za-z0-9_]*)+")) {
      throw new IllegalArgumentException("equivalence applies only to a qualified replace-def target");
    }
    String declaration = "def " + m.target();
    if (!m.replacement().startsWith(declaration)) throw new IllegalArgumentException("replacement does not declare " + m.target());
    String namespace = m.target().substring(0, m.target().lastIndexOf('.'));
    // A nested namespace prevents a replacement from shadowing any original helper or the target itself.
    String replacement = "def candidate" + m.replacement().substring(declaration.length());
    String last = m.target().substring(m.target().lastIndexOf('.') + 1);
    String guard = "import Lean\nopen Lean Elab Command\n"
        + "private partial def mutationIdentifiers (s : Syntax) : Array Name :=\n"
        + "  if s.isIdent then #[s.getId] else s.getArgs.foldl (fun acc child => acc ++ mutationIdentifiers child) #[]\n"
        + "run_elab do\n  let env ← getEnv\n"
        + "  let command ← match Parser.runParserCategory env `command " + json(m.replacement()) + " with\n"
        + "    | .ok s => pure s\n    | .error e => throwError \"replacement must be one declaration: {e}\"\n"
        + "  let ids := mutationIdentifiers command\n"
        + "  unless ids[0]? == some `" + m.target() + " do throwError \"replacement target differs\"\n"
        + "  for id in ids.extract 1 ids.size do\n"
        + "    if (`" + m.target() + ").isPrefixOf id || (`" + last + ").isPrefixOf id || (`_root_." + m.target() + ").isPrefixOf id then\n"
        + "      throwError \"self references need another equivalence construction\"\n"
        + "  match Parser.runParserCategory env `term " + json(proof) + " with\n"
        + "    | .ok _ => pure ()\n    | .error e => throwError \"proof must be one term: {e}\"\n";
    return "import AchatesExec\n" + guard + "namespace " + namespace + ".MutationEquivalence\n" + replacement
        + "\ntheorem equivalent : @_root_." + m.target() + " = @candidate :=\n" + proof
        + "\nend " + namespace + ".MutationEquivalence\n#print axioms " + namespace + ".MutationEquivalence.equivalent\n";
  }

  static boolean checkedAxioms(String output, Mutant m) {
    String namespace = m.target().substring(0, m.target().lastIndexOf('.'));
    Pattern printed = Pattern.compile("'" + Pattern.quote(namespace + ".MutationEquivalence.equivalent")
        + "' (does not depend on any axioms|depends on axioms: \\[([^\\]]*)\\])");
    Matcher matcher = printed.matcher(output);
    boolean found = false;
    while (matcher.find()) {
      found = true;
      if (matcher.group(2) != null && !matcher.group(2).isBlank()) for (String name : matcher.group(2).split(",\\s*")) {
        if (!Set.of("propext", "Quot.sound", "Classical.choice").contains(name.strip())) return false;
      }
    }
    return found && !output.contains("sorryAx");
  }

  static boolean equivalenceBuilt;

  static synchronized Path equivalenceControl() throws Exception {
    Path dir = scratch.resolve("shared/equiv");
    if (!Files.isDirectory(dir.resolve("lean"))) copyLean(dir);
    if (!equivalenceBuilt) {
      Result build = hiddenBuild(dir, List.of("AchatesExec"), 900);
      if (build.exit() != 0) throw new IOException("equivalence control does not build: " + firstError(build.out()));
      equivalenceBuilt = true;
      readOnly(dir);
    }
    return dir.resolve("lean");
  }

  static Verdict equivalent(Verdict v) throws Exception {
    Path proof = proofPath(root, v.m());
    if (!v.status().equals("survived") || !v.m().kind().equals("replace-def") || !Files.isRegularFile(proof)) return v;
    long start = System.nanoTime();
    Path lean = equivalenceControl();
    Path owner = scratch.resolve("m").resolve(v.m().id());
    Path module = owner.resolve("MutationEquivalent_" + v.m().id().replace('-', '_') + ".lean");
    Files.createDirectories(owner);
    Files.writeString(module, equivalenceSource(v.m(), entryText(proof)));
    Result check = run(lean, List.of(installedCli().resolve("bin/achates").toString(), "mutation-tool", "--root", lean.getParent().toString(), "--check", module.toString()), commandEnvironment(owner), 1800);
    Closing close = closing("check", check);
    boolean ok = close != null && close.judgement().equals("checked") && checkedAxioms(check.out(), v.m());
    return new Verdict(v.m(), v.op(), ok ? "equivalent" : "harness error", "equivalence:" + v.m().id(), "", 0,
        ok ? "mutation/equivalent/" + v.m().id() + ".lean (checked equality)" : "equivalence proof failed: " + tail(check.out()),
        v.seconds() + secs(start), v.changed(), v.attempts());
  }
  // ---- C1 observations and reports (M5-T5)

  /** Rows in deterministic result order, including the first mismatch's row, independent of human table grouping. */
  static Attempt attempt(Suite su, String profile, Result result) {
    long rows = 0;
    long first = -1;
    String id = "";
    String detection = "";
    boolean present = false;
    for (String line : result.out().split("\n")) {
      if (!line.startsWith("mutation-result\t")) continue;
      present = true;
      String[] fields = line.split("\t", -1);
      if (fields.length != 7) throw new IllegalArgumentException("malformed mutation row record");
      long n = Long.parseLong(fields[3]);
      long at = Long.parseLong(fields[4]);
      if (n < 0 || at == 0 || at < -1 || at > n || !List.of("", "oracle", "error").contains(fields[5])) {
        throw new IllegalArgumentException("invalid mutation row counts");
      }
      if (first < 0 && at > 0) {
        first = rows + at;
        id = unescape(fields[1]) + (fields[2].isEmpty() ? "" : " (" + unescape(fields[2]) + ")");
        if (detection.isEmpty()) detection = fields[5];
      }
      if (detection.isEmpty() && fields[5].equals("error")) detection = "error";
      rows = Math.addExact(rows, n);
    }
    if (!present) rows = su.kind().equals("proofs") ? 0 : -1;
    if (result.exit() != 0 && detection.isEmpty()) {
      detection = su.kind().equals("evidence") && !howCaught(su, result.out()).equals("error") ? "oracle" : "error";
    }
    if (partError(result.out()) != null) detection = stopMismatch(result.out()) ? "oracle" : "error";
    return new Attempt(su.label(), profile, result.exit(), rows, first, id, detection, mutationCheck(su, result));
  }

  static final List<String> MUTATION_CHECKS = List.of("heap-shape finding", "verdict comparison", "golden", "monitor violation", "evidence result", TV_CHECK_SELF, TV_CHECK_MODELS, TV_CHECK_REVIEW);

  /** The suite's own metadata record naming the check that failed; the fallback covers proof builds and pre-record planting failures. */
  static String mutationCheck(Suite suite, Result result) {
    if (result.exit() == 0) return "";
    for (String line : result.stderr().split("\n")) {
      if (!line.startsWith("mutation-check\t")) continue;
      String[] fields = line.split("\t", -1);
      if (fields.length != 4 || !unescape(fields[1]).equals(suite.kind())) continue;
      String check = unescape(fields[3]);
      if (!MUTATION_CHECKS.contains(check)) throw new IllegalArgumentException("unknown mutation check: " + check);
      return check;
    }
    if (suite.kind().equals("proofs")) return "";
    if (partError(result.out()) != null) return "golden";
    return switch (suite.kind()) {
      case "conformance", "diff" -> "verdict comparison";
      case "evidence" -> "evidence result";
      default -> "";
    };
  }

  static Path jsonSibling(Path md) {
    String name = md.getFileName().toString();
    return md.resolveSibling(name.endsWith(".md") ? name.substring(0, name.length() - 3) + ".json" : name + ".json");
  }

  static final List<String> STATUSES = List.of("caught", "survived", "equivalent", "stale", "does not compile", "not applicable", "harness error");

  static long count(List<Verdict> vs, String status) {
    return vs.stream().filter(v -> v.status().equals(status)).count();
  }

  /** Every selected entry except a checked equivalence is in the denominator; invalid plants cannot inflate the kill rate. */
  static double killRate(List<Verdict> vs) {
    long denominator = vs.size() - count(vs, "equivalent");
    return denominator == 0 ? Double.NaN : 100.0 * count(vs, "caught") / denominator;
  }

  static String caughtCheck(Verdict verdict) {
    if (!verdict.status().equals("caught")) return "";
    for (int i = verdict.attempts().size() - 1; i >= 0; i--) {
      Attempt attempt = verdict.attempts().get(i);
      if (attempt.exit() != 0 && !attempt.check().isEmpty()) return attempt.check();
    }
    return verdict.suite().equals("manifest") ? "golden" : "";
  }

  static String c1Markdown(List<Verdict> vs, String control) {
    return c1Markdown(vs, new Controls(List.of(new ControlLine("", control, List.of()))));
  }

  static String c1Markdown(List<Verdict> vs, Controls controls) {
    String control = controls.text();
    StringBuilder out = new StringBuilder("# Mutation report\n\nTier: **" + tier + "**. Control: " + cell(control) + ".\n\n");
    out.append("Kill rate = caught / (selected minus checked equivalent). Stale patches, compile failures, misses and harness errors remain in the denominator.\n\n");
    out.append("| Component | Selected | Caught | Survived | Equivalent | Stale | Does not compile | Not applicable | Harness error | Kill rate |\n");
    out.append("|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|\n");
    List<String> groups = new ArrayList<>(COMPONENTS);
    groups.add("all");
    for (String group : groups) {
      List<Verdict> selected = group.equals("all") ? vs : vs.stream().filter(v -> v.m().component().equals(group)).toList();
      out.append("| ").append(group).append(" | ").append(selected.size()).append(" | ");
      for (String status : STATUSES) out.append(count(selected, status)).append(" | ");
      out.append(Double.isNaN(killRate(selected)) ? "—" : String.format(java.util.Locale.ROOT, "%.2f%%", killRate(selected))).append(" |\n");
    }
    out.append("\n| Check that caught the entry | Caught |\n|---|---:|\n");
    for (String check : MUTATION_CHECKS) {
      long count = vs.stream().filter(v -> caughtCheck(v).equals(check)).count();
      out.append("| ").append(check).append(" | ").append(count).append(" |\n");
    }
    out.append("\nRows to first mismatch count a deterministic prefix of a suite's result order, including the mismatching row. Rows run also include the rest of the failing batch and other rows already executed. Each suite has one worker. Conformance completes its profile; differential stops after its first failing batch. Counts for earlier passing suites are listed separately; evidence and proofs have no input-row prefix (—).\n\n");
    out.append("| ID | Component | Result | Caught by | Detection | Check | Profile | Rows run | Rows to first mismatch | First method/op | Detail |\n");
    out.append("|---|---|---|---|---|---|---|---:|---:|---|---|\n");
    for (Verdict v : vs) {
      List<Attempt> runs = v.attempts().isEmpty() ? java.util.Collections.singletonList(null) : v.attempts();
      for (Attempt a : runs) {
        out.append("| ").append(v.m().id()).append(" | ").append(v.m().component()).append(" | ").append(v.status()).append(" | ")
            .append(a == null ? cell(v.suite()) : cell(a.suite())).append(" | ").append(a == null ? "—" : a.detection().isEmpty() ? "pass" : a.detection())
            .append(" | ").append(a == null ? cell(caughtCheck(v)) : cell(a.check())).append(" | ").append(a == null ? cell(v.profile()) : cell(a.profile())).append(" | ").append(a == null || a.rows() < 0 ? "—" : a.rows())
            .append(" | ").append(a == null || a.rowsToFirstMismatch() < 0 ? "—" : a.rowsToFirstMismatch()).append(" | ").append(a == null ? "—" : cell(a.first()))
            .append(" | ").append(cell(v.detail())).append(" |\n");
      }
    }
    return out.toString();
  }

  static String cell(String text) {
    return text.isEmpty() ? "—" : text.replace("\\", "\\\\").replace("|", "\\|").replace("\r", " ").replace("\n", " ");
  }

  static String json(String text) {
    StringBuilder out = new StringBuilder("\"");
    for (int i = 0; i < text.length(); i++) {
      char c = text.charAt(i);
      switch (c) {
        case '"' -> out.append("\\\"");
        case '\\' -> out.append("\\\\");
        case '\n' -> out.append("\\n");
        case '\r' -> out.append("\\r");
        case '\t' -> out.append("\\t");
        default -> {
          if (c < 32) out.append(String.format(java.util.Locale.ROOT, "\\u%04x", (int) c));
          else out.append(c);
        }
      }
    }
    return out.append('"').toString();
  }

  static String c1Json(List<Verdict> vs, String control) {
    return c1Json(vs, new Controls(List.of(new ControlLine("", control, List.of()))));
  }

  static String c1Json(List<Verdict> vs, Controls controls) {
    String control = controls.text();
    StringBuilder out = new StringBuilder("{\n  \"schema\":\"achates-mutation/1\",\n  \"tier\":" + json(tier) + ",\n  \"control\":" + json(control) + ",\n  \"controls\":[");
    for (int i = 0; i < controls.lines().size(); i++) {
      ControlLine line = controls.lines().get(i);
      if (i > 0) out.append(',');
      out.append("\n    {\"kind\":").append(json(line.kind())).append(",\"text\":").append(json(line.text())).append(",\"results\":[");
      for (int j = 0; j < line.counts().size(); j++) {
        HitCount count = line.counts().get(j);
        if (j > 0) out.append(',');
        out.append("{\"store\":").append(json(count.store())).append(",\"read\":").append(count.read()).append(",\"computed\":").append(count.computed()).append('}');
      }
      out.append("]}");
    }
    out.append(controls.lines().isEmpty() ? "],\n" : "\n  ],\n").append("  \"summary\":[\n");
    List<String> groups = new ArrayList<>(COMPONENTS);
    groups.add("all");
    for (int i = 0; i < groups.size(); i++) {
      String group = groups.get(i);
      List<Verdict> selected = group.equals("all") ? vs : vs.stream().filter(v -> v.m().component().equals(group)).toList();
      out.append("    {\"component\":").append(json(group)).append(",\"selected\":").append(selected.size()).append(",\"counts\":{");
      for (int j = 0; j < STATUSES.size(); j++) {
        String status = STATUSES.get(j);
        if (j > 0) out.append(',');
        out.append(json(status)).append(':').append(count(selected, status));
      }
      out.append("},\"denominator\":").append(selected.size() - count(selected, "equivalent")).append(",\"kill_rate_percent\":")
          .append(Double.isNaN(killRate(selected)) ? "null" : String.format(java.util.Locale.ROOT, "%.6f", killRate(selected))).append('}');
      out.append(i + 1 == groups.size() ? "\n" : ",\n");
    }
    out.append("  ],\n  \"entries\":[\n");
    for (int i = 0; i < vs.size(); i++) {
      Verdict v = vs.get(i);
      out.append("    {\"id\":").append(json(v.m().id())).append(",\"component\":").append(json(v.m().component())).append(",\"target\":").append(json(v.m().target()))
          .append(",\"kind\":").append(json(v.m().kind())).append(",\"status\":").append(json(v.status())).append(",\"caught_by\":").append(json(v.suite()))
          .append(",\"caught_check\":").append(json(caughtCheck(v)))
          .append(",\"profile\":").append(json(v.profile())).append(",\"mismatches\":").append(v.mismatches()).append(",\"changed\":").append(v.changed() < 0 ? "null" : v.changed())
          .append(",\"detail\":").append(json(v.detail())).append(",\"error_units\":[");
      int shownUnits = Math.min(20, v.errorUnits().size());
      for (int j = 0; j < shownUnits; j++) {
        ErrorUnit unit = v.errorUnits().get(j);
        if (j > 0) out.append(',');
        out.append("{\"suite\":").append(json(unit.suite())).append(",\"unit\":").append(json(unit.unit())).append(",\"status\":").append(json(unit.status())).append(",\"results\":[");
        for (int k = 0; k < unit.results().size(); k++) {
          if (k > 0) out.append(',');
          out.append(json(unit.results().get(k)));
        }
        out.append("],\"judged\":").append(unit.judged().isEmpty() ? "null" : json(unit.judged())).append('}');
      }
      if (v.errorUnits().size() > shownUnits) {
        if (shownUnits > 0) out.append(',');
        out.append("{\"remaining\":").append(v.errorUnits().size() - shownUnits).append('}');
      }
      out.append("],\"attempts\":[");
      for (int j = 0; j < v.attempts().size(); j++) {
        Attempt a = v.attempts().get(j);
        if (j > 0) out.append(',');
        out.append("{\"suite\":").append(json(a.suite())).append(",\"profile\":").append(json(a.profile())).append(",\"exit\":").append(a.exit())
            .append(",\"rows_run\":").append(a.rows() < 0 ? "null" : a.rows()).append(",\"rows_to_first_mismatch\":")
            .append(a.rowsToFirstMismatch() < 0 ? "null" : a.rowsToFirstMismatch()).append(",\"first\":").append(json(a.first())).append(",\"detection\":").append(json(a.detection()))
            .append(",\"check\":").append(json(a.check())).append('}');
      }
      out.append("]}").append(i + 1 == vs.size() ? "\n" : ",\n");
    }
    return out.append("  ]\n}\n").toString();
  }

  // MC5's snapshot and cold roots, also exercised by selfTest on private stand-ins.
  record FrozenInput(Path tree, Path cli, String digest) {}

  /** Only bytes reset this clock. A blocked open cannot outlive the fixed 60 s without progress. */
  static final class ByteProgress {
    final java.util.concurrent.atomic.AtomicLong last = new java.util.concurrent.atomic.AtomicLong(System.nanoTime());
    volatile Path current;
    void bytes(int n) { if (n > 0) last.set(System.nanoTime()); }
  }

  static <T> T byteWork(java.util.concurrent.Callable<T> work, ByteProgress progress) throws Exception {
    var future = new java.util.concurrent.FutureTask<T>(work);
    Thread worker = Thread.ofPlatform().daemon().name("mutation-snapshot").start(future);
    try {
      for (;;) {
        try { return future.get(100, TimeUnit.MILLISECONDS); }
        catch (java.util.concurrent.TimeoutException e) {
          if (System.nanoTime() - progress.last.get() >= TimeUnit.SECONDS.toNanos(60)) {
            throw new IOException("SNAPSHOT_NO_PROGRESS: 60 s without a byte" + (progress.current == null ? "" : ": " + progress.current));
          }
        } catch (java.util.concurrent.ExecutionException e) {
          if (e.getCause() instanceof Exception failure) throw failure;
          if (e.getCause() instanceof Error failure) throw failure;
          throw new IOException("snapshot worker failed", e.getCause());
        }
      }
    } finally {
      if (!future.isDone()) { future.cancel(true); worker.interrupt(); }
    }
  }

  static FrozenInput freezeInputs(Path checkout, Path installRelative, List<String> listed, Path shared) throws Exception {
    ByteProgress progress = new ByteProgress();
    return byteWork(() -> {
      Path tree = shared.resolve("tree"), cli = shared.resolve("cli");
      Files.createDirectories(tree);
      try (var from = secureDirectory(checkout)) {
        for (String name : new TreeSet<>(listed)) {
          Path rel = safeRelative(name);
          try { copyListed(from, rel, checkout.resolve(rel), tree.resolve(rel), progress); }
          catch (java.nio.file.NoSuchFileException ignored) { /* tracked deletion is absent */ }
        }
        try (var install = openRelativeDirectory(from, safeRelative(installRelative.toString()), checkout.resolve(installRelative))) {
          copyDirectory(install, checkout.resolve(installRelative), cli, progress);
        }
      }
      requireRegularTree(tree);
      requireRegularTree(cli);
      readOnly(tree);
      readOnly(cli);
      MessageDigest digest = MessageDigest.getInstance("SHA-256");
      hashFrozen(tree, "tree/", digest, progress);
      hashFrozen(cli, "cli/", digest, progress);
      return new FrozenInput(tree, cli, hex(digest.digest()));
    }, progress);
  }

  static Path safeRelative(String name) throws IOException {
    Path rel = Path.of(name);
    if (rel.isAbsolute() || name.isEmpty() || !rel.normalize().equals(rel) || rel.startsWith("..") || rel.startsWith(".git")) {
      throw new IOException("SNAPSHOT_PATH: " + name);
    }
    return rel;
  }

  static java.nio.file.SecureDirectoryStream<Path> secureDirectory(Path path) throws IOException {
    if (!Files.isDirectory(path, java.nio.file.LinkOption.NOFOLLOW_LINKS)) throw new IOException("SNAPSHOT_DIRECTORY: " + path);
    var stream = Files.newDirectoryStream(path);
    if (stream instanceof java.nio.file.SecureDirectoryStream<Path> secure) return secure;
    stream.close();
    throw new IOException("SNAPSHOT_SECURE_STREAM_UNAVAILABLE: " + path);
  }

  static java.nio.file.SecureDirectoryStream<Path> openRelativeDirectory(java.nio.file.SecureDirectoryStream<Path> parent, Path rel, Path shown) throws IOException {
    java.nio.file.SecureDirectoryStream<Path> opened;
    try { opened = parent.newDirectoryStream(rel.getName(0), java.nio.file.LinkOption.NOFOLLOW_LINKS); }
    catch (java.nio.file.NoSuchFileException e) { throw e; }
    catch (IOException e) { throw new IOException("SNAPSHOT_PARENT: " + shown, e); }
    try {
      for (int i = 1; i < rel.getNameCount(); i++) {
        var next = opened.newDirectoryStream(rel.getName(i), java.nio.file.LinkOption.NOFOLLOW_LINKS);
        opened.close();
        opened = next;
      }
      return opened;
    } catch (java.nio.file.NoSuchFileException e) {
      opened.close();
      throw e;
    } catch (IOException e) {
      opened.close();
      throw new IOException("SNAPSHOT_PARENT: " + shown, e);
    }
  }

  static java.nio.file.attribute.BasicFileAttributes attributes(java.nio.file.SecureDirectoryStream<Path> dir, Path name) throws IOException {
    return dir.getFileAttributeView(name, java.nio.file.attribute.BasicFileAttributeView.class, java.nio.file.LinkOption.NOFOLLOW_LINKS).readAttributes();
  }

  static void requireRegular(java.nio.file.attribute.BasicFileAttributes a, Path shown) throws IOException {
    if (!a.isRegularFile()) throw new IOException("SNAPSHOT_KIND: " + shown + ": "
        + (a.isSymbolicLink() ? "symbolic link" : a.isDirectory() ? "listed directory" : "other (FIFO/socket/device)"));
  }

  static void copyListed(java.nio.file.SecureDirectoryStream<Path> base, Path rel, Path shown, Path to, ByteProgress progress) throws IOException {
    if (rel.getParent() == null) { copyRegular(base, rel, shown, to, progress); return; }
    try (var parent = openRelativeDirectory(base, rel.getParent(), shown.getParent())) {
      copyRegular(parent, rel.getFileName(), shown, to, progress);
    }
  }

  static void copyRegular(java.nio.file.SecureDirectoryStream<Path> dir, Path name, Path shown, Path to, ByteProgress progress) throws IOException {
    progress.current = shown;
    requireRegular(attributes(dir, name), shown);
    var permissions = dir.getFileAttributeView(name, java.nio.file.attribute.PosixFileAttributeView.class,
        java.nio.file.LinkOption.NOFOLLOW_LINKS).readAttributes().permissions();
    boolean executable = permissions.stream().anyMatch(p -> p.name().endsWith("_EXECUTE"));
    Files.createDirectories(to.getParent());
    try (var input = dir.newByteChannel(name, Set.of(java.nio.file.StandardOpenOption.READ, java.nio.file.LinkOption.NOFOLLOW_LINKS));
         var output = Files.newByteChannel(to, Set.of(java.nio.file.StandardOpenOption.WRITE, java.nio.file.StandardOpenOption.CREATE_NEW))) {
      var buffer = java.nio.ByteBuffer.allocate(65536);
      for (int n; (n = input.read(buffer)) >= 0;) {
        progress.bytes(n);
        buffer.flip();
        while (buffer.hasRemaining()) output.write(buffer);
        buffer.clear();
      }
    }
    if (!to.toFile().setExecutable(executable, false)) throw new IOException("SNAPSHOT_MODE: " + to);
  }

  static void copyDirectory(java.nio.file.SecureDirectoryStream<Path> from, Path shown, Path to, ByteProgress progress) throws IOException {
    progress.current = shown;
    Files.createDirectories(to);
    for (Path entry : from) {
      Path name = entry.getFileName();
      var a = attributes(from, name);
      if (a.isDirectory()) {
        try (var child = from.newDirectoryStream(name, java.nio.file.LinkOption.NOFOLLOW_LINKS)) {
          copyDirectory(child, shown.resolve(name), to.resolve(name), progress);
        }
      } else copyRegular(from, name, shown.resolve(name), to.resolve(name), progress);
    }
  }

  static void requireRegularTree(Path root) throws IOException {
    try (var entries = Files.walk(root)) {
      for (Path path : entries.toList()) {
        var a = Files.readAttributes(path, java.nio.file.attribute.BasicFileAttributes.class, java.nio.file.LinkOption.NOFOLLOW_LINKS);
        if (!a.isDirectory()) requireRegular(a, path);
      }
    }
  }

  static void readOnly(Path tree) throws IOException {
    try (var entries = Files.walk(tree)) {
      for (Path path : entries.sorted(java.util.Comparator.reverseOrder()).toList()) {
        if (Files.isSymbolicLink(path)) continue;
        String mode = Files.isDirectory(path, java.nio.file.LinkOption.NOFOLLOW_LINKS) || Files.isExecutable(path) ? "r-xr-xr-x" : "r--r--r--";
        Files.setPosixFilePermissions(path, java.nio.file.attribute.PosixFilePermissions.fromString(mode));
      }
    }
  }

  static void hashFrozen(Path tree, String prefix, MessageDigest digest, ByteProgress progress) throws IOException {
    try (var entries = Files.walk(tree)) {
      for (Path path : entries.filter(p -> !Files.isDirectory(p, java.nio.file.LinkOption.NOFOLLOW_LINKS)).sorted().toList()) {
        requireRegular(Files.readAttributes(path, java.nio.file.attribute.BasicFileAttributes.class, java.nio.file.LinkOption.NOFOLLOW_LINKS), path);
        digest.update((prefix + tree.relativize(path) + "\0" + Files.isExecutable(path) + "\0").getBytes(StandardCharsets.UTF_8));
        MessageDigest file;
        try { file = MessageDigest.getInstance("SHA-256"); } catch (java.security.NoSuchAlgorithmException e) { throw new IllegalStateException(e); }
        try (var input = Files.newInputStream(path, java.nio.file.LinkOption.NOFOLLOW_LINKS)) {
          byte[] buffer = new byte[65536];
          for (int n; (n = input.read(buffer)) >= 0;) { file.update(buffer, 0, n); progress.bytes(n); }
        }
        digest.update(file.digest());
      }
    }
  }

  static Path frozenRoot(FrozenInput input, Path directory, List<String> forbiddenReferences) throws Exception {
    Path lean = input.tree().resolve("lean");
    if (Files.exists(lean.resolve(".lake"), java.nio.file.LinkOption.NOFOLLOW_LINKS)) throw new IOException("ROOT_LAKE_RECORD: " + lean);
    String manifest = Files.readString(lean.resolve("lake-manifest.json"));
    if (!emptyPackages(manifest)) throw new IOException("ROOT_PACKAGES_OR_UNKNOWN_MANIFEST: " + lean);
    ByteProgress progress = new ByteProgress();
    byteWork(() -> {
      try (var source = secureDirectory(lean)) { copyDirectory(source, lean, directory.resolve("lean"), progress); }
      return null;
    }, progress);
    Files.createDirectory(directory.resolve("build"));
    try (var top = Files.list(input.tree())) {
      for (Path path : top.toList()) {
        if (!Set.of("lean", "build").contains(path.getFileName().toString())) Files.createSymbolicLink(directory.resolve(path.getFileName()), path);
      }
    }
    for (Path path : readTree(directory.resolve("lean")).keySet().stream().map(directory.resolve("lean")::resolve).toList()) {
      String text = Files.readString(path);
      for (String forbidden : new TreeSet<>(forbiddenReferences)) {
        if (text.contains(forbidden)) throw new IOException("ROOT_EXTERNAL_REFERENCE: " + path);
      }
    }
    return directory;
  }

  /** The pinned manifest's closed scalar shape. Unknown fields, escapes, duplicates or packages fail closed. */
  static boolean emptyPackages(String json) {
    String object = json.strip();
    if (!object.startsWith("{") || !object.endsWith("}")) return false;
    Set<String> seen = new TreeSet<>();
    Pattern field = Pattern.compile("\\s*\"([A-Za-z]+)\"\\s*:\\s*(.*?)\\s*", Pattern.DOTALL);
    for (String part : object.substring(1, object.length() - 1).split(",", -1)) {
      Matcher match = field.matcher(part);
      if (!match.matches() || !seen.add(match.group(1))) return false;
      String value = match.group(2);
      boolean known = switch (match.group(1)) {
        case "packages" -> value.matches("\\[\\s*\\]");
        case "version" -> value.matches("\"[0-9]+\\.[0-9]+\\.[0-9]+\"");
        case "name" -> value.matches("\"[A-Za-z][A-Za-z0-9_.-]*\"");
        case "packagesDir" -> value.equals("\".lake/packages\"");
        case "lakeDir" -> value.equals("\".lake\"");
        case "fixedToolchain" -> value.equals("true") || value.equals("false");
        default -> false;
      };
      if (!known) return false;
    }
    return seen.contains("packages");
  }

  static void frozenInputChecks(List<String> failed) throws Exception {
    check(failed, "MC5 accepts the pinned manifest's empty package list", emptyPackages("{\"version\":\"1.2.0\",\"packagesDir\":\".lake/packages\",\"packages\":[],\"name\":\"Achates\",\"lakeDir\":\".lake\",\"fixedToolchain\":false}"));
    for (String manifest : List.of("{\"packages\":[],\"packages\":[{\"dir\":\"/elsewhere\"}]}", "{\"packages\":[],\"packages\":[]}",
        "{\"other\":\"packages: []\"}", "{\"packages\":[],\"lakeDir\":\"/elsewhere\"}", "{\"packages\":[],\"unknown\":false}",
        "{\"packages\":[],\"lakeDir\":\"\\u002felsewhere\"}")) {
      check(failed, "MC5 refuses nonempty, duplicate, malformed or unknown manifest fields", !emptyPackages(manifest));
    }
    Path privateDir = Files.createTempDirectory("catalog-snapshot-");
    try {
      Path checkout = Files.createDirectories(privateDir.resolve("checkout"));
      Files.createDirectories(checkout.resolve("lean"));
      Files.writeString(checkout.resolve("lean/lake-manifest.json"), "{\"packages\": []}\n");
      Files.writeString(checkout.resolve("lean/lean-toolchain"), "leanprover/lean4:v4.34.1\n");
      Files.writeString(checkout.resolve("STATUS.md"), "**Milestone:** M5\n");
      Path install = Files.createDirectories(checkout.resolve("install/bin"));
      Files.writeString(install.resolve("achates"), "copied executable\n");
      install.resolve("achates").toFile().setExecutable(true, false);
      List<String> listed = List.of("lean/lake-manifest.json", "lean/lean-toolchain", "STATUS.md", "deleted");
      FrozenInput first = freezeInputs(checkout, Path.of("install"), listed, privateDir.resolve("shared"));
      FrozenInput equal = freezeInputs(checkout, Path.of("install"), listed, privateDir.resolve("equal"));
      check(failed, "MC5 snapshot digest is stable and independent of its directory", first.digest().equals(equal.digest()));
      Files.writeString(checkout.resolve("STATUS.md"), "changed checkout\n");
      Files.writeString(checkout.resolve("lean/ignored.lean"), "ignored output\n");
      check(failed, "MC5 snapshot reads its original bytes after a checkout edit and ignored output", Files.readString(first.tree().resolve("STATUS.md")).equals("**Milestone:** M5\n")
          && !Files.exists(first.tree().resolve("lean/ignored.lean")) && !Files.exists(first.tree().resolve("deleted")));
      Path root = frozenRoot(first, privateDir.resolve("owner/root"), List.of(checkout.toString(), privateDir.resolve("scratch").toString()));
      try (var build = Files.list(root.resolve("build"))) {
        check(failed, "MC5 root has cold writable lean and empty build", Files.isWritable(root.resolve("lean/lean-toolchain")) && build.findAny().isEmpty());
      }
      check(failed, "MC5 root links the frozen top-level names", Files.isSymbolicLink(root.resolve("STATUS.md")) && Files.readSymbolicLink(root.resolve("STATUS.md")).startsWith(first.tree()));
      Path second = frozenRoot(first, privateDir.resolve("other/root"), List.of(checkout.toString()));
      Files.writeString(root.resolve("lean/lean-toolchain"), "owner one's private write\n");
      check(failed, "MC5 roots share no writable Lean file", Files.readString(second.resolve("lean/lean-toolchain")).equals("leanprover/lean4:v4.34.1\n")
          && Files.readString(first.tree().resolve("lean/lean-toolchain")).equals("leanprover/lean4:v4.34.1\n"));
      check(failed, "MC5 copied reference guard stops a root", throwsIOException(() -> frozenRoot(first, privateDir.resolve("reference/root"), List.of("leanprover/lean4"))));
      Files.createDirectories(privateDir.resolve("seeded/root/build"));
      Files.writeString(privateDir.resolve("seeded/root/build/trace"), "seed\n");
      check(failed, "MC5 a seeded build directory stops root making", throwsIOException(() -> frozenRoot(first, privateDir.resolve("seeded/root"), List.of(checkout.toString()))));
      FrozenInput changed = freezeInputs(checkout, Path.of("install"), listed, privateDir.resolve("changed"));
      check(failed, "MC5 listed bytes move the snapshot digest", !changed.digest().equals(first.digest()));
      Files.createSymbolicLink(checkout.resolve("link"), checkout.resolve("STATUS.md"));
      check(failed, "MC5 refuses a listed symbolic link", throwsIOException(() -> freezeInputs(checkout, Path.of("install"), List.of("link"), privateDir.resolve("link-copy"))));
      try (var socket = java.nio.channels.ServerSocketChannel.open(java.net.StandardProtocolFamily.UNIX)) {
        socket.bind(java.net.UnixDomainSocketAddress.of(checkout.resolve("socket")));
        check(failed, "MC5 refuses a listed socket without opening it", throwsIOException(() -> freezeInputs(checkout, Path.of("install"), List.of("socket"), privateDir.resolve("socket-copy"))));
      }
      Files.delete(checkout.resolve("socket"));
      Files.createSymbolicLink(checkout.resolve("parent-link"), checkout.resolve("lean"));
      check(failed, "MC5 refuses a symbolic-link parent", throwsIOException(() -> freezeInputs(checkout, Path.of("install"), List.of("parent-link/lean-toolchain"), privateDir.resolve("parent-copy"))));
      check(failed, "MC5 refuses a listed directory", throwsIOException(() -> freezeInputs(checkout, Path.of("install"), List.of("lean"), privateDir.resolve("directory-copy"))));
      Files.createSymbolicLink(install.resolve("link"), checkout.resolve("STATUS.md"));
      check(failed, "MC5 refuses a link in the install", throwsIOException(() -> freezeInputs(checkout, Path.of("install"), listed, privateDir.resolve("install-link-copy"))));
      Files.delete(install.resolve("link"));
      install.resolve("achates").toFile().setExecutable(false, false);
      FrozenInput mode = freezeInputs(checkout, Path.of("install"), listed, privateDir.resolve("mode"));
      check(failed, "MC5 an install executable bit moves the snapshot digest", !mode.digest().equals(changed.digest()));
      Files.writeString(install.resolve("achates"), "other executable bytes\n");
      FrozenInput installBytes = freezeInputs(checkout, Path.of("install"), listed, privateDir.resolve("install-bytes"));
      check(failed, "MC5 install bytes move the snapshot digest", !installBytes.digest().equals(mode.digest()));
      ByteProgress stalled = new ByteProgress();
      stalled.last.set(System.nanoTime() - TimeUnit.SECONDS.toNanos(60));
      check(failed, "MC5 byte watchdog rejects no progress without waiting 60 s in a test", throwsIOException(() -> byteWork(() -> { new java.util.concurrent.CountDownLatch(1).await(); return null; }, stalled)));
      check(failed, "MC5 snapshot trees' modes are read only", Files.getPosixFilePermissions(first.tree().resolve("STATUS.md")).stream().noneMatch(p -> p.name().endsWith("_WRITE"))
          && Files.getPosixFilePermissions(first.tree()).stream().noneMatch(p -> p.name().endsWith("_WRITE")));
      Files.createSymbolicLink(checkout.resolve("ignored-parent"), checkout.resolve("lean"));
      Files.createDirectories(checkout.resolve("nested/.git"));
      check(failed, "MC5 an untracked repository listing is refused", throwsIOException(() -> freezeInputs(checkout, Path.of("install"), List.of("nested/"), privateDir.resolve("nested-copy"))));
      Files.writeString(checkout.resolve(".gitignore"), "ignored-parent\nlean/ignored.lean\ninstall/\n");
      check(failed, "MC5 an ignored parent link cannot reach a listed child", throwsIOException(() -> freezeInputs(checkout, Path.of("install"),
          List.of("ignored-parent/lean-toolchain"), privateDir.resolve("ignored-parent-copy"))));
      Path fixtures = Files.createDirectories(privateDir.resolve("shared-fixtures"));
      Files.createSymbolicLink(fixtures.resolve("classes"), checkout.resolve("lean"));
      check(failed, "MC5 a link in shared fixtures is refused", throwsIOException(() -> requireRegularTree(fixtures)));
      try (var socket = java.nio.channels.ServerSocketChannel.open(java.net.StandardProtocolFamily.UNIX)) {
        socket.bind(java.net.UnixDomainSocketAddress.of(install.resolve("socket")));
        check(failed, "MC5 refuses a socket in the install without opening it", throwsIOException(() -> freezeInputs(checkout, Path.of("install"), listed, privateDir.resolve("install-socket-copy"))));
      }
      Files.delete(install.resolve("socket"));

      Map<String, String> gitEnv = gitEnvironment();
      for (List<String> command : List.of(List.of("git", "init", "-q", "--template="), List.of("git", "add", "--", "STATUS.md", ".gitignore", "lean/lake-manifest.json", "lean/lean-toolchain"),
          List.of("git", "-c", "user.name=Snapshot self-test", "-c", "user.email=snapshot@example.invalid", "-c", "commit.gpgsign=false", "commit", "-qm", "before snapshot"))) {
        Result result = run(checkout, command, gitEnv, 60);
        if (result.exit() != 0) throw new IOException("snapshot self-test git failed: " + result.out());
      }
      FrozenInput committed = freezeInputs(checkout, Path.of("install"), listed, privateDir.resolve("committed"));
      String key = committed.digest();
      String beforeCommit = Files.readString(committed.tree().resolve("STATUS.md"));
      Files.writeString(checkout.resolve("STATUS.md"), "post-snapshot committed edit\n");
      for (List<String> command : List.of(List.of("git", "add", "--", "STATUS.md"),
          List.of("git", "-c", "user.name=Snapshot self-test", "-c", "user.email=snapshot@example.invalid", "-c", "commit.gpgsign=false", "commit", "-qm", "after snapshot"),
          List.of("git", "-c", "gc.auto=0", "reset", "--hard", "HEAD~1"))) {
        Result result = run(checkout, command, gitEnv, 60);
        if (result.exit() != 0) throw new IOException("snapshot self-test git failed: " + result.out());
        check(failed, "MC5 post-snapshot commit/reset cannot change frozen bytes or the snapshot key", Files.readString(committed.tree().resolve("STATUS.md")).equals(beforeCommit)
            && committed.digest().equals(key));
      }
      Files.writeString(checkout.resolve("lean/ignored.lean"), "post-reset ignored write\n");
      check(failed, "MC5 an ignored Lean write never reaches a command's root", !Files.exists(frozenRoot(committed, privateDir.resolve("after-reset/root"), List.of()).resolve("lean/ignored.lean")));

      Path record = Files.writeString(checkout.resolve("record.md"), "# Run\n\n## Mutant Testing\nold\n\n## Next\nkept\n");
      FrozenInput records = freezeInputs(checkout, Path.of("install"), List.of("record.md"), privateDir.resolve("record-input"));
      Path frozenRecord = records.tree().resolve("record.md"), beside = privateDir.resolve("mutation-splice.md");
      String section = "## Mutant Testing\nnew\n\n";
      spliceRecord(frozenRecord, record, section, beside);
      check(failed, "MC5 unchanged record is spliced, preserving other sections", Files.readString(record).equals(splice(Files.readString(frozenRecord), section)) && !Files.exists(beside));
      String changedRecord = "a concurrent writer's record\n";
      Files.writeString(record, changedRecord);
      check(failed, "MC5 changed splice record is preserved and the section is written beside the report", throwsIOException(() -> spliceRecord(frozenRecord, record, section, beside))
          && Files.readString(record).equals(changedRecord) && Files.readString(beside).equals(section));
      Path writer = privateDir.resolve("FrozenWrite.java");
      Files.writeString(writer, "public class FrozenWrite { public static void main(String[] args) throws Exception { try { java.nio.file.Files.writeString(java.nio.file.Path.of(args[0]), \"changed\"); System.exit(0); } catch (java.io.IOException e) { System.err.println(e); System.exit(2); } } }");
      Path cp = Files.createDirectory(privateDir.resolve("writer-cp"));
      Result write = run(privateDir, List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--class-path", cp.toString(), writer.toString(),
          first.tree().resolve("STATUS.md").toString()), Map.of(), 60);
      check(failed, "MC5 a stand-in process cannot write frozen shared input", write.exit() == 2 && write.stderr().contains("AccessDeniedException")
          && Files.readString(first.tree().resolve("STATUS.md")).equals("**Milestone:** M5\n"));
      check(failed, "MC2 that frozen-write failure cannot pass a stand-in", throwsIOException(() -> compareStandin("diff", captured(0,
          "mutation-close\tdiff\tpass\t0\t1\t1\t0\t0\t\n", "mutation-result\tm\tu\t1\t-1\t\tpass\n"), write, cp)));
      Path runner = checkout.resolve("mutation/RunCatalog.java");
      Files.createDirectories(runner.getParent());
      String launched = "the source bytes copied for launch\n";
      String digest = hex(MessageDigest.getInstance("SHA-256").digest(launched.getBytes(StandardCharsets.UTF_8)));
      Files.writeString(runner, "changed before the snapshot\n");
      FrozenInput sourceInput = freezeInputs(checkout, Path.of("install"), List.of("mutation/RunCatalog.java"), privateDir.resolve("source-input"));
      Path snapshotSource = sourceInput.tree().resolve("mutation/RunCatalog.java");
      check(failed, "MC5 changed source cannot pass the launch digest check", throwsIOException(() -> requireSourceDigest(snapshotSource, digest)));
      requireSourceDigest(snapshotSource, hex(MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(snapshotSource))));
    } finally {
      // Cleanup only: no frozen tree is made writable while any command could read it.
      try (var paths = Files.walk(privateDir)) {
        for (Path path : paths.filter(p -> Files.isDirectory(p, java.nio.file.LinkOption.NOFOLLOW_LINKS)).toList()) path.toFile().setWritable(true, true);
      }
      deleteTree(privateDir);
    }
  }

  record Result(int exit, String out, String stdout, String stderr, boolean captured) {
    Result(int exit, String out) { this(exit, out, out, "", false); }
  }

  /** Symbol-resolved source checks do not confuse quoted stand-ins or local checkout variables with the field. */
  static List<String> sourceProblems(String source) throws IOException {
    var diagnostics = new DiagnosticCollector<JavaFileObject>();
    JavaCompiler compiler = ToolProvider.getSystemJavaCompiler();
    if (compiler == null) throw new IOException("source checks require javac");
    try (var manager = compiler.getStandardFileManager(diagnostics, null, StandardCharsets.UTF_8)) {
      manager.setLocation(StandardLocation.CLASS_PATH, List.of());
      manager.setLocation(StandardLocation.SOURCE_PATH, List.of());
      manager.setLocation(StandardLocation.ANNOTATION_PROCESSOR_PATH, List.of());
      JavacTask task = (JavacTask) compiler.getTask(null, manager, diagnostics, List.of("--release", "21", "-proc:none"), null,
          List.of(new MemoryFile("RunCatalog.java", JavaFileObject.Kind.SOURCE, source.getBytes(StandardCharsets.UTF_8))));
      var units = task.parse();
      task.analyze();
      if (diagnostics.getDiagnostics().stream().anyMatch(d -> d.getKind() == Diagnostic.Kind.ERROR)) throw new IOException("source check could not resolve the runner: " + diagnostics.getDiagnostics());
      Trees trees = Trees.instance(task);
      List<String> problems = new ArrayList<>();
      var scanner = new TreePathScanner<Void, Void>() {
        final List<String> classes = new ArrayList<>();
        String method = "";
        int environmentReads;
        boolean in(String name) { return classes.equals(List.of("RunCatalog")) && method.equals(name); }
        @Override public Void visitClass(ClassTree node, Void unused) {
          classes.add(node.getSimpleName().toString());
          try { return super.visitClass(node, unused); }
          finally { classes.removeLast(); }
        }
        @Override public Void visitMethod(MethodTree node, Void unused) {
          String previous = method;
          method = node.getName().toString();
          try { return super.visitMethod(node, unused); }
          finally { method = previous; }
        }
        @Override public Void visitNewClass(NewClassTree node, Void unused) {
          var symbol = trees.getElement(getCurrentPath());
          if (symbol != null && symbol.getEnclosingElement().toString().equals("java.lang.ProcessBuilder") && !in("run")) problems.add("process builder outside run");
          return super.visitNewClass(node, unused);
        }
        @Override public Void visitMethodInvocation(MethodInvocationTree node, Void unused) {
          var symbol = trees.getElement(getCurrentPath());
          if (symbol != null) {
            String owner = symbol.getEnclosingElement().toString(), name = symbol.getSimpleName().toString();
            if (owner.equals("java.lang.System") && name.equals("getenv")) {
              environmentReads++;
              if (!in("checkLaunch") || !node.getArguments().isEmpty()) problems.add("environment read outside the launch's whole-map read");
            }
            if (owner.equals("java.lang.ProcessBuilder") && (name.equals("start") || name.equals("environment")) && !in("run")) problems.add("process start/environment outside run");
            if (owner.equals("java.lang.Process") && name.equals("exitValue") && !in("run")) problems.add("process exit read outside run");
            if (owner.equals("java.lang.Runtime") && name.equals("exec")) problems.add("Runtime.exec outside the command table");
            if (owner.startsWith("com.sun.tools.attach.")) problems.add("attach API outside S5");
          }
          return super.visitMethodInvocation(node, unused);
        }
        @Override public Void visitIdentifier(IdentifierTree node, Void unused) {
          var symbol = trees.getElement(getCurrentPath());
          if (node.getName().contentEquals("checkout") && symbol != null && symbol.getKind() == javax.lang.model.element.ElementKind.FIELD
              && symbol.getEnclosingElement().toString().equals("RunCatalog") && !in("phaseA")) {
            var parent = getCurrentPath().getParentPath();
            var invocation = parent == null ? null : parent.getParentPath();
            if (!in("execute") || invocation == null || !invocation.getLeaf().toString().replaceAll("\\s+", "").equals("checkout.resolve(safeRelative(splice))")) problems.add("checkout field read outside phase A/splice write");
          }
          return super.visitIdentifier(node, unused);
        }
      };
      for (var unit : units) scanner.scan(unit, null);
      if (scanner.environmentReads != 1) problems.add("launch must read the whole environment exactly once");
      return problems;
    }
  }

  static void sourceChecks(List<String> failed) throws Exception {
    String source = Files.readString(root.resolve("mutation/RunCatalog.java"));
    check(failed, "MC5/MC7 source boundaries hold, including local checkout stand-ins", sourceProblems(source).isEmpty());
    String anchor = "static void checkLaunch() throws IOException {";
    for (String plant : List.of("System.getenv(\"HOME\");", "new ProcessBuilder(\"java\").start();", "new ProcessBuilder().environment();",
        "Runtime.getRuntime().exec(\"java\");", "new ProcessBuilder(\"java\").start().exitValue();", "checkout.toString();",
        "try { com.sun.tools.attach.VirtualMachine.attach(\"0\"); } catch (Exception ignored) {}")) {
      check(failed, "MC5/MC7 source guard rejects " + plant, !sourceProblems(source.replaceFirst(Pattern.quote(anchor), Matcher.quoteReplacement(anchor + "\n" + plant))).isEmpty());
    }
    check(failed, "MC5/MC7 quoted command text is not a process start", sourceProblems(source.replaceFirst(Pattern.quote(anchor), Matcher.quoteReplacement(anchor + "\nString quoted = \"new ProcessBuilder().start(); checkout.toString(); System.getenv();\";"))).isEmpty());
  }

  /** Model an open stalled after successful lstat: the real secure-copy function and its unchanged byte watchdog. */
  @SuppressWarnings("unchecked")
  static void blockedOpenChecks(List<String> failed) throws Exception {
    Path directory = Files.createTempDirectory("catalog-blocked-open-");
    Path file = Files.writeString(directory.resolve("victim"), "regular before the open\n");
    ByteProgress progress = new ByteProgress();
    var ended = new java.util.concurrent.CountDownLatch(1);
    try (var from = secureDirectory(directory)) {
      // Keep the write end alive but write no byte. Closing/interruption releases the blocked read.
      var pair = java.nio.channels.Pipe.open();
      try (var input = pair.source(); var output = pair.sink()) {
        var blocked = (java.nio.file.SecureDirectoryStream<Path>) java.lang.reflect.Proxy.newProxyInstance(RunCatalog.class.getClassLoader(),
            new Class<?>[] {java.nio.file.SecureDirectoryStream.class}, (proxy, method, args) -> {
              if (method.getName().equals("newByteChannel")) {
                progress.last.set(System.nanoTime() - TimeUnit.SECONDS.toNanos(60));
                input.read(java.nio.ByteBuffer.allocate(1));
                throw new IOException("blocked open unexpectedly read a byte");
              }
              try { return method.invoke(from, args); }
              catch (java.lang.reflect.InvocationTargetException e) { throw e.getCause(); }
            });
        String reason = "";
        try {
          byteWork(() -> {
            try { copyRegular(blocked, file.getFileName(), file, directory.resolve("out/file"), progress); return null; }
            finally { ended.countDown(); }
          }, progress);
        } catch (IOException e) { reason = e.getMessage(); }
        check(failed, "MC5 an open blocked after lstat ends at the byte limit and names its path", reason.startsWith("SNAPSHOT_NO_PROGRESS:") && reason.contains(file.toString())
            && !Files.exists(directory.resolve("out/file")));
        check(failed, "MC5 the blocked-open stand-in ends before its input is removed", ended.await(5, TimeUnit.SECONDS));
      }
    } finally { deleteTree(directory); }
  }

  /** Two workers use the real plant/equivalence paths, with a small module and a hidden-command stand-in. */
  static void parallelOwnerChecks(List<String> failed) throws Exception {
    Path directory = Files.createTempDirectory("catalog-parallel-");
    Path savedRoot = root, savedScratch = scratch, savedStore = resultStore, savedToolchain = toolchain;
    FrozenInput savedFrozen = frozen;
    Map<String, byte[]> savedArchives = installedArchives;
    Map<String, Map<String, byte[]>> savedEntries = new LinkedHashMap<>(installedEntries);
    Map<Path, byte[]> savedEntryBytes = new HashMap<>(ENTRY_BYTES);
    Map<Path, Map<String, String>> savedEnvironments = new HashMap<>(OWNER_ENVIRONMENTS);
    List<String> savedReferences = forbiddenReferences;
    boolean savedEquivalence = equivalenceBuilt;
    try {
      Path tree = directory.resolve("checkout");
      Path src = tree.resolve(patchPrefix("own")).resolve("achates/own/A.java");
      Files.createDirectories(src.getParent());
      Files.writeString(src, "class A {\n  int x = 1;\n}\n");
      Files.createDirectories(tree.resolve("lean"));
      Files.writeString(tree.resolve("lean/lake-manifest.json"), "{\"packages\": []}\n");
      Files.writeString(tree.resolve("lean/lean-toolchain"), "leanprover/lean4:v4.34.1\n");
      Path install = tree.resolve("install");
      Files.createDirectories(install.resolve("bin"));
      Files.createDirectories(install.resolve("lib"));
      Files.createDirectories(install.resolve("cp"));
      Path originalJar = install.resolve("lib/own-1.jar");
      try (java.util.zip.ZipOutputStream jar = new java.util.zip.ZipOutputStream(Files.newOutputStream(originalJar))) {
        jar.putNextEntry(new ZipEntry("note.txt"));
        jar.write("unchanged resource".getBytes(StandardCharsets.UTF_8));
        jar.closeEntry();
      }
      Files.writeString(install.resolve("bin/achates"), "#!/bin/sh\nexec \"$JAVA_HOME/bin/java\" --class-path \"${0%/*}/../cp\" \"${0%/*}/../Probe.java\" \"$@\"\n");
      if (!install.resolve("bin/achates").toFile().setExecutable(true, false)) throw new IOException("self-test executable mode");
      Files.writeString(install.resolve("Probe.java"), """
          public class Probe {
            public static void main(String[] args) throws Exception {
              var arguments = java.util.List.of(args);
              int check = arguments.indexOf("--check");
              if (check >= 0) {
                var module = java.nio.file.Path.of(args[check + 1]);
                java.nio.file.Files.writeString(module.resolveSibling("seen.txt"), java.nio.file.Files.readString(module));
                try {
                  java.nio.file.Files.writeString(java.nio.file.Path.of(System.getProperty("user.dir"), "forbidden-shared-write"), "changed");
                  System.exit(2);
                } catch (java.nio.file.AccessDeniedException expected) {}
                System.out.println("'Java.MutationEquivalence.equivalent' depends on axioms: [propext]");
                System.out.println("mutation-close\\tcheck\\tchecked\\t0\\t1\\t1\\t0\\t0\\t");
              } else {
                System.out.println("mutation-close\\tbuild\\tbuilt\\t0\\t1\\t1\\t0\\t0\\t");
              }
            }
          }
          """);
      Path patches = tree.resolve("mutation/patches");
      Files.createDirectories(patches);
      Files.writeString(patches.resolve("first.patch"), SELF_PATCH);
      Files.writeString(patches.resolve("second.patch"), SELF_PATCH.replace("+  int x = 2;", "+  int x = 3;"));
      List<Mutant> mutants = new ArrayList<>();
      for (String id : List.of("first", "second")) {
        Mutant mutant = new Mutant(id, "runtime", "Java.ishl", "replace-def", "def Java.ishl (a s : JInt) : JInt := a\n", "none", "conformance:ishl", null);
        mutants.add(mutant);
        Path proof = proofPath(tree, mutant);
        Files.createDirectories(proof.getParent());
        Files.writeString(proof, "by exact rfl\n");
      }
      List<String> listed;
      try (var files = Files.walk(tree)) {
        listed = files.filter(Files::isRegularFile).filter(path -> !path.startsWith(install)).map(path -> tree.relativize(path).toString()).toList();
      }
      Result init = run(directory, List.of("git", "init", "-q", "--template="), gitEnvironment(), 60);
      if (init.exit() != 0) throw new IOException("parallel-owner self-test git init: " + init.out());
      scratch = directory.resolve("scratch");
      frozen = freezeInputs(tree, Path.of("install"), listed, scratch.resolve("shared"));
      root = frozen.tree();
      resultStore = Files.createDirectory(directory.resolve("store"));
      toolchain = Path.of(System.getProperty("java.home"));
      forbiddenReferences = List.of(tree.toString(), scratch.toString());
      installedArchives = Map.of("own-1.jar", Files.readAllBytes(frozen.cli().resolve("lib/own-1.jar")));
      installedEntries.clear();
      equivalenceBuilt = false;
      for (String id : List.of("shared", "control", "standin")) check(failed, "MC5 an id named " + id + " still belongs under m/",
          ownerOf(scratch.resolve("m").resolve(id).resolve("root")).equals(scratch.resolve("m").resolve(id))
              && !scratch.resolve("m").resolve(id).equals(scratch.resolve(id)));
      Map<String, byte[]> before = readTree(frozen.tree());
      var pool = Executors.newFixedThreadPool(2);
      try {
        var start = new java.util.concurrent.CountDownLatch(2);
        List<Future<Planted>> plants = new ArrayList<>();
        for (Mutant mutant : mutants) plants.add(pool.submit(() -> {
          start.countDown();
          if (!start.await(5, TimeUnit.SECONDS)) throw new IOException("two plants did not start");
          Path owner = scratch.resolve("m").resolve(mutant.id());
          copyLean(owner.resolve("root"));
          return plant("own", patchPath(root, mutant.id()), owner.resolve("plant"));
        }));
        for (int i = 0; i < mutants.size(); i++) {
          Planted plant = plants.get(i).get();
          Path owner = scratch.resolve("m").resolve(mutants.get(i).id());
          check(failed, "MC5 parallel plant " + i + " owns its CLI and changed source", plant.status().equals("ok") && plant.cli().startsWith(owner)
              && Files.readString(owner.resolve("plant/tree").resolve(patchPrefix("own")).resolve("achates/own/A.java")).contains("int x = " + (i + 2)));
        }
        try (var firstJar = new java.util.zip.ZipFile(scratch.resolve("m/first/plant/install/lib/own-1.jar").toFile());
             var secondJar = new java.util.zip.ZipFile(scratch.resolve("m/second/plant/install/lib/own-1.jar").toFile())) {
          check(failed, "MC5 parallel plants keep distinct compiled class bytes", !java.util.Arrays.equals(firstJar.getInputStream(firstJar.getEntry("A.class")).readAllBytes(),
              secondJar.getInputStream(secondJar.getEntry("A.class")).readAllBytes()));
        }
        check(failed, "MC5 parallel plants leave frozen sources and install bytes unchanged", changedPaths(before, readTree(frozen.tree())).isEmpty()
            && java.util.Arrays.equals(installedArchives.get("own-1.jar"), Files.readAllBytes(frozen.cli().resolve("lib/own-1.jar"))));

        Path shared = equivalenceControl().getParent();
        Map<String, byte[]> sharedBefore = readTree(shared);
        var checking = new java.util.concurrent.CountDownLatch(2);
        List<Future<Verdict>> equivalents = new ArrayList<>();
        for (Mutant mutant : mutants) equivalents.add(pool.submit(() -> {
          checking.countDown();
          if (!checking.await(5, TimeUnit.SECONDS)) throw new IOException("two equivalence checks did not start");
          return equivalent(new Verdict(mutant, "ishl", "survived", "conformance:ishl", "smoke", 0, "", 0));
        }));
        for (int i = 0; i < mutants.size(); i++) {
          Verdict verdict = equivalents.get(i).get();
          Path owner = scratch.resolve("m").resolve(mutants.get(i).id());
          check(failed, "MC5 parallel equivalence " + i + " reads its private module and writes only its owner", verdict.status().equals("equivalent")
              && Files.readString(owner.resolve("seen.txt")).equals(equivalenceSource(mutants.get(i), "by exact rfl\n")));
        }
        check(failed, "MC5 shared equivalence input stays read only and byte-identical", changedPaths(sharedBefore, readTree(shared)).isEmpty()
            && Files.getPosixFilePermissions(shared.resolve("lean")).stream().noneMatch(p -> p.name().endsWith("_WRITE")));
        Mutant absent = new Mutant("added-later", "runtime", "Java.ishl", "replace-def", "def Java.ishl (a s : JInt) : JInt := a\n", "none", "conformance:ishl", null);
        Path late = proofPath(tree, absent);
        Files.writeString(late, "by exact rfl\n");
        Verdict survived = new Verdict(absent, "ishl", "survived", "conformance:ishl", "smoke", 0, "", 0);
        check(failed, "MC5 a post-snapshot proof is absent under the frozen key and is never read", proofDigest(root, absent).equals("no proof") && equivalent(survived) == survived
            && !Files.exists(scratch.resolve("m/added-later")));
      } finally { pool.shutdownNow(); pool.close(); }
    } finally {
      root = savedRoot; scratch = savedScratch; resultStore = savedStore; toolchain = savedToolchain;
      frozen = savedFrozen; installedArchives = savedArchives; forbiddenReferences = savedReferences; equivalenceBuilt = savedEquivalence;
      installedEntries.clear(); installedEntries.putAll(savedEntries);
      ENTRY_BYTES.clear(); ENTRY_BYTES.putAll(savedEntryBytes);
      OWNER_ENVIRONMENTS.clear(); OWNER_ENVIRONMENTS.putAll(savedEnvironments);
      deleteTree(directory);
    }
  }

  static void ownerEnvironmentChecks(List<String> failed) throws Exception {
    Path directory = Files.createTempDirectory("achates-owner-environments-");
    try {
      Path first = directory.resolve("m/first"), second = directory.resolve("m/second");
      makeOwnerDirectories(first);
      makeOwnerDirectories(second);
      Path jdk = Path.of(System.getProperty("java.home"));
      Map<String, String> one = environmentForOwner(first, first.resolve("store"), jdk, jdk, Map.of("LANG", "C", "LC_ALL", "C", "CLASSPATH", "plant"));
      Map<String, String> two = environmentForOwner(second, second.resolve("store"), jdk, jdk, Map.of("LANG", "C"));
      validateEnvironment(one);
      check(failed, "MC5 E_D contains exactly its names and locale", one.keySet().equals(Set.of("PATH", "JAVA_HOME", "ELAN_HOME", "HOME", "XDG_CACHE_HOME", "XDG_CONFIG_HOME", "TMPDIR", "GIT_CEILING_DIRECTORIES", "ACHATES_CACHE", "ACHATES_NO_REBUILD", "LANG", "LC_ALL")));
      for (String name : List.of("HOME", "XDG_CACHE_HOME", "XDG_CONFIG_HOME", "TMPDIR", "ELAN_HOME")) {
        Path a = Path.of(one.get(name)), b = Path.of(two.get(name));
        check(failed, "MC5 each owner has its own empty " + name, !a.equals(b) && a.startsWith(first) && b.startsWith(second));
        try (var entries = Files.list(a)) { check(failed, "MC5 " + name + " starts empty", entries.findAny().isEmpty()); }
      }
      check(failed, "MC5 ELAN_HOME is read only", Files.getPosixFilePermissions(Path.of(one.get("ELAN_HOME"))).stream().noneMatch(p -> p.name().endsWith("_WRITE")));
      check(failed, "MC5 E_D's PATH and JDK are explicit", one.get("PATH").equals(jdk.resolve("bin") + ":" + jdk.resolve("bin") + ":/usr/local/bin:/usr/bin:/bin") && one.get("JAVA_HOME").equals(jdk.toString()));
      check(failed, "MC5 store and git ceiling belong to the owner", one.get("ACHATES_CACHE").equals(first.resolve("store").toString()) && one.get("GIT_CEILING_DIRECTORIES").equals(first.toString()));
      for (String name : List.of("JAVA_OPTS", "JAVA_TOOL_OPTIONS", "ACHATES_OPTS", "ACHATES_CACHE_BELOW", "CLASSPATH")) {
        Map<String, String> bad = new HashMap<>(one);
        bad.put(name, "plant");
        check(failed, "MC5 E_D rejects " + name, throwsIOException(() -> validateEnvironment(bad)));
      }
      validateEnvironment(Map.of("PATH", "/usr/local/bin:/usr/bin:/bin", "GIT_CONFIG_NOSYSTEM", "1", "GIT_CONFIG_GLOBAL", "/dev/null"));
      check(failed, "MC5 E_G refuses another global configuration", throwsIOException(() -> validateEnvironment(Map.of("PATH", "/usr/local/bin:/usr/bin:/bin", "GIT_CONFIG_NOSYSTEM", "1", "GIT_CONFIG_GLOBAL", "/foreign"))));
      requireBoundModes("CapEff:\t0000000000000000\n");
      check(failed, "MC5 CAP_DAC_OVERRIDE refuses the snapshot", throwsIOException(() -> requireBoundModes("CapEff:\t0000000000000002\n")) && throwsIOException(() -> requireBoundModes("CapEff: unknown\n")));
      check(failed, "MC5 the effect check includes changed/new/gone paths", changedPaths(Map.of("changed", new byte[]{1}, "gone", new byte[]{1}, "same", new byte[]{1}),
          Map.of("changed", new byte[]{2}, "new", new byte[]{1}, "same", new byte[]{1})).equals(Set.of("changed", "gone", "new")));
      Path probe = directory.resolve("OwnerRead.java");
      Files.writeString(probe, "public class OwnerRead { public static void main(String[] args) { System.out.println(System.getProperty(\"user.dir\")); System.out.println(String.join(\"|\", args)); System.out.println(new java.util.TreeMap<>(System.getenv())); } }");
      Path cp = Files.createDirectory(directory.resolve("cp"));
      Result result = run(first, List.of(jdk.resolve("bin/java").toString(), "--class-path", cp.toString(), probe.toString(), "literal argument", "second"), one, 60);
      check(failed, "MC5 E_D runs a stand-in in its owner with literal arguments and exact environment", result.exit() == 0 && result.stdout().equals(first + "\nliteral argument|second\n" + new TreeMap<>(one) + "\n"));
      Path savedToolchain = toolchain;
      try {
        toolchain = jdk;
        Path routeRoot = Files.createDirectories(directory.resolve("route-root/scripts")).getParent();
        Files.writeString(routeRoot.resolve("scripts/lake.sh"), "#!/usr/bin/env bash\n");
        Map<CommandRow, List<String>> rows = Map.ofEntries(
            Map.entry(CommandRow.LISTED, List.of("git", "ls-files", "-z", "-co", "--exclude-standard")),
            Map.entry(CommandRow.HEAD, List.of("git", "rev-parse", "--short", "HEAD")),
            Map.entry(CommandRow.VERSION, List.of("/standin/bin/achates", "--version")),
            Map.entry(CommandRow.LAKE_VERSION, lakeRoute(routeRoot, routeRoot.resolve("lean"), "--version")),
            Map.entry(CommandRow.FIXTURE_BUILD, List.of("/standin/bin/achates", "fixtures", "build")),
            Map.entry(CommandRow.BUILD, List.of("/standin/bin/achates", "mutation-tool", "AchatesExec")),
            Map.entry(CommandRow.CHECK, List.of("/standin/bin/achates", "mutation-tool", "--check", "module.lean")),
            Map.entry(CommandRow.SUITE, List.of("/standin/bin/achates", "diff", "--method", "all")),
            Map.entry(CommandRow.DUMP, List.of("/standin/bin/achates", "fixtures", "dump")),
            Map.entry(CommandRow.APPLY, List.of("git", "apply", "-p1")),
            Map.entry(CommandRow.SELF_TEST, List.of("git", "init", "-q", "--template=")));
        for (var row : rows.entrySet()) check(failed, "MC7 table C command family " + row.getKey(), commandRow(row.getValue()) == row.getKey());
        check(failed, "MC7 the Lake row is the route's --version line and no other: not another operation, another directory or the script alone",
            throwsIOException(() -> commandRow(lakeRoute(routeRoot, routeRoot.resolve("lean"), "build")))
            && throwsIOException(() -> commandRow(lakeRoute(routeRoot, routeRoot, "--version")))
            && throwsIOException(() -> commandRow(List.of(routeRoot.resolve("scripts/lake.sh").toString(), "--version"))));
        check(failed, "MC7 an unknown command cannot start", throwsIOException(() -> commandRow(List.of("/bin/sh", "-c", "exit 0")))
            && throwsIOException(() -> commandRow(List.of("git", "status"))) && throwsIOException(() -> commandRow(List.of("/standin/bin/achates", "unknown"))));
        for (String tool : List.of("jcmd", "jstat", "jps")) check(failed, "MC5 S5 refuses the attach tool " + tool,
            throwsIOException(() -> commandRow(List.of(jdk.resolve("bin").resolve(tool).toString(), "0"))));
      } finally { toolchain = savedToolchain; }
    } finally { deleteTree(directory); }
  }

  record Closing(String command, String judgement, int exit, long units, long pass, long fail, long error, String modules) {}

  static void standinChecks(List<String> failed) throws Exception {
    Path directory = Files.createTempDirectory("achates-standin-compare-");
    Path savedStore = resultStore;
    try {
      resultStore = Files.createDirectory(directory.resolve("control-store"));
      Path store = Files.createDirectories(directory.resolve("standin-store/diff"));
      String close = "mutation-close\tdiff\tpass\t0\t1\t1\t0\t0\t\n";
      String row = "mutation-result\tA#f(I)I\tunit\t60\t-1\t\tpass\n";
      Result control = captured(0, close, row);
      Result equal = captured(0, close, "mutation-progress\tunit\n" + row);
      Path key = store.resolve("abcd");
      Files.writeString(key, "new run, new timing");
      Path below = resultStore.resolve("diff/abcd");
      Files.createDirectories(below.getParent());
      Files.writeString(below, "control run, earlier timing");
      compareStandin("diff", control, equal, store.getParent());
      check(failed, "MC2 compares ordered results and ignores progress/timings", comparisonLines("diff", equal).equals(List.of(close.lines().findFirst().orElseThrow(), row.lines().findFirst().orElseThrow())));
      check(failed, "MC2 a stand-in's changed row count is refused", throwsIOException(() -> compareStandin("diff", control, captured(0, close, row.replace("60", "61")), store.getParent())));
      check(failed, "MC2 a stand-in's failed command is refused", throwsIOException(() -> compareStandin("diff", control, captured(1, close, row), store.getParent())));
      check(failed, "MC2 a stand-in with no row record is refused", throwsIOException(() -> compareStandin("diff", captured(0, close, ""), captured(0, close, ""), store.getParent())));
      Files.delete(below);
      check(failed, "MC2 a key absent from S2 after MC1 is refused", throwsIOException(() -> compareStandin("diff", control, equal, store.getParent())));
      Path a = Files.createDirectory(directory.resolve("dump-a")), b = Files.createDirectory(directory.resolve("dump-b"));
      Files.writeString(a.resolve("generated.ir.json"), "one");
      Files.writeString(b.resolve("generated.ir.json"), "one");
      check(failed, "MC2 dumps compare names and bytes", equalTrees(a, b));
      Files.writeString(b.resolve("generated.ir.json"), "two");
      check(failed, "MC2 a changed generated document is refused", !equalTrees(a, b));
      String evidenceClose = "mutation-close\tevidence\tpass\t0\t1\t1\t0\t0\t\n";
      String summary = "evidence: 1 method(s) judged, 1 pass, 0 pending, 0 fail, milestone M5, 1 differential result(s) read\n";
      String judged = "mutation-judged\tunit\tid\tdata\n";
      Files.delete(key);
      compareStandin("evidence", captured(0, summary + evidenceClose, judged), captured(0, summary + evidenceClose, "mutation-progress\tunit\n" + judged), store.getParent());
      check(failed, "MC2 evidence compares judged methods and its summary", throwsIOException(() -> compareStandin("evidence", captured(0, summary + evidenceClose, judged),
          captured(0, summary + evidenceClose, judged.replace("data", "changed")), store.getParent())));
    } finally { resultStore = savedStore; deleteTree(directory); }
  }

  static Result captured(int exit, String out, String err) { return new Result(exit, out + err, out, err, true); }

  static void beforeRunChecks(List<String> failed) {
    Mutant patch = new Mutant("part-check", "own", "", "java-patch", "", "", "", null);
    String refusal = "tests/fixtures/java/p/A.java:1: ir-extract-failed: javac: V-CST-1\n";
    String internal = "tests/fixtures/java/p/A.java:1: internal-error: javac: java.lang.IllegalStateException at achates.emit.Flow.emit: stop\n";
    for (String command : List.of("diff", "evidence")) {
      Suite suite = new Suite(command, "all");
      String close = "mutation-close\t" + command + "\tfail\t1\t1\t0\t1\t0\t\n";
      String stop = "tests/fixtures/java/p/Stop.asm:1: stop-mismatch: assembler: expected the stop p.Bad CF2; got a document of 1 method(s)\n";
      Result stopped = captured(1, close, stop + "mutation-unit\t" + command + "\tpart|stop\tfail\t\n");
      Verdict stopVerdict = judgePatch(patch, List.of(suite), List.of(stopped), 1, 1);
      check(failed, "stop mismatch is an oracle catch in " + command, stopVerdict.status().equals("caught")
          && stopVerdict.op().equals("stop") && attempt(suite, "quick", stopped).detection().equals("oracle"));
      Result stopInternal = captured(1, close.replace("\tfail\t", "\terror\t"), stop.replace("stop-mismatch:", "internal-failure:"));
      check(failed, "a stop internal failure is a harness error in " + command,
          judgePatch(patch, List.of(suite), List.of(stopInternal), 1, 1).status().equals("harness error"));
      for (String line : List.of(refusal, internal)) {
        Result result = captured(1, close, line + "mutation-unit\t" + command + "\tpart|A|javac\tfail\t\n");
        Verdict verdict = judgePatch(patch, List.of(suite), List.of(result), 1, 1);
        check(failed, "before-run " + command + " F1/F2 caught by error with its part", verdict.status().equals("caught")
            && verdict.op().equals("error") && verdict.detail().equals(line.strip())
            && attempt(suite, "quick", result).detection().equals("error"));
      }
      for (String line : List.of(internal.replace("achates.emit.", "achates.own."), internal.replace("achates.emit.", "achates.cli."),
          internal.replace("java.lang.IllegalStateException", "java.io.IOException"))) {
        check(failed, "before-run " + command + " F3/F4 never caught", judgePatch(patch, List.of(suite), List.of(captured(1, close, line)), 1, 1).status().equals("harness error"));
      }
      String records = "mutation-unit\tother\twrong-suite\terror\t\n"
          + "mutation-unit\t" + command + "\tcode\tfail\t\n"
          + "mutation-unit\t" + command + "\tcompiler/fixture|p.A#f()I\terror\t\n"
          + "mutation-unit\t" + command + "\tsecond\terror\t\n";
      String judged = "mutation-judged\tcompiler/fixture\tp.A#f()I\tJudged[checks=[could not run]]\n";
      Result error = captured(1, "mutation-close\t" + command + "\terror\t1\t3\t0\t1\t2\t\n", records + judged + "STALE irrelevant last line\n");
      Verdict verdict = judgePatch(patch, List.of(suite), List.of(error), 1, 1);
      String detail = "2 of 3 units in error; first: mutation-unit\t" + command + "\tcompiler/fixture|p.A#f()I\terror\t";
      if (command.equals("evidence")) detail += "; " + judged.strip();
      check(failed, "closing error " + command + " names only its recorded units and first judged checks",
          verdict.status().equals("harness error") && verdict.detail().equals(detail) && commandEvidence(suite.label(), error).equals(detail));
      check(failed, "closing error " + command + " keeps every recorded error unit for the JSON report",
          verdict.errorUnits().size() == 2 && verdict.errorUnits().getFirst().unit().equals("compiler/fixture|p.A#f()I")
              && (!command.equals("evidence") || verdict.errorUnits().getFirst().judged().equals(judged.strip())));
      Result noRecords = captured(1, "mutation-close\t" + command + "\terror\t1\t1\t0\t0\t1\t\n", "no recorded units\n");
      check(failed, "no invented unit on absent records " + command, harnessUnits(command, noRecords) == null);
    }
    for (String kind : List.of("ir-rewrite", "lean-rewrite")) for (String line : List.of(refusal, refusal.replace("ir-extract-failed", "lean-emit-failed"))) {
      Mutant rewrite = new Mutant("rewrite", "lift", "", kind, "", "", "", "plant");
      Result result = captured(1, "mutation-close\tdiff\tfail\t1\t1\t0\t1\t0\t\n", line);
      Verdict verdict = judge(rewrite, new Suite("diff", "quick"), result, new Matched("plant", 1, 1, 1, 0), 1);
      check(failed, kind + " refusal before any run is a FAILED planting check", verdict.status().equals("harness error") && plantingFailed(verdict));
    }
  }

  /** DP5: the same part and suite rules apply to a document unit, including a refused reader. */
  static void documentChecks(List<String> failed) throws IOException {
    Mutant patch = new Mutant("document-check", "own", "", "java-patch", "", "", "", null);
    Suite suite = new Suite("evidence", "all");
    for (String rule : List.of("manifest-failed", "document-mismatch")) {
      String diagnostic = "tests/fixtures/java/document/D.ir:1: " + rule + ": document: refused copy\n";
      Result result = captured(1, "mutation-close\tevidence\tfail\t1\t1\t0\t1\t0\t\n", diagnostic
          + "mutation-unit\tevidence\tpart|document/java/document/D\tfail\t\n");
      Verdict v = judgePatch(patch, List.of(suite), List.of(result), 1, 1);
      check(failed, "document " + rule + " is caught by error, never a harness error", v.status().equals("caught") && v.op().equals("error"));
    }
    Result oracle = captured(1, "evidence: 1 method(s) judged, 0 pass, 0 pending, 1 fail, milestone M6, 0 differential result(s) read\nmutation-close\tevidence\tfail\t1\t1\t0\t1\t0\t\n",
        "java/document/D.ir [document] document.D#f()I: the header says REJECT, the manifest says ACCEPTED\n");
    Verdict mismatch = judgePatch(patch, List.of(suite), List.of(oracle), 1, 1);
    check(failed, "document header mismatch is caught by oracle", mismatch.status().equals("caught") && mismatch.op().equals("verdict or reasons")
        && attempt(suite, "", oracle).detection().equals("oracle"));
    Result internal = captured(1, "mutation-close\tevidence\terror\t1\t1\t0\t0\t1\t\n",
        "tests/fixtures/java/document/D.ir:1: internal-failure: document: failure\nmutation-unit\tevidence\tpart|document/java/document/D\terror\t\n");
    check(failed, "document internal-failure is a harness error", judgePatch(patch, List.of(suite), List.of(internal), 1, 1).status().equals("harness error"));
    Path directory = Files.createTempDirectory("document-checks-");
    Path saved = root;
    try {
      root = Files.createDirectory(directory.resolve("snapshot"));
      Path control = Files.createDirectory(directory.resolve("control")), mutant = Files.createDirectory(directory.resolve("mutant"));
      String part = "document/java/document/D";
      manifestPart(root, control, mutant, part);
      Files.writeString(mutant.resolve(part + ".manifest.json"), "changed manifest\n");
      check(failed, "document manifest counts as a changed part", changedParts(control, mutant) == 1);
      Result pass = captured(0, "mutation-close\tevidence\tpass\t0\t1\t1\t0\t0\t\n", "");
      Verdict survived = judgePatch(patch, List.of(suite), List.of(pass), 1, 1).withAttempts(List.of(attempt(suite, "", pass)));
      check(failed, "document equal IR and changed manifest is caught by the manifest oracle", manifestVerdict(survived, control, mutant).status().equals("caught"));
      Files.delete(mutant.resolve(part + ".ir.json")); Files.delete(mutant.resolve(part + ".manifest.json"));
      Files.writeString(mutant.resolve(part + ".error"), "manifest-failed: document: refused copy\n");
      check(failed, "document .error counts once beside a missing IR and manifest", changedParts(control, mutant) == 1 && partOf(part + ".error").equals(part));
    } finally { root = saved; deleteTree(directory); }
  }

  static void manifestPart(Path snapshot, Path control, Path mutant, String part) throws IOException {
    for (Path dir : List.of(snapshot.resolve("tests/fixtures/expected/ir"), snapshot.resolve("tests/fixtures/expected/manifest"), control, mutant)) {
      Path ir = dir.resolve(part + ".ir.json"), manifest = dir.resolve(part + ".manifest.json");
      Files.createDirectories(ir.getParent());
      if (!dir.equals(snapshot.resolve("tests/fixtures/expected/manifest"))) Files.writeString(ir, "document\n");
      if (!dir.equals(snapshot.resolve("tests/fixtures/expected/ir"))) Files.writeString(manifest, "manifest\n");
    }
  }

  static void manifestChecks(List<String> failed) throws IOException {
    Path directory = Files.createTempDirectory("manifest-checks-");
    Path saved = root;
    try {
      root = Files.createDirectory(directory.resolve("snapshot"));
      Path control = Files.createDirectory(directory.resolve("control")), mutant = Files.createDirectory(directory.resolve("mutant"));
      String part = "javac/java/p/A";
      Mutant patch = new Mutant("manifest-check", "own", "", "java-patch", "", "", "", null);
      Suite suite = new Suite("diff", "quick");
      Result pass = captured(0, "mutation-close\tdiff\tpass\t0\t1\t1\t0\t0\t\n", "");
      Verdict survived = judgePatch(patch, List.of(suite), List.of(pass), 1, 1).withAttempts(List.of(attempt(suite, "quick", pass)));
      manifestPart(root, control, mutant, part);
      Files.writeString(mutant.resolve(part + ".manifest.json"), "manifest\n\n");
      Verdict caught = manifestVerdict(survived, control, mutant);
      check(failed, "manifest oracle byte-equal IR catches and reports detection without changing the schema", caught.status().equals("caught")
          && caught.op().equals("manifest") && caught.detail().contains("1 part(s)") && caught.detail().endsWith(part)
          && caught.attempts().getLast().detection().equals("manifest") && caught.attempts().getLast().first().equals(part)
          && c1Json(List.of(caught), "PASS").contains("\"detection\":\"manifest\"")
          && c1Markdown(List.of(caught), "PASS").contains("| manifest |"));
      for (String alternate : List.of("command-root", "scratch-root")) {
        Path ir = directory.resolve(alternate + "/tests/fixtures/expected/ir/" + part + ".ir.json");
        Path manifest = directory.resolve(alternate + "/tests/fixtures/expected/manifest/" + part + ".manifest.json");
        Files.createDirectories(ir.getParent()); Files.createDirectories(manifest.getParent());
        Files.writeString(ir, "other tree's document"); Files.writeString(manifest, "other tree's manifest");
        check(failed, alternate + " differs from the snapshot without changing the oracle", manifestVerdict(survived, control, mutant).detail().equals(caught.detail()));
      }
      Files.writeString(mutant.resolve(part + ".ir.json"), "document\r\n");
      check(failed, "changed document is not a manifest oracle", manifestVerdict(survived, control, mutant) == survived);
      Files.writeString(mutant.resolve(part + ".ir.json"), "document\n");
      for (Path missing : List.of(mutant.resolve(part + ".manifest.json"), control.resolve(part + ".manifest.json"), mutant.resolve(part + ".ir.json"))) {
        byte[] bytes = Files.readAllBytes(missing); Files.delete(missing);
        check(failed, "one dump missing a file is not a manifest catch: " + missing.getFileName(), manifestVerdict(survived, control, mutant) == survived);
        Files.write(missing, bytes);
      }
      for (Path premise : List.of(root.resolve("tests/fixtures/expected/ir/" + part + ".ir.json"), root.resolve("tests/fixtures/expected/manifest/" + part + ".manifest.json"))) {
        byte[] bytes = Files.readAllBytes(premise); Files.delete(premise);
        check(failed, "missing golden excludes a part: " + premise.getFileName(), manifestVerdict(survived, control, mutant) == survived);
        Files.createDirectory(premise);
        check(failed, "directory is no golden: " + premise.getFileName(), manifestVerdict(survived, control, mutant) == survived);
        Files.delete(premise); Files.write(premise, bytes);
      }
      for (Path premise : List.of(control.resolve(part + ".ir.json"), control.resolve(part + ".manifest.json"))) {
        byte[] bytes = Files.readAllBytes(premise); Files.writeString(premise, "different bytes\n");
        check(failed, "control must equal its golden: " + premise.getFileName(), manifestVerdict(survived, control, mutant) == survived);
        Files.write(premise, bytes);
      }
      String gen = "gen/ecj/s1/c0000";
      Files.createDirectories(control.resolve(gen).getParent()); Files.createDirectories(mutant.resolve(gen).getParent());
      Files.writeString(control.resolve(gen + ".ir.json"), "same"); Files.writeString(mutant.resolve(gen + ".ir.json"), "same");
      Files.writeString(control.resolve(gen + ".manifest.json"), "before"); Files.writeString(mutant.resolve(gen + ".manifest.json"), "after");
      check(failed, "generated chunk beside a fixture cannot be named as a catch", manifestVerdict(survived, control, mutant).detail().equals(caught.detail()));
      Files.writeString(mutant.resolve(part + ".manifest.json"), "manifest\n");
      check(failed, "generated chunk alone has no oracle", manifestVerdict(survived, control, mutant) == survived);
      // Plausible goldens in the command/plant trees do not grant this generated chunk a premise.
      manifestPart(directory.resolve("command-root"), control, mutant, gen);
      Files.writeString(mutant.resolve(gen + ".manifest.json"), "changed");
      check(failed, "command root goldens cannot replace snapshot goldens", manifestVerdict(survived, control, mutant) == survived);
      manifestPart(directory.resolve("scratch-root"), control, mutant, gen);
      Files.writeString(mutant.resolve(gen + ".manifest.json"), "changed again");
      check(failed, "scratch root goldens cannot replace snapshot goldens", manifestVerdict(survived, control, mutant) == survived);
      String other = "ecj/java/p/A";
      manifestPart(root, control, mutant, other);
      Files.writeString(mutant.resolve(other + ".manifest.json"), "different");
      check(failed, "same stem under two compilers names the moved part", manifestVerdict(survived, control, mutant).detail().endsWith(other));
      Files.writeString(mutant.resolve(part + ".manifest.json"), "different");
      Verdict two = manifestVerdict(survived, control, mutant);
      check(failed, "manifest detail has the count and the first part in name order", two.detail().contains("2 part(s)") && two.detail().endsWith(other));
      // These paths do not exist: these verdicts must not even enter the file reader.
      Path absent = directory.resolve("absent");
      Verdict noChange = judgePatch(patch, List.of(suite), List.of(pass), 0, 1);
      Result fail = captured(1, "mutation-close\tdiff\tfail\t1\t1\t0\t1\t0\t\n", "tests/fixtures/java/p/A.java:1: ir-extract-failed: javac: refusal\n");
      Result error = captured(1, "mutation-close\tdiff\terror\t1\t1\t0\t0\t1\t\n", "");
      for (Verdict kept : List.of(noChange, judgePatch(patch, List.of(suite), List.of(fail), 1, 1), judgePatch(patch, List.of(suite), List.of(error), 1, 1))) {
        check(failed, "only survived changes; preserve " + kept.status(), manifestVerdict(kept, absent, absent) == kept);
      }
      for (String kind : List.of("replace-def", "ir-rewrite", "lean-rewrite")) {
        Mutant otherKind = new Mutant("other-kind", "lift", "", kind, "", "", "", kind.equals("replace-def") ? null : "plant");
        Verdict kept = new Verdict(otherKind, "—", "survived", "", "", 0, "", 1, 1);
        check(failed, kind + " never reads a manifest oracle", manifestVerdict(kept, absent, absent) == kept);
      }
    } finally { root = saved; deleteTree(directory); }
  }

  static void closingChecks(List<String> failed) {
    for (String command : List.of("conformance", "diff", "evidence")) {
      Suite suite = new Suite(command, "all");
      String pass = "mutation-close\t" + command + "\tpass\t0\t2\t2\t0\t0\t\n";
      String fail = "mutation-close\t" + command + "\tfail\t1\t2\t1\t1\t0\t\n";
      check(failed, "MC7 " + command + " passes only on the closing pair", suiteOutcome(suite, captured(0, pass, "diagnostic\n")) == Outcome.PASS);
      check(failed, "MC7 " + command + " code fail gives fail", suiteOutcome(suite, captured(1, fail, "")) == Outcome.FAIL);
      for (Result bad : List.of(captured(0, "", pass), captured(1, pass, ""), captured(0, pass + "later stdout\n", ""),
          captured(0, pass + pass, ""), captured(0, pass.replace(command, "other"), ""),
          captured(0, pass.replace("\t2\t2\t", "\t0\t0\t"), ""), captured(1, fail.replace("\t1\t1\t0\t", "\t0\t1\t1\t"), ""),
          captured(124, pass, ""), captured(1, "mutation-close\t" + command + "\terror\t1\t2\t0\t1\t1\t\n", ""),
          captured(0, pass.replace("\t2\t2\t", "\t2\t3\t"), ""), captured(0, pass.replace("\t2\t2\t", "\t-1\t-1\t"), ""))) {
        check(failed, "MC7 " + command + " malformed/absent/misplaced/error record yields no verdict", suiteOutcome(suite, bad) == Outcome.HARNESS_ERROR);
      }
      check(failed, "MC7 a malformed decimal is a harness error", closing(command, captured(0, pass.replace("\t2\t2\t", "\t9223372036854775808\t2\t"), "")) == null);
    }
    check(failed, "MC7 hidden build's refused pair gives L1", closing("build", captured(1, "mutation-close\tbuild\trefused\t1\t1\t0\t1\t0\tP.Bad\n", "")) != null);
    check(failed, "MC7 hidden build's raw exit is no judgement", closing("build", captured(1, "error: type mismatch\n", "")) == null);
    check(failed, "MC7 hidden check's checked pair is required", closing("check", captured(0, "mutation-close\tcheck\tchecked\t0\t1\t1\t0\t0\t\n", "")) != null);
    check(failed, "MC7 a dump must have at least one unit", closing("fixtures dump", captured(0, "mutation-close\tfixtures dump\tdumped\t0\t0\t0\t0\t0\t\n", "")) == null);
  }

  /** Only the judging command's single final stdout record can authorize a verdict. */
  static Closing closing(String command, Result result) {
    List<String> lines = result.stdout().lines().toList();
    if (lines.isEmpty() || lines.stream().filter(l -> l.startsWith("mutation-close\t")).count() != 1) return null;
    String[] fields = lines.getLast().split("\t", -1);
    if (fields.length != 9 || !fields[0].equals("mutation-close") || !fields[1].equals(command)) return null;
    try {
      int exit = Integer.parseInt(fields[3]);
      long units = Long.parseLong(fields[4]), pass = Long.parseLong(fields[5]), fail = Long.parseLong(fields[6]), error = Long.parseLong(fields[7]);
      if (exit != result.exit() || units < 0 || pass < 0 || fail < 0 || error < 0) return null;
      String judgement = fields[2];
      boolean valid = switch (command) {
        case "conformance", "diff", "evidence" -> {
          if (Math.addExact(Math.addExact(pass, fail), error) != units) yield false;
          yield switch (judgement) {
            case "pass" -> exit == 0 && units > 0 && fail == 0 && error == 0;
            case "fail" -> exit == 1 && units > 0 && fail > 0 && error == 0;
            case "error" -> true;
            default -> false;
          };
        }
        case "fixtures dump" -> judgement.equals("dumped") && exit == 0 && units > 0;
        case "build", "check" -> switch (judgement) {
          case "built" -> command.equals("build") && exit == 0 && units > 0 && pass == units && fail == 0 && error == 0;
          case "checked" -> command.equals("check") && exit == 0 && units == 1 && pass == 1 && fail == 0 && error == 0;
          case "refused" -> exit == 1 && fail > 0 && error == 0;
          case "failed" -> exit == 2;
          default -> false;
        };
        default -> false;
      };
      return valid ? new Closing(command, judgement, exit, units, pass, fail, error, unescape(fields[8])) : null;
    } catch (NumberFormatException | ArithmeticException e) { return null; }
  }

  static void commandProgressChecks(List<String> failed) throws Exception {
    long second = TimeUnit.SECONDS.toNanos(1);
    LineProgress suite = new LineProgress(CommandProgress.SUITE, 0);
    suite.line("a summary", 59 * second);
    suite.line("mutation-result\tx", 59 * second);
    check(failed, "MC4 summaries and rows do not reset a suite's limit", suite.expired(60 * second, 60));
    suite.line("mutation-progress\tunit", 59 * second);
    check(failed, "MC4 a progressing suite outlives its start limit", !suite.expired(61 * second, 60));
    check(failed, "MC4 a stalled suite ends at its unchanged idle limit", suite.expired(119 * second, 60));
    suite.line("✔ [3/4] Built Generated.Funs", 118 * second);
    check(failed, "MC4 a suite's live Lake job also resets its progress", !suite.expired(119 * second, 60));
    LineProgress none = new LineProgress(CommandProgress.NONE, 0);
    none.line("mutation-progress\tplant", 59 * second);
    check(failed, "MC4 commands without progress keep the start limit", none.expired(60 * second, 60));
    LineProgress lake = new LineProgress(CommandProgress.LAKE, 0);
    lake.line("✔ [2/3] Built AchatesExec", 59 * second);
    check(failed, "MC4 Lake jobs reset the last progress", !lake.expired(61 * second, 60));
    lake.line("error: P.lean:1:2: diagnostic", 118 * second);
    check(failed, "MC4 a diagnostic is no Lake job", lake.expired(119 * second, 60));
    byte[] bytes = "mutation-progress\tx\r\npartial".getBytes(StandardCharsets.UTF_8);
    Capture split = new Capture(new ByteArrayInputStream(bytes) {
      @Override public synchronized int read(byte[] buffer, int offset, int length) { return super.read(buffer, offset, Math.min(1, length)); }
    }, new LineProgress(CommandProgress.SUITE, 0));
    split.run();
    check(failed, "MC4 fragmented UTF-8 lines retain the exact captured bytes", split.failure == null && split.text().equals(new String(bytes, StandardCharsets.UTF_8))
        && split.progress.last.get() != 0);
    Capture partial = new Capture(new ByteArrayInputStream("mutation-progress\tx".getBytes(StandardCharsets.UTF_8)), new LineProgress(CommandProgress.SUITE, 0));
    partial.run();
    check(failed, "MC4 an unfinished line resets no progress", partial.progress.last.get() == 0);
    Capture unreadable = new Capture(new InputStream() {
      @Override public int read() throws IOException { throw new IOException("unreadable pipe"); }
    }, null);
    unreadable.run();
    check(failed, "MC7 a command pipe read failure is retained as I/O", unreadable.failure != null);
    Path directory = Files.createTempDirectory("achates-command-streams-");
    try {
      Path cp = Files.createDirectory(directory.resolve("cp"));
      Path source = directory.resolve("Streams.java");
      Files.writeString(source, "public class Streams { public static void main(String[] args) { System.out.println(\"stdout only\"); System.err.println(\"mutation-progress\\tunit\"); System.err.println(\"stderr only\"); } }");
      Result result = run(directory, List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--class-path", cp.toString(), source.toString()), Map.of(), 60, CommandProgress.SUITE);
      check(failed, "MC7 commands capture stdout apart from stderr", result.exit() == 0 && result.stdout().equals("stdout only\n")
          && result.stderr().equals("mutation-progress\tunit\nstderr only\n") && result.captured());
    } finally { deleteTree(directory); }
  }

  enum CommandProgress {
    NONE, SUITE, LAKE;

    boolean accepts(String line) {
      return switch (this) {
        case NONE -> false;
        case SUITE -> line.startsWith("mutation-progress\t") || lakeLine(line);
        case LAKE -> lakeLine(line);
      };
    }

    static boolean lakeLine(String line) {
      return line.matches("^(?:[✔✖⚠] \\[\\d+/\\d+\\] |Build completed successfully|error: build failed).*$");
    }
  }

  static final class LineProgress {
    final CommandProgress kind;
    final java.util.concurrent.atomic.AtomicLong last;
    LineProgress(CommandProgress kind, long start) { this.kind = kind; last = new java.util.concurrent.atomic.AtomicLong(start); }
    void line(String line, long now) { if (kind.accepts(line)) last.set(now); }
    boolean expired(long now, int seconds) { return now - last.get() >= TimeUnit.SECONDS.toNanos(seconds); }
  }

  static final class Capture implements Runnable {
    final InputStream input;
    final ByteArrayOutputStream bytes = new ByteArrayOutputStream();
    final LineProgress progress;
    volatile Throwable failure;
    Capture(InputStream input, LineProgress progress) { this.input = input; this.progress = progress; }
    @Override public void run() {
      ByteArrayOutputStream line = new ByteArrayOutputStream();
      try (input) {
        byte[] buffer = new byte[8192];
        for (int n; (n = input.read(buffer)) >= 0;) {
          bytes.write(buffer, 0, n);
          if (progress != null) for (int i = 0; i < n; i++) {
            if (buffer[i] == '\n') {
              progress.line(line.toString(StandardCharsets.UTF_8).replaceFirst("\\r$", ""), System.nanoTime());
              line.reset();
            } else line.write(buffer[i]);
          }
        }
      } catch (IOException | RuntimeException | Error e) { failure = e; }
    }
    String text() { return bytes.toString(StandardCharsets.UTF_8); }
  }

  static Result run(Path cwd, List<String> cmd, Map<String, String> env, int timeoutSeconds) throws Exception {
    return run(cwd, cmd, env, timeoutSeconds, CommandProgress.NONE);
  }

  static Result run(Path cwd, List<String> cmd, Map<String, String> env, int timeoutSeconds, CommandProgress kind) throws Exception {
    CommandRow row = commandRow(cmd);
    ProcessBuilder pb = new ProcessBuilder(cmd).directory(cwd.toFile());
    pb.environment().clear();
    Map<String, String> values = env.isEmpty() ? localEnvironment() : env;
    CommandEnvironment environment = validateEnvironment(values);
    boolean compatible = switch (row) {
      case LISTED, HEAD -> environment == CommandEnvironment.E_L;
      case SELF_TEST -> cmd.getFirst().equals("git") ? environment == CommandEnvironment.E_G : environment == CommandEnvironment.E_L || environment == CommandEnvironment.E_D;
      default -> environment == CommandEnvironment.E_D;
    };
    if (!compatible) throw new IOException("table C row " + row + " has the wrong environment class " + environment);
    pb.environment().putAll(values);
    Process p = pb.start();
    LineProgress progress = new LineProgress(kind, System.nanoTime());
    Capture stdout = new Capture(p.getInputStream(), null), stderr = new Capture(p.getErrorStream(), progress);
    Thread outReader = Thread.ofPlatform().daemon().name("mutation-stdout").start(stdout);
    Thread errReader = Thread.ofPlatform().daemon().name("mutation-stderr").start(stderr);
    Set<ProcessHandle> descendants = new java.util.HashSet<>();
    boolean ended = false;
    try {
      while (p.isAlive() || outReader.isAlive() || errReader.isAlive()) {
        descendants.addAll(p.descendants().toList());
        if (progress.expired(System.nanoTime(), timeoutSeconds)) {
          return new Result(124, "timeout after " + timeoutSeconds + " s without progress: " + String.join(" ", cmd), "", "", true);
        }
        p.waitFor(100, TimeUnit.MILLISECONDS);
        if (!p.isAlive()) { outReader.join(100); errReader.join(100); }
      }
      ended = true;
      if (stdout.failure != null) throw new IOException("reading command stdout", stdout.failure);
      if (stderr.failure != null) throw new IOException("reading command stderr", stderr.failure);
      String out = stdout.text(), err = stderr.text();
      return new Result(p.exitValue(), out + (out.isEmpty() || out.endsWith("\n") ? "" : "\n") + err, out, err, true);
    } finally {
      if (!ended) {
        descendants.addAll(p.descendants().toList());
        descendants.stream().filter(ProcessHandle::isAlive).forEach(ProcessHandle::destroyForcibly);
        // Signal through the handle so the captures can drain bytes already in the pipes before their bounded waits.
        p.toHandle().destroyForcibly();
        p.waitFor();
        outReader.join(5000);
        errReader.join(5000);
        p.destroyForcibly();   // the process is reaped: close this side of its streams only after both capture waits
      }
    }
  }

  enum CommandEnvironment { E_L, E_G, E_D }

  static CommandEnvironment validateEnvironment(Map<String, String> values) throws IOException {
    Set<String> names = new TreeSet<>(values.keySet());
    names.removeIf(n -> n.equals("LANG") || n.startsWith("LC_"));
    boolean launch = names.equals(Set.of("PATH")) && "/usr/local/bin:/usr/bin:/bin".equals(values.get("PATH"));
    boolean git = names.equals(Set.of("PATH", "GIT_CONFIG_NOSYSTEM", "GIT_CONFIG_GLOBAL"))
        && "/usr/local/bin:/usr/bin:/bin".equals(values.get("PATH")) && "1".equals(values.get("GIT_CONFIG_NOSYSTEM")) && "/dev/null".equals(values.get("GIT_CONFIG_GLOBAL"));
    boolean owned = names.equals(Set.of("PATH", "JAVA_HOME", "ELAN_HOME", "HOME", "XDG_CACHE_HOME", "XDG_CONFIG_HOME", "TMPDIR", "GIT_CEILING_DIRECTORIES", "ACHATES_CACHE", "ACHATES_NO_REBUILD"))
        && "1".equals(values.get("ACHATES_NO_REBUILD"));
    if (launch) return CommandEnvironment.E_L;
    if (git) return CommandEnvironment.E_G;
    if (owned) return CommandEnvironment.E_D;
    throw new IOException("command environment is outside E_L, E_G and E_D");
  }

  enum CommandRow { LISTED, HEAD, VERSION, LAKE_VERSION, FIXTURE_BUILD, BUILD, CHECK, SUITE, DUMP, APPLY, SELF_TEST, CHECK_READER, CHECK_REFERENCES, CHECK_REFLECTIVE,
      CHECK_CONTROL, CHECK_KEY_CODE, CHECK_CHANGED_PATHS, CHECK_SHAPE, CHECK_KEEP_CODE, CHECK_STORE_WALK, CHECK_DOMAIN, CHECK_TRACE, CHECK_TRACE_KINDS, TV_CHECK, REVIEW }

  /**
   * The Lake route of the checkout {@code root} (M8-T5s): {@code <root>/scripts/lake.sh --root <root> -C <dir> <lake arguments>}, which checks the checkout before
   * Lake starts and then finds {@code lake} on the PATH of the command's environment (the pinned toolchain's {@code bin} first, {@link #environmentForOwner}).
   * The shape of {@code achates.verify.LakeRoute.command}, which this file cannot name: the sources of {@code mutation/} are compiled without a class path
   * (key-check.sh and the tests that load them), so the two are pinned equal by {@code MutationLakeRouteTest} instead.
   */
  static List<String> lakeRoute(Path root, Path dir, String... args) throws IOException {
    Path script = root.toAbsolutePath().resolve("scripts/lake.sh");
    if (!Files.isRegularFile(script)) throw new IOException("the Lake route " + script + " is not a regular file: no checkout to check at " + root);
    List<String> command = new ArrayList<>(List.of(script.toString(), "--root", root.toAbsolutePath().toString(), "-C", dir.toAbsolutePath().toString()));
    command.addAll(List.of(args));
    return List.copyOf(command);
  }

  /** Whether {@code command} is the Lake route's {@code --version} line for the snapshot (the control copy of its {@code lean/}, run in the snapshot). */
  private static boolean isLakeVersionRoute(List<String> command) {
    try {
      if (command.size() != 6 || !command.get(1).equals("--root") || !command.get(3).equals("-C")) return false;
      Path route = Path.of(command.get(2));
      if (frozen != null && !route.equals(frozen.tree().toAbsolutePath())) return false;
      return command.equals(lakeRoute(route, route.resolve("lean"), "--version"));
    } catch (IOException | RuntimeException e) {
      return false;
    }
  }

  /** A command outside table C cannot start, even before the snapshot. */
  static CommandRow commandRow(List<String> command) throws IOException {
    if (command.size() < 2) throw new IOException("command is not a row of table C: " + command);
    String program = command.getFirst(), operation = command.get(1);
    if (program.equals(Path.of(System.getProperty("java.home"), "bin/java").toString()) && operation.equals("-XX:-UsePerfData")
        && command.size() >= 6 && command.get(2).equals("--class-path")) {
      if (command.get(4).equals("ClassFiles")) return CommandRow.CHECK_READER;
      if (command.get(4).equals("References") && command.get(5).equals("check")) return CommandRow.CHECK_REFERENCES;
      if (command.get(4).equals("References") && command.get(5).equals("reflective")) return CommandRow.CHECK_REFLECTIVE;
      if (command.get(4).equals("ControlCheck")) return CommandRow.CHECK_CONTROL;
      if (command.get(4).equals("KeyCode")) return CommandRow.CHECK_KEY_CODE;
      if (command.get(4).equals("ChangedPaths")) return CommandRow.CHECK_CHANGED_PATHS;
      if (command.get(4).equals("ShapeCode")) return CommandRow.CHECK_SHAPE;
      if (command.get(4).equals("KeepCode")) return CommandRow.CHECK_KEEP_CODE;
      if (command.get(4).equals("StoreWalk")) return CommandRow.CHECK_STORE_WALK;
    }
    if (program.equals(Path.of(System.getProperty("java.home"), "bin/java").toString()) && command.size() >= 9
        && command.subList(1,5).equals(List.of("--enable-preview","--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","--class-path"))
        && Set.of("NativeDomain","NativeTrace","TraceKinds").contains(command.get(6))) {
      return command.get(6).equals("NativeDomain") ? CommandRow.CHECK_DOMAIN : command.get(6).equals("NativeTrace") ? CommandRow.CHECK_TRACE : CommandRow.CHECK_TRACE_KINDS;
    }
    if (program.equals("git")) {
      if (operation.equals("ls-files") && frozen == null) return CommandRow.LISTED;
      if (operation.equals("rev-parse") && frozen == null) return CommandRow.HEAD;
      if (operation.equals("apply")) return CommandRow.APPLY;
      if (frozen == null && List.of("init", "add", "-c").contains(operation)) return CommandRow.SELF_TEST;
    }
    if (frozen == null && program.equals(Path.of(System.getProperty("java.home"), "bin/java").toString())) return CommandRow.SELF_TEST;
    if (toolchain != null && program.endsWith("/scripts/lake.sh") && isLakeVersionRoute(command)) return CommandRow.LAKE_VERSION;
    // C2-T2b: the validation check in a root, its self-test or on one package; a review set's script with the root (and `--deep`), run by bash
    if (program.endsWith("/scripts/tv-check.sh") && (command.equals(List.of(program, "--self-test"))
        || command.size() == 7 && command.get(1).equals("--package") && command.get(3).equals("--manifest") && command.get(5).equals("--ir"))) return CommandRow.TV_CHECK;
    if (program.equals("/usr/bin/bash") && operation.matches(".*/tests/fixtures/review/[A-Za-z0-9][A-Za-z0-9_.\\-]*/run\\.sh")
        && (command.size() == 3 || command.size() == 4 && command.get(2).equals("--deep"))) return CommandRow.REVIEW;
    if (program.endsWith("/bin/achates")) {
      if (operation.equals("--version")) return CommandRow.VERSION;
      if (operation.equals("mutation-tool")) return command.contains("--check") ? CommandRow.CHECK : CommandRow.BUILD;
      if (List.of("conformance", "diff", "evidence").contains(operation)) return CommandRow.SUITE;
      if (operation.equals("fixtures") && command.size() > 2) {
        if (command.get(2).equals("build")) return CommandRow.FIXTURE_BUILD;
        if (command.get(2).equals("dump")) return CommandRow.DUMP;
      }
    }
    throw new IOException("command is not a row of table C: " + command);
  }

  static void deleteTree(Path dir) throws IOException {
    try (Stream<Path> paths = Files.walk(dir)) {
      for (Path path : paths.filter(p -> Files.isDirectory(p, java.nio.file.LinkOption.NOFOLLOW_LINKS)).toList()) {
        if (!path.toFile().setWritable(true, true)) throw new IOException("cleaning read-only directory: " + path);
      }
    }
    try (Stream<Path> s = Files.walk(dir)) {
      for (Path p : (Iterable<Path>) s.sorted(java.util.Comparator.reverseOrder())::iterator) {
        Files.delete(p);
      }
    }
  }
}
