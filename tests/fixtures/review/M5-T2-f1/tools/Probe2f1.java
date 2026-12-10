package review;

import java.lang.management.ManagementFactory;
import java.lang.management.ThreadMXBean;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.AnnotationVisitor;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.TypeReference;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

import static org.objectweb.asm.Opcodes.*;

/**
 * Reviewer step 0 of M5-T2-f1 (plan/M5-tasks.md, "M5-T2-f1": J1 to J6 and CF5), before any code, on main's lifter from the CLI's
 * install, by reflection. The property (the design's first sentence): what the lifter writes is a function of the bytes it reads and
 * of the pinned JVM; the JVM's resources and state are not inputs.
 *
 * <p>The parts:
 * <ul>
 *   <li><b>work</b>: step 3's analysis on methods that steps 1 and 2 accept (no jsr, ret or exception table), the "also" of step 0:
 *       main's {@code TypeAnalysis.analyze} and {@code crossCheck}, timed on a fresh thread. Two shapes. Frames: a method with F frames
 *       whose E locals the StackMapTable types as the top of a chain of H classes while the analysis has the bottom; crossCheck asks
 *       {@code World.assignable} for each, a walk of H classes with no memo, so the work is F x E x H. Slots: ASM's Analyzer makes a
 *       frame of max_locals + max_stack values for each of n instructions, so the work and the memory are n x max_locals.
 *   <li><b>annotations</b>: element values nested d deep in three attributes ASM reads by recursion (RuntimeInvisibleAnnotations of
 *       the class, AnnotationDefault of a method, RuntimeInvisibleTypeAnnotations of an instruction in Code), and in the superclass of
 *       the lifted class, at d = N_J = 1,024 and d = 20,000, on threads of 1 MiB and 256 MiB: main's outcome depends on the thread.
 *   <li><b>stack</b>: the smallest thread (of a ladder of sizes) on which main's lifter completes the deepest switch-default chain that
 *       65,535 bytes of code hold (ASM's findSubroutine, J2 (a)) and element values nested to N_J (CF5): J3's quantity, in this JVM's
 *       compiler mode (run.sh runs it under -Xint, the default after a warm-up, and -XX:TieredStopAtLevel=1).
 *   <li><b>chain</b>: a run of 1,000 static methods that call one another in a chain, with the closure, on a thread of 256 KiB
 *       ({@code --deep}: 10,000 on 512 KiB).
 * </ul>
 *
 * <p>Usage: {@code Probe2f1} (work, annotations, chain), {@code --stack} (the stack part, in this JVM's mode), {@code --oom} (the
 * slots shape in a JVM of -Xmx64m), {@code --deep} (the chain
 * of 10,000, about 25 CPU s).
 */
public final class Probe2f1 {
  static final String PKG = "review/t2f1/";
  static final ThreadMXBean MX = ManagementFactory.getThreadMXBean();

  public static void main(String[] args) throws Exception {
    if (args.length > 0 && args[0].equals("--stack")) {
      stack();
      return;
    }
    if (args.length > 0 && args[0].equals("--oom")) {
      System.out.println("== oom: the slots shape, n 4000 nop and max_locals 8000 (about 128 MiB of frames), in a JVM of -Xmx64m");
      System.out.println("Slots n 4000, max_locals 8000, unrefused, in a JVM of -Xmx64m: " + slotsVerdict(4000, 8000) + " (J4: the tool's, never another document)");
      return;
    }
    if (args.length > 0 && args[0].equals("--deep")) {
      chain(10_000, 512L << 10);
      return;
    }
    work();
    cpu("work");
    annotations();
    cpu("annotations");
    chain(1_000, 256L << 10);
    cpu("chain");
    erroneous();
  }

  // ---- erroneous: a class whose initializer overflowed once, used again in the same JVM -----------------------------------------

  static final class Deep {
    static final int V = rec(0);

    static int rec(int n) {
      return n > 100_000_000 ? n : rec(n + 1) + 1;
    }
  }

