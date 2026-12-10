package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.fixture.Compilers;
import achates.fixture.SourceSet;
import achates.cli.GoldenIr.GeneratedClassPaths;
import achates.gen.GenRun;
import achates.gen.Generator;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.LiftFailure;
import achates.diff.Unit;
import achates.verify.MemoCache;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

@Tag("gate")
class GeneratedMemoryTest {
    @TempDir Path tmp;

    @Test
    void allCompilerExtractionsAreByteIdenticalWithChunkWorldsAndMemoHits() throws Exception {
        Path dir = tmp.resolve("gen");
        GenRun.run(new Generator.Options(1, 4, "both", Generator.FEATURES_M4, false), dir, null);
        for (String compiler : DiffUnits.seedSetCompilers()) {
            Path classes = Files.createDirectories(tmp.resolve(compiler));
            List<Path> sources;
            try (var files = Files.list(dir.resolve("src/gen"))) {
                sources = files.filter(p -> p.toString().endsWith(DiffUnits.SEED_SET_COMPILERS.get(compiler))).sorted().toList();
            }
            assertEquals(List.of(), SourceSet.compile(compiler, sources, classes, null).errors());
            List<Path> path = Compilers.classPath(compiler, classes);
            var worlds = new GeneratedClassPaths(path);
            var memo = new ExtractionMemo(new MemoCache(tmp.resolve("memo")), "generated-memory-test");
            String hash = ExtractionMemo.classPathHash(path);
            for (String program : List.of("gen.G0000", "gen.G0001", "gen.G0002", "gen.G0003")) {
                var ids = DiffUnits.generatedIds(ClassPath.of(path), program);
                var before = GoldenIr.generated(null, Rewrites.NONE, compiler, path, hash, ids);
                var after = GoldenIr.generated(memo, Rewrites.NONE, compiler, worlds.chunk(List.of(program)), hash, ids);
                assertArrayEquals(IrWriter.write(before.document()), IrWriter.write(after.document()), compiler + program);
                assertEquals(before.manifest(), after.manifest());
                assertEquals(before.files(), after.files());
                assertEquals(DiffUnits.shapes(before.manifest(), before.document(), ids), DiffUnits.shapes(after.manifest(), after.document(), ids));
                var shapes = DiffUnits.shapes(after.manifest(), after.document(), ids);
                for (var method : after.document().methods()) {
                    if (method instanceof achates.ir.Ir.Lifted lifted && shapes.containsKey(lifted.id())) {
                        assertEquals(HarnessShapes.of(after.document(), lifted).wire(), shapes.get(lifted.id()).run().wire());
                    }
                }
                var canonical = new java.util.HashMap<achates.jvmrun.RunShape, achates.jvmrun.RunShape>();
                for (var shape : shapes.values()) {
                    var previous = canonical.putIfAbsent(shape.run(), shape.run());
                    if (previous != null) assertSame(previous, shape.run());
                }
                var kept = GoldenIr.generated(memo, Rewrites.NONE, compiler, worlds.chunk(List.of(program)), hash, ids);
                assertEquals(after.files(), kept.files());
                assertArrayEquals(IrWriter.write(after.document()), IrWriter.write(kept.document()));
                assertEquals(after.manifest(), kept.manifest());
            }
            assertEquals(4, memo.hits());
        }
    }

    @Test
    void aSubclassOrDescriptorFromAnotherProgramCannotDisappear() throws Exception {
        Path classes = Files.createDirectories(tmp.resolve("classes/gen"));
        write(classes, "G0000", "java/lang/Object", null, 0);
        write(classes, "G0001", "gen/G0000", null, 0);
        var subclass = assertThrows(IOException.class, () -> new GeneratedClassPaths(List.of(classes.getParent())));
        assertTrue(subclass.getMessage().startsWith("generated-cross-program:"));
        write(classes, "G0001", "java/lang/Object", "Lgen/G0000;", 0);
        assertTrue(assertThrows(IOException.class, () -> new GeneratedClassPaths(List.of(classes.getParent())))
                .getMessage().startsWith("generated-cross-program:"));
    }

