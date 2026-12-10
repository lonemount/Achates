package achates.cli;

import achates.emit.LeanEmitter;
import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.own.OwnChecker;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

@Tag("fast")
class GeneratedTvCoverTest {
    @TempDir Path tmp;

    @Test
    void shapeDropsProgramAndLineAndKeepsManifestAndBody() throws Exception {
        var first = pkg(tmp.resolve("first"), "gen/ecj/s7/c0000", "G0000", 1, 7);
        var second = pkg(tmp.resolve("second"), "gen/ecj/s7/c0001", "G0001", 99, 7);
        var differentBody = pkg(tmp.resolve("body"), "gen/ecj/s7/c0002", "G0002", 1, 8);
        assertEquals(shape(first), shape(second));
        assertNotEquals(shape(first), shape(differentBody));

        Path manifest = second.path().resolve(DiffUnits.GENERATED_MANIFEST_FILE);
        String text = Files.readString(manifest);
        Files.writeString(manifest, text.replace("\"assumes\": [", "\"assumes\": [\"extra_assumption\","));
        assertNotEquals(shape(first), shape(second));
        Files.writeString(manifest, text.replace("\"status\":", "\"unknown\": false, \"status\":"));
        assertThrows(IOException.class, () -> shape(second));
    }

    @Test
    void proofGuardRefusesDifferentEmittedModelsInOneShape() throws Exception {
        Path lean = tmp.resolve("lean");
        var first = pkg(lean.resolve("ecj/c0000"), "gen/ecj/s7/c0000", "G0000", 1, 7);
        var second = pkg(lean.resolve("ecj/c0001"), "gen/ecj/s7/c0001", "G0001", 2, 7);
        assertEquals(shape(first), shape(second));
        GeneratedTvCoverPlan.read(lean, 7, 2, 0, "ecj");

        Path funs = second.path().resolve("Funs.lean");
        String model = Files.readString(funs);
        String changed = model.replace("7#32", "8#32");
        assertNotEquals(model, changed);
        Files.writeString(funs, changed);
        assertEquals(shape(first), shape(second));
        var failure = assertThrows(IOException.class, () -> GeneratedTvCoverPlan.read(lean, 7, 2, 0, "ecj"));
        assertTrue(failure.getMessage().contains("stock R1 shape has different proof inputs"));
    }

    @Test
    void censusAndFinalCheckVerifyTheLakeRouteEvenForOmittedUnits() throws Exception {
        Path lean = tmp.resolve("stock");
        Path library = Files.createDirectory(tmp.resolve("library"));
        Files.writeString(library.resolve("lean-toolchain"), "leanprover/lean4:v4.28.0\n");
        for (int index = 0; index < 3; index++) {
            String unit = GeneratedTvCoverPlan.numbered("c", index);
            Path path = lean.resolve("ecj").resolve(unit);
            pkg(path, "gen/ecj/s7/" + unit, GeneratedTvCoverPlan.numbered("G", index), 1, 7);
            configureLake(path, library);
        }
        Path omitted = lean.resolve("ecj/c0002");
        var stock = GeneratedTvCoverPlan.readActive(lean, 7, 3, 1, "ecj", null, library).stock().getLast();
        Path lock = omitted.resolve("lake-manifest.json");
        String validLock = lakeLock(library);
        Files.writeString(lock, validLock);
        stock.requireUnchanged();
        var locked = GeneratedTvCoverPlan.readActive(lean, 7, 3, 1, "ecj", null, library).stock().getLast();
        GeneratedTvCoverPlan.readActive(lean, 7, 3, 3, "ecj", null, library);

        Path otherLibrary = Files.createDirectory(tmp.resolve("other-library"));
        for (String badLock : List.of("{", validLock.replace(library.toString(), tmp.resolve("missing").toString()),
                validLock.replace(library.toString(), otherLibrary.toString()))) {
            Files.writeString(lock, badLock);
            for (int whole : List.of(1, 3)) {
                var failure = assertThrows(IOException.class,
                        () -> GeneratedTvCoverPlan.readActive(lean, 7, 3, whole, "ecj", null, library));
                assertTrue(failure.getMessage().contains("invalid package Lake resolution"));
            }
            assertThrows(IOException.class, stock::requireUnchanged);
            assertThrows(IOException.class, locked::requireUnchanged);
        }
        Files.writeString(lock, validLock + "\n");
        assertThrows(IOException.class, locked::requireUnchanged);
        Files.writeString(lock, validLock);
        locked.requireUnchanged();

        String lakefile = Files.readString(omitted.resolve("lakefile.toml"));
        var invalidConfigs = Map.of("lakefile.lean", "-- alternate configuration\n",
                "lakefile.toml", lakefile.replace(library.toString(), otherLibrary.toString()),
                "lean-toolchain", "other/toolchain\n");
        for (var config : invalidConfigs.entrySet()) {
            Path file = omitted.resolve(config.getKey());
            String original = Files.exists(file) ? Files.readString(file) : null;
            Files.writeString(file, config.getValue());
            var failure = assertThrows(IOException.class,
                    () -> GeneratedTvCoverPlan.readActive(lean, 7, 3, 1, "ecj", null, library));
            assertTrue(failure.getMessage().contains("package Lake configuration does not use the prepared library"));
            assertThrows(IOException.class, locked::requireUnchanged);
            if (original == null) Files.delete(file);
            else Files.writeString(file, original);
        }
        locked.requireUnchanged();
    }

