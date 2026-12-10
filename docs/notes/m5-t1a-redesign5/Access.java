import static org.objectweb.asm.Opcodes.*;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.FieldNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * M5-T1a, the sixth round (decision "M5-T1a, the sixth round and the fifth redesign"): a measurement, not a check, and not the
 * lifter. It prices the repairs of round 5's F9 (D1 reads a nest through a third class, which nothing loads before the read) by
 * reading every getstatic of every class file of a unit, resolving it by JVMS 5.4.3.2 over the unit, and keeping those that resolve
 * to a constant field (static final, D2's types) of a class of the unit. For each such read it gives the path the JVMS takes to
 * decide it, and whether each option lets it in:
 *   jvms  JVMS 5.4.4 in full (class access, then public, protected with the reader's superclass chain, package, private with the
 *         nestmate test of 5.4.4 when the host loads), through any owner: what the pinned JVM allows when every class loads;
 *   A     the general rule: the reference names D, and 5.4.4 with the nestmate test only through a nest host that is the reader
 *         or D (the classes loaded before the read);
 *   A+    the general rule at its widest: as A, and the reference may also name the reader, whose supertypes the JVM loaded with
 *         it (the field then found in a superclass D of the reader);
 *   B     no nestmates: the reference names D, and docs/ir-spec.md L19's strict form of (b) and (c), which needs no class but the
 *         two it compares (D public or in the reader's package; F public, or protected or package with D in the reader's package,
 *         or private with the reader D itself);
 *   B'    same class or public only: the reference names D, and the reader is D, or F and D are public.
 * D is "in the form" when D2 and D3 hold by the second redesign's static reading (docs/notes/m5-t1a-redesign2/Form.java, compiled
 * beside this file). A unit is a jar, or a class-path root of a directory (the root of each class file, from its name). Versioned
 * entries of a multi-release jar (META-INF/versions/) are left out, so a name is one class. The JVM's view of a nest reads
 * NestHost and NestMembers only from 55 (CF4 stops a class file that holds them below 55).
 *
 * Usage (docs/notes/m5-t1a-redesign5.md, section 1):
 *   javac -cp "<lib>/*" -d <out> docs/notes/m5-t1a-redesign2/Form.java docs/notes/m5-t1a-redesign5/Access.java
 *   java -cp "<lib>/*:<out>" Access --reads <path>...
 *   java -cp "<lib>/*:<out>:<Probe5 classes>" Access --probes tests/fixtures/review/M5-T1a
 *                                                the reviewer's probes of rounds 1 to 5: the set's listings and Java files, and
 *                                                the generators of tools/Probe5.java (its own bytes, called by reflection)
 */
public final class Access {
  private Access() {}

  public static void main(String[] args) throws Exception {
    List<Path> paths = new ArrayList<>();
    for (int i = 1; i < args.length; i++) {
      paths.add(Path.of(args[i]));
    }
    switch (args[0]) {
      case "--reads" -> reads(paths);
      case "--probes" -> probes(paths.get(0));
      default -> throw new IllegalArgumentException(args[0]);
    }
  }

  // ---- units ------------------------------------------------------------------------------------------------------------

  interface UnitSink {
    void accept(String unit, Map<String, ClassNode> classes);
  }

  /** Each unit in turn: the roots of a directory together (they are small), a jar alone, so memory is bounded by one jar. */
  static void units(List<Path> paths, int[] skipped, UnitSink sink) throws IOException {
    for (Path p : paths) {
      if (Files.isDirectory(p)) {
        Map<String, Map<String, ClassNode>> roots = new TreeMap<>();
        try (Stream<Path> s = Files.walk(p)) {
          for (Path f : (Iterable<Path>) s.filter(x -> x.toString().endsWith(".class")).sorted()::iterator) {
            ClassNode c = parse(Files.readAllBytes(f), skipped);
            if (c == null) {
              continue;
            }
            String file = f.toString();
            String tail = c.name + ".class";
            String root = file.endsWith(tail) ? file.substring(0, file.length() - tail.length()) : file;
            roots.computeIfAbsent(root, k -> new LinkedHashMap<>()).putIfAbsent(c.name, c);
          }
        }
        roots.forEach(sink::accept);
      } else {
        try (ZipFile z = new ZipFile(p.toFile())) {
          List<ZipEntry> entries = new ArrayList<>(z.stream().map(e -> (ZipEntry) e).toList());
          entries.sort((a, b) -> a.getName().compareTo(b.getName()));
          Map<String, ClassNode> u = new LinkedHashMap<>();
          for (ZipEntry e : entries) {
            if (!e.getName().endsWith(".class") || e.getName().startsWith("META-INF/versions/")) {
              continue;
            }
            try (InputStream in = z.getInputStream(e)) {
              ClassNode c = parse(in.readAllBytes(), skipped);
              if (c != null) {
                u.putIfAbsent(c.name, c);
              }
            }
          }
          sink.accept(p.toString(), u);
        }
      }
    }
  }

