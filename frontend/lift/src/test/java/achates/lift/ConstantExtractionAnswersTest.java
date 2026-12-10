package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import achates.ir.Ir;
import java.lang.reflect.InvocationTargetException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicInteger;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Type;

/** Round 1's F1: origin is the isolated call, including calls with no reachable refusal on a sound JVM. */
@Tag("fast")
public class ConstantExtractionAnswersTest {
    private static final String ID = "p.R#f()I";
    private static final String EXTRACTION = "achates/lift/ConstantExtraction";
    @TempDir Path scratch;
    private static volatile Throwable injected;

    // Public only so an isolated test copy can throw the exact object at its call site.
    public static Object fail() throws Throwable { throw injected; }

    @Test
    void javaPackageHoldersRefuseAndTheirJavaxNeighbourIsRead() throws Exception {
        for (String pkg : List.of("java.foo", "java", "javax.foo")) {
            Path dir = Files.createDirectory(scratch.resolve(pkg));
            Path holder = dir.resolve("K.java"), reader = dir.resolve("R.java"), out = Files.createDirectory(dir.resolve("out"));
            Files.writeString(holder, "package " + pkg + "; public class K { public static final int F; static { F = 3; } }");
            Files.writeString(reader, "package p; public class R { public static int f() { return " + pkg + ".K.F + 1; } }");
            assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-g", "-d", out.toString(),
                    holder.toString(), reader.toString()));
            Map<String, byte[]> classes = Map.of(pkg + ".K", Files.readAllBytes(out.resolve(pkg.replace('.', '/') + "/K.class")),
                    "p.R", Files.readAllBytes(out.resolve("p/R.class")));
            Ir.FieldKey key = new Ir.FieldKey(pkg + ".K", "F", Ir.Type.I);
            var result = ConstantExtraction.read(ID, pkg + ".K", classes.get(pkg + ".K"), List.of(key));
            Ir.Document document = ConstantsTest.document(classes, ID);
            if (pkg.startsWith("java.") || pkg.equals("java")) {
                assertEquals(List.of("CLINIT_SIDE_EFFECT"), result.get(key).reasons());
                assertEquals(List.of("CLINIT_SIDE_EFFECT"), ConstantsTest.reasons(document, ID));
                assertTrue(document.constants().isEmpty());
            } else {
                assertTrue(result.get(key).reasons().isEmpty());
                assertEquals("3", assertInstanceOf(Ir.ScalarConstant.class, result.get(key).constant()).value());
                assertInstanceOf(Ir.Lifted.class, document.methods().getFirst());
                assertEquals("3", assertInstanceOf(Ir.ScalarConstant.class, document.constants().getFirst()).value());
            }
        }
    }

    private static byte[] holder() {
        Asm asm = new Asm("p.T");
        asm.writer().visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "F", "I", null, 3).visitEnd();
        return asm.classes().get("p.T");
    }

    @Test
    void aVerificationAnswerRefusesTheWholeBatch() throws Exception {
        Asm asm = new Asm("p.T");
        asm.writer().visitField(ACC_PUBLIC | ACC_STATIC | ACC_FINAL, "F", "I", null, 3).visitEnd();
        asm.method("invalid", "()I", m -> m.visitInsn(RETURN));
        Ir.FieldKey key = new Ir.FieldKey("p.T", "F", Ir.Type.I);
        var result = ConstantExtraction.read(ID, "p.T", asm.classes().get("p.T"), List.of(key));
        assertEquals(List.of("CLINIT_SIDE_EFFECT"), result.get(key).reasons());
    }

    @Test
    void nullLoaderOperandsAreWorkerCrashes() {
        for (boolean binary : List.of(false, true)) {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> ConstantExtraction.read(ID, binary ? null : "p.T",
                    binary ? holder() : null, List.of(new Ir.FieldKey("p.T", "F", Ir.Type.I))));
            assertTrue(failure.internal());
            assertInstanceOf(NullPointerException.class, failure.getCause());
        }
    }

    @Test
    void everyThrowableAtEachCallIsAnAnswerButVmErrorsOverride() throws Exception {
        for (String call : List.of("define", "forName", "privateLookupIn", "findStaticGetter", "invoke")) {
            for (Throwable answer : List.of(new SecurityException("JDK refusal"), new Exception("checked answer"), new AssertionError("answer"),
                    new LiftFailure(ID, "answer"), LiftFailure.internal(ID, "answer", new IllegalStateException("answer")))) {
                injected = answer;
                Object result = isolatedRead(call, false);
                Object value = assertInstanceOf(Map.class, result).values().iterator().next();
                var reasons = value.getClass().getDeclaredMethod("reasons"); reasons.setAccessible(true);
                assertEquals(List.of("CLINIT_SIDE_EFFECT"), reasons.invoke(value), call);
            }
            for (boolean suppressed : List.of(false, true)) {
                StackOverflowError vm = new StackOverflowError("VM");
                Throwable wrapper = new SecurityException("wrapped VM");
                if (suppressed) { wrapper.addSuppressed(vm); } else { wrapper.initCause(vm); }
                injected = wrapper;
                Object failure = isolatedRead(call, true);
                assertEquals(true, failure.getClass().getMethod("internal").invoke(failure), call);
                assertSame(vm, assertInstanceOf(Throwable.class, failure).getCause(), call);
            }
        }
    }

    @Test
    void throwsAroundTheCallsKeepTheCrashFormAndTheirObject() throws Exception {
        // These callees execute outside all five answer tries: constructor, caller lookup, getter type, value-list add.
        for (String call : List.of("<init>", "lookup", "fromMethodDescriptorString", "add")) {
            injected = new SecurityException("tool bookkeeping");
            Object failure = isolatedRead(call, true);
            assertEquals(true, failure.getClass().getMethod("internal").invoke(failure), call);
            assertSame(injected, assertInstanceOf(Throwable.class, failure).getCause(), call);
        }
    }

    private static Object isolatedRead(String target, boolean crash) throws Exception {
        AtomicInteger replacements = new AtomicInteger();
        ClassLoader copy = new ClassLoader(ConstantExtractionAnswersTest.class.getClassLoader()) {
            @Override protected Class<?> loadClass(String name, boolean resolve) throws ClassNotFoundException {
                if (!name.startsWith("achates.lift.") || name.equals(ConstantExtractionAnswersTest.class.getName())
                        || name.equals(LiftFailure.class.getName())) {
                    return super.loadClass(name, resolve);
                }
                synchronized (getClassLoadingLock(name)) {
                    Class<?> loaded = findLoadedClass(name);
                    if (loaded == null) {
                        String resource = name.replace('.', '/') + ".class";
                        try (var stream = getParent().getResourceAsStream(resource)) {
                            if (stream == null) { throw new ClassNotFoundException(name); }
                            byte[] bytes = stream.readAllBytes();
                            if (name.equals("achates.lift.ConstantExtraction")) { bytes = replaceCall(bytes, target, replacements); }
                            loaded = defineClass(name, bytes, 0, bytes.length);
                        } catch (java.io.IOException failure) { throw new ClassNotFoundException(name, failure); }
                    }
                    if (resolve) { resolveClass(loaded); }
                    return loaded;
                }
            }
        };
        Class<?> extraction = copy.loadClass("achates.lift.ConstantExtraction");
        // Only L13 is under test. Keep G0 and L11 out of the injected worker.
        var measured = extraction.getDeclaredField("measured"); measured.setAccessible(true); measured.set(null, true);
        var read = extraction.getDeclaredMethod("read", String.class, String.class, byte[].class, List.class); read.setAccessible(true);
        Ir.FieldKey key = new Ir.FieldKey("p.T", "F", Ir.Type.I);
        try {
            Object result = read.invoke(null, ID, "p.T", holder(), List.of(key));
            assertFalse(crash, target + " must give the crash form");
            return result;
        } catch (InvocationTargetException failure) {
            assertTrue(crash, target + ": " + failure.getCause());
            assertEquals("achates.lift.LiftFailure", failure.getCause().getClass().getName());
            return failure.getCause();
        } finally {
            assertEquals(1, replacements.get(), "one injection in L13: " + target);
        }
    }

    private static byte[] replaceCall(byte[] bytes, String target, AtomicInteger replacements) {
        ClassWriter writer = new ClassWriter(0);
        new ClassReader(bytes).accept(new ClassVisitor(ASM9, writer) {
            @Override public MethodVisitor visitMethod(int access, String name, String descriptor, String signature, String[] exceptions) {
                MethodVisitor method = super.visitMethod(access, name, descriptor, signature, exceptions);
                if (!name.startsWith("lambda$read$")) { return method; }
                return new MethodVisitor(ASM9, method) {
                    @Override public void visitMethodInsn(int opcode, String owner, String called, String desc, boolean isInterface) {
                        boolean constructor = target.equals("<init>") && owner.equals(EXTRACTION + "$OnlyD") && called.equals("<init>");
                        if (!constructor && (target.equals("<init>") || !called.equals(target))) {
                            super.visitMethodInsn(opcode, owner, called, desc, isInterface);
                            return;
                        }
                        replacements.incrementAndGet();
                        if (constructor) {
                            // Initialize the receiver first so the original stack frames remain valid; throw before it is checked/used.
                            super.visitMethodInsn(opcode, owner, called, desc, isInterface);
                            super.visitMethodInsn(INVOKESTATIC, Type.getInternalName(ConstantExtractionAnswersTest.class), "fail", "()Ljava/lang/Object;", false);
                            super.visitInsn(POP);
                            return;
                        }
                        Type[] arguments = Type.getArgumentTypes(desc);
                        for (int i = arguments.length - 1; i >= 0; i--) { super.visitInsn(arguments[i].getSize() == 2 ? POP2 : POP); }
                        if (opcode != INVOKESTATIC) { super.visitInsn(POP); }
                        Type result = Type.getReturnType(desc);
                        super.visitMethodInsn(INVOKESTATIC, Type.getInternalName(ConstantExtractionAnswersTest.class), "fail", "()Ljava/lang/Object;", false);
                        if (result.getSort() == Type.OBJECT || result.getSort() == Type.ARRAY) {
                            super.visitTypeInsn(CHECKCAST, result.getInternalName());
                        } else {
                            assertEquals(Type.BOOLEAN, result.getSort()); // List.add is the only primitive result here.
                            super.visitTypeInsn(CHECKCAST, "java/lang/Boolean");
                            super.visitMethodInsn(INVOKEVIRTUAL, "java/lang/Boolean", "booleanValue", "()Z", false);
                        }
                    }
                };
            }
        }, 0);
        return writer.toByteArray();
    }
}
