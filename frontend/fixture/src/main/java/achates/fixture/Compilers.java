package achates.fixture;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.io.UncheckedIOException;
import java.net.URISyntaxException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.List;
import java.util.jar.JarFile;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.StandardJavaFileManager;
import javax.tools.ToolProvider;

/**
 * The compilers of the fixture build (docs/fixture-format.md section 5): the JDK's own {@code javac}, the pinned ECJ and the
 * pinned {@code kotlinc}, from their artifacts (kotlinc in one private server JVM). {@link #compile} runs one
 * compiler on one source file; the flags are {@link #flags}. A compiler is not shared between threads of one kind except
 * where its own API allows it (javac and ECJ create a task per call; kotlinc is serialized, see {@link #compileKotlin}).
 */
public final class Compilers {
  private Compilers() {}

  /** One compile error. {@code line} is 0 when the compiler gave no line. */
  public record Problem(int line, String message) {}

  /** A compiler service failure is a tool failure, never a problem with the source. */
  public static final class CompileFailure extends IllegalStateException {
    private static final long serialVersionUID = 1L;
    CompileFailure(String message, Throwable cause) { super(message, cause); }
  }

  /** Find that failure through the wrappers used by compile workers. */
  public static CompileFailure compileFailure(Throwable failure) {
    var seen = java.util.Collections.newSetFromMap(new java.util.IdentityHashMap<Throwable, Boolean>());
    for (Throwable cause = failure; cause != null && seen.add(cause); cause = cause.getCause()) {
      if (cause instanceof CompileFailure compile) return compile;
    }
    return null;
  }

  /** The compilers {@link #compile} knows. */
  public static boolean known(String compiler) {
    return compiler.equals("javac") || compiler.equals("ecj") || compiler.equals("kotlinc") || compiler.equals("assembler");
  }

  /** The version of the compiler, as it enters the memo key of a compile and the tool line of the build. */
  public static String version(String compiler) {
    return switch (compiler) {
      case "javac" -> "javac " + Runtime.version();
      case "ecj" -> "ecj " + ecjVersion();
      case "kotlinc" -> "kotlinc " + kotlincVersion();
      case "assembler" -> Assembler.version();
      default -> throw new IllegalArgumentException("no compiler " + compiler);
    };
  }

  /**
   * True when the build keeps the class files of {@code compiler} in the memo store. The assembler is not memoized: it takes
   * milliseconds, and a key for it would have to cover the assembler's own code, which no version string does.
   */
  public static boolean memoized(String compiler) {
    require(compiler);
    return !compiler.equals("assembler");
  }

  /**
   * The flags of the compiler, apart from the output directory, the class path and the source. {@code kotlinc} has no
   * {@code -g}: it writes the line number and local variable tables itself.
   */
  public static List<String> flags(String compiler) {
    return switch (compiler) {
      case "javac" -> List.of("--release", "21", "-g", "-proc:none", "-encoding", "UTF-8");
      case "ecj" -> List.of("--release", "21", "-g", "-proc:none", "-encoding", "UTF-8", "-nowarn", "-Xemacs");
      case "kotlinc" -> List.of("-jvm-target", "21", "-no-stdlib", "-no-reflect", "-nowarn", "-module-name", "fixture");
      case "assembler" -> List.of();
      default -> throw new IllegalArgumentException("no compiler " + compiler);
    };
  }

  /**
   * The class path to run or lift the classes {@code compiler} built in {@code dir}: the directory, and for {@code kotlinc} the
   * pinned {@code kotlin-stdlib} (section 5).
   */
  public static List<Path> classPath(String compiler, Path dir) {
    require(compiler);
    return compiler.equals("kotlinc") ? List.of(dir, kotlinStdlib()) : List.of(dir);
  }

  /** The class path the compiler gets: nothing for Java (the JDK's own classes), the pinned {@code kotlin-stdlib} for {@code kotlinc}. */
  public static List<Path> compileClassPath(String compiler) {
    require(compiler);
    return compiler.equals("kotlinc") ? List.of(kotlinStdlib()) : List.of();
  }