  static ClassNode parse(byte[] b, int[] skipped) {
    if (b.length < 10 || (b[0] & 0xFF) != 0xCA || (b[1] & 0xFF) != 0xFE) {
      skipped[0]++;
      return null;
    }
    try {
      return Form.node(b);
    } catch (RuntimeException e) {
      skipped[0]++;
      return null;
    }
  }

  // ---- the read, as the JVMS decides it ----------------------------------------------------------------------------------

  static String pkg(String internalName) {
    int i = internalName.lastIndexOf('/');
    return i < 0 ? "" : internalName.substring(0, i);
  }

  /** JVMS 5.4.3.2 over the unit: the owner, then its superinterfaces, then its superclass. Null when a class is not in the unit. */
  static ClassNode resolve(String owner, String name, String desc, Map<String, ClassNode> u) {
    ClassNode c = u.get(owner);
    if (c == null) {
      return null;
    }
    if (Form.declared(c, name, desc) != null) {
      return c;
    }
    for (String i : c.interfaces) {
      ClassNode r = resolve(i, name, desc, u);
      if (r != null) {
        return r;
      }
    }
    return c.superName == null ? null : resolve(c.superName, name, desc, u);
  }

  /** JVMS 5.4.4's nest host of x, when every class it names loads; nests only from 55 (CF4). */
  static String host(ClassNode x, Map<String, ClassNode> u) {
    if (x.nestHostClass == null || (x.version & 0xFFFF) < 55) {
      return x.name;
    }
    ClassNode h = u.get(x.nestHostClass);
    if (h == null || !pkg(h.name).equals(pkg(x.name)) || (h.version & 0xFFFF) < 55 || h.nestMembers == null
        || !h.nestMembers.contains(x.name)) {
      return x.name;
    }
    return h.name;
  }

  static boolean subclassOf(ClassNode r, String d, Map<String, ClassNode> u) {
    for (ClassNode c = r; c != null; c = c.superName == null ? null : u.get(c.superName)) {
      if (c.name.equals(d)) {
        return true;
      }
    }
    return false;
  }

  /** What one read is, and what each option does with it. */
  static final class Read {
    String unit;
    String reader;
    String owner;
    String d;
    String field;
    boolean inForm;
    String path; // how JVMS 5.4.4 decides it
    String ownerKind; // D, the reader, another class
    String hostKind; // for a private field of another class: who the nest host is
    boolean jvms;
    boolean a;
    boolean aWide;
    boolean b;
    boolean b2;
  }

  static Read read(String unit, ClassNode r, FieldInsnNode fi, ClassNode d, FieldNode f, boolean inForm,
      Map<String, ClassNode> u) {
    Read x = new Read();
    x.unit = unit;
    x.reader = r.name;
    x.owner = fi.owner;
    x.d = d.name;
    x.field = f.name + ":" + f.desc;
    x.inForm = inForm;
    x.ownerKind = fi.owner.equals(d.name) ? "D" : fi.owner.equals(r.name) ? "the reader" : "another class";
    boolean same = r.name.equals(d.name);
    boolean samePkg = pkg(r.name).equals(pkg(d.name));
    boolean dPublic = (d.access & ACC_PUBLIC) != 0;
    ClassNode o = u.get(fi.owner);
    boolean classOk = (o.access & ACC_PUBLIC) != 0 || pkg(o.name).equals(pkg(r.name));
    int acc = f.access & (ACC_PUBLIC | ACC_PROTECTED | ACC_PRIVATE);
    boolean memberJvms;
    boolean memberA;
    boolean memberB;
    if (same) {
      x.path = "the same class";
      memberJvms = memberA = memberB = true;
    } else if (acc == ACC_PUBLIC) {
      x.path = "public";
      memberJvms = memberA = memberB = true;
    } else if (acc == ACC_PROTECTED) {
      boolean sub = subclassOf(r, d.name, u);
      x.path = samePkg ? "protected, the same package" : sub ? "protected, a subclass in another package" : "protected, another package";
      memberJvms = memberA = samePkg || sub;
      memberB = samePkg;
    } else if (acc == 0) {
      x.path = samePkg ? "package, the same package" : "package, another package";
      memberJvms = memberA = memberB = samePkg;
    } else {
      String hr = host(r, u);
      String hd = host(d, u);
      boolean mates = hr.equals(hd);
      x.hostKind = !mates ? "no nest" : hr.equals(r.name) ? "the reader" : hr.equals(d.name) ? "D" : "a third class";
      x.path = "private, another class (" + x.hostKind + ")";
      memberJvms = mates;
      memberA = mates && (hr.equals(r.name) || hr.equals(d.name));
      memberB = false;
    }
    x.jvms = classOk && memberJvms;
    boolean ownerD = x.ownerKind.equals("D");
    x.a = ownerD && classOk && memberA;
    x.aWide = (ownerD || x.ownerKind.equals("the reader")) && classOk && memberA;
    x.b = ownerD && classOk && memberB;
    x.b2 = ownerD && (same || (acc == ACC_PUBLIC && dPublic));
    return x;
  }