  /**
   * JVM state that outlives a VirtualMachineError: the class's initialization failed, and every later use throws a LinkageError whose
   * chain holds no VirtualMachineError (JDK 17 and later keep an ExceptionInInitializerError that names it in its message).
   */
  static void erroneous() throws Exception {
    System.out.println("== erroneous: a class whose static initializer overflowed on a thread of 256 KiB, used again in the same JVM");
    String[] first = new String[1];
    Thread t = new Thread(null, () -> {
      try {
        first[0] = "returns " + Deep.V;
      } catch (Throwable e) {
        first[0] = "throws " + e.getClass().getSimpleName();
      }
    }, "t2f1-small", 256L << 10);
    t.start();
    t.join();
    StringBuilder chain = new StringBuilder();
    boolean vme = false;
    try {
      int v = Deep.V;
      chain.append("returns ").append(v);
    } catch (Throwable e) {
      for (Throwable c = e; c != null; c = c.getCause()) {
        chain.append(chain.length() == 0 ? "" : " over ").append(c.getClass().getSimpleName());
        vme |= c instanceof VirtualMachineError;
      }
    }
    System.out.println("First use: " + first[0] + "; the next use, on this thread: " + chain + "; a VirtualMachineError in its chain: " + (vme ? "yes" : "no"));
  }

  /** The process's CPU so far, on stderr (run.sh keeps it out of the pin). */
  static void cpu(String part) {
    long ns = ((com.sun.management.OperatingSystemMXBean) ManagementFactory.getOperatingSystemMXBean()).getProcessCpuTime();
    System.err.println("CPU after " + part + ": " + ns / 1_000_000 + " ms");
  }

  // ---- work: step 3's analysis on accepted methods -------------------------------------------------------------------------

  static void work() throws Exception {
    System.out.println("== work: step 3's analysis (main's TypeAnalysis.analyze and crossCheck) on methods that steps 1 and 2 accept");
    // Warm up on a small instance so that the JIT state is alike for every row.
    for (int i = 0; i < 3; i++) {
      frames(100, 16, 50, true);
    }
    long[][] grid = {{400, 64, 100}, {800, 64, 100}, {400, 128, 100}, {400, 64, 200}};
    long base = 0;
    for (long[] g : grid) {
      long[] r = min(frames((int) g[0], (int) g[1], (int) g[2], true), frames((int) g[0], (int) g[1], (int) g[2], true));
      if (base == 0) {
        base = r[0];
      }
      System.out.println("Frames F " + g[0] + ", E " + g[1] + ", H " + g[2] + ": the walks crossCheck asks of World.assignable: F x E x (H + 1) = "
          + g[0] * g[1] * (g[2] + 1) + " classes; main's verdict on the method: " + verdict(g) + " [CPU " + ratio(r[0], base) + " the first row's]");
    }
    long[] same = min(frames(800, 64, 100, false), frames(800, 64, 100, false));
    System.out.println("Frames F 800, E 64, H 100, the frame naming the analysis' own class (the control: no walk) [CPU " + ratio(same[0], base)
        + " the first row's]");
    System.out.println("At the format's bound: about 21,845 frames (one per 3-byte goto), 255 parameters, and a chain of 360 classes (W_L) give "
        + 21_845L * 255 * 361 + " classes walked for one method");
    for (int i = 0; i < 2; i++) {
      slots(200, 1000);
    }
    long sbase = 0;
    for (int[] g : new int[][] {{2000, 4000}, {4000, 4000}, {2000, 8000}}) {
      long[] r = min(slots(g[0], g[1]), slots(g[0], g[1]));
      if (sbase == 0) {
        sbase = r[0];
      }
      System.out.println("Slots n " + g[0] + " nop, max_locals " + g[1] + ": ASM's frames hold (n + 2) x (max_locals + max_stack) = "
          + (long) (g[0] + 2) * (g[1] + 1) + " values; main's verdict: " + slotsVerdict(g[0], g[1]) + " [CPU " + ratio(r[0], sbase) + " the first row's]");
    }
    System.out.println("At the format's bound: 65,533 nop and max_locals 65,535 give " + 65_535L * 65_536 + " values, "
        + (65_535L * 65_536 * 4 >> 30) + " GiB of references");
  }

  /** The smaller of two timings of one shape (the JIT and the host's load make the first the larger, if either). */
  static long[] min(long[] a, long[] b) {
    return a[0] <= b[0] ? a : b;
  }

  /** CPU ratio in wide buckets, so that load moves no line: "about 2 times", "under half". */
  static String ratio(long cpu, long base) {
    double q = Math.round(4.0 * cpu / Math.max(base, 1)) / 4.0;
    return q < 0.6 ? "under half" : q < 1.4 ? "about 1 times" : q < 2.6 ? "about 2 times" : q < 3.6 ? "about 3 times" : "4 or more times";
  }

