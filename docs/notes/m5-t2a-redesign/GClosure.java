// The redesigned E3 of plan/M5-tasks.md ("Task 2: the design", decision "M5-T2a redesign"), read over the pinned JDK's own
// class files (jrt:/) for the 35 rows of E1. A measurement for the architect's redesign, not the gate's check (M5-T2d's
// program is that). For each row: the class and method flags (P1), the closure by G's two edges (an invokestatic, resolved
// as JVMS 5.4.3.3 does; the array clone), and every method of it with its verdict: in G, a named native, or the first
// instruction outside G (the method is not followed past it); a handler or ACC_SYNCHRONIZED puts a method outside G. With
// --listing <file> (M5-T2d's listing at 07298a28) it also checks that each closure's methods are among the listing's methods
// of that root. --calls <dir> lists the calls of a row in the class files under <dir>; --ids <file> runs G over other JDK
// methods (docs/notes/m5-t2a-redesign.md, section 1).
//
// Usage: java -cp asm.jar:asm-tree.jar:asm-util.jar docs/notes/m5-t2a-redesign/GClosure.java [--listing <file> | --calls <dir> | --ids <file>]
import java.io.IOException;
import java.net.URI;
import java.nio.file.*;
import java.util.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

public class GClosure {
  static final FileSystem JRT = FileSystems.getFileSystem(URI.create("jrt:/"));
  static final Map<String, ClassNode> CACHE = new HashMap<>();
  static final String ARRAYCOPY = "java/lang/System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";
  static final String LEAVES = "ZBCSIJ";

  static final String[] ROWS = {
    ARRAYCOPY,
    "java/lang/Math#abs(I)I", "java/lang/Math#abs(J)J", "java/lang/Math#min(II)I", "java/lang/Math#min(JJ)J",
    "java/lang/Math#max(II)I", "java/lang/Math#max(JJ)J",
    "java/lang/Integer#numberOfLeadingZeros(I)I", "java/lang/Integer#numberOfTrailingZeros(I)I",
    "java/lang/Integer#bitCount(I)I", "java/lang/Integer#rotateLeft(II)I", "java/lang/Integer#rotateRight(II)I",
    "java/lang/Long#numberOfLeadingZeros(J)I", "java/lang/Long#numberOfTrailingZeros(J)I",
    "java/lang/Long#bitCount(J)I", "java/lang/Long#rotateLeft(JI)J", "java/lang/Long#rotateRight(JI)J",
  };

  static List<String> rows() {
    List<String> r = new ArrayList<>(Arrays.asList(ROWS));
    for (char t : "IJBSCZ".toCharArray()) {
      r.add("java/util/Arrays#fill([" + t + t + ")V");
      r.add("java/util/Arrays#fill([" + t + "II" + t + ")V");
      r.add("java/util/Arrays#copyOf([" + t + "I)[" + t);
    }
    return r;
  }

  static ClassNode cls(String name) throws IOException {
    if (CACHE.containsKey(name)) return CACHE.get(name);
    int slash = name.lastIndexOf('/');
    String pkg = name.substring(0, slash).replace('/', '.');
    Path link = JRT.getPath("/packages", pkg);
    ClassNode cn = null;
    if (Files.isDirectory(link)) {
      try (DirectoryStream<Path> mods = Files.newDirectoryStream(link)) {
        for (Path m : mods) {
          Path f = JRT.getPath("/modules", m.getFileName().toString(), name + ".class");
          if (Files.exists(f)) {
            cn = new ClassNode();
            new ClassReader(Files.readAllBytes(f)).accept(cn, 0);
          }
        }
      }
    }
    CACHE.put(name, cn);
    return cn;
  }

  static MethodNode declared(ClassNode c, String name, String desc) {
    for (MethodNode m : c.methods) if (m.name.equals(name) && m.desc.equals(desc)) return m;
    return null;
  }