  /** The jar of the pinned {@code kotlin-stdlib}, found where the class loader got {@code kotlin.Unit}. */
  public static Path kotlinStdlib() {
    try {
      return Path.of(kotlin.Unit.class.getProtectionDomain().getCodeSource().getLocation().toURI()).toAbsolutePath().normalize();
    } catch (URISyntaxException e) {
      throw new IllegalStateException("cannot locate kotlin-stdlib: " + e);
    }
  }

  private static volatile String stdlibHash;

  /** SHA-256 of the pinned library jar: part of the key of a Kotlin compile. */
  static String kotlinStdlibHash() {
    String h = stdlibHash;
    if (h == null) {
      try {
        h = sha256(Files.readAllBytes(kotlinStdlib()));
      } catch (IOException e) {
        throw new UncheckedIOException(e);
      }
      stdlibHash = h;
    }
    return h;
  }

  static String sha256(byte[] bytes) {
    try {
      return HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
    } catch (NoSuchAlgorithmException e) {
      throw new IllegalStateException(e);
    }
  }

  /**
   * Compiles {@code source} with {@code compiler} into {@code outDir} (which exists).
   *
   * @return the errors; empty when the compile succeeded
   */
  public static List<Problem> compile(String compiler, Path source, Path outDir) {
    require(compiler);
    achates.verify.JdkImage.checkedTool();
    return onBigStack(() -> compileHere(compiler, source, outDir));
  }

  private static void require(String compiler) {
    if (!known(compiler)) throw new IllegalArgumentException("no compiler " + compiler);
  }

  /**
   * The stack of a compile thread. javac recurses once per level of an expression tree (1000 left-nested terms in
   * {@code tests/fixtures/review/M1-T2/Deep.java}); with C1-only code (the gate's {@code -XX:TieredStopAtLevel=1}) a frame is
   * larger and the default thread stack overflows. The memory is reserved, not committed.
   */
  static final long COMPILE_STACK_BYTES = 512L << 20;

  static <T> T onBigStack(java.util.function.Supplier<T> body) {
    Object[] box = new Object[1];
    Throwable[] failed = new Throwable[1];
    Thread t = new Thread(null, () -> {
      try {
        box[0] = body.get();
      } catch (Throwable e) {
        failed[0] = e;
      }
    }, "achates-compile", COMPILE_STACK_BYTES);
    t.start();
    try {
      t.join();
    } catch (InterruptedException e) {
      Thread.currentThread().interrupt();
      throw new IllegalStateException("interrupted while compiling", e);
    }
    if (failed[0] instanceof RuntimeException e) {
      throw e;
    }
    if (failed[0] instanceof Error e) {
      throw e;
    }
    @SuppressWarnings("unchecked")
    T out = (T) box[0];
    return out;
  }

  private static List<Problem> compileHere(String compiler, Path source, Path outDir) {
    return switch (compiler) {
      case "javac" -> compileJavac(source, outDir);
      case "ecj" -> compileEcj(source, outDir);
      case "kotlinc" -> compileKotlin(source, outDir);
      case "assembler" -> Assembler.assemble(source, outDir).stream().map(p -> new Problem(p.line(), p.message())).toList();
      default -> throw new IllegalArgumentException("no compiler " + compiler);
    };
  }

