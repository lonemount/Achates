package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.conformance.Verdict;
import achates.diff.MethodResult;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

@Tag("fast")
class ReduceCommandTest {
    @TempDir Path tmp;

    @Test void valueFailuresCannotBecomeTimeoutsErrorsOrHeapFindings() {
        var row = new MethodResult.Mismatch(1, Verdict.MISMATCH, "-1 1", ok(2147483647), ok(-1));
        var kind = ReduceCommand.FailureKind.of(row);
        assertEquals(new ReduceCommand.FailureKind("mismatch", "ok", "ok"), kind);
        assertEquals(kind, ReduceCommand.FailureKind.of(new MethodResult.Mismatch(2, Verdict.MISMATCH, "-2 1", ok(23), ok(-2))));
        assertNotEquals(kind, ReduceCommand.FailureKind.of(new MethodResult.Mismatch(1, Verdict.MISMATCH, "-1 1", "{\"v\":\"achates-value/0.1\",\"timeout\":true}", ok(-1))));
        var heap = new MethodResult.Mismatch(1, Verdict.HEAP_VIOLATION, "-1 1", ok(1) + "  [heap-shape: changed char \\r]", ok(1));
        assertEquals(new ReduceCommand.FailureKind("heap-violation", "ok", "ok"), ReduceCommand.FailureKind.of(heap));
        assertNotEquals(kind, ReduceCommand.FailureKind.of(heap));
        assertNull(ReduceCommand.matching(MethodResult.error("javac", "f", "compiler failed"), kind));
        assertNull(ReduceCommand.matching(MethodResult.notModeled("javac", "f", "refused"), kind));
        var result = new MethodResult("javac", "f", MethodResult.Status.FAIL, 2, 2, 0,
                List.of(new MethodResult.Mismatch(1, Verdict.MISMATCH, "0 1", "{\"timeout\":true}", ok(0)), row), 1, 0, 0, 0, 0, false, "");
        assertEquals(row, ReduceCommand.matching(result, kind));
    }

    private static String ok(int value) { return "{\"v\":\"achates-value/0.1\",\"ok\":" + value + ",\"post\":[]}"; }

    @Test void witnessRetainsRawCarriageReturnsAndTheChosenRow() throws Exception {
        var request = new ReduceCommand.Request(null, "gen.G0000#f(C)C", "ecj", achates.verify.Profile.SMOKE, 1, 10000);
        var row = new MethodResult.Mismatch(3, Verdict.HEAP_VIOLATION, "{\"args\":[13]}", ok(13) + "  [heap-shape: char \r]", ok(13));
        String json = ReduceCommand.witness(request, row);
        var parsed = (achates.ir.JsonTree.Obj) achates.ir.JsonTree.parse(json.getBytes(java.nio.charset.StandardCharsets.UTF_8));
        assertEquals(row.jvm(), ((achates.ir.JsonTree.Str) parsed.members().get("jvm")).value());
        assertEquals("ecj", ((achates.ir.JsonTree.Str) parsed.members().get("compiler")).value());
        assertEquals(java.math.BigInteger.valueOf(3), ((achates.ir.JsonTree.Int) parsed.members().get("row")).value());
    }

    @Test void originalSourceRequiresACompilerAndMethodAndRejectsEditedPrograms() throws Exception {
        Path generated = tmp.resolve("gen");
        achates.gen.GenRun.run(new achates.gen.Generator.Options(1, 1, "java", "m1", false), generated, null);
        Path file = generated.resolve("src/gen/G0000.java");
        var err = new StringWriter();
        var command = new CommandLine(new ReduceCommand()).setErr(new PrintWriter(err, true));
        assertEquals(2, command.execute(file.toString(), "--out", tmp.resolve("out").toString()));
        assertTrue(err.toString().contains("requires --method and --compiler"));
        Files.writeString(file, Files.readString(file) + "// edited\n");
        assertEquals(2, command.execute(file.toString(), "--out", tmp.resolve("out").toString(), "--method", "gen.G0000#m0(II)I", "--compiler", "javac"));
        assertTrue(err.toString().contains("source differs"));
    }

    @Test void selectedGeneratedIdsIncludeTheObjectCompanionAndRespectTheCount() {
        assertEquals(42, DiffUnits.generatedIndex("gen.G0042Obj#read()J", 43));
        for (String suffix : List.of("Data", "Constants", "Shape", "Point", "Pair", "Empty")) {
            assertEquals(42, DiffUnits.generatedIndex("gen.G0042" + suffix + "#f()I", 43), suffix);
        }
        assertEquals(42, DiffUnits.generatedIndex("gen.G0042#m0(II)I", 43));
        assertEquals(-1, DiffUnits.generatedIndex("gen.G0042#m0(II)I", 42));
        assertEquals(-1, DiffUnits.generatedIndex("gen.Other#f()I", 50));
    }
}
