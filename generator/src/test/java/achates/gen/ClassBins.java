package achates.gen;

import java.io.IOException;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.StandardJavaFileManager;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** Test support: compile the sources of a run with javac, and count the instructions of the class files in the generator's bins. */
final class ClassBins {
  private ClassBins() {}

  /** Writes the sources of {@code r} under {@code dir}, compiles them, and returns the class files by name. Throws with javac's diagnostics. */
  static Map<String, byte[]> compile(Generator.Result r, Path dir) throws IOException {
    List<Path> sources = new ArrayList<>();
    for (Map.Entry<String, byte[]> f : r.files().entrySet()) {
      if (f.getKey().endsWith(".java")) {
        Path p = dir.resolve(f.getKey());
        Files.createDirectories(p.getParent());
        Files.write(p, f.getValue());
        sources.add(p);
      }
    }
    JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
    Path classes = dir.resolve("classes");
    Files.createDirectories(classes);
    StringWriter diagnostics = new StringWriter();
    try (StandardJavaFileManager fm = javac.getStandardFileManager(null, null, StandardCharsets.UTF_8)) {
      Iterable<? extends JavaFileObject> units = fm.getJavaFileObjectsFromPaths(sources);
      boolean ok = javac.getTask(diagnostics, fm, null, List.of("-g", "-d", classes.toString(), "--release", "21"), null, units).call();
      if (!ok) {
        throw new IllegalStateException(diagnostics.toString());
      }
    }
    Map<String, byte[]> out = new LinkedHashMap<>();
    try (var s = Files.walk(classes)) {
      for (Path p : s.filter(q -> q.toString().endsWith(".class")).sorted().toList()) {
        out.put(classes.relativize(p).toString(), Files.readAllBytes(p));
      }
    }
    return out;
  }

  /** The bins of the instructions in the class files (the constructors are left out). */
  static Map<String, Integer> binsOf(Map<String, byte[]> classes) {
    Map<String, Integer> total = new TreeMap<>();
    for (Map<String, Integer> m : binsPerMethod(classes).values()) {
      m.forEach((k, v) -> total.merge(k, v, Integer::sum));
    }
    return total;
  }

  /** The same, for each method: by {@code Class#name}. */
  static Map<String, Map<String, Integer>> binsPerMethod(Map<String, byte[]> classes) {
    Map<String, Map<String, Integer>> perMethod = new TreeMap<>();
    for (byte[] bytes : classes.values()) {
      new ClassReader(bytes)
          .accept(
              new ClassVisitor(Opcodes.ASM9) {
                String owner;

                @Override
                public void visit(int version, int access, String name, String sig, String sup, String[] itf) {
                  owner = name.substring(name.lastIndexOf('/') + 1);
                }

                @Override
                public MethodVisitor visitMethod(int access, String name, String desc, String sig, String[] ex) {
                  if (name.equals("<init>")) {
                    return null;
                  }
                  Map<String, Integer> counts = new TreeMap<>();
                  perMethod.put(owner + "#" + name, counts);
                  for (int i = 1; desc.charAt(i) != ')'; ) {
                    int end = i;
                    while (desc.charAt(end) == '[') {
                      end++;
                    }
                    end++;
                    bump(counts, "param:" + desc.substring(i, end));
                    i = end;
                  }
                  String ret = desc.substring(desc.indexOf(')') + 1);
                  if (!ret.equals("V")) {
                    bump(counts, "return:" + ret);
                  }
                  return new MethodVisitor(Opcodes.ASM9) {
                    @Override
                    public void visitInsn(int op) {
                      bump(counts, insn(op));
                    }

                    @Override
                    public void visitIntInsn(int op, int operand) {
                      bump(counts, op == Opcodes.BIPUSH ? "BIPUSH" : op == Opcodes.SIPUSH ? "SIPUSH" : op == Opcodes.NEWARRAY ? "NEWARRAY" : "?" + op);
                    }

                    @Override
                    public void visitVarInsn(int op, int v) {
                      bump(counts, insn(op));
                    }

                    @Override
                    public void visitIincInsn(int v, int inc) {
                      bump(counts, "IINC");
                    }

                    @Override
                    public void visitLdcInsn(Object value) {
                      bump(counts, value instanceof Integer ? "LDC:I" : value instanceof Long ? "LDC:J" : "?ldc");
                    }

                    @Override
                    public void visitJumpInsn(int op, Label label) {
                      bump(counts, jump(op));
                    }

                    @Override
                    public void visitTableSwitchInsn(int min, int max, Label dflt, Label... labels) {
                      bump(counts, "TABLESWITCH");
                    }

                    @Override
                    public void visitLookupSwitchInsn(Label dflt, int[] keys, Label[] labels) {
                      bump(counts, "LOOKUPSWITCH");
                    }

                    @Override
                    public void visitMethodInsn(int op, String owner, String n, String d, boolean itf) {
                      bump(counts, op == Opcodes.INVOKESTATIC ? "INVOKESTATIC" : "?invoke" + op);
                    }
                  };
                }
              },
              0);
    }
    return perMethod;
  }

