import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.objectweb.asm.tree.ClassNode;

/**
 * M5-T1a, the person's fifth round (decision "M5-T1a, the person's fifth round and the fourth redesign"): a measurement, not a
 * check, and not the lifter. It prices the two repairs of round 4's F8 that the person named:
 *   --attrs  (b) the reader's rule: every attribute whose name is one of JVMS 4.7, Table 4.7-B's, wherever an attributes table
 *            stands (the class, a field, a method, a Code attribute, a record component), in a class file whose version, major
 *            and minor, is below the version where the table first defines it. It also gives the versions, major.minor;
 *   --floor  (a) a version floor for task 1's classes: the class files whose every <clinit> is in D2 and D3's form (the second
 *            redesign's static reading, docs/notes/m5-t1a-redesign2/Form.java, compiled beside this file), by version.
 * Paths are directories (walked for *.class), jars (read entry by entry, versioned entries included), or "jrt" (the pinned JDK's
 * image).
 *
 * Usage (docs/notes/m5-t1a-redesign4.md, section 1):
 *   javac -cp "<lib>/*" -d <out> docs/notes/m5-t1a-redesign2/Form.java docs/notes/m5-t1a-redesign4/Family.java
 *   java -cp "<lib>/*:<out>" Family --attrs <path>...
 *   java -cp "<lib>/*:<out>" Family --floor <path>...
 *   java -cp "<lib>/*:<out>:<Probe5 classes>" Family --probes      the reviewer's generated probes of rounds 1 to 4
 *                                                                  (tests/fixtures/review/M5-T1a/tools/Probe5.java, its own
 *                                                                  bytes, called by reflection) under (b)
 */
public final class Family {
  /** JVMS 21, 4.7, Table 4.7-B: the class-file version, major and minor, where each predefined attribute is first defined. */
  static final Map<String, int[]> FIRST = new TreeMap<>();

  static {
    for (String n : List.of("ConstantValue", "Code", "Exceptions", "SourceFile", "LineNumberTable", "LocalVariableTable",
        "InnerClasses", "Synthetic", "Deprecated")) {
      FIRST.put(n, new int[] {45, 3});
    }
    for (String n : List.of("EnclosingMethod", "Signature", "SourceDebugExtension", "LocalVariableTypeTable",
        "RuntimeVisibleAnnotations", "RuntimeInvisibleAnnotations", "RuntimeVisibleParameterAnnotations",
        "RuntimeInvisibleParameterAnnotations", "AnnotationDefault")) {
      FIRST.put(n, new int[] {49, 0});
    }
    FIRST.put("StackMapTable", new int[] {50, 0});
    FIRST.put("BootstrapMethods", new int[] {51, 0});
    for (String n : List.of("RuntimeVisibleTypeAnnotations", "RuntimeInvisibleTypeAnnotations", "MethodParameters")) {
      FIRST.put(n, new int[] {52, 0});
    }
    for (String n : List.of("Module", "ModulePackages", "ModuleMainClass")) {
      FIRST.put(n, new int[] {53, 0});
    }
    FIRST.put("NestHost", new int[] {55, 0});
    FIRST.put("NestMembers", new int[] {55, 0});
    FIRST.put("Record", new int[] {60, 0});
    FIRST.put("PermittedSubclasses", new int[] {61, 0});
  }

  private Family() {}

  public static void main(String[] args) throws IOException {
    List<Path> paths = new ArrayList<>();
    for (int i = 1; i < args.length; i++) {
      paths.add(Path.of(args[i]));
    }
    switch (args[0]) {
      case "--attrs" -> attrs(paths);
      case "--floor" -> floor(paths);
      case "--probes" -> probes();
      default -> throw new IllegalArgumentException(args[0]);
    }
  }

  // ---- the class files of a path ---------------------------------------------------------------------------------------

  interface Sink {
    void accept(String where, byte[] b);
  }