    @Test
    void manyChunksFitSmallHeapAndTheOldWholeWorldDoesNot() throws Exception {
        String cp = System.getProperty("java.class.path");
        Path log = tmp.resolve("heap.log");
        var process = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "-Xmx64m", "-XX:+UseSerialGC", "-XX:TieredStopAtLevel=1",
                "-Dachates.lean.dir=" + System.getProperty("achates.lean.dir"), "-cp", cp,
                GeneratedMemoryTest.class.getName(), "heap", tmp.resolve("probe").toString())
                .redirectErrorStream(true).redirectOutput(log.toFile()).start();
        assertEquals(0, process.waitFor(), Files.readString(log));
        assertTrue(Files.readString(log).contains("bounded: 610 units; whole world: OutOfMemoryError"));
    }

    private static void write(Path dir, String name, String parent, String descriptor, int padding) throws IOException {
        var c = new ClassWriter(0);
        c.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "gen/" + name, null, parent, null);
        if (descriptor != null) c.visitField(Opcodes.ACC_PUBLIC, "other", descriptor, null, null).visitEnd();
        var m = c.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "f", "(I)I", null, null);
        m.visitCode(); m.visitVarInsn(Opcodes.ILOAD, 0); m.visitInsn(Opcodes.IRETURN); m.visitMaxs(1, 1); m.visitEnd();
        // Not an entry, but World.index parses its instructions on the whole compiler path in the old CLI.
        m = c.visitMethod(Opcodes.ACC_PRIVATE, "padding", "()V", null, null);
        m.visitCode();
        for (int i = 0; i < padding; i++) m.visitInsn(Opcodes.NOP);
        m.visitInsn(Opcodes.RETURN); m.visitMaxs(0, 1); m.visitEnd();
        c.visitEnd();
        Files.write(dir.resolve(name + ".class"), c.toByteArray());
    }

    public static void main(String[] args) throws Exception {
        if (args[0].equals("replay")) {
            replay(Path.of(args[1]), Path.of(args[2]), Path.of(args[3]));
            return;
        }
        Path repo = Files.createDirectories(Path.of(args[1]));
        Files.createDirectories(repo.resolve("lean"));
        Files.copy(Path.of(System.getProperty("achates.lean.dir"), "lean-toolchain"), repo.resolve("lean/lean-toolchain"));
        Path classes = Files.createDirectories(repo.resolve("classes/gen"));
        List<String> names = new ArrayList<>();
        for (int i = 0; i < 610; i++) {
            String name = "G%04d".formatted(i);
            write(classes, name, "java/lang/Object", null, 8192);
            write(classes, name + "Obj", "java/lang/Object", null, 0);
            names.add("gen." + name);
        }
        List<Unit> units = new ArrayList<>();
        var diff = new DiffUnits(repo, 4, repo.resolve("unused"), List.of(), 1, 610, 1, null);
        int code = diff.generatedChunks(units, new PrintWriter(System.err, true), repo.resolve("lean-out"), "javac", List.of(classes.getParent()), names);
        if (code != 0 || units.size() != 610) throw new AssertionError("bounded pass: " + code + "/" + units.size());
        // Keep every Unit alive, as the real diff does: a captured document would also fail the bounded pass.
        if (units.getLast().modules().isEmpty()) throw new AssertionError("missing last unit");
        try {
            GoldenIr.generated(null, Rewrites.NONE, "javac", List.of(classes.getParent()), null, List.of("gen.G0000#f(I)I"));
            throw new AssertionError("whole-world control unexpectedly fits");
        } catch (OutOfMemoryError | LiftFailure expected) {
            if (expected instanceof LiftFailure failure
                    && (!failure.internal() || !(failure.getCause() instanceof OutOfMemoryError))) throw failure;
            System.out.println("bounded: 610 units; whole world: OutOfMemoryError");
        }
    }

    /** Replay the original 307 javac and 303 ecj units, using all original classes for the independence check and memo hash. */
    private static void replay(Path repo, Path original, Path output) throws Exception {
        System.out.println("max heap: " + Runtime.getRuntime().maxMemory());
        List<Unit> units = new ArrayList<>();
        for (String compiler : List.of("javac", "ecj")) {
            int count = compiler.equals("javac") ? 307 : 303;
            List<String> names = new ArrayList<>();
            for (int i = 0; i < count * 25; i++) names.add("gen.G%04d".formatted(i));
            var diff = new DiffUnits(repo, 4, repo.resolve("unused"), List.of(), 20261008, 9999, 25, null);
            int code = diff.generatedChunks(units, new PrintWriter(System.err, true), output.resolve(compiler), compiler,
                    Compilers.classPath(compiler, original.resolve("classes").resolve(compiler)), names);
            if (code != 0) throw new AssertionError("replay code " + code);
            int files = 0;
            for (int i = 0; i < count; i++) {
                Path old = original.resolve("lean").resolve(compiler).resolve("c%04d".formatted(i));
                Path fresh = output.resolve(compiler).resolve(old.getFileName());
                try (var paths = Files.walk(old)) {
                    for (Path p : paths.filter(p -> p.toString().endsWith(".lean")).toList()) {
                        Path relative = old.relativize(p);
                        if (Files.mismatch(p, fresh.resolve(relative)) != -1) throw new AssertionError("changed " + p);
                        files++;
                    }
                }
            }
            System.out.println(compiler + ": " + count + " units, " + files + " Lean files byte-identical; retained units " + units.size());
        }
        if (units.size() != 610) throw new AssertionError("unit count " + units.size());
        System.out.println("replay: all 610 units lifted, checked, emitted and equal");
    }
}
