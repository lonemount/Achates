// The architect's census for decision "M6-plan" (docs/notes/m6-plan.md, section 3). A probe, not a tool: it reads the class
// files that `bin/achates fixtures build --no-cache --out <dir>` wrote, one subdirectory per compiler, with ASM 9.10.1 (the
// pinned jars of the install), and prints counts. It reads no product code and decides nothing.
//
//   java -cp <install>/lib/asm-9.10.1.jar:<install>/lib/asm-tree-9.10.1.jar docs/notes/m6-plan/Census.java <out-dir>
import java.nio.file.*;
import java.util.*;
import java.util.stream.*;
import org.objectweb.asm.*;
import org.objectweb.asm.tree.*;

public class Census {
  // D3 of plan/M5-tasks.md ("Task 1: the design"), the opcodes of the closed grammar, as M5-plan wrote it (no call, no new).
  static final Set<Integer> D3 = new HashSet<>();
  static {
    int[] ops = {Opcodes.ICONST_M1, Opcodes.ICONST_0, Opcodes.ICONST_1, Opcodes.ICONST_2, Opcodes.ICONST_3, Opcodes.ICONST_4,
        Opcodes.ICONST_5, Opcodes.LCONST_0, Opcodes.LCONST_1, Opcodes.BIPUSH, Opcodes.SIPUSH, Opcodes.LDC, Opcodes.ILOAD,
        Opcodes.LLOAD, Opcodes.ALOAD, Opcodes.ISTORE, Opcodes.LSTORE, Opcodes.ASTORE, Opcodes.IINC, Opcodes.POP, Opcodes.POP2,
        Opcodes.DUP, Opcodes.DUP_X1, Opcodes.DUP_X2, Opcodes.DUP2, Opcodes.DUP2_X1, Opcodes.DUP2_X2, Opcodes.SWAP,
        Opcodes.IADD, Opcodes.LADD, Opcodes.ISUB, Opcodes.LSUB, Opcodes.IMUL, Opcodes.LMUL, Opcodes.IDIV, Opcodes.LDIV,
        Opcodes.IREM, Opcodes.LREM, Opcodes.INEG, Opcodes.LNEG, Opcodes.ISHL, Opcodes.LSHL, Opcodes.ISHR, Opcodes.LSHR,
        Opcodes.IUSHR, Opcodes.LUSHR, Opcodes.IAND, Opcodes.LAND, Opcodes.IOR, Opcodes.LOR, Opcodes.IXOR, Opcodes.LXOR,
        Opcodes.LCMP, Opcodes.I2L, Opcodes.L2I, Opcodes.I2B, Opcodes.I2C, Opcodes.I2S, Opcodes.IFEQ, Opcodes.IFNE, Opcodes.IFLT,
        Opcodes.IFGE, Opcodes.IFGT, Opcodes.IFLE, Opcodes.IF_ICMPEQ, Opcodes.IF_ICMPNE, Opcodes.IF_ICMPLT, Opcodes.IF_ICMPGE,
        Opcodes.IF_ICMPGT, Opcodes.IF_ICMPLE, Opcodes.GOTO, Opcodes.TABLESWITCH, Opcodes.LOOKUPSWITCH, Opcodes.IALOAD,
        Opcodes.LALOAD, Opcodes.BALOAD, Opcodes.CALOAD, Opcodes.SALOAD, Opcodes.AALOAD, Opcodes.IASTORE, Opcodes.LASTORE,
        Opcodes.BASTORE, Opcodes.CASTORE, Opcodes.SASTORE, Opcodes.AASTORE, Opcodes.ARRAYLENGTH, Opcodes.NEWARRAY,
        Opcodes.ANEWARRAY, Opcodes.MULTIANEWARRAY, Opcodes.GETSTATIC, Opcodes.PUTSTATIC, Opcodes.RETURN};
    for (int op : ops) D3.add(op);
  }

  static final Map<String, Integer> counts = new TreeMap<>();
  static final Map<String, List<String>> examples = new TreeMap<>();

  static void count(String key, String example) {
    counts.merge(key, 1, Integer::sum);
    List<String> l = examples.computeIfAbsent(key, k -> new ArrayList<>());
    if (example != null && l.size() < 6) l.add(example);
  }

