package achates.evidence;

import static org.junit.jupiter.api.Assertions.*;

import java.io.IOException;
import java.lang.invoke.MethodHandles;
import java.lang.reflect.Proxy;
import java.net.URLClassLoader;
import java.nio.file.*;
import java.util.*;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.*;

/** Calls compiled in scratch space: builders do not write verdict fixtures. */
@Tag("fast")
class JdkCallTest {
  @TempDir static Path classes;
  static final String SOURCE = """
      package j;
      public class Calls {
        static void copy(int[][] m) { System.arraycopy(m[0], 0, m[0], 1, 2); }
        static void read(int[][] m) { java.util.Arrays.equals(m[0], m[0]); }
        static void value(String s) { java.util.Objects.equals(s, s); s.hashCode(); }
        static void cloneArray(int[] a) { if (a.clone()[0] != a[0]) throw new AssertionError(); }
        static void callback(int[] a) { java.util.Arrays.setAll(a, new Op(a, false)); }
        static void caught(int[] a) {
          try { java.util.Arrays.setAll(a, new Op(a, true)); }
          catch (IllegalStateException e) { a[0] = 1; }
        }
        static void escapes(int[] a) { java.util.Arrays.setAll(a, new Op(a, true)); }
        static void noWriteThrow(int[][] m) {
          try { System.arraycopy(m[0], 0, m[0], 0, -1); }
          catch (IndexOutOfBoundsException e) { m[0][0]++; }
        }
        static long wide(int[] a) { return Math.max((long)a[0], 5L) + (long)Math.max(2.0, 3.0); }
        static void virtual(int[][] m) {
          java.util.ArrayList<int[]> list = new java.util.ArrayList<>(); list.add(m[0]);
          if (list.get(0) != m[0]) throw new AssertionError();
        }
        static void iface(int[] a) {
          java.util.function.IntUnaryOperator op = new Op(a, false); op.applyAsInt(0);
        }
        static void application(int[] a) { Sub.put(a, a); }
        static void missing(int[] a, boolean execute, boolean caught) {
          if (caught) {
            try { MissingOwner.absent(); } catch (NoClassDefFoundError e) {}
          } else if (execute) MissingOwner.absent();
          System.arraycopy(a, 0, a, 1, 2);
        }
        static void missingUnusedRun() { missing(new int[]{1, 2, 3}, false, false); }
        static void missingCaughtRun() { missing(new int[]{1, 2, 3}, true, true); }
        static void missingEscapesRun() { missing(new int[]{1, 2, 3}, true, false); }
        static void badInterface(int[] a) { BadInterface.site(); }
        static void badInterfaceRun() { badInterface(new int[]{1}); }
        static void badInterfaceCaught(int[] a) {
          try { BadInterface.site(); } catch (IncompatibleClassChangeError e) {}
        }
        static void badInterfaceCaughtRun() { badInterfaceCaught(new int[]{1}); }
        static void copyRun() { copy(new int[][]{{1, 2, 3}}); }
        static void readRun() { read(new int[][]{{1, 2, 3}}); }
        static void valueRun() { value(new String("hello")); }
        static void cloneRun() { cloneArray(new int[]{1}); }
        static void callbackRun() { callback(new int[]{1, 2}); }
        static void caughtRun() { caught(new int[]{1, 2}); }
        static void escapesRun() { try { escapes(new int[]{1, 2}); } catch (IllegalStateException e) {} }
        static void noWriteThrowRun() { noWriteThrow(new int[][]{{1, 2}}); }
        static void nonForestRun() { int[] a = {1, 2, 3}; copy(new int[][]{a, a}); }
        static void wideRun() { if (wide(new int[]{1}) != 8) throw new AssertionError(); }
        static void virtualRun() { virtual(new int[][]{{1}}); }
        static void ifaceRun() { iface(new int[]{1}); }
        static void applicationRun() { application(new int[]{1}); }
      }
      class Op implements java.util.function.IntUnaryOperator {
        int[] a; boolean fail;
        Op(int[] a, boolean fail) { this.a = a; this.fail = fail; }
        public int applyAsInt(int i) {
          if (fail && i == 1) throw new IllegalStateException();
          return a[0] + 1;
        }
      }
      class Parent { static void put(int[] a, int[] b) { b[0]++; } }
      class Sub extends Parent { static { if (true) throw new AssertionError("initialized owner"); } }
      class AppList extends java.util.ArrayList<int[]> {
        static { if (true) throw new AssertionError("initialized inherited JDK owner"); }
      }
      class MissingOwner { static void absent() {} }
      class BadInterface { static void site() {} }
      """;