  static void each(List<Path> paths, Sink sink) throws IOException {
    for (Path p : paths) {
      if (p.toString().equals("jrt")) {
        // The pinned JDK's image: every class file of every module.
        try (Stream<Path> s = Files.walk(java.nio.file.FileSystems.getFileSystem(java.net.URI.create("jrt:/")).getPath("/modules"))) {
          for (Path f : (Iterable<Path>) s.filter(x -> x.toString().endsWith(".class")).sorted()::iterator) {
            sink.accept(f.toString(), Files.readAllBytes(f));
          }
        }
      } else if (Files.isDirectory(p)) {
        try (Stream<Path> s = Files.walk(p)) {
          for (Path f : (Iterable<Path>) s.filter(x -> x.toString().endsWith(".class")).sorted()::iterator) {
            sink.accept(f.toString(), Files.readAllBytes(f));
          }
        }
      } else {
        try (ZipFile z = new ZipFile(p.toFile())) {
          List<ZipEntry> entries = new ArrayList<>(z.stream().map(e -> (ZipEntry) e).toList());
          entries.sort((a, b) -> a.getName().compareTo(b.getName()));
          for (ZipEntry e : entries) {
            if (e.getName().endsWith(".class")) {
              try (InputStream in = z.getInputStream(e)) {
                sink.accept(p.getFileName() + "!" + e.getName(), in.readAllBytes());
              }
            }
          }
        }
      }
    }
  }

  static boolean isClassFile(byte[] b) {
    return b.length > 10 && (b[0] & 0xFF) == 0xCA && (b[1] & 0xFF) == 0xFE && (b[2] & 0xFF) == 0xBA && (b[3] & 0xFF) == 0xBE;
  }

  static int major(byte[] b) {
    return (b[6] & 0xFF) << 8 | (b[7] & 0xFF);
  }

  static int minor(byte[] b) {
    return (b[4] & 0xFF) << 8 | (b[5] & 0xFF);
  }

  // ---- (b): attributes below their first version ------------------------------------------------------------------------

  static void attrs(List<Path> paths) throws IOException {
    Map<String, Integer> versions = new TreeMap<>();
    Map<String, Integer> early = new TreeMap<>();
    Map<String, Integer> names = new TreeMap<>();
    List<String> examples = new ArrayList<>();
    int[] files = new int[3]; // class files, attributes, files with an early attribute
    each(paths, (where, b) -> {
      if (!isClassFile(b)) {
        return;
      }
      files[0]++;
      int maj = major(b);
      int min = minor(b);
      versions.merge(maj == 45 ? "45." + min : Integer.toString(maj), 1, Integer::sum);
      List<String[]> found = new ArrayList<>(); // {location, name}
      try {
        walk(b, found);
      } catch (RuntimeException e) {
        examples.add("UNPARSED " + where + ": " + e);
        return;
      }
      boolean any = false;
      for (String[] a : found) {
        files[1]++;
        names.merge(a[1], 1, Integer::sum);
        int[] v = FIRST.get(a[1]);
        if (v != null && (maj < v[0] || (maj == v[0] && min < v[1]))) {
          any = true;
          early.merge(a[1] + " at " + maj + "." + min + " (" + a[0] + ")", 1, Integer::sum);
          if (examples.size() < 20) {
            examples.add(where + ": " + a[1] + " in the " + a[0] + " at " + maj + "." + min);
          }
        }
      }
      if (any) {
        files[2]++;
      }
    });
    System.out.println("class files: " + files[0] + "; attributes: " + files[1]);
    System.out.println("versions: " + versions);
    System.out.println("predefined attributes below their first version: " + (early.isEmpty() ? "none" : early));
    System.out.println("class files holding one: " + files[2]);
    System.out.println("attribute names read (predefined or not): " + names.keySet());
    examples.forEach(e -> System.out.println("  " + e));
  }

  /** Every attribute of the class file, with where it stands. JVMS 4.1, 4.5, 4.6, 4.7.3, 4.7.30. */
  static void walk(byte[] bytes, List<String[]> out) {
    ByteBuffer b = ByteBuffer.wrap(bytes);
    b.position(8);
    int n = b.getShort() & 0xFFFF;
    String[] utf = new String[n];
    for (int i = 1; i < n; i++) {
      int tag = b.get() & 0xFF;
      switch (tag) {
        case 1 -> {
          int len = b.getShort() & 0xFFFF;
          byte[] s = new byte[len];
          b.get(s);
          // The names compared here are ASCII; any other entry is never one of Table 4.7-B's names.
          utf[i] = new String(s, StandardCharsets.ISO_8859_1);
        }
        case 3, 4, 9, 10, 11, 12, 17, 18 -> b.position(b.position() + 4);
        case 5, 6 -> {
          b.position(b.position() + 8);
          i++;
        }
        case 7, 8, 16, 19, 20 -> b.position(b.position() + 2);
        case 15 -> b.position(b.position() + 3);
        default -> throw new IllegalStateException("constant pool tag " + tag);
      }
    }
    b.position(b.position() + 6);
    int interfaces = b.getShort() & 0xFFFF;
    b.position(b.position() + 2 * interfaces);
    for (String kind : List.of("field", "method")) {
      int count = b.getShort() & 0xFFFF;
      for (int i = 0; i < count; i++) {
        b.position(b.position() + 6);
        table(b, utf, kind, out);
      }
    }
    table(b, utf, "class", out);
  }