  // JVMS 5.4.3.3 for a Methodref: the class, then its superclasses (step 2). Step 3 finds no static method.
  static String[] resolve(String owner, String name, String desc) throws IOException {
    for (String c = owner; c != null; ) {
      ClassNode cn = cls(c);
      if (cn == null) return null;
      MethodNode m = declared(cn, name, desc);
      if (m != null) return new String[] {c, name, desc};
      c = cn.superName;
    }
    return null;
  }

  static boolean primArray(String t, boolean anyDims) {
    if (!t.startsWith("[")) return false;
    String leaf = t.replaceFirst("^\\[+", "");
    if (!anyDims && t.length() != 2) return false;
    return leaf.length() == 1 && LEAVES.contains(leaf);
  }

  // G: the instructions whose outcome is a function of their operands and of the primitive arrays they reach, with no
  // allocation but a primitive array, no throw but the JVM's own, no state but the arguments, and no transfer but an
  // invokestatic or the array clone. Returns null when the instruction is in G, else a short description.
  static String outsideG(AbstractInsnNode in, String self) {
    int op = in.getOpcode();
    if (op < 0) return null; // labels, lines, frames
    switch (op) {
      case Opcodes.ICONST_M1: case Opcodes.ICONST_0: case Opcodes.ICONST_1: case Opcodes.ICONST_2: case Opcodes.ICONST_3:
      case Opcodes.ICONST_4: case Opcodes.ICONST_5: case Opcodes.LCONST_0: case Opcodes.LCONST_1:
      case Opcodes.BIPUSH: case Opcodes.SIPUSH: case Opcodes.ACONST_NULL:
      case Opcodes.ILOAD: case Opcodes.LLOAD: case Opcodes.ALOAD: case Opcodes.ISTORE: case Opcodes.LSTORE:
      case Opcodes.ASTORE: case Opcodes.IINC:
      case Opcodes.POP: case Opcodes.POP2: case Opcodes.DUP: case Opcodes.DUP_X1: case Opcodes.DUP_X2: case Opcodes.DUP2:
      case Opcodes.DUP2_X1: case Opcodes.DUP2_X2: case Opcodes.SWAP:
      case Opcodes.IADD: case Opcodes.LADD: case Opcodes.ISUB: case Opcodes.LSUB: case Opcodes.IMUL: case Opcodes.LMUL:
      case Opcodes.IDIV: case Opcodes.LDIV: case Opcodes.IREM: case Opcodes.LREM: case Opcodes.INEG: case Opcodes.LNEG:
      case Opcodes.ISHL: case Opcodes.LSHL: case Opcodes.ISHR: case Opcodes.LSHR: case Opcodes.IUSHR: case Opcodes.LUSHR:
      case Opcodes.IAND: case Opcodes.LAND: case Opcodes.IOR: case Opcodes.LOR: case Opcodes.IXOR: case Opcodes.LXOR:
      case Opcodes.LCMP: case Opcodes.I2L: case Opcodes.L2I: case Opcodes.I2B: case Opcodes.I2C: case Opcodes.I2S:
      case Opcodes.IFEQ: case Opcodes.IFNE: case Opcodes.IFLT: case Opcodes.IFGE: case Opcodes.IFGT: case Opcodes.IFLE:
      case Opcodes.IF_ICMPEQ: case Opcodes.IF_ICMPNE: case Opcodes.IF_ICMPLT: case Opcodes.IF_ICMPGE:
      case Opcodes.IF_ICMPGT: case Opcodes.IF_ICMPLE: case Opcodes.IFNULL: case Opcodes.IFNONNULL: case Opcodes.GOTO:
      case Opcodes.TABLESWITCH: case Opcodes.LOOKUPSWITCH:
      case Opcodes.IALOAD: case Opcodes.LALOAD: case Opcodes.BALOAD: case Opcodes.CALOAD: case Opcodes.SALOAD:
      case Opcodes.IASTORE: case Opcodes.LASTORE: case Opcodes.BASTORE: case Opcodes.CASTORE: case Opcodes.SASTORE:
      case Opcodes.ARRAYLENGTH:
      case Opcodes.IRETURN: case Opcodes.LRETURN: case Opcodes.ARETURN: case Opcodes.RETURN:
        return null;
      case Opcodes.LDC: {
        Object c = ((LdcInsnNode) in).cst;
        return (c instanceof Integer || c instanceof Long) ? null : "ldc " + c.getClass().getSimpleName() + " " + c;
      }
      case Opcodes.NEWARRAY: {
        int t = ((IntInsnNode) in).operand;
        return (t == Opcodes.T_BOOLEAN || t == Opcodes.T_CHAR || t == Opcodes.T_BYTE || t == Opcodes.T_SHORT
            || t == Opcodes.T_INT || t == Opcodes.T_LONG) ? null : "newarray " + t;
      }
      case Opcodes.CHECKCAST: {
        String t = ((TypeInsnNode) in).desc;
        return primArray(t, true) ? null : "checkcast " + t;
      }
      case Opcodes.INVOKESTATIC: {
        MethodInsnNode mi = (MethodInsnNode) in;
        return mi.itf ? "invokestatic InterfaceMethodref " + mi.owner + "." + mi.name + mi.desc : null;
      }
      case Opcodes.INVOKEVIRTUAL: {
        MethodInsnNode mi = (MethodInsnNode) in;
        if (primArray(mi.owner, true) && mi.name.equals("clone") && mi.desc.equals("()Ljava/lang/Object;")) return null;
        return "invokevirtual " + mi.owner + "." + mi.name + mi.desc;
      }
      default:
        return Printer(in);
    }
  }

