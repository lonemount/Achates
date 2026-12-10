// P48 (architect, 2026-10-12; decision "M5-mutdeep-f2, round 17's form", item 2): K (c)'s shape half, what F36 needs. For every target's
// owner (achates/conformance/Harness, achates/diff/Diff, achates/cli/EvidenceJudge) the class's access flags, superclass and interfaces,
// and for every target the method's access flags, compared between main's install (A) and the branch's (B): a difference is red. And the
// condition the listing's claim rests on, read from B's class files: each owner is ACC_FINAL, not an interface, its superclass
// java/lang/Object with no superinterface, and holds exactly one method of the target's name (else a stop). For every bracketing method of
// the self-test's declaration (a file: lines "class <binary name> <access hex> <superclass> <interfaces, comma-separated, or ->" and
// "method <owner>.<name><desc> <access hex>"), B's class file must say the same (else a stop), and the method must exist exactly once,
// neither bridge nor synthetic.
//   java --class-path '<install>/lib/asm-9.10.1.jar' docs/notes/m5-mutdeep-f2-r17/Shape17.java <A lib> <B lib> <declaration file>
// Exit 0 when A and B agree and every condition holds; 1 with each difference; 2 on a stop.
import java.io.InputStream;
import java.nio.file.*;
import java.util.*;
import java.util.stream.Stream;
import java.util.zip.*;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

public class Shape17 {
  static final String[][] TARGETS = {{"achates/conformance/Harness", "runOperation"}, {"achates/conformance/Harness", "runVectors"},
      {"achates/diff/Diff", "run"}, {"achates/cli/EvidenceJudge", "run"}};
  static final List<String> stops = new ArrayList<>();

  record Shape(int access, String superName, List<String> interfaces, Map<String, List<Integer>> methods) {
    String header() { return String.format("access 0x%04x, extends %s, implements %s", access, superName, interfaces); }
  }

  /** The bytes of <name>.class in exactly one jar of lib. */
  static byte[] bytes(Path lib, String name) throws Exception {
    List<byte[]> found = new ArrayList<>();
    List<String> jars = new ArrayList<>();
    try (Stream<Path> s = Files.list(lib)) {
      for (Path j : s.filter(p -> p.getFileName().toString().endsWith(".jar")).sorted().toList()) {
        try (ZipFile z = new ZipFile(j.toFile())) {
          ZipEntry e = z.getEntry(name + ".class");
          if (e == null) continue;
          try (InputStream in = z.getInputStream(e)) { found.add(in.readAllBytes()); }
          jars.add(j.getFileName().toString());
        }
      }
    }
    if (found.size() != 1) { stops.add(name + " is held by " + found.size() + " jars of " + lib + " " + jars); return null; }
    return found.get(0);
  }