  private static void bump(Map<String, Integer> counts, String bin) {
    counts.merge(bin, 1, Integer::sum);
  }

  private static String jump(int op) {
    return switch (op) {
      case Opcodes.IFEQ -> "IFEQ";
      case Opcodes.IFNE -> "IFNE";
      case Opcodes.IFLT -> "IFLT";
      case Opcodes.IFGE -> "IFGE";
      case Opcodes.IFGT -> "IFGT";
      case Opcodes.IFLE -> "IFLE";
      case Opcodes.IF_ICMPEQ -> "IF_ICMPEQ";
      case Opcodes.IF_ICMPNE -> "IF_ICMPNE";
      case Opcodes.IF_ICMPLT -> "IF_ICMPLT";
      case Opcodes.IF_ICMPGE -> "IF_ICMPGE";
      case Opcodes.IF_ICMPGT -> "IF_ICMPGT";
      case Opcodes.IF_ICMPLE -> "IF_ICMPLE";
      case Opcodes.GOTO -> "GOTO";
      default -> "?jump" + op;
    };
  }

  private static String insn(int op) {
    return switch (op) {
      case Opcodes.ICONST_M1 -> "ICONST_M1";
      case Opcodes.ICONST_0 -> "ICONST_0";
      case Opcodes.ICONST_1 -> "ICONST_1";
      case Opcodes.ICONST_2 -> "ICONST_2";
      case Opcodes.ICONST_3 -> "ICONST_3";
      case Opcodes.ICONST_4 -> "ICONST_4";
      case Opcodes.ICONST_5 -> "ICONST_5";
      case Opcodes.LCONST_0 -> "LCONST_0";
      case Opcodes.LCONST_1 -> "LCONST_1";
      case Opcodes.ILOAD -> "ILOAD";
      case Opcodes.LLOAD -> "LLOAD";
      case Opcodes.ISTORE -> "ISTORE";
      case Opcodes.LSTORE -> "LSTORE";
      case Opcodes.IADD -> "IADD";
      case Opcodes.ISUB -> "ISUB";
      case Opcodes.IMUL -> "IMUL";
      case Opcodes.IDIV -> "IDIV";
      case Opcodes.IREM -> "IREM";
      case Opcodes.INEG -> "INEG";
      case Opcodes.LADD -> "LADD";
      case Opcodes.LSUB -> "LSUB";
      case Opcodes.LMUL -> "LMUL";
      case Opcodes.LDIV -> "LDIV";
      case Opcodes.LREM -> "LREM";
      case Opcodes.LNEG -> "LNEG";
      case Opcodes.IAND -> "IAND";
      case Opcodes.IOR -> "IOR";
      case Opcodes.IXOR -> "IXOR";
      case Opcodes.LAND -> "LAND";
      case Opcodes.LOR -> "LOR";
      case Opcodes.LXOR -> "LXOR";
      case Opcodes.ISHL -> "ISHL";
      case Opcodes.ISHR -> "ISHR";
      case Opcodes.IUSHR -> "IUSHR";
      case Opcodes.LSHL -> "LSHL";
      case Opcodes.LSHR -> "LSHR";
      case Opcodes.LUSHR -> "LUSHR";
      case Opcodes.I2L -> "I2L";
      case Opcodes.L2I -> "L2I";
      case Opcodes.DUP -> "DUP";
      case Opcodes.DUP2 -> "DUP2";
      case Opcodes.IRETURN -> "IRETURN";
      case Opcodes.LRETURN -> "LRETURN";
      case Opcodes.LCMP -> "LCMP";
      case Opcodes.POP -> "POP";
      case Opcodes.POP2 -> "POP2";
      case Opcodes.ALOAD -> "ALOAD";
      case Opcodes.ASTORE -> "ASTORE";
      case Opcodes.ARRAYLENGTH -> "ARRAYLENGTH";
      case Opcodes.IALOAD -> "IALOAD";
      case Opcodes.IASTORE -> "IASTORE";
      case Opcodes.LALOAD -> "LALOAD";
      case Opcodes.LASTORE -> "LASTORE";
      case Opcodes.BALOAD -> "BALOAD";
      case Opcodes.BASTORE -> "BASTORE";
      case Opcodes.SALOAD -> "SALOAD";
      case Opcodes.SASTORE -> "SASTORE";
      case Opcodes.CALOAD -> "CALOAD";
      case Opcodes.CASTORE -> "CASTORE";
      case Opcodes.AALOAD -> "AALOAD";
      case Opcodes.AASTORE -> "AASTORE";
      case Opcodes.I2B -> "I2B";
      case Opcodes.I2S -> "I2S";
      case Opcodes.I2C -> "I2C";
      case Opcodes.ARETURN -> "ARETURN";
      case Opcodes.RETURN -> "RETURN";
      default -> "?" + op;
    };
  }
}