  @BeforeAll static void compile() throws Exception {
    Path src = classes.resolve("src/j/Calls.java");
    Files.createDirectories(src.getParent()); Files.writeString(src, SOURCE);
    assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null,
        "-g", "-d", classes.toString(), src.toString()));
    Files.delete(classes.resolve("j/MissingOwner.class"));
    Files.write(classes.resolve("j/BadInterface.class"), namedClass(
        call("java/lang/System", Opcodes.INVOKESTATIC, "gc", "()V", true), "j/BadInterface"));
    Files.write(classes.resolve("j/BrokenOwner.class"), emptyClass("j/BrokenOwner", "missing/Super"));
    Path imagePackage = classes.resolve("javax/xml/AchatesOutputOwner.class");
    Files.createDirectories(imagePackage.getParent());
    Files.write(imagePackage, emptyClass("javax/xml/AchatesOutputOwner", "java/lang/Object"));
  }

  private static MonitorRun.Seen run(String witness, String name, String desc) {
    var result = result(witness, name, desc);
    assertNull(result.failure(), result.failure());
    assertEquals(1, result.seen().getFirst().activations());
    return result.seen().getFirst();
  }

  private static MonitorRun.Result result(String witness, String name, String desc) {
    var target = new MonitorRun.Target("j/Calls", name, desc, List.of(0));
    var options = new MonitorRun.Options(MonitorRun.Mode.MONITOR, "j.Calls",
        List.of("j.Calls", "j.Op", "j.BadInterface"), Set.of("j.Op"), Set.of("java.lang.String"));
    return MonitorRun.run(List.of(classes), "j/Calls", witness, List.of(target), options);
  }

  @Test void directJdkWriteFindsOverlap() {
    var seen = run("copyRun", "copy", "([[I)V");
    assertEquals(List.of(5), seen.rules());
    assertEquals(List.of("rule 5: arg0[1] changed in an object shared by call arguments"), seen.findings());
  }

  @Test void readOnlyValuesAndNonForestInputsSupplyNoCheck5() {
    assertEquals(List.of(), run("readRun", "read", "([[I)V").rules());
    assertEquals(List.of(), run("valueRun", "value", "(Ljava/lang/String;)V").rules());
    assertFalse(run("nonForestRun", "copy", "([[I)V").rules().contains(5));
  }

  @Test void callbacksNestAndBothThrowPathsCloseBeforeTheHandlerWrites() {
    assertTrue(run("callbackRun", "callback", "([I)V").rules().contains(5));
    // setAll writes a[0] before throwing. The handler restores it, so the finding
    // proves the JDK token closed on entry to the handler, before restoration.
    assertTrue(run("caughtRun", "caught", "([I)V").rules().contains(5));
    assertTrue(run("escapesRun", "escapes", "([I)V").rules().contains(5));
    assertEquals(List.of(), run("noWriteThrowRun", "noWriteThrow", "([[I)V").rules());
  }

  @Test void arrayReceiverAndWideOrReferenceResultsSurviveTheWrapper() {
    assertEquals(List.of(), run("cloneRun", "cloneArray", "([I)V").rules());
    assertEquals(List.of(), run("wideRun", "wide", "([I)J").rules());
    assertEquals(List.of(), run("virtualRun", "virtual", "([[I)V").rules());
    assertEquals(List.of(), run("ifaceRun", "iface", "([I)V").rules());
  }

  private static byte[] call(String owner, int opcode, String method, String desc, boolean iface) {
    ClassWriter w = new ClassWriter(0);
    w.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "j/Site", null, "java/lang/Object", null);
    MethodVisitor m = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "site", "()V", null, null);
    m.visitCode();
    if (opcode != Opcodes.INVOKESTATIC) m.visitInsn(Opcodes.ACONST_NULL);
    for (Type arg : Type.getArgumentTypes(desc)) {
      m.visitInsn(switch (arg.getSort()) {
        case Type.OBJECT, Type.ARRAY -> Opcodes.ACONST_NULL;
        case Type.LONG -> Opcodes.LCONST_0;
        case Type.DOUBLE -> Opcodes.DCONST_0;
        case Type.FLOAT -> Opcodes.FCONST_0;
        default -> Opcodes.ICONST_0;
      });
    }
    m.visitMethodInsn(opcode, owner, method, desc, iface);
    int size = Type.getReturnType(desc).getSize();
    if (size > 0) m.visitInsn(size == 2 ? Opcodes.POP2 : Opcodes.POP);
    m.visitInsn(Opcodes.RETURN); m.visitMaxs(16, 0); m.visitEnd(); w.visitEnd();
    return w.toByteArray();
  }

  private static int opens(byte[] bytes) {
    int[] count = {0};
    new ClassReader(bytes).accept(new ClassVisitor(Opcodes.ASM9) {
      @Override public MethodVisitor visitMethod(int a, String n, String d, String s, String[] e) {
        return new MethodVisitor(Opcodes.ASM9) {
          @Override public void visitMethodInsn(int op, String owner, String name, String desc, boolean iface) {
            if (owner.equals("achates/evidence/Probe") && name.equals("open")) count[0]++;
          }
        };
      }
    }, 0);
    return count[0];
  }

  private static byte[] emptyClass(String name, String parent) {
    ClassWriter writer = new ClassWriter(0);
    writer.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, name, null, parent, null);
    writer.visitEnd();
    return writer.toByteArray();
  }

  private static byte[] namedClass(byte[] bytes, String name) {
    ClassWriter writer = new ClassWriter(0);
    new ClassReader(bytes).accept(new ClassVisitor(Opcodes.ASM9, writer) {
      @Override public void visit(int version, int access, String original, String signature, String parent, String[] interfaces) {
        super.visit(version, access, name, signature, parent, interfaces);
      }
    }, 0);
    return writer.toByteArray();
  }

  private static byte[] wovenCall(String owner, ClassLoader hierarchy) {
    byte[] site = owner.startsWith("[")
        ? call(owner, Opcodes.INVOKEVIRTUAL, "clone", "()Ljava/lang/Object;", false)
        : call(owner, Opcodes.INVOKESTATIC, "absent", "()V", false);
    return Weave.weave(site,
        Map.of("site()V", 0), true, hierarchy);
  }

  @Test void imageOwnersOpenWithoutAskingTheHierarchyLoader() throws Exception {
    // Simple straight-line sites need no frame merges. Any owner lookup would fail this test.
    ClassLoader noLookup = new ClassLoader(null) {
      @Override protected Class<?> loadClass(String name, boolean resolve) {
        throw new AssertionError("owner lookup: " + name);
      }
    };
    for (String owner : List.of("[I", "[[J", "[Ljava/lang/String;", "java/lang/System", "java/sql/DriverManager")) {
      assertEquals(2, opens(wovenCall(owner, noLookup)), owner);
    }
    assertSame(ClassLoader.getPlatformClassLoader(), java.sql.DriverManager.class.getClassLoader());
    assertEquals(2, opens(Weave.weave(call("java/util/List", Opcodes.INVOKEINTERFACE, "size", "()I", true),
        Map.of("site()V", 0), true, noLookup)));
  }

  @Test void missingAndNonImageOwnersOpenNoCallToken() throws Exception {
    try (var hierarchy = new URLClassLoader(new java.net.URL[]{classes.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
      assertThrows(NoClassDefFoundError.class, () -> Class.forName("j.BrokenOwner", false, hierarchy));
      assertSame(hierarchy, Class.forName("javax.xml.AchatesOutputOwner", false, hierarchy).getClassLoader());
      assertTrue(ModuleLayer.boot().findModule("jdk.incubator.vector").isEmpty());
      try (var module = java.lang.module.ModuleFinder.ofSystem().find("jdk.incubator.vector").orElseThrow().open()) {
        assertTrue(module.find("jdk/incubator/vector/IntVector.class").isPresent());
      }
      assertSame(ClassLoader.getSystemClassLoader(), ModuleLayer.boot().findModule("jdk.compiler").orElseThrow().getClassLoader());
      for (String owner : List.of("missing/Owner", "[Lmissing/Owner;", "j/BrokenOwner",
          "javax/xml/AchatesOutputOwner", "jdk/incubator/vector/IntVector", "com/sun/tools/javac/Main",
          "sun/misc/Unsafe", "sun/reflect/ReflectionFactory", "NoPackage")) {
        assertEquals(1, opens(wovenCall(owner, hierarchy)), owner);
      }
      // Neither application initializer runs, and inheritance does not change the named owner.
      assertEquals(1, opens(Weave.weave(call("j/Sub", Opcodes.INVOKESTATIC, "put", "([I[I)V", false),
          Map.of("site()V", 0), true, hierarchy)));
      assertEquals(1, opens(Weave.weave(call("j/AppList", Opcodes.INVOKEVIRTUAL, "size", "()I", false),
          Map.of("site()V", 0), true, hierarchy)));
    }
  }

  @Test void runtimeDefinedOwnersStayOutsideTheImageRegardlessOfEarlierRuns() throws Exception {
    ClassLoader platform = ClassLoader.getPlatformClassLoader();
    String defined = "sun/misc/AchatesJdkCallTestDefined";
    byte[] before = wovenCall(defined, platform);
    for (ClassLoader loader : Arrays.asList(null, platform)) {
      Object proxy = Proxy.newProxyInstance(loader, new Class<?>[]{Runnable.class}, (self, method, args) -> null);
      assertSame(loader, proxy.getClass().getClassLoader());
      assertEquals(1, opens(wovenCall(proxy.getClass().getName().replace('.', '/'), platform)));
    }
    Class<?> anchor = Class.forName("sun.misc.Unsafe", false, platform);
    Class<?> made = MethodHandles.privateLookupIn(anchor, MethodHandles.lookup())
        .defineClass(emptyClass(defined, "java/lang/Object"));
    assertNull(made.getClassLoader());
    assertEquals("jdk.unsupported", made.getModule().getName());
    byte[] after = wovenCall(defined, platform);
    assertEquals(1, opens(after));
    assertArrayEquals(before, after);
  }

  @Test void missingSiteDoesNotHideTheJdkFindingAndItsThrowsBalanceTheSession() {
    assertEquals(List.of(5), run("missingUnusedRun", "missing", "([IZZ)V").rules());
    assertEquals(List.of(5), run("missingCaughtRun", "missing", "([IZZ)V").rules());
    var escaped = result("missingEscapesRun", "missing", "([IZZ)V");
    assertTrue(escaped.failure().startsWith("threw java.lang.NoClassDefFoundError: j/MissingOwner"), escaped.failure());
    assertEquals(List.of(), escaped.seen().getFirst().rules());
  }

  @Test void interfaceFlagSurvivesAndResolutionFailureUnwindsTheImageToken() {
    byte[] site = call("java/lang/System", Opcodes.INVOKESTATIC, "gc", "()V", true);
    byte[] woven = Weave.weave(site, Map.of("site()V", 0), true, ClassLoader.getPlatformClassLoader());
    assertEquals(2, opens(woven));
    int[] retained = {0};
    new ClassReader(woven).accept(new ClassVisitor(Opcodes.ASM9) {
      @Override public MethodVisitor visitMethod(int a, String n, String d, String s, String[] e) {
        return new MethodVisitor(Opcodes.ASM9) {
          @Override public void visitMethodInsn(int op, String owner, String name, String desc, boolean iface) {
            if (owner.equals("java/lang/System")) {
              assertEquals(Opcodes.INVOKESTATIC, op); assertEquals("gc", name); assertEquals("()V", desc);
              assertTrue(iface); retained[0]++;
            }
          }
        };
      }
    }, 0);
    assertEquals(1, retained[0]);
    var target = new MonitorRun.Target("j/Calls", "badInterface", "([I)V", List.of(0));
    var options = new MonitorRun.Options(MonitorRun.Mode.MONITOR, "j.Calls",
        List.of("j.Calls", "j.BadInterface"), Set.of(), Set.of());
    var result = MonitorRun.run(List.of(classes), "j/Calls", "badInterfaceRun", List.of(target), options);
    assertTrue(result.failure().startsWith("threw java.lang.IncompatibleClassChangeError"), result.failure());
    assertEquals(List.of(), result.seen().getFirst().rules());

    // MonitorRun checks complete() after this fixture catches the resolution error.
    assertEquals(List.of(), run("badInterfaceCaughtRun", "badInterfaceCaught", "([I)V").rules());
  }

  @Test void unreadableImageRefusesTheWholeWeaveWithItsOwnerAndCause() {
    IOException unreadable = new IOException("image content unavailable");
    var error = assertThrows(IllegalArgumentException.class, () -> Weave.weave(
        call("java/lang/System", Opcodes.INVOKESTATIC, "gc", "()V", false), Map.of("site()V", 0), true,
        ClassLoader.getPlatformClassLoader(), (module, resource) -> {
          assertEquals("java.base", module.name()); assertEquals("java/lang/System.class", resource);
          throw unreadable;
        }));
    assertEquals("cannot read the image for call owner: java/lang/System", error.getMessage());
    assertSame(unreadable, error.getCause());
  }
}
