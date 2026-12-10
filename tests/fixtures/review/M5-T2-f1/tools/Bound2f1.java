package review;

import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

import static org.objectweb.asm.Opcodes.*;

/**
 * Reviewer step 0 of M5-T2-f1, <b>round 2</b> (plan/M5-tasks.md, "M5-T2-f1", step 0, round 2: J7 and the words T2-N1 to T2-N3;
 * decision "M5-T2-f1, the bound (J7)"; docs/notes/m5-t2-f1-bound.md). Record: docs/reviews/M5-T1-f1.md, "Step 0, M5-T2-f1, round 2".
 *
 * <p>J7 bounds a method's analyses by its size V(m) = (N + 1)(L + 1) (N the nodes of the instruction list, L = max_locals + max_stack),
 * a work count A and a class-path-walk count H, each "a function of the method's bytes, the class path and the pinned ASM ... a count
 * never reads a memo, a cache, another method or the run's order." Round 2 attacks that, with main's lifter (the CLI's install, by
 * reflection; the counts are not yet code, so the probes test main's observable outcome and the shapes the counts must bound). It
 * reuses {@link Probe2f1}'s helpers (same package): {@code world}, {@code classPath}, {@code binary}, {@code analysisCpu}, {@code run},
 * {@code min}, {@code ratio}.
 *
 * <p>Parts:
 * <ul>
 *   <li><b>--order</b> (round 2's "a run of the same methods in two orders", extended to "another method"): a small index of methods
 *       whose step-3 outcome rests on World's shared caches (two {@code checkcast}s that walk a hierarchy, one that cannot throw and
 *       one that can, beside a plain lift). Each method is lifted (a) alone in a fresh World, (b) with the others in id order, (c) with
 *       the others in reverse id order. The per-id outcome (lifted, or the refusal codes) must be the same in all three: the outcome is
 *       a function of the method's own bytes, not of the run's order or of another method in the run (round 1's F1 against N_L was the
 *       opposite, a per-class count). It also warms throwable/known/assignable so a memo, if one existed, would show.
 *   <li><b>--chain l...</b> (J7's third family member, docs/notes section 3): {@code static int m(int[] p0)} with l locals, the loop
 *       whose merge turns one local from null to int[] a pass, so the fixpoint runs ~l passes over ~2l instructions on frames of l + 1
 *       values: work ~ N x L x L ~ l^3, with no class path. For each l it prints V = (N + 1)(L + 1) read from the method before any
 *       analysis, the passes main's analysis runs, main's analyze+crossCheck CPU, and main's verdict (lifted). The CPU is bucketed as a
 *       ratio to the first l's, to show the l^3 growth: V alone does not bound this (A does).
 *   <li><b>--vjar jar</b> (round 2's "the corpora of the bound's note, section 2", one jar, independent of Work2f1): V = (N + 1)(L + 1)
 *       for every method with code, the max and the method, and the factor under V_L = 2^25. Real code is far from the limit.
 * </ul>
 */
public final class Bound2f1 {
  static final String PKG = "review/b2f1/";
  static final long V_L = 1L << 25;

  public static void main(String[] args) throws Exception {
    if (args.length > 0 && args[0].equals("--order")) {
      order();
      return;
    }
    if (args.length > 0 && args[0].equals("--chain")) {
      System.out.println("== chain: J7's third family member, static int m(int[]) with l locals; work ~ N x L x L ~ l^3, no class path");
      long base = 0;
      long vbase = 0;
      for (int a = 1; a < args.length; a++) {
        base = chain(Integer.parseInt(args[a]), base, vbase);
        if (vbase == 0) {
          vbase = base >>> 32; // not used; keep base as cpu only
        }
      }
      return;
    }
    if (args.length > 1 && args[0].equals("--vjar")) {
      vjar(args[1]);
      return;
    }
    order();
    System.out.println();
    System.out.println("== chain: J7's third family member, static int m(int[]) with l locals; work ~ N x L x L ~ l^3, no class path");
    long base = 0;
    for (int l : new int[] {64, 128, 256}) {
      base = chain(l, base, 0);
    }
  }

  // ---- --order: the outcome is a function of the method's own bytes, not of the run's order or of another method ----------------