    @Test
    void finalCountAdoptsTheFirstCoveringLockAndEnforcesItsBytesOnceObserved() throws Exception {
        Path stock = tmp.resolve("stock");
        pkg(stock.resolve("ecj/c0000"), "gen/ecj/s7/c0000", "G0000", 1, 7);
        var plan = GeneratedTvCoverPlan.read(stock, 7, 1, 0, "ecj");
        Path library = Files.createDirectory(tmp.resolve("library")).toRealPath();
        Files.writeString(library.resolve("lean-toolchain"), "leanprover/lean4:v4.28.0\n");
        Path path = tmp.resolve("d0000");
        String unit = "cover/ecj/s7-n1/d0000";
        pkg(path, unit, "G0000", 1, 7);
        configureLake(path, library);
        var files = GeneratedTvCoverPlan.packageFiles(path);
        var input = GeneratedTvCoverPlan.input(path, unit, "ecj", files);
        var covering = new GeneratedTvCoverPlan.PlannedPackage(input, plan.documents().getFirst().theorems());
        var initial = new GeneratedTvCoverWorkers.Result(covering, 1, null, input.readLiveLake(library, files));
        var out = new PrintWriter(new StringWriter());

        Path lock = path.resolve("lake-manifest.json");
        String validLock = lakeLock(library);
        Files.writeString(lock, validLock);
        assertTrue(GeneratedTvCoverCommand.check(plan, List.of(covering), Map.of(path, initial), out));
        var observed = initial.recheckLiveInputs(input, files);
        var results = Map.of(path, observed);
        assertTrue(GeneratedTvCoverCommand.check(plan, List.of(covering), results, out));

        Files.writeString(lock, validLock + "\n");
        var replaced = assertThrows(IOException.class, () -> GeneratedTvCoverCommand.check(plan, List.of(covering), results, out));
        assertTrue(replaced.getMessage().contains("package Lake resolution changed"));
        Files.delete(lock);
        var removed = assertThrows(IOException.class, () -> GeneratedTvCoverCommand.check(plan, List.of(covering), results, out));
        assertTrue(removed.getMessage().contains("package Lake resolution changed"));
    }

