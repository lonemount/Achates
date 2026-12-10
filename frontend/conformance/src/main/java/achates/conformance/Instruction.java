package achates.conformance;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.net.URI;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import javax.tools.Diagnostic;
import javax.tools.DiagnosticCollector;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.StandardJavaFileManager;
import javax.tools.StandardLocation;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The programs whose behavior is the ground truth of an operation (PLAN §9.2): each runs the instruction itself on the JVM, and
 * no rule is written again in Java.
 *
 * <ul>
 *   <li>An operation that the language has is written as the Java operator and compiled by {@code javac}
 *       ({@code a / b} is {@code idiv}); {@code Conf.class} holds {@code run}.
 *   <li>One that it does not have is a class generated with ASM: {@code ofBool} and {@code toBool} (an {@code int} returned
 *       from a {@code boolean} method, JVMS §6.5 {@code ireturn}) and {@code iinc}, one class {@code Imm_<delta>} for each
 *       immediate value (the delta is an operand of the instruction, so it cannot be an argument).
 *   <li>M3: {@code i2b}, {@code i2s} and {@code i2c} are the Java casts ({@code (byte) a}, which {@code javac} compiles to the instruction
 *       and a return). The array operations are generated, each the instruction itself with its operands loaded and its result
 *       returned: the loads and stores ({@code iaload} … {@code aastore}; a store returns the array it wrote, so that the post-state is
 *       the result), {@code arraylength}, {@code newarray<T>} and {@code multianewarray<T>} (two dimensions; three for the stems that end in 3),
 *       and {@code isnull} and {@code notnull} (the jump {@code ifnull} or {@code ifnonnull}, as the conditions below). Java would
 *       narrow a stored value ({@code a[i] = (byte) v}) before the store, which would hide the truncation of the instruction itself,
 *       and has no way to {@code bastore} an {@code int} into a {@code boolean[]}. {@code ofByte}, {@code ofShort}, {@code ofChar},
 *       {@code toByte}, {@code toShort} and {@code toChar} are generated as {@code ofBool} and {@code toBool} are: an {@code ireturn} of the
 *       value that a parameter of the type holds, or of an {@code int} from a method of the type.
 *   <li>M2: {@code lcmp} and the six conditions {@code icmpeq} to {@code icmple} are generated too, each the instruction itself
 *       ({@code if_icmp<cond>} with {@code iconst_0}/{@code iconst_1} returns; {@code javac} would compile {@code a < b} to the
 *       opposite jump, which is another instruction).
 * </ul>
 *
 * Every class has the method {@code public static R run(operands)}.
 */
public final class Instruction {
  private Instruction() {}

  /** The Java expression of an operation over {@code a} and {@code b}; the operation's instruction is the one it compiles to. */
  private static final Map<String, String> EXPRESSIONS = new TreeMap<>();

  static {
    for (String[] p : new String[][] {{"add", "+"}, {"sub", "-"}, {"mul", "*"}, {"div", "/"}, {"rem", "%"}, {"and", "&"}, {"or", "|"},
        {"xor", "^"}, {"shl", "<<"}, {"shr", ">>"}, {"ushr", ">>>"}}) {
      boolean shift = p[0].contains("sh");
      EXPRESSIONS.put("i" + p[0], "a " + p[1] + " b");
      if (!shift) {
        EXPRESSIONS.put("l" + p[0], "a " + p[1] + " b");
      }
    }
    EXPRESSIONS.put("lshl", "a << b");
    EXPRESSIONS.put("lshr", "a >> b");
    EXPRESSIONS.put("lushr", "a >>> b");
    EXPRESSIONS.put("ineg", "-a");
    EXPRESSIONS.put("lneg", "-a");
    EXPRESSIONS.put("i2l", "(long) a");
    EXPRESSIONS.put("l2i", "(int) a");
    EXPRESSIONS.put("i2b", "(byte) a");
    EXPRESSIONS.put("i2s", "(short) a");
    EXPRESSIONS.put("i2c", "(char) a");
  }

  /** The conversions at a descriptor's boundary: {@code iload_0; ireturn} in a method whose parameter and result types are the operation's. */
  private static final Set<String> CONVERSIONS = Set.of("ofBool", "toBool", "ofByte", "ofShort", "ofChar", "toByte", "toShort", "toChar");

  /** Whether {@code op} is compiled from Java source (else it is generated with ASM). */
  public static boolean fromSource(Op op) {
    return EXPRESSIONS.containsKey(op.name());
  }

  /** The name of the class of one immediate value: {@code Imm_5}, {@code Imm_m5} for −5. */
  public static String immediateClass(long delta) {
    return "Imm_" + (delta < 0 ? "m" + (-delta) : Long.toString(delta));
  }