  static Shape shape(byte[] b) {
    Map<String, List<Integer>> methods = new TreeMap<>();
    int[] access = new int[1];
    String[] sup = new String[1];
    List<String> ifs = new ArrayList<>();
    new ClassReader(b).accept(new ClassVisitor(Opcodes.ASM9) {
      @Override public void visit(int version, int acc, String name, String sig, String superName, String[] interfaces) {
        access[0] = acc; sup[0] = superName; if (interfaces != null) ifs.addAll(Arrays.asList(interfaces));
      }
      @Override public MethodVisitor visitMethod(int acc, String name, String desc, String sig, String[] ex) {
        methods.computeIfAbsent(name + desc, k -> new ArrayList<>()).add(acc);
        return null;
      }
    }, ClassReader.SKIP_CODE | ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
    return new Shape(access[0], sup[0], ifs, methods);
  }

  public static void main(String[] args) throws Exception {
    Path a = Path.of(args[0]), b = Path.of(args[1]);
    int d = 0;
    Set<String> owners = new TreeSet<>();
    for (String[] t : TARGETS) owners.add(t[0]);
    Map<String, Shape> sa = new TreeMap<>(), sb = new TreeMap<>();
    for (String o : owners) {
      byte[] ba = bytes(a, o), bb = bytes(b, o);
      if (ba == null || bb == null) continue;
      sa.put(o, shape(ba)); sb.put(o, shape(bb));
    }
    for (String o : owners) {
      Shape x = sa.get(o), y = sb.get(o);
      if (x == null || y == null) continue;
      boolean same = x.access == y.access && Objects.equals(x.superName, y.superName) && x.interfaces.equals(y.interfaces);
      System.out.println((same ? "same " : "DIFF ") + o + ": A " + x.header() + (same ? "" : " | B " + y.header()));
      if (!same) d++;
      if ((y.access & Opcodes.ACC_FINAL) == 0 || (y.access & (Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT)) != 0)
        stops.add(o + " is not a final class in B (access 0x" + Integer.toHexString(y.access) + ")");
      if (!"java/lang/Object".equals(y.superName) || !y.interfaces.isEmpty())
        stops.add(o + " extends " + y.superName + " and implements " + y.interfaces + " in B (java/lang/Object and nothing expected)");
    }
    for (String[] t : TARGETS) {
      Shape x = sa.get(t[0]), y = sb.get(t[0]);
      if (x == null || y == null) continue;
      List<String> ma = x.methods.keySet().stream().filter(k -> k.startsWith(t[1] + "(")).toList(), mb = y.methods.keySet().stream().filter(k -> k.startsWith(t[1] + "(")).toList();
      if (ma.size() != 1 || mb.size() != 1 || y.methods.get(mb.get(0)).size() != 1) { stops.add("the target " + t[0] + "." + t[1] + " has " + ma.size() + " methods of that name in A and " + mb.size() + " in B"); continue; }
      int fa = x.methods.get(ma.get(0)).get(0), fb = y.methods.get(mb.get(0)).get(0);
      boolean same = ma.get(0).equals(mb.get(0)) && fa == fb;
      System.out.println((same ? "same " : "DIFF ") + t[0] + "." + mb.get(0) + String.format(": A access 0x%04x", fa) + (same ? "" : String.format(" | B %s access 0x%04x", mb.get(0), fb)));
      if (!same) d++;
    }
    // the bracketing declaration against B's CLI jar
    Map<String, Shape> cli = new TreeMap<>();
    for (String ln : Files.readAllLines(Path.of(args[2]))) {
      String[] w = ln.trim().split("\\s+");
      if (w.length == 0 || w[0].isEmpty() || w[0].startsWith("#")) continue;
      if (w[0].equals("class") && w.length == 5) {
        byte[] bb = bytes(b, w[1]);
        if (bb == null) continue;
        Shape s = shape(bb); cli.put(w[1], s);
        int acc = Integer.decode(w[2]);
        List<String> ifs = w[4].equals("-") ? List.of() : Arrays.asList(w[4].split(","));
        if (s.access != acc || !s.superName.equals(w[3]) || !s.interfaces.equals(ifs))
          stops.add("the bracketing class " + w[1] + " is declared access 0x" + Integer.toHexString(acc) + ", extends " + w[3] + ", implements " + ifs + "; B's class file says " + s.header());
        else System.out.println("same " + w[1] + " as declared: " + s.header());
      } else if (w[0].equals("method") && w.length == 3) {
        int dot = w[1].lastIndexOf('.', w[1].indexOf('('));
        String owner = w[1].substring(0, dot), id = w[1].substring(dot + 1);
        Shape s = cli.get(owner);
        if (s == null) { byte[] bb = bytes(b, owner); if (bb == null) continue; s = shape(bb); cli.put(owner, s); }
        List<Integer> accs = s.methods.getOrDefault(id, List.of());
        int acc = Integer.decode(w[2]);
        if (accs.size() != 1) stops.add("the bracketing method " + w[1] + " is in B's class file " + accs.size() + " times");
        else if ((accs.get(0) & (Opcodes.ACC_BRIDGE | Opcodes.ACC_SYNTHETIC)) != 0) stops.add("the bracketing method " + w[1] + " is a bridge or synthetic method");
        else if (accs.get(0) != acc) stops.add("the bracketing method " + w[1] + " is declared access 0x" + Integer.toHexString(acc) + "; B's class file says 0x" + Integer.toHexString(accs.get(0)));
        else System.out.println("same " + w[1] + " as declared: access 0x" + Integer.toHexString(acc));
      } else {
        stops.add("a declaration line the check does not read: " + ln);
      }
    }
    if (!stops.isEmpty()) {
      for (String s : stops) System.out.println("STOP: " + s);
      System.exit(2);
    }
    System.out.println(d == 0 ? "K (c), the shapes: the same, every condition holds" : "K (c), the shapes: " + d + " differences");
    System.exit(d == 0 ? 0 : 1);
  }
}
