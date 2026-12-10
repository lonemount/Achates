// M5-T1a, the third redesign: a measurement, not a check and not the lifter (docs/notes/m5-t1a-redesign3.md).
//
// For each class file it reads: the class-file version; every CONSTANT_Utf8 entry, decoded as ASM 9.10.1's ClassReader.readUtf
// decodes it and encoded again by JVMS 4.4.7 (the standard modified UTF-8), with the entries whose bytes differ; the fields and the
// methods that the class declares twice with one name and descriptor (JVMS 4.5, 4.6), as ASM reads them; and the files that ASM
// cannot parse.
//
//   java -cp "$L/*:$W" Names --files <class file | directory | jar> ...     the record, the tool's library jars
//   java -cp "$L/*:$W" Names --jrt                                          the pinned JDK's run-time image
//   java -cp "$L/*:$W/p5:$W" Names --probes                                 tools/Probe5.java's generated probes (round 3 and before)
//   java -cp "$L/*:$W" Names --l19 <dir>                                    writes L19's probe: review/Q (65) and review/R19 (47)
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Method;
import java.net.URI;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.MethodNode;

public final class Names {
  private final Map<Integer, Integer> versions = new TreeMap<>();
  private final List<String> nonCanonical = new ArrayList<>();
  private final List<String> dupFields = new ArrayList<>();
  private final List<String> dupMethods = new ArrayList<>();
  private final List<String> unparsed = new ArrayList<>();
  private long files;
  private long utf8;
  private long badEntries;

  /** JVMS 4.4.7: the standard modified UTF-8 of a string of UTF-16 code units. */
  static byte[] encode(String s) {
    ByteArrayOutputStream out = new ByteArrayOutputStream();
    for (int i = 0; i < s.length(); i++) {
      char c = s.charAt(i);
      if (c >= 0x0001 && c <= 0x007f) {
        out.write(c);
      } else if (c <= 0x07ff) {
        out.write(0xc0 | (c >> 6));
        out.write(0x80 | (c & 0x3f));
      } else {
        out.write(0xe0 | (c >> 12));
        out.write(0x80 | ((c >> 6) & 0x3f));
        out.write(0x80 | (c & 0x3f));
      }
    }
    return out.toByteArray();
  }

  /** ASM 9.10.1, ClassReader.readUtf, step for step (bounded: a sequence cut by the end of the entry reads no further). */
  static String decode(byte[] b, int from, int length) {
    StringBuilder s = new StringBuilder();
    int at = from;
    int end = from + length;
    while (at < end) {
      int c = b[at++];
      if ((c & 0x80) == 0) {
        s.append((char) (c & 0x7f));
      } else if ((c & 0xe0) == 0xc0) {
        int c2 = at < b.length ? b[at++] : 0;
        s.append((char) (((c & 0x1f) << 6) + (c2 & 0x3f)));
      } else {
        int c2 = at < b.length ? b[at++] : 0;
        int c3 = at < b.length ? b[at++] : 0;
        s.append((char) (((c & 0xf) << 12) + ((c2 & 0x3f) << 6) + (c3 & 0x3f)));
      }
    }
    return s.toString();
  }

