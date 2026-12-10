package review;

import achates.fixture.Assembler;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;

/**
 * The drivers of the text's rounds 1 to 3 of review M5-T2a (docs/reviews/M5-T2a.md, "The text, round 1" to "The text, round 3"):
 * F1's Template.asm, N4's JavaPkg.asm, round 2's Receiver.asm (F2) and Recorded.asm (F3), and round 3's Escapes.asm. Not a judged
 * fixture (no marker).
 *
 * <ul>
 *   <li>{@code --write <set dir> <out dir>}: assembles Template.asm into {@code kt-caller/} (review/UseKt) and {@code kt-user/} (the
 *       user's kotlin/ranges/RangesKt___RangesKt), JavaPkg.asm into {@code javapkg/}, Receiver.asm's two worlds (the listing split at
 *       its {@code ;; world} lines) into {@code recv-static/} and {@code recv-instance/}, and Recorded.asm, with the
 *       six-character escape texts of U+0085, U+0086 and U+FFFD (a backslash, {@code u}, four hex digits) replaced by the characters
 *       first, into {@code recorded/}; and (the text's round 3) Escapes.asm, with each text {@code \\uXXXX} (four upper-case hex
 *       digits) replaced by that UTF-16 unit, into {@code escapes/};
 *   <li>{@code --kinds <recv-static> <recv-instance>}: in a fresh loader per world, whether review/Ext.g(I)I is static, and what
 *       review/UseExt.f returns for 7 (with a null Ext in the static world and a new one in the instance world);
 *   <li>{@code --app}: calls review.UseFoo's four methods through the application loader (run.sh puts {@code javapkg/} on the class
 *       path of the JVM);
 *   <li>{@code --fresh <dir>}: the same through a fresh URLClassLoader whose parent is the platform loader.
 * </ul>
 */
public final class Words2a {
  private Words2a() {}

  public static void main(String[] args) throws Exception {
    switch (args[0]) {
      case "--write" -> {
        Path set = Path.of(args[1]), out = Path.of(args[2]);
        write(Assembler.assemble(Files.readString(set.resolve("Template.asm"), StandardCharsets.UTF_8)), out, "kt-caller", "kt-user");
        write(Assembler.assemble(Files.readString(set.resolve("JavaPkg.asm"), StandardCharsets.UTF_8)), out, "javapkg", "javapkg");
        String[] worlds = Files.readString(set.resolve("Receiver.asm"), StandardCharsets.UTF_8).split("\n;; world instance\n", 2);
        write(Assembler.assemble(worlds[0]), out, "recv-static", "recv-static");
        write(Assembler.assemble(worlds[1]), out, "recv-instance", "recv-instance");
        String rec = Files.readString(set.resolve("Recorded.asm"), StandardCharsets.UTF_8)
            .replace("\\u0085", "\u0085").replace("\\u0086", "\u0086").replace("\\uFFFD", "\uFFFD");
        write(Assembler.assemble(rec), out, "recorded", "recorded");
        String esc = java.util.regex.Pattern.compile("\\\\u([0-9A-F]{4})")
            .matcher(Files.readString(set.resolve("Escapes.asm"), StandardCharsets.UTF_8))
            .replaceAll(r -> java.util.regex.Matcher.quoteReplacement(String.valueOf((char) Integer.parseInt(r.group(1), 16))));
        write(Assembler.assemble(esc), out, "escapes", "escapes");
      }
      case "--kinds" -> {
        kinds("static", Path.of(args[1]), false);
        kinds("instance", Path.of(args[2]), true);
      }
      case "--app" -> calls("application loader", Class.forName("review.UseFoo"));
      case "--fresh" -> {
        try (URLClassLoader l = new URLClassLoader(new URL[] {Path.of(args[1]).toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
          calls("fresh URLClassLoader", Class.forName("review.UseFoo", true, l));
        }
      }
      default -> throw new IllegalArgumentException(args[0]);
    }
  }

  /** Classes of review/ go to {@code mine}, the others (kotlin/, java/, ...) to {@code theirs}. */
  static void write(Map<String, byte[]> classes, Path out, String mine, String theirs) throws Exception {
    for (Map.Entry<String, byte[]> c : classes.entrySet()) {
      Path f = out.resolve(c.getKey().startsWith("review/") ? mine : theirs).resolve(c.getKey() + ".class");
      Files.createDirectories(f.getParent());
      Files.write(f, c.getValue());
    }
  }

  static void kinds(String world, Path dir, boolean receiver) throws Exception {
    try (URLClassLoader l = new URLClassLoader(new URL[] {dir.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
      Class<?> ext = Class.forName("review.Ext", true, l);
      Method g = ext.getDeclaredMethod("g", int.class);
      Object recv = receiver ? ext.getConstructor().newInstance() : null;
      Object r = Class.forName("review.UseExt", true, l).getMethod("f", ext, int.class).invoke(null, recv, 7);
      System.out.println("world " + world + ": review/Ext.g(I)I is " + (java.lang.reflect.Modifier.isStatic(g.getModifiers())
          ? "static" : "an instance method") + "; review/UseExt.f(" + (receiver ? "new Ext()" : "null") + ", 7) returns " + r);
    }
  }

  static void calls(String loader, Class<?> k) throws Exception {
    for (String n : new String[] {"fj", "fk", "fs", "fx"}) {
      Method m = k.getMethod(n, int.class);
      String r;
      try {
        r = "returns " + m.invoke(null, 5);
      } catch (InvocationTargetException e) {
        r = "throws " + e.getCause().getClass().getName();
      }
      System.out.println(loader + ": review/UseFoo." + n + "(5) " + r);
    }
  }
}
