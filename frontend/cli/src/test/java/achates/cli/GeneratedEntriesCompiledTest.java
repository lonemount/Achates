package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.fixture.Compilers;
import achates.fixture.SourceSet;
import achates.gen.GenRun;
import achates.gen.Generator;
import achates.ir.Ir;
import achates.ir.JsonTree;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * The seed set at {@code m6}, compiled by javac, ECJ and kotlinc: the manifest's entries of each compiler exist in its class files and are all
 * accepted, with the callees that the manifest does not list in the run (docs/generator.md section 14).
 */
@Tag("gate")
class GeneratedEntriesCompiledTest {
    @TempDir Path tmp;

    @Test
    void everyEntryOfTheManifestExistsAndIsAcceptedUnderEachCompilerAndTheRunHoldsItsCallees() throws Exception {
        Path generated = tmp.resolve("generated");
        GenRun.run(new Generator.Options(1, 4, "both", DiffUnits.SEED_SET_FEATURES, false), generated, null);
        GeneratedEntries entries = GeneratedEntries.read(generated.resolve(Generator.MANIFEST));
        List<String> programs = List.of("gen.G0000", "gen.G0001", "gen.G0002", "gen.G0003");
        for (String compiler : DiffUnits.seedSetCompilers()) {
            String extension = DiffUnits.SEED_SET_COMPILERS.get(compiler);
            Path classes = Files.createDirectories(tmp.resolve(compiler));
            List<Path> sources;
            try (var files = Files.list(generated.resolve("src/gen"))) {
                sources = files.filter(p -> p.toString().endsWith(extension)).sorted().toList();
            }
            assertEquals(List.of(), SourceSet.compile(compiler, sources, classes, null).errors(), compiler);
            List<Path> path = Compilers.classPath(compiler, classes);
            // the header of an m6 program says M6: its length bound on jdkCopy is read all the same (it was dropped while the reader stopped at M5)
            for (int i = 0; i < sources.size(); i++) {
                var ranges = DiffUnits.generatedRanges(sources.get(i), classes);
                String owner = programs.get(i);
                assertEquals(1, ranges.size(), compiler + " " + owner);
                var copy = ranges.entrySet().iterator().next();
                assertTrue(copy.getKey().startsWith(owner + "#jdkCopy("), copy.getKey());
                assertEquals(new achates.diff.DiffInputs.Range(-3, 40), copy.getValue().get(2), compiler + " " + owner);
            }
            // the family check knows the data class, the constants holder and the hierarchy of m6
            ClassPath world = new GoldenIr.GeneratedClassPaths(path).chunk(programs);
            List<String> ids = DiffUnits.generatedIds(world, programs, compiler, entries);
            List<String> expected = new ArrayList<>();
            programs.forEach(p -> expected.addAll(listOf(entries, p, compiler)));
            assertEquals(expected, ids, compiler);

            Set<String> inClasses = new HashSet<>();
            for (String program : programs) {
                for (String suffix : List.of("", "Obj", "Data", "Point", "Pair", "Empty")) {
                    for (Lifter.MethodInfo m : Lifter.methods(world, program + suffix)) inClasses.add(m.id());
                }
            }
            for (String id : ids) assertTrue(inClasses.contains(id), compiler + ": " + id + " is in no class");

            GoldenIr.Generated made = GoldenIr.generated(null, Rewrites.NONE, compiler, world, null, ids, true);
            Set<String> lifted = new HashSet<>();
            for (Ir.Method m : made.document().methods()) if (m instanceof Ir.Lifted l) lifted.add(l.id());
            assertTrue(lifted.containsAll(ids), compiler + ": every entry is lifted");

            Set<String> rejected = new HashSet<>();
            var top = (JsonTree.Obj) JsonTree.parse(made.manifest().getBytes(StandardCharsets.UTF_8));
            for (JsonTree.Node n : ((JsonTree.Arr) top.members().get("methods")).items()) {
                var o = (JsonTree.Obj) n;
                if (o.members().get("status") instanceof JsonTree.Str s && s.value().equals("REJECTED")) {
                    rejected.add(((JsonTree.Str) o.members().get("id")).value());
                }
            }
            for (String id : rejected) {
                assertTrue(!ids.contains(id), compiler + ": the entry " + id + " is rejected");
                assertTrue(id.contains("$default") || id.contains("DefaultConstructorMarker"),
                        compiler + ": only a marker method of the run may be refused, not " + id);
            }
            // the callees of the entries that the manifest does not list: Java's data class constructor with a default and its accessors,
            // Kotlin's $default functions, marker constructor and getter
            Set<String> callees = new HashSet<>(lifted);
            callees.removeAll(ids);
            assertTrue(callees.contains("gen.G0000Data#" + (compiler.equals("kotlinc") ? "getX()I" : "x()I")), compiler + " " + callees);
            assertEquals(compiler.equals("kotlinc"), callees.contains("gen.G0000#defaultValue$default(IIILjava/lang/Object;)I"), compiler);
        }
    }

    private static List<String> listOf(GeneratedEntries entries, String program, String compiler) {
        try {
            return entries.ids(program, compiler);
        } catch (java.io.IOException e) {
            throw new java.io.UncheckedIOException(e);
        }
    }
}