  void check(String where, byte[] b) {
    files++;
    ClassReader r;
    ClassNode cn = new ClassNode();
    try {
      r = new ClassReader(b);
      r.accept(cn, ClassReader.SKIP_CODE | ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
    } catch (RuntimeException e) {
      unparsed.add(where + "\t" + e);
      return;
    }
    versions.merge(r.readUnsignedShort(6), 1, Integer::sum);
    List<String> bad = new ArrayList<>();
    for (int i = 1; i < r.getItemCount(); i++) {
      int off = r.getItem(i);
      if (off == 0 || b[off - 1] != 1) {
        continue; // the second slot of a long or a double; or not CONSTANT_Utf8
      }
      utf8++;
      int len = r.readUnsignedShort(off);
      String s = decode(b, off + 2, len);
      byte[] canon = encode(s);
      if (!java.util.Arrays.equals(b, off + 2, off + 2 + len, canon, 0, canon.length)) {
        badEntries++;
        StringBuilder hex = new StringBuilder();
        for (int k = 0; k < Math.min(len, 16); k++) {
          hex.append(String.format("%02x", b[off + 2 + k] & 0xff));
        }
        bad.add("#" + i + " " + hex + " reads \"" + s.replace("\n", "\\n") + "\"");
      }
    }
    if (!bad.isEmpty()) {
      nonCanonical.add(where + "\t" + r.readUnsignedShort(6) + "\t" + String.join("; ", bad));
    }
    Set<String> seen = new HashSet<>();
    for (FieldNode f : cn.fields) {
      if (!seen.add(f.name + " " + f.desc)) {
        dupFields.add(where + "\t" + f.name + ":" + f.desc);
      }
    }
    seen.clear();
    for (MethodNode m : cn.methods) {
      if (!seen.add(m.name + m.desc)) {
        dupMethods.add(where + "\t" + m.name + m.desc);
      }
    }
  }

  void path(Path p) throws IOException {
    if (Files.isDirectory(p)) {
      try (Stream<Path> s = Files.walk(p)) {
        for (Path f : s.filter(x -> x.toString().endsWith(".class")).sorted().toList()) {
          check(f.toString(), Files.readAllBytes(f));
        }
      }
    } else if (p.toString().endsWith(".jar")) {
      try (JarFile j = new JarFile(p.toFile())) {
        for (JarEntry e : j.stream().filter(e -> e.getName().endsWith(".class")).sorted((x, y) -> x.getName().compareTo(y.getName())).toList()) {
          try (InputStream in = j.getInputStream(e)) {
            check(p.getFileName() + "!" + e.getName(), in.readAllBytes());
          }
        }
      }
    } else {
      check(p.toString(), Files.readAllBytes(p));
    }
  }

  void report(String what) {
    System.out.println("== " + what);
    System.out.println("class files\t" + files);
    System.out.println("versions\t" + versions);
    System.out.println("below 48\t" + versions.entrySet().stream().filter(e -> e.getKey() < 48).mapToInt(Map.Entry::getValue).sum());
    System.out.println("CONSTANT_Utf8 entries\t" + utf8);
    System.out.println("entries not the standard encoding of their string\t" + badEntries + ", in " + nonCanonical.size() + " class files");
    nonCanonical.forEach(l -> System.out.println("  non-canonical\t" + l));
    System.out.println("fields declared twice (one name and descriptor)\t" + dupFields.size());
    dupFields.forEach(l -> System.out.println("  field twice\t" + l));
    System.out.println("methods declared twice (one name and descriptor)\t" + dupMethods.size());
    dupMethods.forEach(l -> System.out.println("  method twice\t" + l));
    System.out.println("class files ASM cannot parse\t" + unparsed.size());
    unparsed.forEach(l -> System.out.println("  unparsed\t" + l));
  }

  @SuppressWarnings("unchecked")
  public static void main(String[] args) throws Exception {
    Names n = new Names();
    switch (args[0]) {
      case "--files" -> {
        for (int i = 1; i < args.length; i++) {
          n.path(Path.of(args[i]));
        }
        n.report(String.join(" ", List.of(args).subList(1, args.length)));
      }
      case "--jrt" -> {
        FileSystem jrt = FileSystems.getFileSystem(URI.create("jrt:/"));
        try (Stream<Path> s = Files.walk(jrt.getPath("/modules"))) {
          for (Path f : s.filter(x -> x.toString().endsWith(".class")).sorted().toList()) {
            n.check(f.toString(), Files.readAllBytes(f));
          }
        }
        n.report("jrt:/ (" + System.getProperty("java.runtime.version") + ")");
      }
      case "--probes" -> {
        Class<?> p5 = Class.forName("review.Probe5");
        for (String g : List.of("generated", "generated2", "generated3")) {
          Method m = p5.getDeclaredMethod(g);
          m.setAccessible(true);
          Names one = new Names();
          for (Map.Entry<String, byte[]> e : ((Map<String, byte[]>) m.invoke(null)).entrySet()) {
            one.check(e.getKey(), e.getValue());
          }
          one.report("Probe5." + g + "()");
        }
      }
      case "--l19" -> l19(Path.of(args[1]));
      default -> throw new IllegalArgumentException(args[0]);
    }
  }

  /**
   * L19's road (the reviewer read it from the text and did not run it): review/Q (65) declares {@code static int g()} = 1;
   * review/R19 (47) calls Q.g()I through an overlong "g" (c1 a7), and {@code h()} returns that call.
   */
  static void l19(Path dir) throws IOException {
    Path pkg = Files.createDirectories(dir.resolve("review"));
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | Opcodes.ACC_FINAL, "review/Q", null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "g", "()I", null, null);
    mv.visitCode();
    mv.visitInsn(Opcodes.ICONST_1);
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    Files.write(pkg.resolve("Q.class"), cw.toByteArray());
    cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(47, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "review/R19", null, "java/lang/Object", null);
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "h", "()I", null, null);
    mv.visitCode();
    mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review/Q", "QQ", "()I", false);
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "main", "([Ljava/lang/String;)V", null, null);
    mv.visitCode();
    mv.visitFieldInsn(Opcodes.GETSTATIC, "java/lang/System", "out", "Ljava/io/PrintStream;");
    mv.visitMethodInsn(Opcodes.INVOKESTATIC, "review/R19", "h", "()I", false);
    mv.visitMethodInsn(Opcodes.INVOKEVIRTUAL, "java/io/PrintStream", "println", "(I)V", false);
    mv.visitInsn(Opcodes.RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    byte[] b = cw.toByteArray();
    byte[] from = {0, 2, 'Q', 'Q'};
    int at = -1;
    for (int i = 0; i + from.length <= b.length; i++) {
      if (java.util.Arrays.equals(b, i, i + from.length, from, 0, from.length)) {
        at = i;
      }
    }
    b[at + 2] = (byte) 0xc1;
    b[at + 3] = (byte) 0xa7; // "g" (67) in an overlong two-byte form
    Files.write(pkg.resolve("R19.class"), b);
  }
}