  static Map<String, byte[]> chainIdx(int h) {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String prev = "java/lang/Object";
    for (int k = 0; k <= h; k++) {
      String c = PKG + "c/C" + k;
      idx.put(c, plain(c, prev));
      prev = c;
    }
    return idx;
  }

  /** {@code public class name extends sup { public name() { super(); } }} at 65. */
  static byte[] plain(String name, String sup) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, sup, null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
    mv.visitCode();
    mv.visitVarInsn(ALOAD, 0);
    mv.visitMethodInsn(INVOKESPECIAL, sup, "<init>", "()V", false);
    mv.visitInsn(RETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /**
   * {@code static int m(C_H p0, ..., C_H p(E-1))}: F times {@code goto L; L:} with a frame whose locals are E times C_0 ({@code top}) or
   * C_H, then {@code return 1}. The analysis has C_H in each local; crossCheck compares each frame's local with it (L12 at M4).
   */
  static byte[] wideMethod(String name, int f, int e, String bottom, String frameType) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    StringBuilder d = new StringBuilder("(");
    for (int i = 0; i < e; i++) {
      d.append('L').append(bottom).append(';');
    }
    d.append(")I");
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", d.toString(), null, null);
    mv.visitCode();
    Object[] locals = new Object[e];
    java.util.Arrays.fill(locals, frameType);
    for (int i = 0; i < f; i++) {
      Label l = new Label();
      mv.visitJumpInsn(GOTO, l);
      mv.visitLabel(l);
      mv.visitFrame(F_NEW, e, locals, 0, new Object[0]);
    }
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** CPU of main's analysis and crossCheck of W#m (on a fresh thread of 64 MiB), in ns. */
  static long[] frames(int f, int e, int h, boolean walk) throws Exception {
    Map<String, byte[]> idx = chainIdx(h);
    String w = PKG + "W";
    String bottom = PKG + "c/C" + h;
    idx.put(w, wideMethod(w, f, e, bottom, walk ? PKG + "c/C0" : bottom));
    return analysisCpu(idx, w, "m");
  }

  static String verdict(long[] g) throws Exception {
    Map<String, byte[]> idx = chainIdx((int) g[2]);
    String w = PKG + "W";
    idx.put(w, wideMethod(w, (int) g[0], (int) g[1], PKG + "c/C" + g[2], PKG + "c/C0"));
    StringBuilder d = new StringBuilder("(");
    for (int i = 0; i < g[1]; i++) {
      d.append("L").append(PKG).append("c/C").append(g[2]).append(';');
    }
    return lift(idx, binary(w) + "#m" + d + ")I", 64L << 20);
  }

  /** {@code static int m()} with max_locals {@code locals}: n nop, then return 1. ASM keeps a frame per instruction. */
  static byte[] slotsMethod(String name, int n, int locals) {
    ClassWriter cw = new ClassWriter(0);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
    mv.visitCode();
    for (int i = 0; i < n; i++) {
      mv.visitInsn(NOP);
    }
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(1, locals);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static long[] slots(int n, int locals) throws Exception {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String s = PKG + "S";
    idx.put(s, slotsMethod(s, n, locals));
    return analysisCpu(idx, s, "m");
  }

  static String slotsVerdict(int n, int locals) throws Exception {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String s = PKG + "S";
    idx.put(s, slotsMethod(s, n, locals));
    return lift(idx, binary(s) + "#m()I", 64L << 20);
  }

  static long[] analysisCpu(Map<String, byte[]> idx, String owner, String name) throws Exception {
    Object world = world(idx);
    Class<?> ta = Class.forName("achates.lift.TypeAnalysis");
    Class<?> w = Class.forName("achates.lift.World");
    Method analyze = ta.getDeclaredMethod("analyze", String.class, ClassNode.class, MethodNode.class, w);
    analyze.setAccessible(true);
    Class<?> frameArray = Class.forName("[Lorg.objectweb.asm.tree.analysis.Frame;");
    Method cross = ta.getDeclaredMethod("crossCheck", String.class, ClassNode.class, MethodNode.class, frameArray, w);
    cross.setAccessible(true);
    ClassNode cn = new ClassNode();
    new ClassReader(idx.get(owner)).accept(cn, ClassReader.EXPAND_FRAMES);
    MethodNode mn = null;
    for (MethodNode m : cn.methods) {
      if (m.name.equals(name)) {
        mn = m;
      }
    }
    MethodNode the = mn;
    long[] out = new long[1];
    Throwable[] err = new Throwable[1];
    Thread t = new Thread(null, () -> {
      try {
        long t0 = MX.getCurrentThreadCpuTime();
        Object frames = analyze.invoke(null, binary(owner) + "#" + name, cn, the, world);
        cross.invoke(null, binary(owner) + "#" + name, cn, the, frames, world);
        out[0] = MX.getCurrentThreadCpuTime() - t0;
      } catch (Throwable e) {
        err[0] = e;
      }
    }, "t2f1-work", 64L << 20);
    t.start();
    t.join();
    if (err[0] != null) {
      throw new RuntimeException("the analysis failed", err[0]);
    }
    return out;
  }

  // ---- annotations: element values nested d deep, read by ASM's recursion ----------------------------------------------------

  static final String ANN = "L" + PKG + "A;";

  /** Nests {@code depth} annotations below {@code av}, each the value "v" of the one above, and ends them innermost first. */
  static void nest(AnnotationVisitor av, int depth) {
    List<AnnotationVisitor> open = new ArrayList<>();
    AnnotationVisitor cur = av;
    for (int i = 1; i < depth; i++) {
      cur = cur.visitAnnotation("v", ANN);
      open.add(cur);
    }
    for (int i = open.size() - 1; i >= 0; i--) {
      open.get(i).visitEnd();
    }
    av.visitEnd();
  }

  /** A class at 65 with {@code public static int m()} returning 1, element values nested {@code depth} deep in {@code where}. */
  static byte[] annotated(String name, String sup, String where, int depth) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, sup, null);
    if (where.equals("class")) {
      nest(cw.visitAnnotation(ANN, false), depth);
    }
    MethodVisitor init = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
    init.visitCode();
    init.visitVarInsn(ALOAD, 0);
    init.visitMethodInsn(INVOKESPECIAL, sup, "<init>", "()V", false);
    init.visitInsn(RETURN);
    init.visitMaxs(0, 0);
    init.visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "()I", null, null);
    if (where.equals("default")) {
      AnnotationVisitor d = mv.visitAnnotationDefault();
      nest(d.visitAnnotation(null, ANN), depth);
      d.visitEnd();
    }
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    if (where.equals("code")) {
      nest(mv.visitInsnAnnotation(TypeReference.newTypeReference(TypeReference.INSTANCEOF).getValue(), null, ANN, false), depth);
    }
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  static void annotations() throws Exception {
    System.out.println("== annotations: element values nested d deep (CF5's N_J = 1,024), main's lifter on threads of 1 MiB and 256 MiB");
    for (String where : List.of("class", "default", "code", "superclass")) {
      for (int depth : new int[] {1024, 20_000}) {
        Map<String, byte[]> idx = new LinkedHashMap<>();
        String c = PKG + "n/C";
        if (where.equals("superclass")) {
          String s = PKG + "n/S";
          idx.put(s, annotated(s, "java/lang/Object", "class", depth));
          idx.put(c, annotated(c, s, "none", 0));
        } else {
          idx.put(c, annotated(c, "java/lang/Object", where, depth));
        }
        String what = switch (where) {
          case "class" -> "RuntimeInvisibleAnnotations of the class";
          case "default" -> "AnnotationDefault of the method";
          case "code" -> "RuntimeInvisibleTypeAnnotations of an instruction in Code";
          default -> "RuntimeInvisibleAnnotations of the superclass, a class of the class path";
        };
        System.out.println("Nested " + depth + " deep in the " + what + ", C#m()I: on 1 MiB " + lift(idx, binary(c) + "#m()I", 1L << 20)
            + "; on 256 MiB " + lift(idx, binary(c) + "#m()I", 256L << 20));
      }
    }
  }