    @Test
    void neitherAFailedCopyNorATheoremWithoutAMarkerCountsAsValidation() throws Exception {
        var first = pkg(tmp.resolve("lean/ecj/c0000"), "gen/ecj/s7/c0000", "G0000", 1, 7);
        pkg(tmp.resolve("lean/ecj/c0001"), "gen/ecj/s7/c0001", "G0001", 2, 7);
        var plan = GeneratedTvCoverPlan.read(tmp.resolve("lean"), 7, 2, 1, "ecj");
        var whole = plan.whole().getFirst();
        var doc = plan.documents().getFirst();
        assertEquals(List.of("gen.G0000#value()I"), doc.entries());
        var cover = pkg(tmp.resolve("cover"), "cover/ecj/s7-n2/d0000", "G0000", 1, 7);
        var covering = new GeneratedTvCoverPlan.PlannedPackage(cover, doc.theorems());
        var passWhole = GeneratedTvCoverWorkers.result(whole, "ok\t" + first.unit() + "\t1\t1", tmp);
        var failure = GeneratedTvCoverWorkers.result(covering, "fail\t" + cover.unit() + "\tvalidation check", tmp);
        var log = new StringWriter();
        assertFalse(GeneratedTvCoverCommand.check(plan, List.of(covering),
                Map.of(first.path(), passWhole, cover.path(), failure), new PrintWriter(log)));
        assertTrue(log.toString().contains("1 shapes held fewer than required"), log.toString());
        assertFalse(log.toString().contains("not built"), log.toString());

        var passCover = GeneratedTvCoverWorkers.result(covering, "ok\t" + cover.unit() + "\t1\t1", tmp);
        log = new StringWriter();
        assertTrue(GeneratedTvCoverCommand.check(plan, List.of(covering),
                Map.of(first.path(), passWhole, cover.path(), passCover), new PrintWriter(log)));
        assertTrue(log.toString().contains("validated theorems 2"), log.toString());
        assertTrue(log.toString().contains("not built 1"), log.toString());

        Path tv = cover.path().resolve("Tv.lean");
        Files.writeString(tv, Files.readString(tv).replace("-- tv-covered: yes", "-- tv-covered: no"));
        assertThrows(IOException.class, () -> shape(cover));
        assertThrows(IOException.class, cover::requireUnchanged);
    }

    @Test
    void requiresSeparatePackagesEvenWhenBothStockIdsAreBuilt() throws Exception {
        var first = pkg(tmp.resolve("lean/ecj/c0000"), "gen/ecj/s7/c0000", "G0000", 1, 7);
        var second = pkg(tmp.resolve("lean/ecj/c0001"), "gen/ecj/s7/c0001", "G0001", 1, 7);
        var plan = GeneratedTvCoverPlan.read(tmp.resolve("lean"), 7, 2, 0, "ecj");
        assertEquals(List.of(List.of("gen.G0000#value()I"), List.of("gen.G0001#value()I")),
                plan.documents().stream().map(GeneratedTvCoverPlan.Document::entries).toList());
        assertTrue(GeneratedTvCoverCommand.checkPlan(plan, new PrintWriter(new StringWriter())));

        var methods = List.of(
                IrReader.read(first.path().resolve(DiffUnits.GENERATED_IR_FILE)).methods().getFirst(),
                IrReader.read(second.path().resolve(DiffUnits.GENERATED_IR_FILE)).methods().getFirst());
        var ir = new Ir.Document(methods);
        var theorems = new HashMap<>(plan.documents().getFirst().theorems());
        theorems.putAll(plan.documents().getLast().theorems());
        var entries = methods.stream().map(Ir.Method::id).toList();
        var merged = new GeneratedTvCoverPlan.Document(List.of(), entries, theorems, 0);
        var badPlan = new GeneratedTvCoverPlan.Plan(plan.compiler(), plan.stockTheorems(), plan.shapes(),
                plan.stock(), plan.whole(), List.of(merged), plan.partition(), plan.proofInputs(), plan.outsideWhole());
        var log = new StringWriter();
        assertFalse(GeneratedTvCoverCommand.checkPlan(badPlan, new PrintWriter(log)));
        assertTrue(log.toString().contains("1 repeated shapes occurring outside the whole units"));

        var manifest = new String(OwnChecker.check(ir).manifestBytes(), StandardCharsets.UTF_8);
        String unit = "cover/ecj/s7-n2/d0000";
        var input = emit(tmp.resolve("cover/ecj/d0000"), unit, ir, manifest, entries);
        var covering = new GeneratedTvCoverPlan.PlannedPackage(input, theorems);
        var receipt = GeneratedTvCoverWorkers.result(covering, "ok\t" + unit + "\t2\t2", tmp);
        log = new StringWriter();
        assertFalse(GeneratedTvCoverCommand.check(plan, List.of(covering), Map.of(input.path(), receipt), new PrintWriter(log)));
        assertTrue(log.toString().contains("0 shapes held fewer than required, 1 repeated shapes occurring outside the whole units"));
    }

