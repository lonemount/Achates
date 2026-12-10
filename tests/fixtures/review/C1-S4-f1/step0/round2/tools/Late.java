import achates.evidence.MonitorRun;
import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Proxy;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Set;
import java.util.function.BiConsumer;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Type;
import static org.objectweb.asm.Opcodes.*;

/**
 * Step 0, round 2 of C1-S4-f1: the resolution's item 1 on constructed class files. The classes are written with ASM into a
 * class-path directory, then the product's own entry point, MonitorRun.run (the call EvidenceJudge makes, in its own JVM),
 * runs the witness, twice in one JVM where the case says so. Which weave runs is chosen by the class path: put one of
 * variants.sh's builds of achates.evidence before the install's lib/*.
 *
 *   java -cp '<scratch>/v/<variant>:<install>/lib/*' Late.java <case> <class-path dir>
 *
 * Cases (each in a JVM of its own, so that JVM-wide state starts empty):
 *   lookup  the owner names of question 1 through the weave's two loaders: the hierarchy lookup the weave makes, the platform
 *           loader alone, the run's loader (parent first, the Probe exception), and the class's module layer; then the same
 *           names again after this JVM made two proxies, one defined by the boot loader and one by the platform loader
 *   L0      a site whose owner (jdk/proxy1/$Proxy0) no loader gives when the site runs: the JVM's NoClassDefFoundError
 *   L1      the same site; the witness first makes a proxy of BiConsumer defined by the boot loader (Proxy.newProxyInstance
 *           with a null loader), whose class is jdk.proxy1.$Proxy0, then calls the site with one row under both arguments;
 *           the handler, a fixture method, writes the row. Run A and run B: the same witness, the same inputs, one JVM
 *   L2      L1 with the platform loader as the proxy's loader
 *   L3 L3r  two parts of one fixture (t and u, the same code; the witness calls both), each its own run and key, as
 *           EvidenceJudge runs a fixture's monitor parts one after another in one process; L3r swaps the parts' order
 *   V       L1's site without the checkcast: the verifier must load the owner to check the receiver (JVMS 4.10.1.2)
 *   P       a fixture method that calls achates/evidence/Probe itself (the run's loader hands out the tool's class)
 *   M0 M1 M2  one method with a site whose owner loads no class (missing/Owner) beside an equal-path System.arraycopy:
 *           M0 never runs the site, M1 runs it inside a fixture handler, M2 runs it outside any handler
 */
public final class Late {
  static final String OWNER = "jdk/proxy1/$Proxy0";
  static Path cp;

  public static void main(String[] args) throws Exception {
    String c = args[0];
    cp = Path.of(args[1]);
    Files.createDirectories(cp);
    switch (c) {
      case "lookup" -> lookup();
      case "L0" -> { proxyCase("none", true); twice("probe/LateDriver", "w", List.of(target("probe/Late", "t", "(Ljava/lang/Object;[[III)V", 1)), "probe.H", "probe.Late", "probe.LateDriver"); }
      case "L1" -> { proxyCase("null", true); twice("probe/LateDriver", "w", List.of(target("probe/Late", "t", "(Ljava/lang/Object;[[III)V", 1)), "probe.H", "probe.Late", "probe.LateDriver"); }
      case "L2" -> { proxyCase("platform", true); twice("probe/LateDriver", "w", List.of(target("probe/Late", "t", "(Ljava/lang/Object;[[III)V", 1)), "probe.H", "probe.Late", "probe.LateDriver"); }
      case "L3" -> { proxyCase("null", true); var tu = new String[] {"probe.H", "probe.Late", "probe.LateDriver"};
        print("part t (run 1, its own key)", run("probe/LateDriver", "w", List.of(target("probe/Late", "t", "(Ljava/lang/Object;[[III)V", 1)), tu));
        print("part u (run 2, its own key)", run("probe/LateDriver", "w", List.of(target("probe/Late", "u", "(Ljava/lang/Object;[[III)V", 1)), tu)); }
      case "L3r" -> { proxyCase("null", true); var tu = new String[] {"probe.H", "probe.Late", "probe.LateDriver"};
        print("part u (run 1, its own key)", run("probe/LateDriver", "w", List.of(target("probe/Late", "u", "(Ljava/lang/Object;[[III)V", 1)), tu));
        print("part t (run 2, its own key)", run("probe/LateDriver", "w", List.of(target("probe/Late", "t", "(Ljava/lang/Object;[[III)V", 1)), tu)); }
      case "V" -> { proxyCase("null", false); twice("probe/LateDriver", "w", List.of(target("probe/Late", "t", "(Ljava/lang/Object;[[III)V", 1)), "probe.H", "probe.Late", "probe.LateDriver"); }
      case "P" -> { forge(); twice("probe/ForgeDriver", "w", List.of(target("probe/Forge", "f", "([I)V", 0)), "probe.Forge", "probe.ForgeDriver"); }
      case "M0", "M1", "M2" -> { mixed(); once("probe/MixedDriver", "w" + c.charAt(1), List.of(target("probe/Mixed", "run", "([[IIII)V", 0)), "probe.Mixed", "probe.MixedDriver"); }
      default -> throw new IllegalArgumentException(c);
    }
  }

