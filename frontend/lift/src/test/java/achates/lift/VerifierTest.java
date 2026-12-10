package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Consumer;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The JVM's verifier first ({@code docs/ir-spec.md} L12, A6; decision "M2-plan", item 3; {@link JvmVerifier}). Where a test
 * needs to know what HotSpot says about a class, it asks HotSpot another way than the lifter does: it defines the class in
 * a loader of its own, initializes it, and sees whether a {@link VerifyError} or a {@link ClassFormatError} comes back.
 */
@Tag("fast")
class VerifierTest {
    /** A loader over a map of class files; the platform loader is its parent, so the tool is not visible to the classes. */
    private static final class MapLoader extends ClassLoader {
        private final Map<String, byte[]> classes;

        MapLoader(Map<String, byte[]> classes) {
            super(ClassLoader.getPlatformClassLoader());
            this.classes = classes;
        }

        @Override
        protected Class<?> findClass(String name) throws ClassNotFoundException {
            byte[] b = classes.get(name);
            if (b == null) {
                throw new ClassNotFoundException(name);
            }
            return defineClass(name, b, 0, b.length);
        }
    }

    /** True when HotSpot rejects the class when it is initialized. Any other error is the test's own mistake. */
    private static boolean jvmRejects(Map<String, byte[]> classes, String className) throws ClassNotFoundException {
        try {
            Class.forName(className, true, new MapLoader(classes));
            return false;
        } catch (VerifyError | ClassFormatError e) {
            return true;
        }
    }

