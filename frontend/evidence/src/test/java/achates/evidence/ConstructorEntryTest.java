package achates.evidence;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import java.util.Map;
import java.util.List;
import java.util.Set;
import java.nio.file.Files;
import java.nio.file.Path;
import java.net.URLClassLoader;
import achates.fixture.Compilers;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Label;
import org.junit.jupiter.api.io.TempDir;

/** JVM-valid bytecode distinguishes a prewritten delegated receiver from writes within its own activation. */
@Tag("fast")
class ConstructorEntryTest {
  private static final String NAME = "entry/Boundary";

  @Test void refusesAnUnjudgedConstructorThatPrewritesTheJudgedDelegatedReceiver() throws Exception {
    byte[] bytes = constructor(true, true);
    assertArrayReceiver(bytes); // Establish that the original listing really is valid on the JVM.
    var failure = assertThrows(IllegalArgumentException.class, () -> weave(bytes));
    assertTrue(failure.getMessage().startsWith("CONSTRUCTOR_PREWRITE:"), failure.getMessage());
  }

  @Test void fieldsWrittenBeforeSuperStayInsideTheConstructorsActivation() throws Exception {
    assertArrayReceiver(weave(constructor(false, true)));
  }

  @Test void fieldsWrittenAfterThisKeepNormalDelegationSupported() throws Exception {
    assertArrayReceiver(weave(constructor(true, false)));
  }

  @Test void refusesPrewriteReachedBeforeDelegationDespiteTheCodeArrayOrder() throws Exception {
    byte[] bytes = constructor(true, true, true);
    assertArrayReceiver(bytes);
    var failure = assertThrows(IllegalArgumentException.class, () -> weave(bytes));
    assertTrue(failure.getMessage().startsWith("CONSTRUCTOR_PREWRITE:"), failure.getMessage());
  }

  @Test void refusesEveryKindOfReceiverLocalOverwrite() throws Exception {
    for (int store : new int[] {ASTORE, ISTORE, LSTORE, FSTORE, DSTORE}) {
      byte[] bytes = overwrittenReceiver(store);
      assertEmptyReceiver(bytes); // Each original constructor verifies and stores nothing into its receiver.
      var failure = assertThrows(IllegalArgumentException.class, () ->
          Weave.weave(bytes, Map.of("<init>([I)V", 0), false, getClass().getClassLoader()));
      assertTrue(failure.getMessage().startsWith("CONSTRUCTOR_LOCAL0:"), failure.getMessage());
    }
  }

  @Test void refusesOverwritesInUnjudgedFixtureConstructorsWhenCallsAreMonitored() throws Exception {
    byte[] bytes = overwrittenReceiver(ASTORE);
    var failure = assertThrows(IllegalArgumentException.class, () -> weave(bytes));
    assertTrue(failure.getMessage().startsWith("CONSTRUCTOR_LOCAL0:"), failure.getMessage());
    // A constructor without probes does not supply a monitor result.
    assertEmptyReceiver(Weave.weave(bytes, Map.of(), false, getClass().getClassLoader()));
  }

  @Test void aFixtureCannotCatchAWeavingRefusalAndCreateFalseEvidence(@TempDir Path dir) throws Exception {
    byte[] bytes = overwrittenReceiver(ASTORE);
    assertEmptyReceiver(bytes);
    assertPreparationFailure(dir, bytes, "CONSTRUCTOR_LOCAL0:");
  }

  @Test void aFixtureCannotCatchVerificationOfAWovenClassAndCreateFalseEvidence(@TempDir Path dir) throws Exception {
    byte[] bytes = splitInitialization();
    assertEmptyReceiver(bytes); // Both original super-call paths verify, including the one through a copy of this.
    assertPreparationFailure(dir, bytes, "VerifyError");
  }

  private static void assertPreparationFailure(Path dir, byte[] bytes, String reason) throws Exception {
    Path boundary = dir.resolve(NAME + ".class");
    Files.createDirectories(boundary.getParent());
    Files.write(boundary, bytes);
    Files.write(dir.resolve("entry/Witness.class"), catchingWitness());
    var target = new MonitorRun.Target("entry/Witness", "m", "([[I[I)V", List.of(0, 1));
    for (Set<String> owned : List.of(Set.<String>of(), Set.of(NAME))) {
      var options = new MonitorRun.Options(MonitorRun.Mode.MONITOR, "entry/Witness",
          List.of("entry/Witness", NAME), owned, Set.of());
      var result = MonitorRun.run(List.of(dir), "entry/Witness", "run", List.of(target), options);
      assertNotNull(result.failure(), "a fixture's catch must not turn an instrumentation failure into a witness");
      assertTrue(result.failure().contains(reason), result.failure());
      assertFalse(result.failure().contains("\n"), "fresh and memoized failures must have the same text");
      assertEquals(0, result.seen().get(0).activations(), "verification must finish before any judged activation");
      assertEquals(List.of(), result.seen().get(0).rules());
    }
  }