  static MonitorRun.Target target(String cls, String name, String desc, int writes) {
    return new MonitorRun.Target(cls, name, desc, List.of(writes));
  }

  static void twice(String driver, String method, List<MonitorRun.Target> targets, String... classes) {
    print("run A", run(driver, method, targets, classes));
    System.out.println("  after run A: " + OWNER + " by the boot loader: " + loaded(null) + "; by the platform loader: " + loaded(ClassLoader.getPlatformClassLoader()));
    print("run B", run(driver, method, targets, classes));
  }

  static void once(String driver, String method, List<MonitorRun.Target> targets, String... classes) {
    print("run", run(driver, method, targets, classes));
  }

  static MonitorRun.Result run(String driver, String method, List<MonitorRun.Target> targets, String... classes) {
    var options = new MonitorRun.Options(MonitorRun.Mode.MONITOR, driver, List.of(classes), Set.of(), Set.of());
    try {
      return MonitorRun.run(List.of(cp), driver, method, targets, options);
    } catch (IllegalArgumentException e) {   // EvidenceJudge.run's reading of a refusal thrown before the run
      return new MonitorRun.Result(e.getMessage(), List.of());
    }
  }

  static void print(String label, MonitorRun.Result r) {
    System.out.println("  " + label + ": failure=" + (r.failure() == null ? "none" : r.failure()));
    for (var s : r.seen()) System.out.println("    " + s.target().id() + ": " + s.activations() + " activation(s), rules " + s.rules() + ", findings " + s.findings());
  }

  static String loaded(ClassLoader parent) {
    try {
      Class<?> k = Class.forName(OWNER.replace('/', '.'), false, parent);
      return "yes (" + where(k) + ")";
    } catch (Throwable e) {
      return "no (" + e.getClass().getSimpleName() + ")";
    }
  }

  // ---- question 1: the names through the loaders ----

  static void lookup() throws Exception {
    write("probe/Orphan", cw -> cw.visit(V17, ACC_PUBLIC | ACC_SUPER, "probe/Orphan", null, "missing/Base", null));
    write("java/lang/Evil", cw -> cw.visit(V17, ACC_PUBLIC | ACC_SUPER, "java/lang/Evil", null, "java/lang/Object", null));
    write("javax/xml/Evil", cw -> cw.visit(V17, ACC_PUBLIC | ACC_SUPER, "javax/xml/Evil", null, "java/lang/Object", null));
    List<String> names = List.of("missing/Owner", "[Lmissing/Owner;", "probe/Orphan", "[Lprobe/Orphan;", "java/lang/Absent", "java/lang/Evil",
        "javax/xml/Evil", "jdk/incubator/vector/IntVector", "com/sun/tools/javac/Main", "achates/evidence/Probe", "[I",
        "java/lang/Object", "java/sql/DriverManager", "java/util/List", "jdk/proxy1/$Proxy0", "jdk/proxy2/$Proxy1");
    System.out.println("name | the weave's hierarchy lookup | item 1 | platform loader alone | the run's loader | module layer");
    for (String n : names) row(n);
    InvocationHandler h = (p, m, a) -> null;
    Object boot = Proxy.newProxyInstance(null, new Class<?>[] {BiConsumer.class}, h);
    Object platform = Proxy.newProxyInstance(ClassLoader.getPlatformClassLoader(), new Class<?>[] {Runnable.class}, h);
    System.out.println("-- this JVM made " + where(boot.getClass()) + " and " + where(platform.getClass()) + "; public: "
        + java.lang.reflect.Modifier.isPublic(boot.getClass().getModifiers()) + ", package exported: "
        + boot.getClass().getModule().isExported(boot.getClass().getPackageName()));
    for (String n : List.of("jdk/proxy1/$Proxy0", "jdk/proxy2/$Proxy1")) row(n);
  }

