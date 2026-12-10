package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.diff.Unit;
import achates.verify.MemoCache;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class GeneratedDumpTest {
    @TempDir Path tmp;

    @Test void dumpedChunksAreTheDifferentialsChunksWithTheSameModulesAndManifest() throws Exception {
        Path lean = Files.createDirectories(tmp.resolve("lean"));
        Files.copy(Path.of(System.getProperty("achates.lean.dir"), "lean-toolchain"), lean.resolve("lean-toolchain"));
        MemoCache store = new MemoCache(tmp.resolve("store"));
        DiffCommand selection = GeneratedDump.defaults();
        selection.generated = 3;
        selection.genChunk = 2;
        Path dump = tmp.resolve("dump");
        assertEquals(2L * DiffUnits.seedSetCompilers().size(), GeneratedDump.write(tmp, store, dump, selection));
        var units = new ArrayList<Unit>();
        var errors = new StringWriter();
        assertEquals(0, new DiffUnits(tmp, 5, tmp.resolve("built"), java.util.List.of(), selection.genSeed,
                selection.generated, selection.genChunk, store).generated(units, new PrintWriter(errors, true)), errors.toString());
        assertEquals(2 * DiffUnits.seedSetCompilers().size(), units.size());
        var packages = new ArrayList<Path>();
        for (Unit unit : units) {
            Path base = dump.resolve(unit.name());
            assertTrue(Files.isRegularFile(Path.of(base + ".ir.json")), unit.name());
            String manifest = Files.readString(Path.of(base + ".manifest.json"));
            for (String method : unit.methods()) assertTrue(manifest.contains(method), method);
            for (var module : unit.modules().entrySet()) assertEquals(module.getValue(), Files.readString(base.resolve(module.getKey())), unit.name());
            Path generatedPackage = tmp.resolve("build/gen/s1-n3/lean").resolve(unit.name().substring("gen/".length()).replace("/s1/", "/"));
            assertTrue(Files.isRegularFile(generatedPackage.resolve(DiffUnits.GENERATED_UNIT_FILE)), unit.name());
            assertTrue(Files.isRegularFile(generatedPackage.resolve(DiffUnits.GENERATED_IR_FILE)), unit.name());
            assertTrue(Files.isRegularFile(generatedPackage.resolve(DiffUnits.GENERATED_MANIFEST_FILE)), unit.name());
            assertTrue(Files.readString(generatedPackage.resolve(DiffUnits.GENERATED_UNIT_FILE)).contains("methods-in-document\t"));
            assertTrue(Files.readString(generatedPackage.resolve(DiffUnits.GENERATED_UNIT_FILE)).contains("longest-call-cycle\t"));
            packages.add(generatedPackage);
        }
        var loaded = new ArrayList<Unit>();
        assertEquals(0, new DiffUnits(tmp, 5, tmp.resolve("unused"), List.of(), 0, 0, 1, store)
                .generatedArtifacts(loaded, new PrintWriter(errors, true), packages), errors.toString());
        assertEquals(units.stream().map(Unit::name).sorted().toList(), loaded.stream().map(Unit::name).sorted().toList());
        var original = units.stream().collect(java.util.stream.Collectors.toMap(Unit::name, u -> u));
        for (Unit unit : loaded) {
            assertEquals(original.get(unit.name()).methods(), unit.methods(), unit.name());
            assertEquals(original.get(unit.name()).leanHash(), unit.leanHash(), unit.name());
            for (String method : unit.methods()) assertEquals(original.get(unit.name()).ranges(method), unit.ranges(method), method);
        }
        Path changed = packages.getFirst().resolve(DiffUnits.GENERATED_UNIT_FILE);
        Files.writeString(changed, Files.readString(changed).replaceFirst("methods-in-document\\t[0-9]+", "methods-in-document\t0"));
        assertEquals(1, new DiffUnits(tmp, 5, tmp.resolve("unused"), List.of(), 0, 0, 1, store)
                .generatedArtifacts(new ArrayList<>(), new PrintWriter(errors, true), List.of(changed.getParent())));
        assertTrue(errors.toString().contains("document method count does not match its IR"), errors.toString());
    }
}