  static void order() throws Exception {
    System.out.println("== order: the step-3 outcome of each method, lifted alone, with the others in id order, and in reverse order");
    Map<String, byte[]> idx = orderIndex();
    List<String> ids = List.of(
        binary(PKG + "M") + "#castOk(L" + PKG + "D;)I",
        binary(PKG + "M") + "#castBad(L" + PKG + "C;)I",
        binary(PKG + "M") + "#plain()I");
    // (a) each alone, in a fresh World each time.
    Map<String, String> alone = new TreeMap<>();
    for (String id : ids) {
      alone.put(id, liftAll(idx, List.of(id)).get(id));
    }
    // (b) all together, id order; (c) reverse.
    List<String> forward = new ArrayList<>(ids);
    java.util.Collections.sort(forward);
    List<String> reverse = new ArrayList<>(forward);
    java.util.Collections.reverse(reverse);
    Map<String, String> together = liftAll(idx, forward);
    Map<String, String> flipped = liftAll(idx, reverse);
    boolean same = true;
    for (String id : new TreeMap<>(alone).keySet()) {
      String a = alone.get(id);
      String b = together.get(id);
      String c = flipped.get(id);
      boolean agree = a.equals(b) && b.equals(c);
      same &= agree;
      System.out.println(short0(id) + ": alone " + a + "; in id order " + b + "; reversed " + c + " -> " + (agree ? "same" : "DIFFERS"));
    }
    System.out.println("Outcome a function of the method's own bytes, not the run's order or another method: " + (same ? "yes" : "NO"));
  }

  static String short0(String id) {
    int h = id.indexOf('#');
    int p = id.indexOf('(');
    return id.substring(h + 1, p);
  }