  static void table(ByteBuffer b, String[] utf, String where, List<String[]> out) {
    int count = b.getShort() & 0xFFFF;
    for (int i = 0; i < count; i++) {
      String name = utf[b.getShort() & 0xFFFF];
      int len = b.getInt();
      int end = b.position() + len;
      out.add(new String[] {where, name});
      if ("Code".equals(name) && where.equals("method")) {
        ByteBuffer c = b.slice(b.position(), len);
        c.position(4);
        int codeLength = c.getInt();
        c.position(c.position() + codeLength);
        int handlers = c.getShort() & 0xFFFF;
        c.position(c.position() + 8 * handlers);
        table(c, utf, "Code", out);
      } else if ("Record".equals(name) && where.equals("class")) {
        ByteBuffer c = b.slice(b.position(), len);
        int components = c.getShort() & 0xFFFF;
        for (int k = 0; k < components; k++) {
          c.position(c.position() + 4);
          table(c, utf, "record component", out);
        }
      }
      b.position(end);
    }
  }

  static void probes() throws IOException {
    try {
      Class<?> p5 = Class.forName("review.Probe5");
      for (String g : List.of("generated", "generated2", "generated3", "generated4")) {
        java.lang.reflect.Method m = p5.getDeclaredMethod(g);
        m.setAccessible(true);
        @SuppressWarnings("unchecked")
        Map<String, byte[]> classes = (Map<String, byte[]>) m.invoke(null);
        for (Map.Entry<String, byte[]> e : classes.entrySet()) {
          byte[] b = e.getValue();
          List<String[]> found = new ArrayList<>();
          walk(b, found);
          List<String> early = new ArrayList<>();
          for (String[] a : found) {
            int[] v = FIRST.get(a[1]);
            if (v != null && (major(b) < v[0] || (major(b) == v[0] && minor(b) < v[1]))) {
              early.add(a[1] + " in the " + a[0]);
            }
          }
          System.out.println(g + "() " + e.getKey() + " " + major(b) + "." + minor(b) + ": "
              + (early.isEmpty() ? "parsed" : "STOPS (" + String.join(", ", early) + ")"));
        }
      }
    } catch (ReflectiveOperationException e) {
      throw new IllegalStateException(e);
    }
  }

  // ---- (a): a version floor for task 1's classes ------------------------------------------------------------------------

  static void floor(List<Path> paths) throws IOException {
    Map<Integer, Integer> in = new TreeMap<>();
    Map<Integer, Integer> inFields = new TreeMap<>();
    Map<Integer, Integer> clinits = new TreeMap<>();
    Map<String, Integer> byJar = new TreeMap<>();
    int[] files = new int[2];
    each(paths, (where, b) -> {
      if (!isClassFile(b)) {
        return;
      }
      files[0]++;
      ClassNode d;
      try {
        d = Form.node(b);
      } catch (RuntimeException e) {
        files[1]++;
        return;
      }
      if (d.methods.stream().noneMatch(m -> m.name.equals("<clinit>"))) {
        return;
      }
      int v = d.version & 0xFFFF;
      clinits.merge(v, 1, Integer::sum);
      Form.Form2 r = Form.form(d, null);
      if (r.reasons.isEmpty() && r.constants > 0) {
        in.merge(v, 1, Integer::sum);
        inFields.merge(v, r.constants, Integer::sum);
        if (v < 55) {
          byJar.merge(where.contains("!") ? where.substring(0, where.indexOf('!')) : "(directory)", 1, Integer::sum);
        }
      }
    });
    System.out.println("class files: " + files[0] + " (not parsed: " + files[1] + ")");
    System.out.println("with a <clinit>, by version: " + clinits);
    System.out.println("in D2 and D3's form with a constant field, by version: " + in);
    System.out.println("their constant fields, by version: " + inFields);
    int below55 = in.entrySet().stream().filter(e -> e.getKey() < 55).mapToInt(Map.Entry::getValue).sum();
    int below61 = in.entrySet().stream().filter(e -> e.getKey() < 61).mapToInt(Map.Entry::getValue).sum();
    int all = in.values().stream().mapToInt(Integer::intValue).sum();
    System.out.println("in the form: " + all + "; below 55: " + below55 + "; below 61: " + below61);
    System.out.println("in the form and below 55, by jar (" + byJar.size() + " jars): " + byJar);
  }
}