  static String Printer(AbstractInsnNode in) {
    String s = org.objectweb.asm.util.Printer.OPCODES[in.getOpcode()].toLowerCase(Locale.ROOT);
    if (in instanceof FieldInsnNode f) s += " " + f.owner + "." + f.name + ":" + f.desc;
    if (in instanceof MethodInsnNode m) s += " " + m.owner + "." + m.name + m.desc;
    if (in instanceof TypeInsnNode t) s += " " + t.desc;
    if (in instanceof InvokeDynamicInsnNode d) s += " " + d.name + d.desc;
    return s;
  }

  record Verdict(List<String> lines, Set<String> methods, boolean admitted, Set<String> inits) {}

  static Verdict closure(String row) throws IOException {
    List<String> out = new ArrayList<>();
    Set<String> seen = new TreeSet<>();
    Set<String> inits = new TreeSet<>();
    boolean ok = true;
    Deque<String> work = new ArrayDeque<>(List.of(row));
    String owner0 = row.substring(0, row.indexOf('#'));
    inits.add(owner0);
    while (!work.isEmpty()) {
      String id = work.poll();
      if (!seen.add(id)) continue;
      int h = id.indexOf('#'), p = id.indexOf('(');
      String owner = id.substring(0, h), name = id.substring(h + 1, p), desc = id.substring(p);
      ClassNode cn = cls(owner);
      MethodNode m = declared(cn, name, desc);
      if ((m.access & Opcodes.ACC_NATIVE) != 0) {
        if (id.equals(ARRAYCOPY)) out.add("  native (named) " + id);
        else { out.add("  native (not named) " + id); ok = false; }
        continue;
      }
      if ((m.access & Opcodes.ACC_ABSTRACT) != 0) { out.add("  abstract " + id); ok = false; continue; }
      if (!m.tryCatchBlocks.isEmpty()) { out.add("  outside G: " + id + " has an exception handler"); ok = false; continue; }
      if ((m.access & Opcodes.ACC_SYNCHRONIZED) != 0) { out.add("  outside G: " + id + " is synchronized"); ok = false; continue; }
      String first = null;
      int idx = 0, at = -1;
      List<String> edges = new ArrayList<>();
      for (AbstractInsnNode in = m.instructions.getFirst(); in != null; in = in.getNext()) {
        if (in.getOpcode() >= 0) idx++;
        String w = outsideG(in, owner);
        if (w != null) { first = w; at = idx; break; }
        if (in.getOpcode() == Opcodes.INVOKESTATIC) {
          MethodInsnNode mi = (MethodInsnNode) in;
          String[] r = resolve(mi.owner, mi.name, mi.desc);
          if (r == null) { first = "invokestatic unresolved " + mi.owner + "." + mi.name + mi.desc; at = idx; break; }
          MethodNode t = declared(cls(r[0]), r[1], r[2]);
          if ((t.access & Opcodes.ACC_STATIC) == 0) { first = "invokestatic of an instance method " + r[0]; at = idx; break; }
          boolean samePkg = r[0].substring(0, r[0].lastIndexOf('/')).equals(owner.substring(0, owner.lastIndexOf('/')));
          boolean access = (t.access & Opcodes.ACC_PUBLIC) != 0
              || ((t.access & Opcodes.ACC_PRIVATE) == 0 && samePkg)
              || ((t.access & Opcodes.ACC_PRIVATE) != 0 && r[0].equals(owner));
          if (!access) { first = "invokestatic not accessible " + r[0] + "." + r[1] + r[2]; at = idx; break; }
          edges.add(r[0] + "#" + r[1] + r[2]);
          inits.add(mi.owner);
        }
        if (in.getOpcode() == Opcodes.INVOKEVIRTUAL) edges.add("<array clone>");
      }
      if (first != null) { out.add("  outside G: " + id + " at instruction " + at + ": " + first); ok = false; continue; }
      out.add("  in G: " + id + (edges.isEmpty() ? "" : " -> " + new TreeSet<>(edges)));
      for (String e : edges) if (!e.equals("<array clone>")) work.add(e);
      if (edges.contains("<array clone>")) out.add("  array clone (named) java/lang/Object#clone()Ljava/lang/Object; on " + arrayOwners(m));
    }
    return new Verdict(out, seen, ok, inits);
  }