  private static List<Problem> compileJavac(Path source, Path outDir) {
    JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
    if (jc == null) {
      throw new IllegalStateException("no system Java compiler: run achates on a JDK, not a JRE");
    }
    DiagnosticCollector<JavaFileObject> diags = new DiagnosticCollector<>();
    try (StandardJavaFileManager fm = jc.getStandardFileManager(diags, null, StandardCharsets.UTF_8)) {
      List<String> args = new ArrayList<>(flags("javac"));
      args.addAll(List.of("-d", outDir.toString()));
      boolean ok = jc.getTask(null, fm, diags, args, null, fm.getJavaFileObjects(source)).call();
      List<Problem> out = new ArrayList<>();
      for (Diagnostic<? extends JavaFileObject> d : diags.getDiagnostics()) {
        if (d.getKind() == Diagnostic.Kind.ERROR) {
          out.add(new Problem((int) Math.max(d.getLineNumber(), 0), d.getMessage(null).replace('\n', ' ')));
        }
      }
      if (!ok && out.isEmpty()) {
        out.add(new Problem(0, "failed"));
      }
      return out;
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  private static final Pattern EMACS = Pattern.compile("^(.*?):(\\d+): (error|warning): (.*)$");

  private static List<Problem> compileEcj(Path source, Path outDir) {
    List<String> args = new ArrayList<>(flags("ecj"));
    args.addAll(List.of("-d", outDir.toString(), source.toString()));
    StringWriter out = new StringWriter();
    StringWriter err = new StringWriter();
    boolean ok;
    try (PrintWriter o = new PrintWriter(out); PrintWriter e = new PrintWriter(err)) {
      ok = org.eclipse.jdt.core.compiler.batch.BatchCompiler.compile(args.toArray(String[]::new), o, e, null);
    }
    List<Problem> problems = new ArrayList<>();
    for (String l : (out + "\n" + err).split("\n")) {
      Matcher m = EMACS.matcher(l);
      if (m.matches() && m.group(3).equals("error")) {
        problems.add(new Problem(Integer.parseInt(m.group(2)), m.group(4).strip()));
      }
    }
    if (!ok && problems.isEmpty()) {
      problems.add(new Problem(0, firstLines(out + "\n" + err)));
    }
    return problems;
  }

  private static final Pattern KOTLIN = Pattern.compile("^(.*?):(\\d+):(\\d+): (error|exception): (.*)$");

  /**
   * One Kotlin compile at a time: the compiler keeps its application environment in global state (a shared, reference-counted
   * IntelliJ core), which is not meant for several compiles in one process without its daemon's protections.
   */
  private static final Object KOTLIN_LOCK = new Object();
  private static KotlinServer server;

  private static List<Problem> compileKotlin(Path source, Path outDir) {
    List<String> args = new ArrayList<>(flags("kotlinc"));
    args.addAll(List.of("-cp", kotlinStdlib().toString(), "-d", outDir.toString(), source.toString()));
    KotlinServer.Reply reply;
    synchronized (KOTLIN_LOCK) {
      if (server == null) server = KotlinServer.start();
      reply = server.compile(args);
    }
    String text = reply.text();
    List<Problem> problems = new ArrayList<>();
    for (String l : text.split("\n")) {
      Matcher m = KOTLIN.matcher(l);
      if (m.matches()) {
        problems.add(new Problem(Integer.parseInt(m.group(2)), m.group(5).strip()));
      }
    }
    if (!reply.code().equals("OK") && problems.isEmpty()) {
      problems.add(new Problem(0, firstLines(text)));
    }
    return problems;
  }

  private static String firstLines(String text) {
    String t = text.strip().replace('\n', ' ');
    return t.isEmpty() ? "failed" : t.length() > 300 ? t.substring(0, 300) : t;
  }

  private static String ecjVersion() {
    try {
      Path jar = Path.of(org.eclipse.jdt.core.compiler.batch.BatchCompiler.class.getProtectionDomain().getCodeSource().getLocation().toURI());
      try (JarFile jf = new JarFile(jar.toFile())) {
        String v = jf.getManifest().getMainAttributes().getValue("Bundle-Version");
        if (v != null) {
          int dot3 = v.indexOf('.', v.indexOf('.', v.indexOf('.') + 1) + 1);
          return dot3 < 0 ? v : v.substring(0, dot3);   // 3.46.100.v2026... -> 3.46.100
        }
      }
      return jar.getFileName().toString();
    } catch (IOException | URISyntaxException | RuntimeException e) {
      throw new IllegalStateException("cannot read the version of ECJ: " + e);
    }
  }

  private static String kotlincVersion() {
    try {
      return String.valueOf(Class.forName("org.jetbrains.kotlin.config.KotlinCompilerVersion").getField("VERSION").get(null));
    } catch (ReflectiveOperationException e) {
      throw new IllegalStateException("cannot read the version of kotlinc: " + e);
    }
  }
}
