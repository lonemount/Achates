package review;

import java.lang.management.ManagementFactory;
import java.util.LinkedHashMap;
import java.util.Map;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;

import static org.objectweb.asm.Opcodes.*;

/**
 * Round 1 of M5-T2-f1's review (docs/reviews/M5-T2-f1.md, "Round 1"), on the branch's lifter from the CLI's install, by reflection
 * (Probe2f1's helpers). The property (L41): what the lifter writes is a function of the bytes it reads and of the pinned JVM; the
 * JVM's stack, heap and compiler mode are not inputs, and the heap one method's analyses hold is bounded by J7's V_L.
 *
 * <ul>
 *   <li><b>dims</b> (F1): {@code static int m(int)} with {@code newarray int; checkcast [^n I; checkcast [^n J} on one path and
 *       {@code newarray int; checkcast [^n I} on the other, both stored in local 1 and merged at the join. Nothing before step 3 reads
 *       the cast's dimensions (a CONSTANT_Class name is a Utf8 of up to 65,535 bytes; the JVM's 255 is asked at L12, after the rows), so
 *       the analysis's L36 question ({@code arrayAssignable}) and its merge ({@code mergeTypes}) recurse n levels, each copying the
 *       descriptor. The outcome by the text is the same refusal at every n (the type row {@code UNSUPPORTED_INSN:checkcast}, three times),
 *       in every compiler mode and on every heap that holds the run. run.sh runs it in a JVM of -Xmx32m under the default compiler and
 *       under -Xint: the pin says both give the refusal.
 *   <li><b>statics2</b> (O1, J6): {@code getstatic A; getstatic A; if_acmpne L; getstatic A; iconst_0; iconst_1; iastore; L: return 1}
 *       over an extracted table {@code static final int[] A = {1, 2, 3}}: L37's IDENTITY (a type row) and L38's STATIC_ARRAY_WRITE
 *       beside each other at step 3, as section 7 says ("beside them L38's row"); before J6 the step-1 row alone was listed.
 * </ul>
 *
 * <p>Usage: {@code Dims2f1 --dims <n>...} (one line per n), {@code Dims2f1 --statics2}. The heading names this JVM's mode and heap.
 */
public final class Dims2f1 {
  private Dims2f1() {}