  /** C (object class), D extends C; M with castOk (D to C, cannot throw: lifted), castBad (C to D, can throw: refused), plain. */
  static Map<String, byte[]> orderIndex() {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    idx.put(PKG + "C", Probe2f1.plain(PKG + "C", "java/lang/Object"));
    idx.put(PKG + "D", Probe2f1.plain(PKG + "D", PKG + "C"));
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, PKG + "M", null, "java/lang/Object", null);
    // castOk(D d): aload d; checkcast C; pop; iconst_1; ireturn  (upcast cannot throw: L36, no row)
    MethodVisitor ok = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "castOk", "(L" + PKG + "D;)I", null, null);
    ok.visitCode();
    ok.visitVarInsn(ALOAD, 0);
    ok.visitTypeInsn(CHECKCAST, PKG + "C");
    ok.visitInsn(POP);
    ok.visitInsn(ICONST_1);
    ok.visitInsn(IRETURN);
    ok.visitMaxs(0, 0);
    ok.visitEnd();
    // castBad(C c): aload c; checkcast D; pop; iconst_1; ireturn  (downcast can throw: UNSUPPORTED_INSN:checkcast)
    MethodVisitor bad = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "castBad", "(L" + PKG + "C;)I", null, null);
    bad.visitCode();
    bad.visitVarInsn(ALOAD, 0);
    bad.visitTypeInsn(CHECKCAST, PKG + "D");
    bad.visitInsn(POP);
    bad.visitInsn(ICONST_1);
    bad.visitInsn(IRETURN);
    bad.visitMaxs(0, 0);
    bad.visitEnd();
    MethodVisitor pl = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "plain", "()I", null, null);
    pl.visitCode();
    pl.visitInsn(ICONST_1);
    pl.visitInsn(IRETURN);
    pl.visitMaxs(0, 0);
    pl.visitEnd();
    cw.visitEnd();
    idx.put(PKG + "M", cw.toByteArray());
    return idx;
  }

  /** main's Lifter.liftBlocks of several ids in one World (no closure); the per-id outcome: "lifted" or "refused CODE, CODE". */
  @SuppressWarnings({"unchecked", "rawtypes"})
  static Map<String, String> liftAll(Map<String, byte[]> idx, List<String> ids) throws Exception {
    Class<?> lifter = Class.forName("achates.lift.Lifter");
    Class<?> compiler = Class.forName("achates.ir.Ir$Compiler");
    Method m = lifter.getMethod("liftBlocks", Class.forName("achates.lift.ClassPath"), Collection.class, compiler, boolean.class);
    Object cp = Probe2f1.classPath(idx);
    Object asm = Enum.valueOf((Class) compiler, "assembler");
    List<?> records = (List<?>) m.invoke(null, cp, ids, asm, false);
    Map<String, String> out = new TreeMap<>();
    for (String id : ids) {
      out.put(id, outcome(records, id));
    }
    return out;
  }

  static String outcome(List<?> records, String id) {
    for (Object x : records) {
      String s = x.toString();
      if (s.contains(id)) {
        if (x.getClass().getSimpleName().equals("Refused")) {
          java.util.regex.Matcher mm = java.util.regex.Pattern.compile("code=([A-Z_]+)").matcher(s);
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

  // ---- --chain: the third family member, work ~ l^3 -----------------------------------------------------------------------------

  /** Returns the analyze+crossCheck CPU (ns) so the caller can bucket the next l as a ratio. */
  static long chain(int l, long base, long unused) throws Exception {
    Map<String, byte[]> idx = new LinkedHashMap<>();
    String c = PKG + "ch/Chain" + l;
    byte[] bytes = chainMethod(c, l);
    idx.put(c, bytes);
    // V and the passes, read from the method before any analysis.
    ClassNode cn = new ClassNode();
    new ClassReader(bytes).accept(cn, ClassReader.EXPAND_FRAMES);
    MethodNode mn = cn.methods.stream().filter(x -> x.name.equals("m")).findFirst().orElseThrow();
    long n = mn.instructions.size();
    long bigL = mn.maxLocals + mn.maxStack;
    long v = (n + 1) * (bigL + 1);
    long[] r = Probe2f1.min(Probe2f1.analysisCpu(idx, c, "m"), Probe2f1.analysisCpu(idx, c, "m"));
    if (base == 0) {
      base = r[0];
    }
    String verdict = Probe2f1.run(idx, binary(c) + "#m([I)I", 64L << 20, false);
    System.out.println("l " + l + ": N " + n + ", L " + bigL + ", V = (N+1)(L+1) = " + v + " (" + ratioV(v) + " V_L); passes ~ " + (l - 1)
        + "; main's verdict: " + verdict + " [CPU " + Probe2f1.ratio(r[0], base) + " the first l's]");
    return base;
  }

  static String ratioV(long v) {
    double f = (double) V_L / v;
    return f >= 1 ? ("1/" + Math.round(f) + " of") : (Math.round((double) v / V_L) + "x");
  }

  /**
   * static int m(int[] p0): locals 1..l-1 set to aconst_null; loop (frame types all l locals [I): shift local k to k+1 for
   * k = l-2..0, then aload 0; ifnonnull loop; iconst_1; ireturn. The merge at the loop head turns one local from null to [I a pass.
   */
  static byte[] chainMethod(String name, int l) {
    ClassWriter cw = new ClassWriter(0); // explicit maxs: we set them, and keep the StackMapTable we write
    cw.visit(65, ACC_PUBLIC | ACC_SUPER, name, null, "java/lang/Object", null);
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "([I)I", null, null);
    mv.visitCode();
    for (int k = 1; k < l; k++) {
      mv.visitInsn(ACONST_NULL);
      mv.visitVarInsn(ASTORE, k);
    }
    Label loop = new Label();
    mv.visitLabel(loop);
    Object[] locals = new Object[l];
    java.util.Arrays.fill(locals, "[I");
    mv.visitFrame(F_NEW, l, locals, 0, new Object[0]);
    for (int k = l - 2; k >= 0; k--) {
      mv.visitVarInsn(ALOAD, k);
      mv.visitVarInsn(ASTORE, k + 1);
    }
    mv.visitVarInsn(ALOAD, 0);
    mv.visitJumpInsn(IFNONNULL, loop);
    mv.visitInsn(ICONST_1);
    mv.visitInsn(IRETURN);
    mv.visitMaxs(1, l);
    mv.visitEnd();
    cw.visitEnd();
    return cw.toByteArray();
  }

  // ---- --vjar: max V over a jar of real code, far from V_L ------------------------------------------------------------------------

  static void vjar(String path) throws Exception {
    long maxV = 0;
    String where = "";
    long methods = 0;
    try (JarFile jar = new JarFile(path)) {
      var entries = jar.entries();
      while (entries.hasMoreElements()) {
        JarEntry e = entries.nextElement();
        if (!e.getName().endsWith(".class")) {
          continue;
        }
        ClassNode cn = new ClassNode();
        try (var in = jar.getInputStream(e)) {
          new ClassReader(in.readAllBytes()).accept(cn, ClassReader.EXPAND_FRAMES);
        } catch (RuntimeException ex) {
          continue;
        }
        for (MethodNode mn : cn.methods) {
          if (mn.instructions.size() == 0) {
            continue;
          }
          methods++;
          long nn = mn.instructions.size();
          long ll = mn.maxLocals + mn.maxStack;
          long v = (nn + 1) * (ll + 1);
          if (v > maxV) {
            maxV = v;
            where = cn.name + "#" + mn.name + mn.desc;
          }
        }
      }
    }
    System.out.println("== vjar " + path.substring(path.lastIndexOf('/') + 1) + ": V = (N+1)(L+1) over " + methods + " methods with code");
    System.out.println("max V " + maxV + " (" + where + "), V_L = " + V_L + " = " + (V_L / Math.max(maxV, 1)) + "x the max");
  }

  static String binary(String internal) {
    return internal.replace('/', '.');
  }
}