  static void row(String n) throws Exception {
    String hierarchy, decision, alone, run, layer = "-";
    try (var h = new URLClassLoader(new URL[] {cp.toUri().toURL()}, ClassLoader.getPlatformClassLoader());
         var r = new RunLoader(new URL[] {cp.toUri().toURL()})) {
      try {
        Class<?> k = Class.forName(n.replace('/', '.'), false, h);
        hierarchy = where(k);
        decision = k.getClassLoader() == null || k.getClassLoader() == ClassLoader.getPlatformClassLoader() ? "token" : "no token (not boot/platform)";
        Class<?> e = k; while (e.isArray()) e = e.getComponentType();
        layer = e.getModule().isNamed() ? (e.getModule().getLayer() == ModuleLayer.boot() ? "boot layer" : "not the boot layer (" + e.getModule().getName() + ")") : "unnamed";
      } catch (ClassNotFoundException | LinkageError e) {
        hierarchy = e.getClass().getSimpleName(); decision = "no token";
      } catch (Throwable e) {
        hierarchy = e.getClass().getSimpleName() + ": " + e.getMessage(); decision = "refuse";
      }
      alone = attempt(n, ClassLoader.getPlatformClassLoader());
      run = attempt(n, r);
    }
    System.out.println(n + " | " + hierarchy + " | " + decision + " | " + alone + " | " + run + " | " + layer);
  }

  static String attempt(String n, ClassLoader l) {
    try { return where(Class.forName(n.replace('/', '.'), false, l)); }
    catch (Throwable e) { return e.getClass().getSimpleName(); }
  }

  static String where(Class<?> k) {
    ClassLoader l = k.getClassLoader();
    String who = l == null ? "boot" : l == ClassLoader.getPlatformClassLoader() ? "platform" : l == ClassLoader.getSystemClassLoader() ? "app" : l.getClass().getSimpleName();
    return k.getName() + " by " + who;
  }

