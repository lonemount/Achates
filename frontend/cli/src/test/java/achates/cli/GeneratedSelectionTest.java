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

@Tag("gate")
class GeneratedSelectionTest {
    @TempDir Path tmp;

    @Test void onlyTheSelectedProgramIsGeneratedAndCompiledUnderEachCompiler() throws Exception {
        Files.createSymbolicLink(tmp.resolve("lean"), Path.of(System.getProperty("achates.lean.dir")));
        var made = new DiffUnits(tmp, 6, tmp.resolve("unused"), List.of(), 1, 3, 25, new MemoCache(tmp.resolve("store")));
        List<Unit> units = new ArrayList<>();
        var errors = new StringWriter();
        assertEquals(0, made.generated(units, new PrintWriter(errors, true), "gen.G0002Obj#read()J"), errors.toString());
        assertEquals(3, units.size());
        for (Unit unit : units) {
            assertTrue(unit.methods().contains("gen.G0002Obj#read()J"));
            assertTrue(unit.methods().stream().allMatch(id -> {
                var own = GeneratedEntries.ID.matcher(id);   // the program's file class and its own classes: Obj, Data, Point, ...
                return own.matches() && own.group(1).equals("G0002");
            }));
            assertTrue(unit.methods().contains("gen.G0002Data#component1()I"));
            Path classes = unit.classpath().getFirst();
            assertTrue(Files.exists(classes.resolve("gen/G0002.class")));
            assertFalse(Files.exists(classes.resolve("gen/G0000.class")));
            assertFalse(Files.exists(classes.resolve("gen/G0001.class")));
        }
        Path sources = tmp.resolve("build/gen/s1-n3/only-G0002/src/gen");
        try (var files = Files.list(sources)) {
            assertEquals(List.of("G0002.java", "G0002.kt"), files.map(p -> p.getFileName().toString()).sorted().toList());
        }
        assertEquals(0, made.generated(new ArrayList<>(), new PrintWriter(errors, true), "gen.G0003#f()I"));
    }
}
