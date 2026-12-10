import java.nio.file.*;
import java.util.*;
import org.objectweb.asm.*;

/**
 * Probe (M6-T2a redesign r2, docs/notes/m6-t2a-r2.md, section 3): every instruction of each method that names a class outside the
 * compiled unit (invoke*, field instructions, new, checkcast, instanceof, anewarray, multianewarray, ldc of a class, invokedynamic),
 * other than java/lang/Object.<init>; then, for the functions named `<position>_<kind>_<width>` (ranges.py), the boundary as a table:
 * "in" when every such instruction is an invokestatic of KU1's fourteen, else the first reference outside them.
 * Usage: java -cp <asm jar> Calls2.java <class dir>
 */
public class Calls2 {
  static final Set<String> FOURTEEN = Set.of(
      "java/lang/Integer.divideUnsigned(II)I", "java/lang/Integer.remainderUnsigned(II)I", "java/lang/Integer.compareUnsigned(II)I", "java/lang/Integer.toUnsignedLong(I)J",
      "java/lang/Long.divideUnsigned(JJ)J", "java/lang/Long.remainderUnsigned(JJ)J", "java/lang/Long.compareUnsigned(JJ)I",
      "kotlin/UInt.constructor-impl(I)I", "kotlin/ULong.constructor-impl(J)J", "kotlin/UByte.constructor-impl(B)B", "kotlin/UShort.constructor-impl(S)S",
      "kotlin/jvm/internal/Intrinsics.compare(II)I", "kotlin/UnsignedKt.uintCompare(II)I", "kotlin/UnsignedKt.ulongCompare(JJ)I");

  public static void main(String[] a) throws Exception {
    Path dir = Path.of(a[0]);
    List<Path> files;
    try (var s = Files.walk(dir)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
    Set<String> unit = new HashSet<>();
    for (Path f : files) unit.add(new ClassReader(Files.readAllBytes(f)).getClassName());
    Map<String, List<String>> refs = new TreeMap<>();
    for (Path f : files) {
      ClassReader r = new ClassReader(Files.readAllBytes(f));
      r.accept(new ClassVisitor(Opcodes.ASM9) {
        @Override public MethodVisitor visitMethod(int acc, String name, String desc, String sig, String[] ex) {
          String m = name.contains("-") ? name.substring(0, name.indexOf('-')) : name;
          List<String> out = refs.computeIfAbsent(m, k -> new ArrayList<>());
          return new MethodVisitor(Opcodes.ASM9) {
            void add(String s, String owner) { if (!unit.contains(owner) && !out.contains(s)) out.add(s); }
            @Override public void visitMethodInsn(int op, String o, String n, String d, boolean itf) {
              if (o.equals("java/lang/Object") && n.equals("<init>")) return;
              add(op(op) + " " + o + "." + n + d, o.startsWith("[") ? "" : o);
            }
            @Override public void visitFieldInsn(int op, String o, String n, String d) { add(op(op) + " " + o + "." + n, o); }
            @Override public void visitTypeInsn(int op, String t) { add(op(op) + " " + t, t.startsWith("[") ? t.replaceAll("^\\[+L?|;$", "") : t); }
            @Override public void visitMultiANewArrayInsn(String d, int dims) { add("multianewarray " + d, d); }
            @Override public void visitLdcInsn(Object v) { if (v instanceof Type t && t.getSort() == Type.OBJECT) add("ldc " + t.getInternalName(), t.getInternalName()); }
            @Override public void visitInvokeDynamicInsn(String n, String d, Handle bsm, Object... args) { add("invokedynamic " + bsm.getOwner() + "." + bsm.getName(), ""); }
          };
        }
      }, 0);
    }
    System.out.println("-- every function: its references outside the unit (the fourteen marked *)");
    refs.forEach((m, l) -> { if (!m.startsWith("<")) System.out.println("fn " + m + ": " + (l.isEmpty() ? "none" : String.join(", ", l.stream().map(s -> in14(s) ? s + "*" : s).toList()))); });
    System.out.println("-- the boundary: position x kind x width ('in': every reference is an invokestatic of the fourteen)");
    Map<String, Map<String, String>> table = new TreeMap<>();
    List<String> cols = new ArrayList<>();
    for (var e : refs.entrySet()) {
      String[] p = e.getKey().split("_");
      if (p.length != 3) continue;
      String col = p[1] + "_" + p[2];
      if (!cols.contains(col)) cols.add(col);
      Optional<String> out = e.getValue().stream().filter(s -> !in14(s)).findFirst();
      table.computeIfAbsent(p[0], k -> new TreeMap<>()).put(col, out.isEmpty() ? "in" : "OUT");
    }
    Collections.sort(cols);
    System.out.println(String.format("%-11s", "position") + String.join(" ", cols.stream().map(c -> String.format("%-6s", c)).toList()));
    table.forEach((pos, row) -> System.out.println(String.format("%-11s", pos) + String.join(" ", cols.stream().map(c -> String.format("%-6s", row.getOrDefault(c, ""))).toList())));
    System.out.println("-- the references outside the fourteen, by position, with the functions that write them");
    Map<String, Map<String, Set<String>>> byPos = new TreeMap<>();
    for (var e : refs.entrySet()) {
      String pos = e.getKey().split("_")[0];
      for (String s : e.getValue()) if (!in14(s)) byPos.computeIfAbsent(pos, k -> new TreeMap<>()).computeIfAbsent(s, k -> new TreeSet<>()).add(e.getKey());
    }
    byPos.forEach((pos, m) -> m.forEach((s, fs) -> System.out.println("out " + pos + ": " + s + " <- " + fs.size() + " (" + String.join(" ", fs.stream().limit(4).toList()) + (fs.size() > 4 ? " ..." : "") + ")")));
  }

  static boolean in14(String s) { return s.startsWith("invokestatic ") && FOURTEEN.contains(s.substring(13)); }

  static String op(int op) {
    return switch (op) {
      case Opcodes.INVOKESTATIC -> "invokestatic"; case Opcodes.INVOKEVIRTUAL -> "invokevirtual"; case Opcodes.INVOKESPECIAL -> "invokespecial";
      case Opcodes.INVOKEINTERFACE -> "invokeinterface"; case Opcodes.GETSTATIC -> "getstatic"; case Opcodes.PUTSTATIC -> "putstatic";
      case Opcodes.GETFIELD -> "getfield"; case Opcodes.PUTFIELD -> "putfield"; case Opcodes.NEW -> "new"; case Opcodes.CHECKCAST -> "checkcast";
      case Opcodes.INSTANCEOF -> "instanceof"; case Opcodes.ANEWARRAY -> "anewarray"; default -> "op" + op;
    };
  }
}
