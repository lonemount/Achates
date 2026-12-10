package achates.fixture;

import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.PrintStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.util.ArrayList;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;

/**
 * C1-codecache-f1 review, checks 1 and 2: the compile server's reply against kotlinc in process.
 *
 * <p>Usage: {@code java -cp <this>:<install lib/*> achates.fixture.SameReply <scratch dir>}. It writes the adversarial sources
 * below into the scratch dir (never into the checkout: invalid UTF-8 and non-ASCII file names stay out of other sets' scans), then
 * compiles each one twice with the arguments {@code Compilers.compileKotlin} builds: through one {@link KotlinServer} (the product's
 * transport and server JVM) and with {@code K2JVMCompiler.exec} in this JVM, on the product's own big-stack thread. Check 1: the exit
 * code, the message text and the output tree (every file, by relative name and bytes) are equal. Check 2: {@code Compilers.compile}
 * (the product's whole path: its lock, its server field, its reading of the reply) gives the problems the in-process text gives
 * under the same reading. A difference prints FAIL; exit 1.
 */
public final class SameReply {
  private SameReply() {}

  /** The reading of {@code Compilers.compileKotlin}, unchanged by the diff (a copy: it is private there). */
  private static final Pattern KOTLIN = Pattern.compile("^(.*?):(\\d+):(\\d+): (error|exception): (.*)$");

  private static int failures;

  /** {@code REVIEW_PLANT=flags|text}: run.sh --deep checks that each makes this tool FAIL. */
  private static final String PLANT = System.getenv().getOrDefault("REVIEW_PLANT", "");

  public static void main(String[] args) throws Exception {
    Path scratch = Path.of(args[0]).toAbsolutePath();
    Map<Path, String> sources = write(Files.createDirectories(scratch.resolve("src")));
    List<String[]> inProcess = new ArrayList<>();
    try (KotlinServer server = KotlinServer.start()) {
      int i = 0;
      for (var e : sources.entrySet()) {
        Path source = e.getKey();
        Path viaServer = Files.createDirectories(scratch.resolve("server").resolve("" + i));
        Path here = Files.createDirectories(scratch.resolve("inproc").resolve("" + i));
        KotlinServer.Reply reply = server.compile(arguments(source, viaServer));
        List<String> inArgs = arguments(source, here);
        if (PLANT.equals("flags")) inArgs.add(0, "-Xno-call-assertions"); // plant: one more flag in process only
        String[] mine = Compilers.onBigStack(() -> exec(inArgs));
        if (PLANT.equals("text")) mine[1] = mine[1].replaceFirst(": error: ", ": error: planted "); // plant: one changed message
        inProcess.add(mine);
        String name = source.getFileName().toString();
        check(name + ": the exit code (" + mine[0] + ")", reply.code().equals(mine[0]));
        check(name + ": the expected exit code " + e.getValue(), mine[0].equals(e.getValue()));
        check(name + ": the message text (" + mine[1].length() + " chars)", reply.text().equals(mine[1]));
        Map<String, String> a = tree(viaServer), b = tree(here);
        check(name + ": the output tree (" + b.size() + " files)", a.equals(b));
        i++;
      }
      // Check 2 on the sources with the longest replies and with non-ASCII problem text. Compilers.compile runs on this warm
      // server (set as its server, the way the module's own tests plant one; one cold server less), through its lock and reading.
      var field = Compilers.class.getDeclaredField("server");
      field.setAccessible(true);
      field.set(null, server);
      i = 0;
      for (var e : sources.entrySet()) {
        String name = e.getKey().getFileName().toString();
        if (name.equals("ManyErrors.kt") || name.equals("UnicodeErrors.kt") || name.equals("LongName.kt")) {
          List<Compilers.Problem> got = Compilers.compile("kotlinc", e.getKey(), Files.createDirectories(scratch.resolve("compile").resolve("" + i)));
          List<Compilers.Problem> want = read(inProcess.get(i));
          check(name + ": Compilers.compile reads " + want.size() + " problem(s) as in process", got.equals(want) && !want.isEmpty());
        }
        i++;
      }
    }
    System.out.println(failures == 0 ? "same reply: all ok" : "same reply: " + failures + " FAIL");
    System.exit(failures == 0 ? 0 : 1);
  }

  private static void check(String what, boolean ok) {
    System.out.println((ok ? "ok   " : "FAIL ") + what);
    if (!ok) failures++;
  }

  private static List<String> arguments(Path source, Path out) {
    List<String> args = new ArrayList<>(Compilers.flags("kotlinc"));
    args.addAll(List.of("-cp", Compilers.kotlinStdlib().toString(), "-d", out.toString(), source.toString()));
    return args;
  }

  private static String[] exec(List<String> args) {
    var buf = new ByteArrayOutputStream();
    org.jetbrains.kotlin.cli.common.ExitCode code;
    try (var ps = new PrintStream(buf, true, StandardCharsets.UTF_8)) {
      code = new org.jetbrains.kotlin.cli.jvm.K2JVMCompiler().exec(ps, args.toArray(String[]::new));
    }
    return new String[] {code.name(), buf.toString(StandardCharsets.UTF_8)};
  }