    /** One class with one public static method, assembled with the frames and limits given and nothing computed. */
    private static Map<String, byte[]> single(String className, String name, String desc, int maxStack, int maxLocals, Consumer<MethodVisitor> body) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, className.replace('.', '/'), null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, name, desc, null, null);
        mv.visitCode();
        body.accept(mv);
        mv.visitMaxs(maxStack, maxLocals);
        mv.visitEnd();
        cw.visitEnd();
        Map<String, byte[]> m = new LinkedHashMap<>();
        m.put(className, cw.toByteArray());
        return m;
    }

    private static Ir.Document lift(Map<String, byte[]> classes, String... ids) throws Exception {
        return Lifter.lift(ClassPath.ofClasses(classes), List.of(ids), Ir.Compiler.javac);
    }

    // ---- the frames of straight-line code: the reviewer's FrameTop, and the cases around it ----

    private record FrameCase(String label, String desc, int maxStack, int maxLocals, boolean jvmRejects, Consumer<MethodVisitor> body) {}

    private static final Object[] NONE = {};

    private static List<FrameCase> frameCases() {
        int load = Opcodes.ILOAD;
        return List.of(
                new FrameCase("a frame that says what the code says", "(I)I", 1, 1, false, mv -> {
                    mv.visitVarInsn(load, 0);
                    mv.visitFrame(Opcodes.F_NEW, 1, new Object[] {Opcodes.INTEGER}, 1, new Object[] {Opcodes.INTEGER});
                    mv.visitInsn(Opcodes.IRETURN);
                }),
                new FrameCase("FrameTop: TOP where the analysis says int, then iload", "(I)I", 1, 2, true, mv -> {
                    mv.visitVarInsn(load, 0);
                    mv.visitVarInsn(Opcodes.ISTORE, 1);
                    mv.visitFrame(Opcodes.F_NEW, 2, new Object[] {Opcodes.INTEGER, Opcodes.TOP}, 0, NONE);
                    mv.visitVarInsn(load, 1);
                    mv.visitInsn(Opcodes.IRETURN);
                }),
                new FrameCase("TOP for a local that is not read afterwards", "(I)I", 1, 2, false, mv -> {
                    mv.visitVarInsn(load, 0);
                    mv.visitVarInsn(Opcodes.ISTORE, 1);
                    mv.visitFrame(Opcodes.F_NEW, 2, new Object[] {Opcodes.INTEGER, Opcodes.TOP}, 0, NONE);
                    mv.visitVarInsn(load, 0);
                    mv.visitInsn(Opcodes.IRETURN);
                }),
                new FrameCase("a frame that omits the trailing locals, which are not read afterwards", "(I)I", 1, 2, false, mv -> {
                    mv.visitVarInsn(load, 0);
                    mv.visitVarInsn(Opcodes.ISTORE, 1);
                    mv.visitFrame(Opcodes.F_NEW, 1, new Object[] {Opcodes.INTEGER}, 0, NONE);
                    mv.visitVarInsn(load, 0);
                    mv.visitInsn(Opcodes.IRETURN);
                }),
                new FrameCase("more precise than the code: int for a local nothing assigned", "(I)I", 1, 2, true, mv -> {
                    mv.visitVarInsn(load, 0);
                    mv.visitFrame(Opcodes.F_NEW, 2, new Object[] {Opcodes.INTEGER, Opcodes.INTEGER}, 1, new Object[] {Opcodes.INTEGER});
                    mv.visitInsn(Opcodes.IRETURN);
                }),
                new FrameCase("another kind of local: long for the int parameter", "(I)I", 1, 1, true, mv -> {
                    mv.visitVarInsn(load, 0);
                    mv.visitFrame(Opcodes.F_NEW, 1, new Object[] {Opcodes.LONG}, 1, new Object[] {Opcodes.INTEGER});
                    mv.visitInsn(Opcodes.IRETURN);
                }),
                new FrameCase("a stack taller than the code's", "(I)I", 2, 1, true, mv -> {
                    mv.visitVarInsn(load, 0);
                    mv.visitFrame(Opcodes.F_NEW, 1, new Object[] {Opcodes.INTEGER}, 2, new Object[] {Opcodes.INTEGER, Opcodes.INTEGER});
                    mv.visitInsn(Opcodes.IRETURN);
                }),
                new FrameCase("a stack shorter than the code's", "(I)I", 1, 1, true, mv -> {
                    mv.visitVarInsn(load, 0);
                    mv.visitFrame(Opcodes.F_NEW, 1, new Object[] {Opcodes.INTEGER}, 0, NONE);
                    mv.visitInsn(Opcodes.IRETURN);
                }),
                new FrameCase("more locals than max_locals", "(I)I", 1, 1, true, mv -> {
                    mv.visitVarInsn(load, 0);
                    mv.visitFrame(Opcodes.F_NEW, 3, new Object[] {Opcodes.INTEGER, Opcodes.INTEGER, Opcodes.INTEGER}, 1, new Object[] {Opcodes.INTEGER});
                    mv.visitInsn(Opcodes.IRETURN);
                }),
                new FrameCase("a long kept in two slots by a frame", "(J)J", 2, 4, false, mv -> {
                    mv.visitVarInsn(Opcodes.LLOAD, 0);
                    mv.visitVarInsn(Opcodes.LSTORE, 2);
                    mv.visitFrame(Opcodes.F_NEW, 2, new Object[] {Opcodes.LONG, Opcodes.LONG}, 0, NONE);
                    mv.visitVarInsn(Opcodes.LLOAD, 2);
                    mv.visitInsn(Opcodes.LRETURN);
                }),
                new FrameCase("int where a long was stored, then lload", "(J)J", 2, 4, true, mv -> {
                    mv.visitVarInsn(Opcodes.LLOAD, 0);
                    mv.visitVarInsn(Opcodes.LSTORE, 2);
                    mv.visitFrame(Opcodes.F_NEW, 2, new Object[] {Opcodes.LONG, Opcodes.INTEGER}, 0, NONE);
                    mv.visitVarInsn(Opcodes.LLOAD, 2);
                    mv.visitInsn(Opcodes.LRETURN);
                }),
                new FrameCase("TOP where a long was stored, then lload", "(J)J", 2, 4, true, mv -> {
                    mv.visitVarInsn(Opcodes.LLOAD, 0);
                    mv.visitVarInsn(Opcodes.LSTORE, 2);
                    mv.visitFrame(Opcodes.F_NEW, 2, new Object[] {Opcodes.LONG, Opcodes.TOP}, 0, NONE);
                    mv.visitVarInsn(Opcodes.LLOAD, 2);
                    mv.visitInsn(Opcodes.LRETURN);
                }));
    }

    @Test
    void aMethodIsLiftedExactlyWhenHotSpotAcceptsItsClass() throws Exception {
        int rejected = 0;
        int accepted = 0;
        for (FrameCase c : frameCases()) {
            Map<String, byte[]> classes = single("a.F", "m", c.desc, c.maxStack, c.maxLocals, c.body);
            String id = "a.F#m" + c.desc;
            assertEquals(c.jvmRejects, jvmRejects(classes, "a.F"), "the table says HotSpot " + (c.jvmRejects ? "rejects" : "accepts") + ": " + c.label);
            if (c.jvmRejects) {
                LiftFailure e = assertThrows(LiftFailure.class, () -> lift(classes, id), c.label);
                assertEquals(id, e.methodId(), c.label);
                assertTrue(e.getMessage().startsWith(id + ": "), e.getMessage());
                rejected++;
            } else {
                assertTrue(lift(classes, id).methods().get(0) instanceof Ir.Lifted, c.label);
                assertTrue(Jvm.agree(classes, id, 8) > 0, c.label);
                accepted++;
            }
        }
        assertTrue(rejected >= 7 && accepted >= 4, rejected + " rejected, " + accepted + " accepted");
    }

    @Test
    void frameTopIsAFailureThatNamesTheVerifierAndTheMethod() throws Exception {
        FrameCase c = frameCases().get(1);
        Map<String, byte[]> classes = single("a.F", "m", c.desc, c.maxStack, c.maxLocals, c.body);
        LiftFailure e = assertThrows(LiftFailure.class, () -> lift(classes, "a.F#m(I)I"));
        assertEquals("a.F#m(I)I", e.methodId());
        assertTrue(e.getMessage().startsWith("a.F#m(I)I: the class a.F does not verify on this JVM (" + Runtime.version() + ";"), e.getMessage());
        assertTrue(e.getMessage().contains("java.lang.VerifyError"), e.getMessage());
        assertTrue(e.getCause() != null, "the JVM's error is the cause");
    }

    @Test
    void everyMethodOfAClassThatDoesNotVerifyIsAFailure() {
        // Linking verifies the whole class: the sound method fails too, as it would on the JVM that loads the class.
        Asm asm = new Asm("a.W")
                .method("sound", "(I)I", mv -> {
                    mv.visitVarInsn(Opcodes.ILOAD, 0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("broken", "()I", mv -> {
                    mv.visitVarInsn(Opcodes.ILOAD, 3);
                    mv.visitInsn(Opcodes.IRETURN);
                });
        for (String id : List.of(asm.id("sound", "(I)I"), asm.id("broken", "()I"))) {
            LiftFailure e = assertThrows(LiftFailure.class, () -> lift(asm.classes(), id), id);
            assertEquals(id, e.methodId());
        }
    }

    @Test
    void aRefusedMethodOfAClassThatDoesNotVerifyIsStillRefused() throws Exception {
        Asm asm = new Asm("a.R")
                .method("sound", "(I)I", mv -> {
                    mv.visitVarInsn(Opcodes.ILOAD, 0);
                    mv.visitInsn(Opcodes.IRETURN);
                })
                .method("refused", "(F)F", mv -> {
                    mv.visitVarInsn(Opcodes.FLOAD, 0);
                    mv.visitInsn(Opcodes.FRETURN);
                })
                .method("broken", "()I", mv -> {
                    mv.visitVarInsn(Opcodes.ILOAD, 3);
                    mv.visitInsn(Opcodes.IRETURN);
                });
        assertTrue(jvmRejects(asm.classes(), "a.R"), "the class is one HotSpot rejects");
        Lift.expectReasons(asm.classes(), asm.id("refused", "(F)F"), "FLOAT:F", "FLOAT:fload@0", "FLOAT:freturn@1");
        // Entries are lifted in the order given: the refused one is answered, then the next one stops the call.
        LiftFailure e = assertThrows(LiftFailure.class, () -> lift(asm.classes(), asm.id("refused", "(F)F"), asm.id("sound", "(I)I")));
        assertEquals(asm.id("sound", "(I)I"), e.methodId());
    }

    // ---- no code of the class runs ----

    private static final String BOOM = """
            package p;
            public class Boom {
                static { System.setProperty("KEY", "ran"); if (true) throw new IllegalStateException("the static initializer ran"); }
                public static int f(int x) { return x + 1; }
                static String g(String s) { return s; }
            }
            """;

    @Test
    void aStaticInitializerThatWouldThrowIsNotRun() throws Exception {
        String key = "achates.lift.test.boom";
        System.clearProperty(key);
        try {
            Map<String, byte[]> classes = Compile.java("p.Boom", BOOM.replace("KEY", key));
            Ir.Lifted m = Lift.lifted(classes, "p.Boom#f(I)I");
            assertEquals("return (x + 1)", Lift.show(m));
            assertTrue(Lift.reasons(classes, "p.Boom#g(Ljava/lang/String;)Ljava/lang/String;").contains("UNSUPPORTED_TYPE:Ljava/lang/String;"));
            assertNull(System.getProperty(key), "the static initializer ran while the class was linked");
            // The marker does work: the same class, initialized, sets it and throws.
            assertThrows(ExceptionInInitializerError.class, () -> Class.forName("p.Boom", true, new MapLoader(classes)));
            assertEquals("ran", System.getProperty(key));
        } finally {
            System.clearProperty(key);
        }
    }

    private static final String SUB = """
            package p;
            class Base { static { System.setProperty("KEY.base", "ran"); } }
            public class Sub extends Base {
                static { System.setProperty("KEY.sub", "ran"); }
                public static int f(int x) { return x + 1; }
            }
            """;

    @Test
    void theSuperclassIsLinkedFromTheClassPathAndNotInitialized() throws Exception {
        String key = "achates.lift.test.sub";
        System.clearProperty(key + ".base");
        System.clearProperty(key + ".sub");
        try {
            Map<String, byte[]> classes = Compile.java("p.Sub", SUB.replace("KEY", key));
            assertEquals(java.util.Set.of("p.Base", "p.Sub"), classes.keySet());
            assertEquals("return (x + 1)", Lift.show(Lift.lifted(classes, "p.Sub#f(I)I")));
            assertNull(System.getProperty(key + ".base"), "the superclass was initialized");
            assertNull(System.getProperty(key + ".sub"), "the class was initialized");

            // Without the superclass the JVM cannot link the class: a failure that says so.
            Map<String, byte[]> alone = new LinkedHashMap<>(classes);
            alone.remove("p.Base");
            LiftFailure e = assertThrows(LiftFailure.class, () -> lift(alone, "p.Sub#f(I)I"));
            assertEquals("p.Sub#f(I)I", e.methodId());
            assertTrue(e.getMessage().contains("cannot be linked") && e.getMessage().contains("NoClassDefFoundError: p/Base"), e.getMessage());
            assertNull(System.getProperty(key + ".sub"));
        } finally {
            System.clearProperty(key + ".base");
            System.clearProperty(key + ".sub");
        }
    }

    // ---- the classes the verifier needs come from the class path ----

    private static final String USE = """
            package p;
            public class Use {
                static Base pick(Sub s) { return s; }
                public static int f(int x) { return x + 1; }
            }
            class Base {}
            class Sub extends Base {}
            """;

    private static final String UNRELATED = """
            package p;
            class Base {}
            class Sub {}
            """;

    @Test
    void theVerifierComparesTheClassesOfTheClassPath() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.Use", USE);
        assertEquals(java.util.Set.of("p.Use", "p.Base", "p.Sub"), classes.keySet());
        assertEquals("return (x + 1)", Lift.show(Lift.lifted(classes, "p.Use#f(I)I")));

        // pick needs Sub to be a Base: with Sub missing the class does not link.
        Map<String, byte[]> noSub = new LinkedHashMap<>(classes);
        noSub.remove("p.Sub");
        assertTrue(assertThrows(LiftFailure.class, () -> lift(noSub, "p.Use#f(I)I")).getMessage().contains("NoClassDefFoundError: p/Sub"));

        // With a Sub that is not a Base, HotSpot rejects Use at its first use, and so does the lifter, for the unrelated method f.
        Map<String, byte[]> swapped = new LinkedHashMap<>(classes);
        swapped.putAll(Compile.java("p.Other", UNRELATED, "-g"));
        assertTrue(jvmRejects(swapped, "p.Use"));
        LiftFailure e = assertThrows(LiftFailure.class, () -> lift(swapped, "p.Use#f(I)I"));
        assertTrue(e.getMessage().contains("does not verify") && e.getMessage().contains("java.lang.VerifyError"), e.getMessage());

        // pick itself is refused with its reasons, whatever the class path says.
        assertTrue(Lift.reasons(swapped, "p.Use#pick(Lp/Sub;)Lp/Base;").containsAll(List.of("UNSUPPORTED_TYPE:Lp/Base;", "UNSUPPORTED_TYPE:Lp/Sub;")));
    }

    private static final String ACCESS = """
            package p;
            public interface Access {
                static int viaInterface(int x) { return x - 1; }
            }
            class Holder {
                private static int hidden(int x) { return x * 2; }
                static int pkg(int x) { return hidden(x) + 1; }
            }
            """;

    @Test
    void interfacesAndPrivateAndPackagePrivateStaticMethodsAreLinkedLikeAnyOther() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.Access", ACCESS);
        assertEquals("return (x - 1)", Lift.show(Lift.lifted(classes, "p.Access#viaInterface(I)I")));
        assertEquals("return (x * 2)", Lift.show(Lift.lifted(classes, "p.Holder#hidden(I)I")));
        assertTrue(Lift.method(classes, "p.Holder#pkg(I)I") instanceof Ir.Refused, "pkg calls hidden: a call is not in M1");
    }

    @Test
    void anImageNameCannotStandForTheClassPathBytesThatWouldBeLifted() throws Exception {
        // javax.sql.DataSource is a class of the platform loader; here it is an assembled class with a static method f.
        Asm asm = new Asm("javax.sql.DataSource").method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        LiftFailure failure = assertThrows(LiftFailure.class, () -> lift(asm.classes(), "javax.sql.DataSource#f(I)I"));
        assertTrue(failure.getMessage().contains("the image has the class javax.sql.DataSource"), failure.getMessage());
    }

    @Test
    void aClassOfAPackageThatOnlyTheBootLoaderMayDefineIsAFailure() {
        Asm asm = new Asm("java.lang.Fake").method("f", "(I)I", mv -> {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
        });
        LiftFailure e = assertThrows(LiftFailure.class, () -> lift(asm.classes(), "java.lang.Fake#f(I)I"));
        assertEquals("java.lang.Fake#f(I)I", e.methodId());
    }

    // ---- the JVM itself ----

    @Test
    void theJvmOfTheTestsRunsTheVerifierAndLinkingRunsNoCode() {
        assertNull(JvmVerifier.problem(), "the self-check of the JVM's verifier");
    }

    @Test
    void withoutAVerifierTheLifterFailsInsteadOfTrustingIt() throws Exception {
        // A JVM that runs with -Xverify:none links FrameTop without a word. The self-check sees it, and the lifter fails the method.
        FrameCase c = frameCases().get(1);
        Map<String, byte[]> classes = single("a.F", "m", c.desc, c.maxStack, c.maxLocals, c.body);
        Path dir = Files.createTempDirectory("achates-verifier-test");
        try {
            Path file = dir.resolve("a/F.class");
            Files.createDirectories(file.getParent());
            Files.write(file, classes.get("a.F"));
            Process p = new ProcessBuilder(
                            Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                            "-Xverify:none",
                            "-cp", System.getProperty("java.class.path"),
                            VerifierChild.class.getName(), dir.toString(), "a.F#m(I)I")
                    .redirectErrorStream(true)
                    .start();
            String out = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            assertEquals(0, p.waitFor(), out);
            List<String> lines = out.lines().filter(l -> !l.contains("-Xverify:none and -noverify were deprecated")).toList();
            assertEquals(1, lines.size(), out);
            assertTrue(lines.get(0).startsWith("failure a.F#m(I)I: the JVM links a class that does not verify"), lines.get(0));
            assertTrue(lines.get(0).contains("cannot stand for the pinned JVM's verifier"), lines.get(0));
        } finally {
            try (Stream<Path> walk = Files.walk(dir)) {
                walk.sorted(Comparator.reverseOrder()).forEach(f -> f.toFile().delete());
            } catch (IOException ignored) {
                // a temporary directory that stays is no failure of the test
            }
        }
    }
}