  static Set<String> arrayOwners(MethodNode m) {
    Set<String> o = new TreeSet<>();
    for (AbstractInsnNode in = m.instructions.getFirst(); in != null; in = in.getNext())
      if (in.getOpcode() == Opcodes.INVOKEVIRTUAL) o.add(((MethodInsnNode) in).owner);
    return o;
  }

  // --calls <dir>: every invoke instruction in the class files under <dir> whose owner, name and descriptor are a row of E1,
  // with its kind, the reference's kind (Methodref or InterfaceMethodref) and the row's narrow parameters.
  static void calls(Path dir) throws IOException {
    Set<String> rows = new HashSet<>(rows());
    Map<String, Integer> count = new TreeMap<>();
    List<Path> files;
    try (var s = Files.walk(dir)) { files = s.filter(f -> f.toString().endsWith(".class")).sorted().toList(); }
    for (Path f : files) {
      ClassNode cn = new ClassNode();
      new ClassReader(Files.readAllBytes(f)).accept(cn, 0);
      for (MethodNode m : cn.methods)
        for (AbstractInsnNode in = m.instructions.getFirst(); in != null; in = in.getNext())
          if (in instanceof MethodInsnNode mi && rows.contains(mi.owner + "#" + mi.name + mi.desc)) {
            String row = mi.owner + "#" + mi.name + mi.desc;
            String narrow = mi.desc.substring(1, mi.desc.indexOf(')')).replaceAll("\\[.", "").replaceAll("[^ZBSC]", "");
            System.out.println("call " + dir.relativize(f) + " " + cn.name + "#" + m.name + m.desc + " -> " + row
                + " " + org.objectweb.asm.util.Printer.OPCODES[mi.getOpcode()].toLowerCase(Locale.ROOT)
                + (mi.itf ? " InterfaceMethodref" : " Methodref") + (narrow.isEmpty() ? "" : " narrow-params=" + narrow));
            count.merge(row + (mi.itf ? " (InterfaceMethodref)" : ""), 1, Integer::sum);
          }
    }
    count.forEach((k, v) -> System.out.println("calls " + v + " " + k));
  }