  private static List<Compilers.Problem> read(String[] reply) {
    List<Compilers.Problem> problems = new ArrayList<>();
    for (String l : reply[1].split("\n")) {
      Matcher m = KOTLIN.matcher(l);
      if (m.matches()) problems.add(new Compilers.Problem(Integer.parseInt(m.group(2)), m.group(5).strip()));
    }
    if (!reply[0].equals("OK") && problems.isEmpty()) problems.add(new Compilers.Problem(0, "failed"));
    return problems;
  }

  private static Map<String, String> tree(Path dir) throws IOException {
    Map<String, String> out = new TreeMap<>();
    try (Stream<Path> s = Files.walk(dir)) {
      for (Path f : s.filter(Files::isRegularFile).toList()) {
        try {
          out.put(dir.relativize(f).toString(), HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(Files.readAllBytes(f))));
        } catch (java.security.NoSuchAlgorithmException x) {
          throw new IllegalStateException(x);
        }
      }
    }
    return out;
  }

  /** The adversarial sources, each with kotlinc's exit code for it. */
  private static Map<Path, String> write(Path dir) throws IOException {
    Map<Path, String> out = new LinkedHashMap<>();
    StringBuilder many = new StringBuilder("package review\n\nfun f(): Int {\n");
    for (int i = 0; i < 1500; i++) many.append("    val v").append(i).append(": Int = missing").append(i).append('\n');
    many.append("    return 0\n}\n");
    // A reply of some 240 KB: far above the server's 8 KiB stream buffer and a pipe's 64 KiB.
    out.put(text(dir, "ManyErrors.kt", many.toString()), "COMPILATION_ERROR");
    // One message line of some 70 KB, above writeUTF's 65,535 bytes (the reply text is framed by its length, not by writeUTF).
    out.put(text(dir, "LongName.kt", "package review\n\nval x: Int = " + "q".repeat(70_000) + "\n"), "COMPILATION_ERROR");
    out.put(text(dir, "Unicode.kt", """
        @file:JvmName("FacadeÜñï")
        package review

        class Ä(val ß: Int) { fun größe(): Int = ß * 2 }
        object 日本 { const val NAME = "日本語😀\\u0000\\uFFFF"; fun `a b c`(x: Int): Int = x + 1 }
        enum class Farbe { ROT, GRÜN, BLAU }
        fun ünï(s: String): Int = when (s) { "😀" -> 1; "日本" -> 2; "Ä" -> 3; else -> s.length }
        fun `with space and ü`(): String = "x" + Ä(3).größe() + 日本.`a b c`(4) + Farbe.GRÜN
        """), "OK");
    out.put(text(dir, "UnicodeErrors.kt", """
        package review

        fun g(): Int {
            val a = 日本語の名前
            val b: Int = "😀"
            val c = Ünbekannt.wert
            return a + b + c
        }
        """), "COMPILATION_ERROR");
    out.put(text(dir, "Shapes.kt", """
        package review

        sealed interface Shape { data class Circle(val r: Double) : Shape; data class Rect(val w: Double, val h: Double) : Shape; object Empty : Shape }
        @JvmInline value class Meters(val v: Double)
        fun interface Op { fun apply(x: Int): Int }
        class Outer(val k: Int) {
            inner class In { fun get() = k }
            companion object { @JvmStatic fun make(k: Int = 3) = Outer(k) }
        }
        inline fun <reified T> named(x: Any): String = (x as? T)?.toString() ?: T::class.java.name
        suspend fun later(x: Int): Int = x + 1
        val lazyOne: Int by lazy { 41 + 1 }
        fun area(s: Shape): Double = when (s) { is Shape.Circle -> 3.0 * s.r * s.r; is Shape.Rect -> s.w * s.h; Shape.Empty -> 0.0 }
        fun all(n: Int): List<Int> {
            class Local(val y: Int) { fun twice() = y * 2 }
            val anon = object : Op { override fun apply(x: Int) = x - 1 }
            val op = Op { it * 3 }
            val seq = sequence { for (i in 0 until n) yield(i) }
            return seq.map { Local(it).twice() + anon.apply(it) + op.apply(it) + Meters(it.toDouble()).v.toInt() }.toList() + listOf(lazyOne) + named<String>("s").length
        }
        """), "OK");
    out.put(text(dir, "Datei mit Ümlaut.kt", "package review\n\nfun ümlaut(): Int = 1\n"), "OK");
    out.put(text(dir, "Empty.kt", ""), "OK");
    out.put(bytes(dir, "BomCrlf.kt", "﻿package review\r\n\r\nfun h(): Int = nope\r\n".getBytes(StandardCharsets.UTF_8)), "COMPILATION_ERROR");
    byte[] bad = "package review\n\nval s = \"aXYb\"\nval t: Int = s\n".getBytes(StandardCharsets.US_ASCII);
    bad[26] = (byte) 0xff; bad[27] = (byte) 0xfe; // invalid UTF-8 inside the literal
    out.put(bytes(dir, "BadUtf8.kt", bad), "COMPILATION_ERROR");
    return out;
  }

  private static Path text(Path dir, String name, String text) throws IOException {
    return Files.writeString(dir.resolve(name), text, StandardCharsets.UTF_8);
  }

  private static Path bytes(Path dir, String name, byte[] content) throws IOException {
    return Files.write(dir.resolve(name), content);
  }
}