  // ---- stack: the smallest thread on which main completes the deepest shapes ---------------------------------------------------

  /** {@code static int m(int x)}: n times {@code iload_0; lookupswitch default: next}, then return 1; at version 49 (no frames). */
  static byte[] defaults(String name, int n) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(49, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(I)I", null, null);
    mv.visitCode();
    for (int i = 0; i < n; i++) {
      Label next = new Label();
      mv.visitVarInsn(ILOAD, 0);
      mv.visitLookupSwitchInsn(next, new int[0], new Label[0]);
      mv.visitLabel(next);
    }
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** The most switches whose code fits 65,535 bytes (each 1 byte of iload_0 and 9 to 12 of lookupswitch, by its padding). */
  static int mostDefaults() {
    int n = 0;
    int pc = 0;
    while (true) {
      int at = pc + 1;
      int size = 1 + (3 - (at % 4)) % 4 + 8;
      if (at + size + 2 > 65_535) {
        return n;
      }
      pc = at + size;
      n++;
    }
  }

  static void stack() throws Exception {
    String mode = ManagementFactory.getRuntimeMXBean().getInputArguments().contains("-Xint") ? "-Xint"
        : ManagementFactory.getRuntimeMXBean().getInputArguments().contains("-XX:TieredStopAtLevel=1") ? "C1 alone" : "the default, after a warm-up";
    int n = mostDefaults();
    Map<String, byte[]> d = new LinkedHashMap<>();
    String dd = PKG + "s/DeepDefaults";
    d.put(dd, defaults(dd, n));
    Map<String, byte[]> warm = new LinkedHashMap<>();
    String ww = PKG + "s/Warm";
    warm.put(ww, defaults(ww, 300));
    Map<String, byte[]> a = new LinkedHashMap<>();
    String aa = PKG + "s/Nested";
    a.put(aa, annotated(aa, "java/lang/Object", "class", 1024));
    if (!mode.equals("-Xint")) {
      for (int i = 0; i < 15; i++) {
        lift(warm, binary(ww) + "#m(I)I", 8L << 20);
        lift(a, binary(aa) + "#m()I", 8L << 20);
      }
    }
    System.out.println("== stack (" + mode + "): the smallest of 128, 256, 512 KiB, 1, 2, 4, 8, 16 and 32 MiB on which main's lifter completes");
    System.out.println("DeepDefaults, " + n + " switch defaults in a chain (65,535 bytes of code), unrefused: " + smallest(d, binary(dd) + "#m(I)I")
        + " (ASM's findSubroutine, J2 (a); S/8 is 32 MiB)");
    System.out.println("element values nested 1,024 deep (N_J) in the class's RuntimeInvisibleAnnotations: " + smallest(a, binary(aa) + "#m()I")
        + " (ASM's readElementValue, J2 (b); S/8 is 32 MiB)");
  }

  static String smallest(Map<String, byte[]> idx, String id) throws Exception {
    long[] sizes = {128 << 10, 256 << 10, 512 << 10, 1 << 20, 2 << 20, 4 << 20, 8 << 20, 16 << 20, 32 << 20};
    for (long s : sizes) {
      String v = lift(idx, id, s);
      if (v.equals("lifted")) {
        return (s >= 1 << 20 ? (s >> 20) + " MiB" : (s >> 10) + " KiB") + " (lifted)";
      }
    }
    return "none up to 32 MiB";
  }

  // ---- chain: 10,000 calls in a chain, with the closure ---------------------------------------------------------------------

  static void chain(int n, long stack) throws Exception {
    System.out.println("== chain: " + n + " static methods m0 -> m1 -> ... in one class, the run m0 with the closure (7.1), on a thread of "
        + (stack >> 10) + " KiB");
    String c = PKG + "ch/Chain";
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, c, null, "java/lang/Object", null);
    for (int i = 0; i < n; i++) {
      MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m" + i, "()I", null, null);
      mv.visitCode();
      if (i + 1 < n) {
        mv.visitMethodInsn(INVOKESTATIC, c, "m" + (i + 1), "()I", false);
      } else {
        mv.visitInsn(ICONST_1);
      }
      mv.visitInsn(IRETURN);
      mv.visitMaxs(0, 0);
      mv.visitEnd();
    }
    cw.visitEnd();
    Map<String, byte[]> idx = new LinkedHashMap<>();
    idx.put(c, cw.toByteArray());
    String v = run(idx, binary(c) + "#m0()I", stack, true);
    System.out.println("Chain#m0()I with the closure: " + v);
  }