  public static void main(String[] args) throws Exception {
    String mode = ManagementFactory.getRuntimeMXBean().getInputArguments().contains("-Xint") ? "-Xint" : "the default compiler";
    String heap = ManagementFactory.getRuntimeMXBean().getInputArguments().stream().filter(a -> a.startsWith("-Xmx")).findFirst().orElse("-Xmx?");
    if (args.length > 0 && args[0].equals("--statics2")) {
      System.out.println("== statics2 (" + mode + ", " + heap + "): an if_acmpne of two reads of an extracted table (L37, a type row) and an iastore into it (L38)");
      Map<String, byte[]> idx = new LinkedHashMap<>();
      idx.put("p/W", statics2());
      System.out.println("Statics2 p.W#m(I)I: " + Probe2f1.lift(idx, "p.W#m(I)I", 1L << 20));
      return;
    }
    if (args.length == 3 && (args[0].equals("--casts") || args[0].equals("--aaloads"))) {
      // round 2: a chain of k values of the analysis, each a distinct array type of about d dimensions, held by its frame (O1)
      int d = Integer.parseInt(args[1]);
      int k = Integer.parseInt(args[2]);
      boolean casts = args[0].equals("--casts");
      System.out.println("== " + (casts ? "casts" : "aaloads") + " (" + mode + ", " + heap + "): newarray int, then " + (casts
          ? k + " checkcasts alternating [^" + d + " I and [^" + d + " J (each a new value of the analysis, one per frame)"
          : "checkcast [^" + d + " I and " + k + " aaloads (each a new value, one dimension shorter, one per frame)"));
      Map<String, byte[]> idx = new LinkedHashMap<>();
      idx.put("p/C", casts ? casts(d, k) : aaloads(d, k));
      long t0 = System.nanoTime();
      String out = collapse(Probe2f1.lift(idx, "p.C#m(I)I", 1L << 20));
      System.out.println((casts ? "Casts " : "Aaloads ") + d + " x " + k + " (" + mode + ", " + heap + "): " + out + " [" + (System.nanoTime() - t0) / 1_000_000 + " ms]");
      return;
    }
    if (args.length == 2 && (args[0].equals("--call") || args[0].equals("--field"))) {
      // round 2: the other routes of a long array descriptor into step 3: a callee's parameter and return type, a static field's type
      int d = Integer.parseInt(args[1]);
      boolean call = args[0].equals("--call");
      System.out.println("== " + (call ? "call" : "field") + " (" + mode + ", " + heap + "): " + (call
          ? "aconst_null; invokestatic p/K.f([^" + d + " I)[^" + d + " I; astore_1; aload_1; ifnull L; return 0; L: return 1, f returning its argument"
          : "getstatic p/K.F : [^" + d + " I; astore_1; aload_1; ifnull L; return 0; L: return 1"));
      Map<String, byte[]> idx = new LinkedHashMap<>();
      idx.put("p/K", call ? call(d) : field(d));
      long t0 = System.nanoTime();
      String out = collapse(Probe2f1.lift(idx, "p.K#m(I)I", 1L << 20));
      System.out.println((call ? "Call " : "Field ") + d + " (" + mode + ", " + heap + "): " + out + " [" + (System.nanoTime() - t0) / 1_000_000 + " ms]");
      return;
    }
    if (args.length == 2 && args[0].equals("--descend")) {
      // round 2: a loop whose body aaloads local 1, a [^d I: the join at the head descends one dimension per pass (O2)
      int d = Integer.parseInt(args[1]);
      System.out.println("== descend (" + mode + ", " + heap + "): newarray int; checkcast [^" + d + " I; astore_1; L: aload_1; iconst_0; aaload; astore_1; iload_0; ifne L; return 1");
      Map<String, byte[]> idx = new LinkedHashMap<>();
      idx.put("p/E", descend(d));
      long t0 = System.nanoTime();
      String out = collapse(Probe2f1.lift(idx, "p.E#m(I)I", 1L << 20));
      System.out.println("Descend " + d + " (" + mode + ", " + heap + "): " + out + " [" + (System.nanoTime() - t0) / 1_000_000 + " ms]");
      return;
    }
    if (args.length == 0 || !args[0].equals("--dims")) {
      throw new IllegalArgumentException("usage: --dims <n>... | --statics2 | --casts <dims> <count> | --aaloads <dims> <count> | --descend <dims>");
    }
    System.out.println("== dims (" + mode + ", " + heap + "): checkcast [^n I then [^n J on one path (L36 asks arrayAssignable, n levels), "
        + "[^n I on the other, merged at the join (mergeTypes, n levels)");
    for (int i = 1; i < args.length; i++) {
      int n = Integer.parseInt(args[i]);
      Map<String, byte[]> idx = new LinkedHashMap<>();
      idx.put("p/X", dims(n));
      long t0 = System.nanoTime();
      String out = Probe2f1.lift(idx, "p.X#m(I)I", 1L << 20);
      System.out.println("Dims " + n + " (" + mode + ", " + heap + "): " + out + " [" + (System.nanoTime() - t0) / 1_000_000 + " ms]");
    }
  }

  /** {@code refused A, A, A, B} as {@code refused A x3, B}: a chain of k refused instructions lists k reasons. */
  static String collapse(String outcome) {
    if (!outcome.startsWith("refused ")) {
      return outcome;
    }
    String[] codes = outcome.substring("refused ".length()).split(", ");
    StringBuilder sb = new StringBuilder("refused ");
    for (int i = 0; i < codes.length; ) {
      int j = i;
      while (j < codes.length && codes[j].equals(codes[i])) {
        j++;
      }
      sb.append(i > 0 ? ", " : "").append(codes[i]).append(j - i > 1 ? " x" + (j - i) : "");
      i = j;
    }
    return sb.toString();
  }

  /** {@code p.C}: {@code iconst_1; newarray int}, then k {@code checkcast}s alternating {@code [^d I} and {@code [^d J}, then {@code pop; return 1}. */
  static byte[] casts(int d, int k) {
    ClassWriter cw = begin("p/C");
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(I)I", null, null);
    mv.visitCode();
    String a = "[".repeat(d);
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    for (int i = 0; i < k; i++) {
      mv.visitTypeInsn(CHECKCAST, a + (i % 2 == 0 ? "I" : "J"));
    }
    mv.visitInsn(POP);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    return end(cw, mv);
  }

  /** {@code p.C}: {@code iconst_1; newarray int; checkcast [^d I}, then k times {@code iconst_0; aaload}, then {@code pop; return 1}. */
  static byte[] aaloads(int d, int k) {
    ClassWriter cw = begin("p/C");
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(I)I", null, null);
    mv.visitCode();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitTypeInsn(CHECKCAST, "[".repeat(d) + "I");
    for (int i = 0; i < k; i++) {
      mv.visitInsn(ICONST_0);
      mv.visitInsn(AALOAD);
    }
    mv.visitInsn(POP);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    return end(cw, mv);
  }