  /** The Java type name of a type. */
  private static String javaType(Ty t) {
    return t.typeName();
  }

  /** The Java source of {@code Conf} for an operation that the language has. */
  static String source(Op op) {
    String expr = EXPRESSIONS.get(op.name());
    List<String> params = new ArrayList<>();
    String[] names = {"a", "b"};
    for (int k = 0; k < op.operands().size(); k++) {
      params.add(javaType(op.operands().get(k)) + " " + names[k]);
    }
    return "public final class Conf {\n  public static " + javaType(op.result()) + " run(" + String.join(", ", params)
        + ") {\n    return " + expr + ";\n  }\n}\n";
  }

  /**
   * Writes the classes of {@code op} to {@code dir}. {@code immediates} are the values the rows use, for an operation that has
   * an immediate; ignored otherwise.
   */
  public static void write(Op op, Set<Long> immediates, Path dir) throws IOException {
    Files.createDirectories(dir);
    if (JdkInstruction.supports(op)) {
      Files.write(dir.resolve("Conf.class"), JdkInstruction.write(op));
    } else if (fromSource(op)) {
      compile(op, dir);
    } else if (op.immediate() != null) {
      for (long delta : new TreeSet<>(immediates)) {
        Files.write(dir.resolve(immediateClass(delta) + ".class"), iinc(immediateClass(delta), (int) delta));
      }
    } else if (op.name().equals("lcmp")) {
      Files.write(dir.resolve("Conf.class"), lcmp());
    } else if (JUMPS.containsKey(op.name())) {
      Files.write(dir.resolve("Conf.class"), condition(JUMPS.get(op.name())));
    } else if (CONVERSIONS.contains(op.name())) {
      Files.write(dir.resolve("Conf.class"), conversion(op));
    } else if (op.name().startsWith("getfield") || op.name().startsWith("putfield")) {
      Files.write(dir.resolve("Conf.class"), field(op));
    } else {
      Files.write(dir.resolve("Conf.class"), array(op));
      if (op.name().equals("zastore")) {
        for (int version : List.of(49, 50)) {
          Files.write(dir.resolve("Conf" + version + ".class"), array(op, "Conf" + version, version));
        }
      }
    }
  }

  /** The two-operand conditions of M2 and the jump instruction each is: {@code icmpeq} is {@code if_icmpeq}. */
  private static final Map<String, Integer> JUMPS = Map.of("icmpeq", Opcodes.IF_ICMPEQ, "icmpne", Opcodes.IF_ICMPNE, "icmplt",
      Opcodes.IF_ICMPLT, "icmpge", Opcodes.IF_ICMPGE, "icmpgt", Opcodes.IF_ICMPGT, "icmple", Opcodes.IF_ICMPLE);