  static boolean lets(String opt, Read x) {
    return switch (opt) {
      case "A+" -> x.aWide;
      case "A" -> x.a;
      case "B" -> x.b;
      default -> x.b2;
    };
  }

  static List<Read> unitReads(String unit, Map<String, ClassNode> u, Map<String, Boolean> formMemo) {
    List<Read> out = new ArrayList<>();
    for (ClassNode r : u.values()) {
      for (MethodNode m : r.methods) {
        for (AbstractInsnNode i : m.instructions) {
          if (i.getOpcode() != GETSTATIC) {
            continue;
          }
          FieldInsnNode fi = (FieldInsnNode) i;
          ClassNode d = resolve(fi.owner, fi.name, fi.desc, u);
          if (d == null) {
            continue;
          }
          FieldNode f = Form.declared(d, fi.name, fi.desc);
          if (!Form.isConstantField(f)) {
            continue;
          }
          boolean inForm = formMemo.computeIfAbsent(unit + "!" + d.name, k -> Form.form(d, null).reasons.isEmpty());
          out.add(read(unit, r, fi, d, f, inForm, u));
        }
      }
    }
    return out;
  }

  // ---- --reads ------------------------------------------------------------------------------------------------------------

  static void reads(List<Path> paths) throws IOException {
    int[] skipped = new int[1];
    int[] counts = new int[2]; // units, class files
    Map<String, Boolean> formMemo = new HashMap<>();
    List<Read> all = new ArrayList<>();
    Map<String, Integer> priv = new TreeMap<>();
    units(paths, skipped, (unit, u) -> {
      counts[0]++;
      counts[1] += u.size();
      all.addAll(unitReads(unit, u, formMemo));
      privateReads(u, priv);
    });
    long dIn = formMemo.values().stream().filter(v -> v).count();
    System.out.println("units: " + counts[0] + "; class files: " + counts[1] + " (not parsed: " + skipped[0] + ")");
    System.out.println("getstatic of a constant field (static final, D2's types) of a class of its unit: " + all.size()
        + "; declaring classes read: " + formMemo.size() + ", of which in D2 and D3's form: " + dIn);
    for (boolean inForm : new boolean[] {true, false}) {
      List<Read> rs = all.stream().filter(x -> x.inForm == inForm).toList();
      System.out.println();
      System.out.println("== reads of a field of a class " + (inForm ? "IN" : "OUTSIDE") + " D2 and D3's form: " + rs.size());
      Map<String, Integer> byPath = new TreeMap<>();
      Map<String, Integer> byOwner = new TreeMap<>();
      for (Read x : rs) {
        byPath.merge(x.path + (x.jvms ? "" : " [the JVM refuses]"), 1, Integer::sum);
        byOwner.merge(x.ownerKind, 1, Integer::sum);
      }
      System.out.println("by path (JVMS 5.4.4): " + byPath);
      System.out.println("by the class the reference names: " + byOwner);
      long jvms = rs.stream().filter(x -> x.jvms).count();
      System.out.println("the JVMS lets in: " + jvms);
      for (String opt : List.of("A+", "A", "B", "B'")) {
        List<Read> lost = rs.stream().filter(x -> x.jvms && !lets(opt, x)).toList();
        Map<String, Integer> why = new TreeMap<>();
        Map<String, Integer> byUnit = new TreeMap<>();
        for (Read x : lost) {
          why.merge("owner " + x.ownerKind + ", " + x.path, 1, Integer::sum);
          byUnit.merge(Path.of(x.unit).getFileName().toString(), 1, Integer::sum);
        }
        System.out.println(opt + ": lets in " + (jvms - lost.size()) + ", refuses " + lost.size()
            + " that the JVMS lets in" + (lost.isEmpty() ? "" : ": " + why));
        if (!lost.isEmpty()) {
          System.out.println("   by unit (" + byUnit.size() + "): " + byUnit);
          if (inForm && !opt.equals("A")) {
            for (Read x : lost) {
              System.out.println("   " + Path.of(x.unit).getFileName() + " " + x.reader + " getstatic " + x.owner + "." + x.field
                  + " (declared in " + x.d + "): " + x.path);
            }
          }
        }
        boolean unsound = rs.stream().anyMatch(x -> !x.jvms && lets(opt, x));
        if (unsound) {
          System.out.println("   (!) " + opt + " lets in a read the JVMS refuses");
        }
      }
    }
    System.out.println();
    System.out.println("getstatic of a private field (any type) of another class of the unit, by nest host: " + priv);
  }