    @Test
    void twoOccurrencesInAWholeUnitStillNeedACoveringIdentity() throws Exception {
        var first = pkg(tmp.resolve("first"), "gen/ecj/s7/c0000", "G0000", 1, 7);
        var second = pkg(tmp.resolve("second"), "gen/ecj/s7/c0000", "G0001", 1, 7);
        var methods = List.of(
                IrReader.read(first.path().resolve(DiffUnits.GENERATED_IR_FILE)).methods().getFirst(),
                IrReader.read(second.path().resolve(DiffUnits.GENERATED_IR_FILE)).methods().getFirst());
        var ir = new Ir.Document(methods);
        var manifest = new String(OwnChecker.check(ir).manifestBytes(), StandardCharsets.UTF_8);
        Path lean = tmp.resolve("lean");
        emit(lean.resolve("ecj/c0000"), "gen/ecj/s7/c0000", ir, manifest, methods.stream().map(Ir.Method::id).toList());
        pkg(lean.resolve("ecj/c0001"), "gen/ecj/s7/c0001", "G0002", 1, 7);
        var plan = GeneratedTvCoverPlan.read(lean, 7, 2, 1, "ecj");
        assertEquals(1, plan.documents().size());
        assertEquals(List.of("gen.G0000#value()I"), plan.documents().getFirst().entries());
        assertTrue(GeneratedTvCoverCommand.checkPlan(plan, new PrintWriter(new StringWriter())));
    }

    private static String shape(GeneratedTvCoverPlan.Input pkg) throws IOException {
        return GeneratedTvShapes.read(pkg.path(), "ecj").theorems().values().iterator().next().shape();
    }

    private static void configureLake(Path path, Path library) throws IOException {
        Files.writeString(path.resolve("lakefile.toml"), LeanPackage.lakefile(library,
                List.of("Types.lean", "Consts.lean", "Funs.lean", "Ir.lean", "Tv.lean", "Bridge.lean")));
        Files.copy(library.resolve("lean-toolchain"), path.resolve("lean-toolchain"), java.nio.file.StandardCopyOption.REPLACE_EXISTING);
    }

    private static String lakeLock(Path library) {
        return """
                {"version":"1.2.0","packagesDir":".lake/packages","name":"gen","lakeDir":".lake",
                 "fixedToolchain":false,"packages":[{"type":"path","scope":"","name":"Achates",
                 "manifestFile":"lake-manifest.json","inherited":false,"dir":"%s","configFile":"lakefile.toml"}]}
                """.formatted(library);
    }

    private static GeneratedTvCoverPlan.Input pkg(Path dir, String unit, String program, int line, int value) throws Exception {
        String id = "gen." + program + "#value()I";
        byte[] ir = """
                {"schema":"achates-ir/0.1","methods":[{"id":"%s","compiler":"ecj","params":[],
                  "ret":{"type":"I","nullable":false,"unsigned":false},"locals":[],
                  "body":[{"k":"return","value":{"k":"const","type":"I","value":"%d"},"line":%d}]}]}
                """.formatted(id, value, line).getBytes(StandardCharsets.UTF_8);
        var doc = IrReader.read(ir);
        var manifest = new String(OwnChecker.check(IrWriter.write(doc)).manifestBytes(), StandardCharsets.UTF_8);
        return emit(dir, unit, doc, manifest, List.of(id));
    }

    private static GeneratedTvCoverPlan.Input emit(Path dir, String unit, Ir.Document doc,
                                                   String manifest, List<String> entries) throws Exception {
        Files.createDirectories(dir);
        for (var file : LeanEmitter.emit(doc).files().entrySet()) Files.writeString(dir.resolve(file.getKey()), file.getValue());
        Files.createFile(dir.resolve("lakefile.toml"));
        Files.createFile(dir.resolve("lean-toolchain"));
        DiffUnits.writeGeneratedArtifact(dir, unit, "ecj", doc, manifest, entries, Map.of());
        return GeneratedTvCoverPlan.input(dir, unit, "ecj");
    }
}
