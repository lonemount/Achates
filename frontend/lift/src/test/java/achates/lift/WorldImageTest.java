package achates.lift;

import static org.junit.jupiter.api.Assertions.*;
import static org.objectweb.asm.Opcodes.*;

import java.net.URI;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.AnnotationVisitor;
import org.objectweb.asm.ClassWriter;

/** CF3's lazy image failures keep their link boundary and never consult a class-path replacement. */
@Tag("fast")
class WorldImageTest {
    @TempDir Path scratch;

    @Test void aNameInAnUnresolvedImageModuleUsesTheClassPathForLinking() throws Exception {
        String name = "jdk/incubator/vector/IntVector";
        assertTrue(ModuleLayer.boot().findModule("jdk.incubator.vector").isEmpty());
        try (var reader = java.lang.module.ModuleFinder.ofSystem().find("jdk.incubator.vector").orElseThrow().open()) {
            assertTrue(reader.find(name + ".class").isPresent(), "the installed image also has this name");
        }
        byte[] bytes = VerifierShapes.simple(name, V21, World.OBJECT);
        World world = new World(ClassPath.ofClasses(Map.of(World.binary(name), bytes)), true);
        world.index();
        assertFalse(world.jdkClass(name));
        assertEquals(World.Origin.ANALYSED, world.known(name).origin());
        assertArrayEquals(bytes, world.known(name).bytes());
        assertTrue(world.analysed(name));
        assertFalse(world.platform(name));
        JvmVerifier verifier = new JvmVerifier(world);
        JvmVerifier.Result result = verifier.link(World.binary(name));
        assertEquals(JvmVerifier.Outcome.LINKED, result.outcome(), () -> String.valueOf(result.failure()));
        assertEquals(1, result.definitions());
        assertTrue(verifier.loadable("v.T#m()I", World.binary(name)), "L31 links the class-path copy");
        verifier.require(World.binary(name) + "#m()I", World.binary(name), "m", "()I", true);
    }

    @Test void cf2InAnImageSupertypeReachesThePathFailureBeforeAnyDefinition() throws Exception {
        ClassWriter image = VerifierShapes.type(World.OBJECT, V21, null);
        for (int i = 0; i < 2; i++) {
            image.visitMethod(ACC_PUBLIC | ACC_FINAL | ACC_NATIVE, "wait", "(J)V", null, null).visitEnd();
        }
        byte[] bytes = image.toByteArray();
        LiftFailure cf2 = assertThrows(LiftFailure.class, () -> ClassFiles.parse("java.lang.Object", bytes));
        assertEquals("java.lang.Object: the class file cannot be read: CF2: duplicate method wait:(J)V", cf2.getMessage());

        World world = world();
        imageResource(world, World.OBJECT, Files.write(scratch.resolve("Object.class"), bytes).toUri());
        assertPathFailure(world);
        assertTrue(world.jdkClass(World.OBJECT));
        assertNull(world.known(World.OBJECT), "CF3 gives no answer, including on a cached query");
    }

    @Test void anUnreadableImageStillHasImageOriginAndCannotReadAReplacement() throws Exception {
        World world = world();
        imageResource(world, World.OBJECT, scratch.resolve("missing.class").toUri());
        assertPathFailure(world);
        assertTrue(world.jdkClass(World.OBJECT));
        assertNull(world.known(World.OBJECT));
    }

    @Test void cf5AndCf6InTheImageStillStopWithTheirOriginalFailure() throws Exception {
        ClassWriter image = VerifierShapes.type(World.OBJECT, V21, null);
        AnnotationVisitor av = image.visitAnnotation("Lp/A;", true);
        var opened = new ArrayList<AnnotationVisitor>();
        opened.add(av);
        for (int i = 0; i < ClassFiles.ANNOTATION_DEPTH; i++) {
            av = av.visitArray("v");
            opened.add(av);
        }
        av.visit("v", 1);
        for (int i = opened.size() - 1; i >= 0; i--) opened.get(i).visitEnd();

        DynamicShapes cycle = new DynamicShapes(World.OBJECT);
        int handle = cycle.handle();
        int nat = cycle.entry(12, cycle.utf8("value"), cycle.utf8("I"));
        int dynamic = cycle.next();
        cycle.entry(17, cycle.bootstrap(handle, dynamic), nat);
        for (byte[] bytes : new byte[][]{image.toByteArray(), cycle.bytes()}) {
            LiftFailure direct = assertThrows(LiftFailure.class, () -> ClassFiles.parse("java.lang.Object", bytes));
            assertTrue(ClassFiles.runStop(direct));
            World world = world();
            imageResource(world, World.OBJECT, Files.write(scratch.resolve("bounded.class"), bytes).toUri());
            LiftFailure failure = assertThrows(LiftFailure.class, () -> world.known(World.OBJECT));
            assertTrue(ClassFiles.runStop(failure));
            assertEquals(direct.getMessage(), failure.getMessage());
        }
    }

    private static World world() throws Exception {
        byte[] target = VerifierShapes.simple("v/T", V21, World.OBJECT);
        return new World(name -> {
            assertEquals("v.T", name, "an image failure must never ask for class-path bytes");
            return Optional.of(target);
        }, false);
    }

    private static void assertPathFailure(World world) throws Exception {
        JvmVerifier.Result result = new JvmVerifier(world).link("v.T");
        assertEquals(JvmVerifier.Outcome.TOOL, result.outcome());
        assertEquals(0, result.definitions());
        IllegalStateException carrier = assertInstanceOf(IllegalStateException.class, result.failure());
        assertEquals("the reader failed during a link", carrier.getMessage());
        LiftFailure failure = assertInstanceOf(LiftFailure.class, carrier.getCause());
        assertEquals("java.lang.Object", failure.methodId());
        assertEquals("java.lang.Object: the image class cannot be read for P", failure.getMessage());
        assertNull(failure.getCause(), "the lazy CF2 read gives no answer before P stops the link");
    }

    @SuppressWarnings("unchecked")
    private static void imageResource(World world, String name, URI resource) throws Exception {
        // Supply broken image content without changing the running JVM or adding a production test hook.
        var field = World.class.getDeclaredField("jdkResources");
        field.setAccessible(true);
        ((Map<String, Optional<URI>>) field.get(world)).put(name, Optional.of(resource));
    }
}