  /** MonitorRun's Loader as far as resolution goes: parent first (the platform loader), except the tool's Probe. */
  static final class RunLoader extends URLClassLoader {
    RunLoader(URL[] urls) { super(urls, ClassLoader.getPlatformClassLoader()); }
    @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
      if (name.equals("achates.evidence.Probe")) return achates.evidence.Probe.class;
      return super.loadClass(name, resolve);
    }
  }

  // ---- the class files ----

  interface Body { void accept(ClassWriter cw); }

  static void write(String name, Body body) throws Exception {
    ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS) {
      @Override protected String getCommonSuperClass(String a, String b) { return "java/lang/Object"; }
    };
    body.accept(cw);
    cw.visitEnd();
    Path f = cp.resolve(name + ".class");
    Files.createDirectories(f.getParent());
    Files.write(f, cw.toByteArray());
  }

  static void init(ClassWriter cw, String superName) {
    MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
    mv.visitCode(); mv.visitVarInsn(ALOAD, 0); mv.visitMethodInsn(INVOKESPECIAL, superName, "<init>", "()V", false);
    mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
  }

  static void rows(MethodVisitor mv) {   // int[][] { {1, 2, 3, 4}, {11, 12, 13, 14} }: a forest whose cells differ, so a shift changes them
    mv.visitInsn(ICONST_2); mv.visitTypeInsn(ANEWARRAY, "[I");
    for (int i = 0; i < 2; i++) {
      mv.visitInsn(DUP); mv.visitInsn(ICONST_0 + i); mv.visitInsn(ICONST_4); mv.visitIntInsn(NEWARRAY, T_INT);
      for (int k = 0; k < 4; k++) { mv.visitInsn(DUP); mv.visitInsn(ICONST_0 + k); mv.visitIntInsn(BIPUSH, 10 * i + k + 1); mv.visitInsn(IASTORE); }
      mv.visitInsn(AASTORE);
    }
  }

  /** probe/H (the handler: writes args[0][1]), probe/Late#t (the site), probe/LateDriver#w (makes the proxy, then calls t). */
  static void proxyCase(String loader, boolean checkcast) throws Exception {
    write("probe/H", cw -> {
      cw.visit(V17, ACC_PUBLIC | ACC_SUPER, "probe/H", null, "java/lang/Object", new String[] {"java/lang/reflect/InvocationHandler"});
      init(cw, "java/lang/Object");
      MethodVisitor mv = cw.visitMethod(ACC_PUBLIC, "invoke", "(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;", null, null);
      mv.visitCode();
      mv.visitVarInsn(ALOAD, 3); mv.visitInsn(ICONST_0); mv.visitInsn(AALOAD); mv.visitTypeInsn(CHECKCAST, "[I");
      mv.visitInsn(ICONST_1); mv.visitIntInsn(BIPUSH, 99); mv.visitInsn(IASTORE);
      mv.visitInsn(ACONST_NULL); mv.visitInsn(ARETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    });
    write("probe/Late", cw -> {
      cw.visit(V17, ACC_PUBLIC | ACC_SUPER, "probe/Late", null, "java/lang/Object", null);
      for (String name : List.of("t", "u")) {   // u is t again: a second part of the same fixture
        MethodVisitor mv = cw.visitMethod(ACC_PUBLIC | ACC_STATIC, name, "(Ljava/lang/Object;[[III)V", null, null);
        mv.visitCode();
        mv.visitVarInsn(ALOAD, 0);
        if (checkcast) mv.visitTypeInsn(CHECKCAST, OWNER);
        mv.visitVarInsn(ALOAD, 1); mv.visitVarInsn(ILOAD, 2); mv.visitInsn(AALOAD);
        mv.visitVarInsn(ALOAD, 1); mv.visitVarInsn(ILOAD, 3); mv.visitInsn(AALOAD);
        mv.visitMethodInsn(INVOKEVIRTUAL, OWNER, "accept", "(Ljava/lang/Object;Ljava/lang/Object;)V", false);
        mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
      }
    });
    write("probe/LateDriver", cw -> {
      cw.visit(V17, ACC_SUPER, "probe/LateDriver", null, "java/lang/Object", null);
      MethodVisitor mv = cw.visitMethod(ACC_STATIC, "w", "()V", null, null);
      mv.visitCode();
      if (loader.equals("none")) {
        mv.visitTypeInsn(NEW, "java/lang/Object"); mv.visitInsn(DUP); mv.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
      } else {
        if (loader.equals("null")) mv.visitInsn(ACONST_NULL);
        else mv.visitMethodInsn(INVOKESTATIC, "java/lang/ClassLoader", "getPlatformClassLoader", "()Ljava/lang/ClassLoader;", false);
        mv.visitInsn(ICONST_1); mv.visitTypeInsn(ANEWARRAY, "java/lang/Class");
        mv.visitInsn(DUP); mv.visitInsn(ICONST_0); mv.visitLdcInsn(Type.getObjectType("java/util/function/BiConsumer")); mv.visitInsn(AASTORE);
        mv.visitTypeInsn(NEW, "probe/H"); mv.visitInsn(DUP); mv.visitMethodInsn(INVOKESPECIAL, "probe/H", "<init>", "()V", false);
        mv.visitMethodInsn(INVOKESTATIC, "java/lang/reflect/Proxy", "newProxyInstance",
            "(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;", false);
      }
      mv.visitVarInsn(ASTORE, 0);
      rows(mv); mv.visitVarInsn(ASTORE, 1);
      mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ALOAD, 1); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_1);
      mv.visitMethodInsn(INVOKESTATIC, "probe/Late", "t", "(Ljava/lang/Object;[[III)V", false);
      mv.visitVarInsn(ALOAD, 0); rows(mv); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_1);
      mv.visitMethodInsn(INVOKESTATIC, "probe/Late", "u", "(Ljava/lang/Object;[[III)V", false);
      mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    });
  }

  /** probe/Forge#f(a): the tool's own token around a write of a, opened by fixture code; probe/ForgeDriver#w. */
  static void forge() throws Exception {
    write("probe/Forge", cw -> {
      cw.visit(V17, ACC_PUBLIC | ACC_SUPER, "probe/Forge", null, "java/lang/Object", null);
      MethodVisitor mv = cw.visitMethod(ACC_STATIC, "f", "([I)V", null, null);
      mv.visitCode();
      mv.visitInsn(ICONST_M1); mv.visitInsn(ACONST_NULL); mv.visitInsn(ICONST_2); mv.visitTypeInsn(ANEWARRAY, "java/lang/Object");
      mv.visitInsn(DUP); mv.visitInsn(ICONST_0); mv.visitVarInsn(ALOAD, 0); mv.visitInsn(AASTORE);
      mv.visitInsn(DUP); mv.visitInsn(ICONST_1); mv.visitVarInsn(ALOAD, 0); mv.visitInsn(AASTORE);
      mv.visitMethodInsn(INVOKESTATIC, "achates/evidence/Probe", "open", "(ILjava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;", false);
      mv.visitVarInsn(ASTORE, 1);
      mv.visitVarInsn(ALOAD, 0); mv.visitInsn(ICONST_0); mv.visitIntInsn(BIPUSH, 7); mv.visitInsn(IASTORE);
      mv.visitVarInsn(ALOAD, 1); mv.visitInsn(ACONST_NULL);
      mv.visitMethodInsn(INVOKESTATIC, "achates/evidence/Probe", "close", "(Ljava/lang/Object;Ljava/lang/Object;)V", false);
      mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    });
    write("probe/ForgeDriver", cw -> {
      cw.visit(V17, ACC_SUPER, "probe/ForgeDriver", null, "java/lang/Object", null);
      MethodVisitor mv = cw.visitMethod(ACC_STATIC, "w", "()V", null, null);
      mv.visitCode(); mv.visitInsn(ICONST_2); mv.visitIntInsn(NEWARRAY, T_INT);
      mv.visitMethodInsn(INVOKESTATIC, "probe/Forge", "f", "([I)V", false);
      mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    });
  }

  /** probe/Mixed#run(m, i, j, mode): mode 1 runs missing/Owner.f() in a handler, mode 2 outside one; then arraycopy(m[i], 0, m[j], 1, 2). */
  static void mixed() throws Exception {
    write("probe/Mixed", cw -> {
      cw.visit(V17, ACC_PUBLIC | ACC_SUPER, "probe/Mixed", null, "java/lang/Object", null);
      MethodVisitor mv = cw.visitMethod(ACC_STATIC, "run", "([[IIII)V", null, null);
      Label from = new Label(), to = new Label(), handler = new Label(), after1 = new Label(), after2 = new Label();
      mv.visitCode();
      mv.visitTryCatchBlock(from, to, handler, "java/lang/Throwable");
      mv.visitVarInsn(ILOAD, 3); mv.visitInsn(ICONST_1); mv.visitJumpInsn(IF_ICMPNE, after1);
      mv.visitLabel(from); mv.visitMethodInsn(INVOKESTATIC, "missing/Owner", "f", "()V", false); mv.visitLabel(to);
      mv.visitJumpInsn(GOTO, after1);
      mv.visitLabel(handler); mv.visitInsn(POP);
      mv.visitLabel(after1);
      mv.visitVarInsn(ILOAD, 3); mv.visitInsn(ICONST_2); mv.visitJumpInsn(IF_ICMPNE, after2);
      mv.visitMethodInsn(INVOKESTATIC, "missing/Owner", "f", "()V", false);
      mv.visitLabel(after2);
      mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 1); mv.visitInsn(AALOAD); mv.visitInsn(ICONST_0);
      mv.visitVarInsn(ALOAD, 0); mv.visitVarInsn(ILOAD, 2); mv.visitInsn(AALOAD); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_2);
      mv.visitMethodInsn(INVOKESTATIC, "java/lang/System", "arraycopy", "(Ljava/lang/Object;ILjava/lang/Object;II)V", false);
      mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
    });
    write("probe/MixedDriver", cw -> {
      cw.visit(V17, ACC_SUPER, "probe/MixedDriver", null, "java/lang/Object", null);
      for (int mode = 0; mode < 3; mode++) {
        MethodVisitor mv = cw.visitMethod(ACC_STATIC, "w" + mode, "()V", null, null);
        mv.visitCode(); rows(mv); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_1); mv.visitInsn(ICONST_0 + mode);
        mv.visitMethodInsn(INVOKESTATIC, "probe/Mixed", "run", "([[IIII)V", false);
        mv.visitInsn(RETURN); mv.visitMaxs(0, 0); mv.visitEnd();
      }
    });
  }
}