  private static byte[] catchingWitness() {
    var writer = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    writer.visit(V21, ACC_PUBLIC | ACC_SUPER, "entry/Witness", null, "java/lang/Object", null);
    MethodVisitor m = writer.visitMethod(ACC_PUBLIC | ACC_STATIC, "m", "([[I[I)V", null, null);
    m.visitCode();
    Label start = new Label(), end = new Label(), handler = new Label();
    m.visitTryCatchBlock(start, end, handler, "java/lang/Throwable");
    m.visitLabel(start);
    m.visitTypeInsn(NEW, NAME);
    m.visitInsn(DUP);
    m.visitVarInsn(ALOAD, 1);
    m.visitMethodInsn(INVOKESPECIAL, NAME, "<init>", "([I)V", false);
    m.visitInsn(POP);
    m.visitLabel(end);
    m.visitInsn(RETURN);
    m.visitLabel(handler);
    m.visitInsn(POP);
    m.visitVarInsn(ALOAD, 0);
    m.visitInsn(ICONST_0);
    m.visitVarInsn(ALOAD, 1);
    m.visitInsn(AASTORE);
    m.visitInsn(RETURN);
    m.visitMaxs(0, 0);
    m.visitEnd();
    MethodVisitor run = writer.visitMethod(ACC_PUBLIC | ACC_STATIC, "run", "()V", null, null);
    run.visitCode();
    run.visitInsn(ICONST_1);
    run.visitTypeInsn(ANEWARRAY, "[I");
    run.visitInsn(ICONST_1);
    run.visitIntInsn(NEWARRAY, T_INT);
    run.visitMethodInsn(INVOKESTATIC, "entry/Witness", "m", "([[I[I)V", false);
    run.visitInsn(RETURN);
    run.visitMaxs(0, 0);
    run.visitEnd();
    writer.visitEnd();
    return writer.toByteArray();
  }