  // ---- main, by reflection ---------------------------------------------------------------------------------------------------

  static String binary(String internal) {
    return internal.replace('/', '.');
  }

  static Object classPath(Map<String, byte[]> idx) throws Exception {
    Map<String, byte[]> m = new LinkedHashMap<>();
    idx.forEach((k, v) -> m.put(binary(k), v));
    return Class.forName("achates.lift.ClassPath").getMethod("ofClasses", Map.class).invoke(null, m);
  }

  static Object world(Map<String, byte[]> idx) throws Exception {
    Class<?> w = Class.forName("achates.lift.World");
    Constructor<?> k = w.getDeclaredConstructor(Class.forName("achates.lift.ClassPath"), boolean.class);
    k.setAccessible(true);
    Object world = k.newInstance(classPath(idx), true);
    Method index = w.getDeclaredMethod("index");
    index.setAccessible(true);
    index.invoke(world);
    return world;
  }

  /** Main's Lifter.liftBlocks (no closure) of one method, on a fresh thread of {@code stack} bytes. */
  static String lift(Map<String, byte[]> idx, String id, long stack) throws Exception {
    return run(idx, id, stack, false);
  }

  static String run(Map<String, byte[]> idx, String id, long stack, boolean closure) throws Exception {
    Class<?> lifter = Class.forName("achates.lift.Lifter");
    Class<?> compiler = Class.forName("achates.ir.Ir$Compiler");
    Method m = lifter.getMethod("liftBlocks", Class.forName("achates.lift.ClassPath"), Collection.class, compiler, boolean.class);
    Object cp = classPath(idx);
    @SuppressWarnings({"unchecked", "rawtypes"})
    Object asm = Enum.valueOf((Class) compiler, "assembler");
    Object[] r = new Object[1];
    Throwable[] err = new Throwable[1];
    Thread t = new Thread(null, () -> {
      try {
        r[0] = m.invoke(null, cp, List.of(id), asm, closure);
      } catch (InvocationTargetException e) {
        err[0] = e.getCause();
      } catch (Throwable e) {
        err[0] = e;
      }
    }, "t2f1-lift", stack);
    t.start();
    t.join();
    if (err[0] != null) {
      Throwable e = err[0];
      Throwable shown = e;
      for (Throwable x = e; x != null; x = x.getCause()) {
        if (x instanceof VirtualMachineError) {
          shown = x;
          break;
        }
      }
      boolean failure = e.getClass().getSimpleName().equals("LiftFailure");
      String kind = failure ? "a failure of the tool" : "throws " + e.getClass().getSimpleName();
      if (shown != e) {
        return kind + " (" + shown.getClass().getSimpleName() + ")";
      }
      // A stop of the reader (CF5, CF6: M5-T2-f1's reviewer step before round 1) is named with its rule and the rule's words, so that
      // the pin says which check stopped the class file, not only that the tool failed.
      String msg = failure ? String.valueOf(e.getMessage()) : "";
      // L12's failure of the tool when the analysis itself throws (round 2 of the diff's review): named with the throw at the root.
      if (failure && msg.contains("the method does not verify")) {
        Throwable root = e;
        while (root.getCause() != null && root.getCause() != root) {
          root = root.getCause();
        }
        return kind + " (L12: the analysis threw " + root.getClass().getSimpleName() + ")";
      }
      for (String cf : new String[] {"CF5", "CF6"}) {
        int at = msg.indexOf(cf + ": ");
        if (at >= 0) {
          return kind + " (" + msg.substring(at) + ")";
        }
      }
      return kind;
    }
    List<?> methods = (List<?>) r[0];
    if (closure) {
      int lifted = 0;
      for (Object x : methods) {
        if (x.getClass().getSimpleName().equals("Lifted")) {
          lifted++;
        }
      }
      return methods.size() + " records, " + lifted + " lifted";
    }
    for (Object x : methods) {
      if (x.toString().contains(id)) {
        if (x.getClass().getSimpleName().equals("Refused")) {
          java.util.regex.Matcher mm = java.util.regex.Pattern.compile("code=([A-Z_]+)").matcher(x.toString());
          List<String> codes = new ArrayList<>();
          while (mm.find()) {
            codes.add(mm.group(1));
          }
          return "refused " + String.join(", ", codes);
        }
        return "lifted";
      }
    }
    return "no record";
  }
}
