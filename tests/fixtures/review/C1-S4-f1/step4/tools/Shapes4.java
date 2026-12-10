import achates.evidence.MonitorRun;
import java.nio.file.*;
import java.util.*;
import javax.tools.ToolProvider;
import org.objectweb.asm.*;

/**
 * C1-S4-f1, reviewer's step 4: the JDK-call wrapper on shapes the module tests do not hold, run through MonitorRun as a
 * witness runs (define, verify, run, the session balanced). Each shape's witness checks the values the code computes, so a
 * wrapper that changed what the code does fails the run. Not a fixture: a driver (no marker).
 *
 *   java -cp <classes>:<install>/lib/* Shapes4 <scratch dir> [main]
 *
 * Without "main" each shape must give the line of WANT; with "main" (main's Weave first on the class path) the lines are
 * printed for comparison only: what moves is the JDK token alone.
 */
public final class Shapes4 {
  static final String SOURCE = """
      package rv4;
      import java.lang.invoke.*;
      import java.util.*;
      import java.util.concurrent.FutureTask;
      import java.util.function.*;

      public class S {
        // A JDK-named callback that returns a value, with an uninitialized object below it on the operand stack.
        static int uninit(ToIntBiFunction<int[], int[]> fn, int[] a) { return new Holder(fn.applyAsInt(a, a)).v; }
        static void uninitRun() { int[] a = {1, 2, 3}; if (uninit(new Shift(), a) != 7 || a[1] != 1) throw new AssertionError(); }

        // Signature-polymorphic calls: MethodHandle.invokeExact (to a JDK method and with wide operands), VarHandle.
        static final MethodHandle COPY, WIDE;
        static final VarHandle AA = MethodHandles.arrayElementVarHandle(int[].class);
        static {
          try {
            COPY = MethodHandles.lookup().findStatic(System.class, "arraycopy",
                MethodType.methodType(void.class, Object.class, int.class, Object.class, int.class, int.class));
            WIDE = MethodHandles.lookup().findStatic(Math.class, "addExact", MethodType.methodType(long.class, long.class, long.class));
          } catch (ReflectiveOperationException e) { throw new ExceptionInInitializerError(e); }
        }
        static void poly(int[] a) throws Throwable {
          COPY.invokeExact((Object) a, 0, (Object) a, 1, 1);
          long r = (long) WIDE.invokeExact(40L, 2L);
          if (r != 42L) throw new AssertionError("wide");
          AA.set(a, 2, 9);
          int old = (int) AA.getAndAdd(a, 2, 1);
          if (old != 9 || a[2] != 10) throw new AssertionError("varhandle");
        }
        static void polyRun() throws Throwable { int[] a = {1, 2, 3}; poly(a); if (a[1] != 1) throw new AssertionError(); }

        // A synchronized block whose second JDK call throws out of it.
        static final Object LOCK = new Object();
        static void sync(int[] a) {
          try { synchronized (LOCK) { System.arraycopy(a, 0, a, 1, 1); System.arraycopy(a, 0, a, 9, 1); } }
          catch (IndexOutOfBoundsException e) { }
          if (Thread.holdsLock(LOCK)) throw new AssertionError("lock held");
        }
        static void syncRun() { int[] a = {1, 2, 3}; sync(a); if (a[1] != 1) throw new AssertionError(); }

        // A loop whose handler catches a JDK throw each round and goes on.
        static void loop(int[] a) {
          for (int i = 0; i < 3; i++) {
            try { System.arraycopy(a, 0, a, 1 + i, 1); System.arraycopy(a, 0, a, 9, 1); }
            catch (ArrayIndexOutOfBoundsException e) { a[0]++; }
          }
        }
        static void loopRun() { int[] a = {1, 2, 3, 4, 5}; loop(a); if (a[0] != 4 || a[1] != 1 || a[2] != 2 || a[3] != 3) throw new AssertionError(Arrays.toString(a)); }

        // A JDK call inside a fixture callback that a JDK call made: the inner token is the only overlap.
        static void nested(int[] a, int[] b) { Arrays.setAll(a, new Inner(b)); }
        static void nestedRun() { int[] a = {0, 0}, b = {1, 2}; nested(a, b); if (b[1] != 1 || a[0] != 1) throw new AssertionError(); }

        // A JDK call in a lambda body (a synthetic fixture method) called back by the JDK.
        static void lambda(int[] a) { Arrays.setAll(a, i -> { System.arraycopy(a, 0, a, 1, 1); return a[i]; }); }
        static void lambdaRun() { lambda(new int[] {5, 6}); }

        // A JDK call in a fixture interface's default method.
        static void dflt(Mover m, int[] a) { m.move(a); }
        static void dfltRun() { int[] a = {1, 2}; dflt(new Mover(), a); if (a[1] != 1) throw new AssertionError(); }

        // Calls that must survive the wrapper: a null receiver, interface statics, array clones, wide operands, receivers.
        static void plain(int[] a) {
          Object o = null;
          try { o.hashCode(); throw new AssertionError("no NPE"); } catch (NullPointerException e) { }
          List<int[]> l = List.of(a, a);
          if (l.size() != 2 || l.get(1) != a) throw new AssertionError("list");
          Object[] objs = {a}; int[][] rows = {a};
          if (objs.clone()[0] != a || rows.clone()[0] != a || a.clone()[0] != a[0]) throw new AssertionError("clone");
          if (Math.fma(1.0, 2.0, 3.0) != 5.0 || Long.compare(1L, 2L) != -1 || !String.valueOf(new char[] {'x', 'y'}, 1, 1).equals("y"))
            throw new AssertionError("wide");
          String s = new StringBuilder().append(1L).append(2.5d).append('c').append(a.length).toString();
          if (!s.equals("12.5c2")) throw new AssertionError(s);
        }
        static void plainRun() { plain(new int[] {1, 2}); }

        // The receiver alone makes the overlap: a fixture List whose field is the array that the JDK's toArray writes.
        static void recv(Object[] arr) { Bag bag = new Bag(arr); bag.add("x"); ((List<Object>) bag).toArray(arr); }
        static void recvRun() { Object[] arr = {"p", "q", "r"}; recv(arr); if (arr[0] != "x" || arr[1] != null || arr[2] != "r") throw new AssertionError(); }

        // kotlinc's pre-super handler (tools/kt/KPre.kt), assembled: rv4.KLike.
        static void kLikeRun() { int[] a = {1, 2, 3}; new KLike(a); if (a[1] != 1) throw new AssertionError(); }
        static void kLikeThrowRun() { int[] a = {1, 2, 3}; new KLike(a, true); if (a[1] != 2) throw new AssertionError(); }

        // A fixture callback that throws inside a JDK call that catches it (FutureTask), and one on another thread.
        static void swallowed(int[] a) throws Exception {
          FutureTask<Integer> f = new FutureTask<>(new Thrower(a));
          f.run();
          if (!f.isDone()) throw new AssertionError();
          Thread t = new Thread(new Writer(a)); t.start(); t.join();
          if (a[1] != 7) throw new AssertionError();
        }
        static void swallowedRun() throws Exception { swallowed(new int[] {1, 2}); }

        // Constructors of rv4.Pre (assembled): a JDK call before super(), one that throws there, one under a pre-super handler.
        static void preRun() { int[] a = {1, 2, 3}; new Pre(a); if (a[1] != 1) throw new AssertionError(); }
        static void preThrowRun() {
          int[] a = {1, 2, 3};
          try { new Pre(a, true); throw new AssertionError("no throw"); } catch (ArrayIndexOutOfBoundsException e) { }
        }
        static void preHandlerRun() {
          int[] a = {1, 2, 3};
          try { new PreH(a, 0); throw new AssertionError("no throw"); } catch (ArrayIndexOutOfBoundsException e) { }
          if (a[1] != 1) throw new AssertionError();
        }
        static void preHandler2Run() {
          int[] a = {1, 2, 3};
          try { new PreH2(a, 0); throw new AssertionError("no throw"); } catch (ArrayIndexOutOfBoundsException e) { }
          if (a[1] != 1) throw new AssertionError();
        }
        static void postHandlerRun() { int[] a = {1, 2, 3}; new Pre(a, 0L); if (a[1] != 1) throw new AssertionError(); }
      }
      class St {
        // A JDK write to a static array, in the static-write mode (a class of its own: every class of the run is snapshot).
        static int[] T = {1, 2, 3};
        static void stat() { System.arraycopy(T, 0, T, 1, 1); }
        static void statRun() { stat(); if (T[1] != 1) throw new AssertionError(); }
      }
      class Bag extends ArrayList<Object> { final Object[] row; Bag(Object[] row) { this.row = row; } }
      class Holder { final int v; Holder(int v) { this.v = v; } }
      class Shift implements ToIntBiFunction<int[], int[]> {
        public int applyAsInt(int[] x, int[] y) { System.arraycopy(x, 0, y, 1, 1); return 7; }
      }
      class Inner implements IntUnaryOperator {
        final int[] b; Inner(int[] b) { this.b = b; }
        public int applyAsInt(int i) { if (i == 0) System.arraycopy(b, 0, b, 1, 1); return b[0]; }
      }
      interface Moves { default void move(int[] x) { System.arraycopy(x, 0, x, 1, 1); } }
      class Mover implements Moves { }
      class Thrower implements java.util.concurrent.Callable<Integer> {
        final int[] a; Thrower(int[] a) { this.a = a; }
        public Integer call() { System.arraycopy(a, 0, a, 9, 1); return 0; }
      }
      class Writer implements Runnable {
        final int[] a; Writer(int[] a) { this.a = a; }
        public void run() { a[1] = 7; }
      }
      """;