  private static byte[] splitInitialization() {
    var writer = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    writer.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, NAME, null, "java/lang/Object", null);
    writer.visitField(ACC_PUBLIC, "a", "[I", null, null).visitEnd();
    MethodVisitor ctor = writer.visitMethod(ACC_PUBLIC, "<init>", "([I)V", null, null);
    ctor.visitCode();
    Label copy = new Label();
    ctor.visitVarInsn(ALOAD, 1);
    ctor.visitJumpInsn(IFNONNULL, copy);
    ctor.visitVarInsn(ALOAD, 0);
    ctor.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    ctor.visitInsn(RETURN);
    ctor.visitLabel(copy);
    ctor.visitVarInsn(ALOAD, 0);
    ctor.visitVarInsn(ASTORE, 3);
    ctor.visitVarInsn(ALOAD, 3);
    ctor.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    ctor.visitInsn(RETURN);
    ctor.visitMaxs(0, 0);
    ctor.visitEnd();
    writer.visitEnd();
    return writer.toByteArray();
  }

  private static void assertEmptyReceiver(byte[] bytes) throws Exception {
    class Loader extends ClassLoader {
      Class<?> define() { return defineClass(NAME.replace('/', '.'), bytes, 0, bytes.length); }
    }
    Class<?> cls = new Loader().define();
    Object receiver = cls.getConstructor(int[].class).newInstance((Object) new int[] {7});
    assertNull(cls.getField("a").get(receiver));
  }

  private static byte[] overwrittenReceiver(int store) {
    var writer = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    writer.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, NAME, null, "java/lang/Object", null);
    writer.visitField(ACC_PUBLIC, "a", "[I", null, null).visitEnd();
    MethodVisitor ctor = writer.visitMethod(ACC_PUBLIC, "<init>", "([I)V", null, null);
    ctor.visitCode();
    ctor.visitVarInsn(ALOAD, 0);
    ctor.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    switch (store) {
      case ASTORE -> ctor.visitVarInsn(ALOAD, 1);
      case ISTORE -> ctor.visitInsn(ICONST_0);
      case LSTORE -> ctor.visitInsn(LCONST_0);
      case FSTORE -> ctor.visitInsn(FCONST_0);
      case DSTORE -> ctor.visitInsn(DCONST_0);
      default -> throw new AssertionError(store);
    }
    ctor.visitVarInsn(store, 0);
    ctor.visitInsn(RETURN);
    ctor.visitMaxs(0, 0);
    ctor.visitEnd();
    writer.visitEnd();
    return writer.toByteArray();
  }

  @Test void compilerInnerConstructorsCanWriteThisThenConstructAnotherInstance(@TempDir Path dir) throws Exception {
    Path source = dir.resolve("Outer.java");
    Files.writeString(source, """
        package inn;
        public class Outer {
          public class Base { Base(Object o) {} }
          public final class In extends Base {
            public In(int k) { super(k == 0 ? null : new In(k - 1)); }
            public Outer outer() { return Outer.this; }
          }
        }
        """);
    for (String compiler : new String[] {"javac", "ecj"}) {
      Path classes = Files.createDirectories(dir.resolve(compiler));
      assertTrue(Compilers.compile(compiler, source, classes).isEmpty(), compiler);
      try (var hierarchy = new URLClassLoader(new java.net.URL[] {classes.toUri().toURL()}, getClass().getClassLoader())) {
        class Loader extends ClassLoader {
          Loader() { super(ConstructorEntryTest.class.getClassLoader()); }
          @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
            try {
              byte[] bytes = Files.readAllBytes(classes.resolve(name.replace('.', '/') + ".class"));
              bytes = Weave.weave(bytes, Map.of(), true, hierarchy);
              return defineClass(name, bytes, 0, bytes.length);
            } catch (java.io.IOException e) { throw new ClassNotFoundException(name, e); }
          }
        }
        var loader = new Loader();
        Object outer = loader.loadClass("inn.Outer").getConstructor().newInstance();
        Class<?> inner = loader.loadClass("inn.Outer$In");
        Object receiver = inner.getConstructor(outer.getClass(), int.class).newInstance(outer, 2);
        assertSame(outer, inner.getMethod("outer").invoke(receiver), compiler);
      }
    }
  }

  private static byte[] weave(byte[] bytes) {
    // The delegating ([I)V constructor is a fixture call, while only ()V is judged.
    return Weave.weave(bytes, Map.of("<init>()V", 0), true, ConstructorEntryTest.class.getClassLoader());
  }

  private static void assertArrayReceiver(byte[] bytes) throws Exception {
    class Loader extends ClassLoader {
      Loader() { super(ConstructorEntryTest.class.getClassLoader()); }
      Class<?> define() { return defineClass(NAME.replace('/', '.'), bytes, 0, bytes.length); }
    }
    Class<?> cls = new Loader().define();
    int[] input = {7};
    Object receiver = cls.getConstructor(int[].class).newInstance((Object) input);
    assertSame(input, cls.getField("a").get(receiver));
  }

  private static byte[] constructor(boolean delegates, boolean prewrite) {
    return constructor(delegates, prewrite, false);
  }

  private static byte[] constructor(boolean delegates, boolean prewrite, boolean reordered) {
    var writer = new ClassWriter(ClassWriter.COMPUTE_FRAMES | ClassWriter.COMPUTE_MAXS);
    writer.visit(V21, ACC_PUBLIC | ACC_FINAL | ACC_SUPER, NAME, null, "java/lang/Object", null);
    writer.visitField(ACC_PUBLIC, "a", "[I", null, null).visitEnd();
    MethodVisitor empty = writer.visitMethod(ACC_PUBLIC, "<init>", "()V", null, null);
    empty.visitCode();
    empty.visitVarInsn(ALOAD, 0);
    empty.visitMethodInsn(INVOKESPECIAL, "java/lang/Object", "<init>", "()V", false);
    empty.visitInsn(RETURN);
    empty.visitMaxs(0, 0);
    empty.visitEnd();
    MethodVisitor ctor = writer.visitMethod(ACC_PUBLIC, "<init>", "([I)V", null, null);
    ctor.visitCode();
    Label call = new Label(), write = new Label();
    if (reordered) { ctor.visitJumpInsn(GOTO, write); ctor.visitLabel(call); }
    else if (prewrite) writeField(ctor);
    ctor.visitVarInsn(ALOAD, 0);
    ctor.visitMethodInsn(INVOKESPECIAL, delegates ? NAME : "java/lang/Object", "<init>", "()V", false);
    if (!prewrite) writeField(ctor);
    ctor.visitInsn(RETURN);
    if (reordered) { ctor.visitLabel(write); writeField(ctor); ctor.visitJumpInsn(GOTO, call); }
    ctor.visitMaxs(0, 0);
    ctor.visitEnd();
    writer.visitEnd();
    return writer.toByteArray();
  }

  private static void writeField(MethodVisitor method) {
    method.visitVarInsn(ALOAD, 0);
    method.visitVarInsn(ALOAD, 1);
    method.visitFieldInsn(PUTFIELD, NAME, "a", "[I");
  }
}