  /** {@code p.E}: see {@code --descend}: the loop's join descends one dimension per pass of the fixpoint, d passes. */
  static byte[] descend(int d) {
    ClassWriter cw = begin("p/E");
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(I)I", null, null);
    mv.visitCode();
    Label loop = new Label();
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitTypeInsn(CHECKCAST, "[".repeat(d) + "I");
    mv.visitVarInsn(ASTORE, 1);
    mv.visitLabel(loop);
    mv.visitVarInsn(ALOAD, 1);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(AALOAD);
    mv.visitVarInsn(ASTORE, 1);
    mv.visitVarInsn(ILOAD, 0);
    mv.visitJumpInsn(IFNE, loop);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    return end(cw, mv);
  }

  private static MethodVisitor tail(MethodVisitor mv) {
    Label l = new Label();
    mv.visitVarInsn(ASTORE, 1);
    mv.visitVarInsn(ALOAD, 1);
    mv.visitJumpInsn(IFNULL, l);
    mv.visitInsn(ICONST_0);
    mv.visitInsn(IRETURN);
    mv.visitLabel(l);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    return mv;
  }

  /** {@code p.K}: {@code m} calls {@code static [^d I f([^d I)}, which returns its argument. */
  static byte[] call(int d) {
    ClassWriter cw = begin("p/K");
    String t = "[".repeat(d) + "I";
    MethodVisitor f = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "f", "(" + t + ")" + t, null, null);
    f.visitCode();
    f.visitVarInsn(ALOAD, 0);
    f.visitInsn(ARETURN);
    f.visitMaxs(0, 0);
    f.visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(I)I", null, null);
    mv.visitCode();
    mv.visitInsn(ACONST_NULL);
    mv.visitMethodInsn(INVOKESTATIC, "p/K", "f", "(" + t + ")" + t, false);
    return end(cw, tail(mv));
  }

  /** {@code p.K}: {@code m} reads {@code static [^d I F} (never written: null). */
  static byte[] field(int d) {
    ClassWriter cw = begin("p/K");
    String t = "[".repeat(d) + "I";
    cw.visitField(ACC_STATIC, "F", t, null, null).visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(I)I", null, null);
    mv.visitCode();
    mv.visitFieldInsn(GETSTATIC, "p/K", "F", t);
    return end(cw, tail(mv));
  }

  private static ClassWriter begin(String name) {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(49, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    return cw;
  }

  private static byte[] end(ClassWriter cw, MethodVisitor mv) {
    mv.visitMaxs(0, 0);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  /** {@code p.X}: see the class comment; n is the number of dimensions of the casts (a CONSTANT_Class name of n + 1 bytes). */
  static byte[] dims(int n) {
    ClassWriter cw = begin("p/X");
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(I)I", null, null);
    mv.visitCode();
    String a = "[".repeat(n);
    Label other = new Label();
    Label merge = new Label();
    mv.visitVarInsn(ILOAD, 0);
    mv.visitJumpInsn(IFEQ, other);
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitTypeInsn(CHECKCAST, a + "I");
    mv.visitTypeInsn(CHECKCAST, a + "J");
    mv.visitVarInsn(ASTORE, 1);
    mv.visitJumpInsn(GOTO, merge);
    mv.visitLabel(other);
    mv.visitInsn(ICONST_1);
    mv.visitIntInsn(NEWARRAY, T_INT);
    mv.visitTypeInsn(CHECKCAST, a + "I");
    mv.visitVarInsn(ASTORE, 1);
    mv.visitLabel(merge);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    return end(cw, mv);
  }

  /** {@code p.W}: {@code static final int[] A = {1, 2, 3}} (an extracted constant, L38.3) and the method of the class comment. */
  static byte[] statics2() {
    String name = "p/W";
    ClassWriter cw = begin(name);
    cw.visitField(ACC_STATIC | ACC_FINAL, "A", "[I", null, null).visitEnd();
    MethodVisitor clinit = cw.visitMethod(ACC_STATIC, "<clinit>", "()V", null, null);
    clinit.visitCode();
    clinit.visitInsn(ICONST_3);
    clinit.visitIntInsn(NEWARRAY, T_INT);
    for (int i = 0; i < 3; i++) {
      clinit.visitInsn(DUP);
      clinit.visitInsn(ICONST_0 + i);
      clinit.visitInsn(ICONST_1 + i);
      clinit.visitInsn(IASTORE);
    }
    clinit.visitFieldInsn(PUTSTATIC, name, "A", "[I");
    clinit.visitInsn(RETURN);
    clinit.visitMaxs(0, 0);
    clinit.visitEnd();
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "(I)I", null, null);
    mv.visitCode();
    Label l = new Label();
    mv.visitFieldInsn(GETSTATIC, name, "A", "[I");
    mv.visitFieldInsn(GETSTATIC, name, "A", "[I");
    mv.visitJumpInsn(IF_ACMPNE, l);
    mv.visitFieldInsn(GETSTATIC, name, "A", "[I");
    mv.visitInsn(ICONST_0);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IASTORE);
    mv.visitLabel(l);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    return end(cw, mv);
  }
}