  /** rv4/Pre: four constructors, assembled, since javac puts no statement before super(). */
  static byte[] pre() {
    ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
    w.visit(Opcodes.V21, Opcodes.ACC_SUPER, "rv4/Pre", null, "java/lang/Object", null);
    // Pre(int[] a): System.arraycopy(a, 0, a, 1, 2) before super().
    MethodVisitor m = w.visitMethod(0, "<init>", "([I)V", null, null);
    m.visitCode(); copy(m, 1, 2); superInit(m); m.visitInsn(Opcodes.RETURN); m.visitMaxs(0, 0); m.visitEnd();
    // Pre(int[] a, boolean t): System.arraycopy(a, 0, a, 9, 1) before super(): throws out of the constructor.
    m = w.visitMethod(0, "<init>", "([IZ)V", null, null);
    m.visitCode(); copy(m, 9, 1); superInit(m); m.visitInsn(Opcodes.RETURN); m.visitMaxs(0, 0); m.visitEnd();
    // Pre(int[] a, long k): super(); try { arraycopy(a, 0, a, 1, 1); arraycopy(a, 0, a, 9, 1); } catch (AIOOBE e) { }
    m = w.visitMethod(0, "<init>", "([IJ)V", null, null);
    m.visitCode(); superInit(m);
    Label s2 = new Label(), e2 = new Label(), h2 = new Label(), out = new Label();
    m.visitTryCatchBlock(s2, e2, h2, "java/lang/ArrayIndexOutOfBoundsException");
    m.visitLabel(s2); copy(m, 1, 1); copy(m, 9, 1); m.visitLabel(e2); m.visitJumpInsn(Opcodes.GOTO, out);
    m.visitLabel(h2); m.visitInsn(Opcodes.POP);
    m.visitLabel(out); m.visitInsn(Opcodes.RETURN);
    m.visitMaxs(0, 0); m.visitEnd();
    w.visitEnd();
    return w.toByteArray();
  }
  /** rv4/PreH: a handler over pre-super code, placed after super() in the code array (a class of its own: main's weave and
   *  the branch's both leave it unverifiable, so it would fail every class set it is in). */
  static byte[] preH() {
    ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
    w.visit(Opcodes.V21, Opcodes.ACC_SUPER, "rv4/PreH", null, "java/lang/Object", null);
    MethodVisitor m;
    // PreH(int[] a, int k): try { arraycopy(a, 0, a, 1, 1); arraycopy(a, 0, a, 9, 1); } catch (Throwable t) { throw t; } before super().
    m = w.visitMethod(0, "<init>", "([II)V", null, null);
    m.visitCode();
    Label s = new Label(), e = new Label(), h = new Label();
    m.visitTryCatchBlock(s, e, h, "java/lang/Throwable");
    m.visitLabel(s); copy(m, 1, 1); copy(m, 9, 1); m.visitLabel(e);
    superInit(m); m.visitInsn(Opcodes.RETURN);
    m.visitLabel(h); m.visitInsn(Opcodes.ATHROW);
    m.visitMaxs(0, 0); m.visitEnd();
    w.visitEnd();
    return w.toByteArray();
  }
  /** rv4/PreH2: the same pre-super handler placed first in the code array, before super(): outside the weave's catch-all. */
  static byte[] preH2() {
    ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
    w.visit(Opcodes.V21, Opcodes.ACC_SUPER, "rv4/PreH2", null, "java/lang/Object", null);
    MethodVisitor m = w.visitMethod(0, "<init>", "([II)V", null, null);
    m.visitCode();
    Label s = new Label(), e = new Label(), h = new Label(), body = new Label();
    m.visitTryCatchBlock(s, e, h, "java/lang/Throwable");
    m.visitJumpInsn(Opcodes.GOTO, body);
    m.visitLabel(h); m.visitInsn(Opcodes.ATHROW);
    m.visitLabel(body);
    m.visitLabel(s); copy(m, 1, 1); copy(m, 9, 1); m.visitLabel(e);
    superInit(m); m.visitInsn(Opcodes.RETURN);
    m.visitMaxs(0, 0); m.visitEnd();
    w.visitEnd();
    return w.toByteArray();
  }
  /** rv4/KLike: kotlinc's layout for a try in a delegation call's argument (javap of tools/kt/KPre.kt): uninitializedThis spilled
   *  to a local and on the stack across the JDK call, the handler before super() in the code array, going on to super(). */
  static byte[] kLike() {
    ClassWriter w = new ClassWriter(ClassWriter.COMPUTE_FRAMES);
    w.visit(Opcodes.V21, Opcodes.ACC_SUPER, "rv4/KLike", null, "java/lang/Object", null);
    for (String desc : List.of("([I)V", "([IZ)V")) {
      MethodVisitor m = w.visitMethod(0, "<init>", desc, null, null);
      m.visitCode();
      int self = desc.equals("([I)V") ? 2 : 3;
      Label s = new Label(), e = new Label(), h = new Label(), after = new Label();
      m.visitTryCatchBlock(s, e, h, "java/lang/IndexOutOfBoundsException");
      m.visitVarInsn(Opcodes.ALOAD, 0); m.visitVarInsn(Opcodes.ASTORE, self);
      m.visitLabel(s); m.visitVarInsn(Opcodes.ALOAD, self);
      if (desc.equals("([I)V")) copy(m, 1, 1); else copy(m, 9, 1);
      m.visitLabel(e); m.visitJumpInsn(Opcodes.GOTO, after);
      m.visitLabel(h); m.visitInsn(Opcodes.POP); m.visitVarInsn(Opcodes.ALOAD, self);
      m.visitLabel(after); m.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
      m.visitInsn(Opcodes.RETURN); m.visitMaxs(0, 0); m.visitEnd();
    }
    w.visitEnd();
    return w.toByteArray();
  }
  static void copy(MethodVisitor m, int to, int n) {
    m.visitVarInsn(Opcodes.ALOAD, 1); m.visitInsn(Opcodes.ICONST_0); m.visitVarInsn(Opcodes.ALOAD, 1);
    m.visitIntInsn(Opcodes.BIPUSH, to); m.visitIntInsn(Opcodes.BIPUSH, n);
    m.visitMethodInsn(Opcodes.INVOKESTATIC, "java/lang/System", "arraycopy", "(Ljava/lang/Object;ILjava/lang/Object;II)V", false);
  }
  static void superInit(MethodVisitor m) {
    m.visitVarInsn(Opcodes.ALOAD, 0); m.visitMethodInsn(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
  }

  record Shape(String witness, String cls, String name, String desc, List<Integer> writes, MonitorRun.Mode mode, String want) {}

  static final List<Shape> SHAPES = List.of(
      new Shape("uninitRun", "rv4/S", "uninit", "(Ljava/util/function/ToIntBiFunction;[I)I", List.of(0, 1), MonitorRun.Mode.MONITOR, "ok 1 [5] 4f"),
      new Shape("polyRun", "rv4/S", "poly", "([I)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [5] 1f"),
      new Shape("syncRun", "rv4/S", "sync", "([I)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [5] 1f"),
      new Shape("loopRun", "rv4/S", "loop", "([I)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [5] 3f"),
      new Shape("nestedRun", "rv4/S", "nested", "([I[I)V", List.of(0, 1), MonitorRun.Mode.MONITOR, "ok 1 [5] 1f"),
      new Shape("lambdaRun", "rv4/S", "lambda", "([I)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [5] 1f"),
      new Shape("dfltRun", "rv4/S", "dflt", "(Lrv4/Mover;[I)V", List.of(0, 1), MonitorRun.Mode.MONITOR, "ok 1 [5] 1f"),
      new Shape("recvRun", "rv4/S", "recv", "([Ljava/lang/Object;)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [5] 1f"),
      new Shape("plainRun", "rv4/S", "plain", "([I)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [] 0f"),
      new Shape("swallowedRun", "rv4/S", "swallowed", "([I)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [] 0f"),
      new Shape("statRun", "rv4/St", "stat", "()V", List.of(), MonitorRun.Mode.STATIC_WRITE, "ok 1 [] 0f static changed"),
      new Shape("preRun", "rv4/Pre", "<init>", "([I)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [5] 1f"),
      new Shape("preThrowRun", "rv4/Pre", "<init>", "([IZ)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [] 0f"),
      new Shape("preHandlerRun", "rv4/PreH", "<init>", "([II)V", List.of(0), MonitorRun.Mode.MONITOR, "failed: could not run: java.lang.VerifyError"),
      new Shape("preHandler2Run", "rv4/PreH2", "<init>", "([II)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [5] 1f"),
      new Shape("postHandlerRun", "rv4/Pre", "<init>", "([IJ)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [5] 1f"),
      new Shape("kLikeRun", "rv4/KLike", "<init>", "([I)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [5] 1f"),
      new Shape("kLikeThrowRun", "rv4/KLike", "<init>", "([IZ)V", List.of(0), MonitorRun.Mode.MONITOR, "ok 1 [] 0f"));

  public static void main(String[] a) throws Exception {
    Path dir = Path.of(a[0]);
    boolean main = a.length > 1 && a[1].equals("main");
    Path src = dir.resolve("src/rv4/S.java");
    Files.createDirectories(src.getParent()); Files.writeString(src, SOURCE);
    Path out = dir.resolve("classes");
    Files.createDirectories(out.resolve("rv4"));
    Files.write(out.resolve("rv4/Pre.class"), pre());
    Files.write(out.resolve("rv4/PreH.class"), preH());
    Files.write(out.resolve("rv4/PreH2.class"), preH2());
    Files.write(out.resolve("rv4/KLike.class"), kLike());
    if (ToolProvider.getSystemJavaCompiler().run(null, null, null, "-g", "-d", out.toString(), "-cp", out.toString(), src.toString()) != 0)
      throw new IllegalStateException("javac");
    var classes = new ArrayList<String>();
    try (var s = Files.list(out.resolve("rv4"))) {
      s.map(p -> "rv4." + p.getFileName().toString().replace(".class", "")).sorted().forEach(classes::add);
    }
    int bad = 0;
    for (Shape shape : SHAPES) {
      var target = new MonitorRun.Target(shape.cls(), shape.name(), shape.desc(), shape.writes());
      boolean st = shape.cls().equals("rv4/St");
      boolean h = shape.cls().equals("rv4/PreH");
      var set = st ? List.of("rv4.St") : classes.stream().filter(c -> h || !c.equals("rv4.PreH")).toList();
      var options = new MonitorRun.Options(shape.mode(), st ? "rv4.St" : "rv4.S", set,
          Set.of("rv4.Shift", "rv4.Inner", "rv4.Mover", "rv4.Thrower", "rv4.Writer", "rv4.Bag"), Set.of("java.lang.String", "rv4.Holder"));
      var result = MonitorRun.run(List.of(out), st ? "rv4/St" : "rv4/S", shape.witness(), List.of(target), options);
      var seen = result.seen().getFirst();
      String got = (result.failure() == null ? "ok" : "failed: " + result.failure()) + " " + seen.activations() + " " + seen.rules()
          + " " + seen.findings().size() + "f" + (seen.staticChanged() ? " static changed" : "");
      boolean pass = main || got.equals(shape.want()) || (shape.want().startsWith("failed:") && got.startsWith(shape.want()));
      if (!pass) bad++;
      System.out.printf("%-4s %-15s %-34s %s%s%n", pass ? (main ? "main" : "ok") : "FAIL", shape.witness(), shape.cls() + "#" + shape.name() + shape.desc(),
          got.length() > 160 ? got.substring(0, 160) + "..." : got, pass || main ? "" : "   (want " + shape.want() + ")");
      for (String f : seen.findings()) System.out.println("       " + f);
    }
    System.out.println(main ? "shapes4 (main's weave): printed" : bad == 0 ? "shapes4: ok" : "shapes4: FAIL " + bad);
    System.exit(bad == 0 ? 0 : 1);
  }
}
