package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

@Tag("fast")
@Tag("solo")
class LibraryExceptionsTest {
    @Test void aLibraryCopyFromAModuleOutsideTheDefaultBootLayerRemainsModeled() throws Exception {
        assertTrue(ModuleLayer.boot().findModule("jdk.jcmd").isEmpty());
        Map<String, byte[]> copies = Map.of(
                "sun.tools.jps.Jps", ImageChild.exception("sun/tools/jps/Jps", "java/lang/RuntimeException"),
                "kotlin.review.ShadowChainException", ImageChild.exception("kotlin/review/ShadowChainException", "sun/tools/jps/Jps"));
        ClassPath cp = ClassPath.ofClasses(copies, copies.keySet());
        World world = new World(cp, true);
        world.index();
        assertFalse(world.jdkClass("sun/tools/jps/Jps"));
        for (String name : copies.keySet()) {
            assertTrue(world.libraryException(World.internal(name)), name);
            assertTrue(LibraryExceptions.modeled(cp, name), name);
        }
    }

    @ParameterizedTest
    @ValueSource(strings = {"", "--limit-modules=java.se"})
    void aLibraryCopyOfAJdkClassNeverMakesALibraryException(String option) throws Exception {
        List<String> command = new ArrayList<>(List.of(
                Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                "-XX:ActiveProcessorCount=1", "-Xmx256m"));
        if (!option.isEmpty()) command.add(option);
        command.addAll(List.of("-cp", System.getProperty("java.class.path"), ImageChild.class.getName(), option));
        Process process = new ProcessBuilder(command).redirectErrorStream(true).start();
        try {
            assertTrue(process.waitFor(30, TimeUnit.SECONDS), "the image query child did not finish");
            String output = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            assertEquals(0, process.exitValue(), output);
            assertEquals("image origin holds", output);
        } finally {
            if (process.isAlive()) process.destroyForcibly();
        }
    }

    /** O7's library plant, in a fresh JVM so the test really changes the resolved boot layer. */
    public static final class ImageChild {
        public static void main(String[] args) throws Exception {
            boolean limited = !args[0].isEmpty();
            assertEquals(limited, ModuleLayer.boot().findModule("jdk.jshell").isEmpty());
            assertEquals(limited, ClassLoader.getSystemClassLoader().getResource("jdk/jshell/JShellException.class") == null);
            Map<String, byte[]> copies = Map.of(
                    "jdk.jshell.JShellException", exception("jdk/jshell/JShellException", "java/lang/Exception"),
                    "kotlin.review.ZException", exception("kotlin/review/ZException", "jdk/jshell/JShellException"),
                    "kotlin.review.OrdinaryException", exception("kotlin/review/OrdinaryException", "java/lang/RuntimeException"));
            ClassPath cp = ClassPath.ofClasses(copies, copies.keySet());
            World world = new World(cp, true);
            world.index();
            assertFalse(LibraryExceptions.modeled(cp, "kotlin.review.ZException"), "a library chain may not cross an image class");
            assertTrue(world.jdkClass("jdk/jshell/JShellException"));
            assertEquals(World.Origin.JDK, world.known("jdk/jshell/JShellException").origin());
            assertFalse(world.libraryException("kotlin/review/ZException"));
            assertTrue(LibraryExceptions.modeled(cp, "kotlin.review.OrdinaryException"));
            assertFalse(world.jdkClass("jdk/jshell/NotAnImageClass"), "a package match is insufficient");
            assertFalse(world.jdkClass("achates/lift/World"), "the tool's classes are not image classes");
            assertFalse(world.jdkClass("module-info"));
            System.out.print("image origin holds");
        }

        private static byte[] exception(String name, String parent) {
            ClassWriter writer = new ClassWriter(0);
            writer.visit(Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, parent, null);
            var init = writer.visitMethod(Opcodes.ACC_PUBLIC, "<init>", "()V", null, null);
            init.visitCode();
            init.visitVarInsn(Opcodes.ALOAD, 0);
            init.visitMethodInsn(Opcodes.INVOKESPECIAL, parent, "<init>", "()V", false);
            init.visitInsn(Opcodes.RETURN);
            init.visitMaxs(1, 1);
            init.visitEnd();
            writer.visitEnd();
            return writer.toByteArray();
        }
    }

    @Test void thePredicateReadsThePinnedClassesAndRejectsTheOtherLibraryChains() throws Exception {
        ClassPath cp = Compile.classPath("kotlinc", Map.of());
        for (String name : List.of("kotlin.NoWhenBranchMatchedException", "kotlin.KotlinNothingValueException",
                "kotlin.UninitializedPropertyAccessException", "kotlin.KotlinNullPointerException", "kotlin.io.ReadAfterEOFException")) {
            assertTrue(LibraryExceptions.modeled(cp, name), name);
            assertFalse(LibraryExceptions.modeled(ClassPath.ofClasses(Map.of()), name), "no library element: " + name);
        }
        for (String name : List.of("kotlin.TypeCastException", "kotlin.NotImplementedError", "kotlin.io.AccessDeniedException",
                "kotlin.time.InstantFormatException", "java.lang.RuntimeException")) {
            assertFalse(LibraryExceptions.modeled(cp, name), name);
        }
    }

    @Test void aDefaultThrowHasItsExactLibraryRecordAndNoUnusedLibraryRecord() throws Exception {
        Built b = Built.compile("kotlinc", "Default.kt", """
                package p
                fun fail(): Int { throw NoWhenBranchMatchedException() }
                """);
        List<BlockForm.Method> methods = Lifter.liftBlocks(b.classPath(), List.of("p.DefaultKt#fail()I"), b.compiler(), true, Lifter.Dialect.M4);
        BlockForm.Lifted method = assertInstanceOf(BlockForm.Lifted.class, methods.getFirst());
        assertInstanceOf(Ir.Throw.class, method.blocks().getFirst().statements().getLast());
        World world = new World(b.classPath(), true);
        Ir.Lifted ir = new Ir.Lifted(method.id(), method.compiler(), method.params(), method.ret(), method.locals(),
                method.blocks().getFirst().statements());
        List<Ir.ClassRecord> records = ClassSet.records(world, List.of(ir), b.compiler());
        assertEquals(List.of("kotlin.NoWhenBranchMatchedException"), records.stream().map(Ir.ClassRecord::name).toList());
        assertFalse(records.getFirst().isSealed());
        assertEquals("java.lang.RuntimeException", records.getFirst().superName());
    }
}