  /** {@code static int run(long a, long b) { lload_0; lload_2; lcmp; ireturn }}. */
  static byte[] lcmp() {
    ClassWriter cw = classWriter("Conf");
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "run", "(JJ)I", null, null);
    mv.visitCode();
    mv.visitVarInsn(Opcodes.LLOAD, 0);
    mv.visitVarInsn(Opcodes.LLOAD, 2);
    mv.visitInsn(Opcodes.LCMP);
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /**
   * One {@code if_icmp<cond>}: {@code static boolean run(int a, int b)} returns true when the jump is taken, as {@code javac}
   * compiles {@code return a < b;} (with the opposite jump; here the instruction itself is the one under test): {@code iload_0;
   * iload_1; if_icmp<cond> T; iconst_0; ireturn; T: iconst_1; ireturn}.
   */
  static byte[] condition(int jump) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS | ClassWriter.COMPUTE_FRAMES);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "Conf", null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "run", "(II)Z", null, null);
    org.objectweb.asm.Label taken = new org.objectweb.asm.Label();
    mv.visitCode();
    mv.visitVarInsn(Opcodes.ILOAD, 0);
    mv.visitVarInsn(Opcodes.ILOAD, 1);
    mv.visitJumpInsn(jump, taken);
    mv.visitInsn(Opcodes.ICONST_0);
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitLabel(taken);
    mv.visitInsn(Opcodes.ICONST_1);
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  private static void compile(Op op, Path dir) throws IOException {
    JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
    if (javac == null) {
      throw new IllegalStateException("no Java compiler: run the harness on a JDK, not a JRE");
    }
    JavaFileObject unit = new SimpleJavaFileObject(URI.create("string:///Conf.java"), JavaFileObject.Kind.SOURCE) {
      @Override
      public CharSequence getCharContent(boolean ignoreEncodingErrors) {
        return source(op);
      }
    };
    DiagnosticCollector<JavaFileObject> diagnostics = new DiagnosticCollector<>();
    try (StandardJavaFileManager fm = javac.getStandardFileManager(diagnostics, null, null)) {
      fm.setLocationFromPaths(StandardLocation.CLASS_OUTPUT, List.of(dir));
      boolean ok = javac.getTask(null, fm, diagnostics, List.of("--release", "21", "-g:none"), null, List.of(unit)).call();
      if (!ok) {
        StringBuilder sb = new StringBuilder("javac failed on the program of " + op.name() + ":");
        for (Diagnostic<? extends JavaFileObject> d : diagnostics.getDiagnostics()) {
          sb.append("\n  ").append(d);
        }
        throw new IllegalStateException(sb.toString());
      }
    } catch (IOException e) {
      throw new UncheckedIOException(e);
    }
  }

  private static ClassWriter classWriter(String name) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
    return cw;
  }

  /** {@code static int run(int x) { iinc 0, delta; iload_0; ireturn }}. */
  static byte[] iinc(String name, int delta) {
    ClassWriter cw = classWriter(name);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "run", "(I)I", null, null);
    mv.visitCode();
    mv.visitIincInsn(0, delta);
    mv.visitVarInsn(Opcodes.ILOAD, 0);
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /**
   * A conversion at a descriptor's boundary: {@code static int run(boolean z)} for {@code ofBool} returns the value as it is on the stack
   * (0 or 1), {@code static boolean run(int x)} for {@code toBool} returns the int from a {@code boolean} method, which JVMS §6.5
   * {@code ireturn} narrows; {@code ofByte}, {@code ofShort}, {@code ofChar} and {@code toByte}, {@code toShort}, {@code toChar} likewise
   * (a {@code byte} is returned as its low 8 bits sign-extended, a {@code char} as its low 16 bits zero-extended).
   */
  static byte[] conversion(Op op) {
    ClassWriter cw = classWriter("Conf");
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "run", descriptor(op), null, null);
    mv.visitCode();
    mv.visitVarInsn(Opcodes.ILOAD, 0);
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** The descriptor of {@code run} of an operation: the operands and the result as the value format spells them. */
  static String descriptor(Op op) {
    StringBuilder sb = new StringBuilder("(");
    for (Ty t : op.operands()) {
      sb.append(t.valueType().descriptor());
    }
    return sb.append(')').append(op.result().valueType().descriptor()).toString();
  }

  private static final Map<Character, Integer> LOADS = Map.of('i', Opcodes.IALOAD, 'l', Opcodes.LALOAD, 'b', Opcodes.BALOAD, 'z', Opcodes.BALOAD,
      'c', Opcodes.CALOAD, 's', Opcodes.SALOAD, 'a', Opcodes.AALOAD);
  private static final Map<Character, Integer> STORES = Map.of('i', Opcodes.IASTORE, 'l', Opcodes.LASTORE, 'b', Opcodes.BASTORE, 'z',
      Opcodes.BASTORE, 'c', Opcodes.CASTORE, 's', Opcodes.SASTORE, 'a', Opcodes.AASTORE);
  private static final Map<Character, Integer> ATYPES = Map.of('Z', Opcodes.T_BOOLEAN, 'B', Opcodes.T_BYTE, 'C', Opcodes.T_CHAR, 'S',
      Opcodes.T_SHORT, 'I', Opcodes.T_INT, 'J', Opcodes.T_LONG);

  private static boolean isLoad(String name) {
    return name.length() == 6 && name.endsWith("aload");
  }

  private static boolean isStore(String name) {
    return name.length() == 7 && name.endsWith("astore");
  }

  /**
   * The program of an array operation (see the class comment): the operands loaded in order, the instruction, the return.
   * Slots: an {@code int}, a reference take one, a {@code long} two (only a value operand, which comes last).
   */
  static byte[] array(Op op) {
    return array(op, "Conf", Opcodes.V21);
  }

  static byte[] array(Op op, String className, int version) {
    String name = op.name();
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS | ClassWriter.COMPUTE_FRAMES);
    cw.visit(version, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, className, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "run", descriptor(op), null, null);
    mv.visitCode();
    if (name.equals("isnull") || name.equals("notnull")) {
      org.objectweb.asm.Label taken = new org.objectweb.asm.Label();
      mv.visitVarInsn(Opcodes.ALOAD, 0);
      mv.visitJumpInsn(name.equals("isnull") ? Opcodes.IFNULL : Opcodes.IFNONNULL, taken);
      mv.visitInsn(Opcodes.ICONST_0);
      mv.visitInsn(Opcodes.IRETURN);
      mv.visitLabel(taken);
      mv.visitInsn(Opcodes.ICONST_1);
      mv.visitInsn(Opcodes.IRETURN);
    } else {
      loadOperands(mv, op);
      if (name.equals("arraylength")) {
        mv.visitInsn(Opcodes.ARRAYLENGTH);
        mv.visitInsn(Opcodes.IRETURN);
      } else if (name.startsWith("newarray")) {
        mv.visitIntInsn(Opcodes.NEWARRAY, ATYPES.get(name.charAt("newarray".length())));
        mv.visitInsn(Opcodes.ARETURN);
      } else if (name.startsWith("multianewarray")) {
        mv.visitMultiANewArrayInsn(op.result().valueType().descriptor(), op.operands().size());
        mv.visitInsn(Opcodes.ARETURN);
      } else if (isLoad(name)) {
        mv.visitInsn(LOADS.get(name.charAt(0)));
        mv.visitInsn(returnOpcode(op.result()));
      } else if (isStore(name)) {
        mv.visitInsn(STORES.get(name.charAt(0)));
        mv.visitVarInsn(Opcodes.ALOAD, 0);   // the array that was written is the result
        mv.visitInsn(Opcodes.ARETURN);
      } else {
        throw new IllegalArgumentException("no program for the operation " + name);
      }
    }
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** Fixed holder: select null or a freshly initialized object, execute the access, and read a store back.
   * The store value is loaded directly as an int: no cast or mask can conceal putfield's narrowing. */
  static byte[] field(Op op) {
    String d = op.operands().get(1).valueType().descriptor();
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS | ClassWriter.COMPUTE_FRAMES);
    cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL | Opcodes.ACC_SUPER, "Conf", null, "java/lang/Object", null);
    cw.visitField(Opcodes.ACC_PUBLIC, "value", d, null, null).visitEnd();
    MethodVisitor ctor = cw.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "(" + d + ")V", null, null);
    ctor.visitCode();
    ctor.visitVarInsn(Opcodes.ALOAD, 0);
    ctor.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    ctor.visitVarInsn(Opcodes.ALOAD, 0);
    ctor.visitVarInsn(Opcodes.ILOAD, 1);
    ctor.visitFieldInsn(Opcodes.PUTFIELD, "Conf", "value", d);
    ctor.visitInsn(Opcodes.RETURN);
    ctor.visitMaxs(0, 0);
    ctor.visitEnd();
    MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "run", descriptor(op), null, null);
    org.objectweb.asm.Label absent = new org.objectweb.asm.Label();
    org.objectweb.asm.Label access = new org.objectweb.asm.Label();
    mv.visitCode();
    mv.visitVarInsn(Opcodes.ILOAD, 0);
    mv.visitJumpInsn(Opcodes.IFEQ, absent);
    mv.visitTypeInsn(Opcodes.NEW, "Conf");
    mv.visitInsn(Opcodes.DUP);
    mv.visitVarInsn(Opcodes.ILOAD, 1);
    mv.visitMethodInsn(Opcodes.INVOKESPECIAL, "Conf", "<init>", "(" + d + ")V", false);
    mv.visitJumpInsn(Opcodes.GOTO, access);
    mv.visitLabel(absent);
    mv.visitInsn(Opcodes.ACONST_NULL);
    mv.visitLabel(access);
    if (op.name().startsWith("putfield")) {
      mv.visitInsn(Opcodes.DUP);
      mv.visitVarInsn(Opcodes.ILOAD, 2);
      mv.visitFieldInsn(Opcodes.PUTFIELD, "Conf", "value", d);
    }
    mv.visitFieldInsn(Opcodes.GETFIELD, "Conf", "value", d);
    mv.visitInsn(Opcodes.IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  private static void loadOperands(MethodVisitor mv, Op op) {
    int slot = 0;
    for (Ty t : op.operands()) {
      String d = t.valueType().descriptor();
      switch (d.charAt(0)) {
        case 'J' -> {
          mv.visitVarInsn(Opcodes.LLOAD, slot);
          slot += 2;
        }
        case '[' -> mv.visitVarInsn(Opcodes.ALOAD, slot++);
        default -> mv.visitVarInsn(Opcodes.ILOAD, slot++);
      }
    }
  }

  private static int returnOpcode(Ty result) {
    return switch (result.valueType().descriptor().charAt(0)) {
      case 'J' -> Opcodes.LRETURN;
      case '[' -> Opcodes.ARETURN;
      default -> Opcodes.IRETURN;
    };
  }
}