  // --ids <file>: G over other JDK methods (one id per line, in the IR's form, class names with dots), to measure what G alone
  // would admit beside E1. A method that is not static is outside the form at once: a row is a static method, and G has no
  // dispatch.
  static void ids(Path file) throws IOException {
    for (String l : Files.readAllLines(file)) {
      String id = l.trim().replaceFirst("^[0-9]+ ", "");
      if (id.isEmpty()) continue;
      int h = id.indexOf('#'), p = id.indexOf('(');
      String owner = id.substring(0, h).replace('.', '/'), name = id.substring(h + 1, p), desc = id.substring(p);
      ClassNode cn = cls(owner);
      MethodNode m = cn == null ? null : declared(cn, name, desc);
      String verdict;
      if (m == null) verdict = "not declared in its class";
      else if ((m.access & Opcodes.ACC_STATIC) == 0) verdict = "outside: not static";
      else {
        Verdict v = closure(owner + "#" + name + desc);
        verdict = v.admitted ? "G admits (" + v.methods.size() + " methods)"
            : "outside: " + v.lines.stream().filter(x -> !x.startsWith("  in G")).findFirst().orElse("?").trim();
      }
      System.out.println("ids " + l.trim() + " : " + verdict);
    }
  }

  public static void main(String[] a) throws Exception {
    if (a.length == 2 && a[0].equals("--calls")) { calls(Path.of(a[1])); return; }
    if (a.length == 2 && a[0].equals("--ids")) { ids(Path.of(a[1])); return; }
    Map<String, Set<String>> listing = null;
    Map<Integer, String> rootOf = new HashMap<>();
    if (a.length == 2 && a[0].equals("--listing")) {
      listing = new HashMap<>();
      List<String> lines = Files.readAllLines(Path.of(a[1]));
      for (String l : lines) if (l.startsWith("root ")) {
        String[] f = l.split(" ");
        rootOf.put(Integer.parseInt(f[1]), f[2]);
        listing.put(f[2], new HashSet<>());
      }
      for (String l : lines) if (l.startsWith("method ") || l.startsWith("native ")) {
        String[] f = l.split(" ");
        long mask = Long.parseUnsignedLong(f[1], 16);
        for (int b = 0; b < 64; b++) if ((mask >>> b & 1) != 0 && rootOf.containsKey(b)) listing.get(rootOf.get(b)).add(f[2]);
      }
    }
    int admitted = 0;
    List<String> blocked = new ArrayList<>();
    System.out.println("image " + System.getProperty("java.runtime.version") + " " + System.getProperty("java.vendor"));
    for (String row : rows()) {
      int h = row.indexOf('#'), p = row.indexOf('(');
      ClassNode cn = cls(row.substring(0, h));
      MethodNode m = declared(cn, row.substring(h + 1, p), row.substring(p));
      String flags = "class " + ((cn.access & Opcodes.ACC_PUBLIC) != 0 ? "public " : "") + ((cn.access & Opcodes.ACC_FINAL) != 0 ? "final" : "not-final")
          + ", super " + cn.superName + "; method " + ((m.access & Opcodes.ACC_PUBLIC) != 0 ? "public " : "") + ((m.access & Opcodes.ACC_STATIC) != 0 ? "static" : "instance");
      Verdict v = closure(row);
      System.out.println("== " + row + ": " + (v.admitted ? "ADMITTED" : "BLOCKED") + " (" + flags + ")");
      v.lines.forEach(System.out::println);
      System.out.println("  closure " + v.methods.size() + " methods; would initialize " + v.inits);
      if (listing != null) {
        Set<String> miss = new TreeSet<>(v.methods);
        miss.removeAll(listing.get(row));
        System.out.println("  listing 07298a28 has every closure method: " + miss.isEmpty() + (miss.isEmpty() ? "" : " missing " + miss));
      }
      if (v.admitted) admitted++; else blocked.add(row);
    }
    System.out.println("== summary: " + admitted + " admitted, " + blocked.size() + " blocked " + blocked);
  }
}