  public static void main(String[] args) throws Exception {
    Path root = Path.of(args[0]);
    try (Stream<Path> comps = Files.list(root)) {
      for (Path comp : comps.sorted().toList()) {
        String c = comp.getFileName().toString();
        List<Path> files;
        try (Stream<Path> s = Files.walk(comp)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
        for (Path f : files) {
          ClassNode cn = new ClassNode();
          new ClassReader(Files.readAllBytes(f)).accept(cn, 0);
          String where = root.relativize(f).toString();
          if (cn.permittedSubclasses != null && !cn.permittedSubclasses.isEmpty()) count(c + " class with PermittedSubclasses", where);
          if (cn.name.endsWith("$Companion")) count(c + " class X$Companion", where);
          for (MethodNode m : cn.methods) method(c, cn, m, where);
        }
      }
    }
    counts.forEach((k, v) -> System.out.println(v + "\t" + k + "\t" + examples.getOrDefault(k, List.of())));
  }

  static void method(String c, ClassNode cn, MethodNode m, String where) {
    String id = where + "::" + m.name + m.desc;
    if (m.instructions == null || m.instructions.size() == 0) return;
    // (1) reference parameters (not `this`) whose slot no instruction loads or stores
    Type[] ps = Type.getArgumentTypes(m.desc);
    int slot = (m.access & Opcodes.ACC_STATIC) != 0 ? 0 : 1;
    Set<Integer> used = new HashSet<>();
    for (AbstractInsnNode in : m.instructions) {
      if (in instanceof VarInsnNode v) used.add(v.var);
      if (in instanceof IincInsnNode v) used.add(v.var);
    }
    for (Type p : ps) {
      if (p.getSort() == Type.OBJECT || p.getSort() == Type.ARRAY) {
        if (!used.contains(slot)) {
          boolean synth = (m.access & Opcodes.ACC_SYNTHETIC) != 0;
          String kind = m.name.endsWith("$default") ? "a $default method" : synth ? "another synthetic method" : "a method that is not synthetic";
          count(c + " never-loaded reference parameter " + p.getDescriptor() + " in " + kind, id);
        }
      }
      slot += p.getSize();
    }
    if (m.name.endsWith("$default")) count(c + " method named *$default", id);
    // (2) <clinit>: D3's opcodes, the companion's and an object's instance production, a call, a `new`
    if (m.name.equals("<clinit>")) {
      count(c + " <clinit>", id);
      boolean onlyD3 = true, companion = false, instance = false, other = false;
      for (AbstractInsnNode in : m.instructions) {
        int op = in.getOpcode();
        if (op < 0) continue;
        if (D3.contains(op)) continue;
        if (op == Opcodes.NEW && in instanceof TypeInsnNode t) {
          if (t.desc.equals(cn.name + "$Companion")) { companion = true; continue; }
          if (t.desc.equals(cn.name)) { instance = true; continue; }
        }
        if (op == Opcodes.INVOKESPECIAL && in instanceof MethodInsnNode mi && mi.name.equals("<init>")
            && (mi.owner.equals(cn.name + "$Companion") || mi.owner.equals(cn.name))) continue;
        if (op == Opcodes.ACONST_NULL) continue;  // the marker argument of the companion's constructor
        onlyD3 = false;
        other = true;
      }
      if (onlyD3 && !companion && !instance) count(c + " <clinit> with D3's opcodes only", id);
      if (onlyD3 && companion) count(c + " <clinit> with D3's opcodes and the companion's instance only", id);
      if (onlyD3 && instance) count(c + " <clinit> with D3's opcodes and its own class's instance only (an object)", id);
      if (other) count(c + " <clinit> with anything else (a call, another class's new, ...)", id);
    }
    // (3) calls into kotlin/ and the Intrinsics census; (4) instanceof, checkcast, invokedynamic
    for (AbstractInsnNode in : m.instructions) {
      if (in instanceof MethodInsnNode mi && mi.owner.startsWith("kotlin/")) {
        if (mi.owner.equals("kotlin/jvm/internal/Intrinsics")) count(c + " call Intrinsics." + mi.name + mi.desc, id);
        else count(c + " call into kotlin/ (other): " + mi.owner + "." + mi.name + mi.desc, id);
      }
      if (in.getOpcode() == Opcodes.INSTANCEOF) count(c + " instanceof", id + " " + ((TypeInsnNode) in).desc);
      if (in.getOpcode() == Opcodes.CHECKCAST) count(c + " checkcast", id + " " + ((TypeInsnNode) in).desc);
      if (in instanceof InvokeDynamicInsnNode d) count(c + " invokedynamic " + d.bsm.getOwner() + "." + d.bsm.getName(), id);
      if (in instanceof FieldInsnNode fi && fi.owner.startsWith("kotlin/")) count(c + " field of kotlin/: " + fi.owner + "." + fi.name, id);
    }
  }
}