  /** The reviewer's count (round 5, F9's cost): a getstatic of a private field, of any type, of another class of the unit. */
  static void privateReads(Map<String, ClassNode> u, Map<String, Integer> priv) {
    for (ClassNode r : u.values()) {
      for (MethodNode m : r.methods) {
        for (AbstractInsnNode i : m.instructions) {
          if (i.getOpcode() != GETSTATIC) {
            continue;
          }
          FieldInsnNode fi = (FieldInsnNode) i;
          ClassNode d = resolve(fi.owner, fi.name, fi.desc, u);
          if (d == null || d.name.equals(r.name)) {
            continue;
          }
          FieldNode f = Form.declared(d, fi.name, fi.desc);
          if ((f.access & ACC_PRIVATE) == 0) {
            continue;
          }
          String hr = host(r, u);
          String hd = host(d, u);
          String kind = !hr.equals(hd) ? "no nest" : hr.equals(r.name) ? "the reader" : hr.equals(d.name) ? "D" : "a third class";
          priv.merge("host " + kind + (Form.d2Type(f.desc) ? ", D2's type" : ", another type"), 1, Integer::sum);
        }
      }
    }
  }

  // ---- --probes -----------------------------------------------------------------------------------------------------------

  static void probes(Path set) throws Exception {
    Class<?> p5 = Class.forName("review.Probe5");
    Map<String, Map<String, byte[]>> groups = new LinkedHashMap<>();
    java.lang.reflect.Field files = p5.getDeclaredField("FILES");
    files.setAccessible(true);
    java.lang.reflect.Method javac = p5.getDeclaredMethod("javac", String.class, String.class);
    javac.setAccessible(true);
    for (Object f : (List<?>) files.get(null)) {
      String name = (String) f;
      String text = Files.readString(set.resolve(name));
      @SuppressWarnings("unchecked")
      Map<String, byte[]> classes = name.endsWith(".asm") ? achates.fixture.Assembler.assemble(text)
          : (Map<String, byte[]>) javac.invoke(null, name, text);
      groups.put(name, classes);
    }
    for (String g : List.of("generated", "generated2", "generated3", "generated4", "generated5", "javac5")) {
      java.lang.reflect.Method m = p5.getDeclaredMethod(g);
      m.setAccessible(true);
      @SuppressWarnings("unchecked")
      Map<String, byte[]> classes = (Map<String, byte[]>) m.invoke(null);
      groups.put(g + "()", classes);
    }
    for (Map.Entry<String, Map<String, byte[]>> e : groups.entrySet()) {
      Map<String, ClassNode> u = new LinkedHashMap<>();
      e.getValue().forEach((n, b) -> {
        ClassNode c = Form.node(b);
        u.put(c.name, c);
      });
      Map<String, Boolean> memo = new HashMap<>();
      for (Read x : unitReads(e.getKey(), u, memo)) {
        System.out.println(e.getKey() + " " + x.reader + " getstatic " + x.owner + "." + escape(x.field) + ": " + x.path
            + (x.ownerKind.equals("D") ? "" : "; the reference names " + x.ownerKind + ", F is declared in " + x.d)
            + (x.inForm ? "" : " (D outside D2 and D3's form)") + "; jvms " + yes(x.jvms) + ", A+ " + yes(x.aWide) + ", A "
            + yes(x.a) + ", B "
            + yes(x.b) + ", B' " + yes(x.b2));
      }
    }
  }

  static String escape(String s) {
    StringBuilder b = new StringBuilder();
    s.chars().forEach(c -> b.append(c < 0x20 || c == 0x7F || (c >= 0xD800 && c <= 0xDFFF)
        ? String.format("\\u%04x", c) : String.valueOf((char) c)));
    return b.toString();
  }

  static String yes(boolean b) {
    return b ? "in" : "refused";
  }
}
