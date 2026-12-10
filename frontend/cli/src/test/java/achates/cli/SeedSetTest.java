package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;

import achates.fixture.Assembler;
import achates.gen.Generator;
import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Pin the differential's generated features and compiler set. */
@Tag("fast")
class SeedSetTest {
    @TempDir Path tmp;

    @Test
    void theSeedSetUsesTheM6KotlinSurfaceOnM5Programs() {
        boolean structures;
        try {
            Class.forName("achates.structure.Structurer"); // on this class path when frontend:cli depends on frontend:structure (M2-T2c)
            structures = true;
        } catch (ClassNotFoundException e) {
            structures = false;
        }
        if (structures) {
            assertEquals(Generator.FEATURES_M6, DiffUnits.SEED_SET_FEATURES,
                    "M6-T6-act: the gate diffs the nullable, unsigned, data-class, default-argument, companion and closed-hierarchy recipes on m5's"
                            + " tables, JDK calls and objects, under all three compilers (docs/generator.md section 14)");
        }
    }

    @Test
    void theSeedSetIsBuiltWithKotlincOnceTheLifterTranslatesNop() throws Exception {
        // kotlinc writes a nop after the expansion of an inline function; the generated Kotlin has them (run { }, repeat).
        Map<String, byte[]> classes = Assembler.assemble(String.join("\n",
                ".class gen/Probe 49",
                ".method public static f (I)I",
                "  iload_0",
                "  nop",
                "  ireturn",
                ".end",
                ""));
        Files.createDirectories(tmp.resolve("probe/gen"));
        for (Map.Entry<String, byte[]> c : classes.entrySet()) {
            Files.write(tmp.resolve("probe").resolve(c.getKey() + ".class"), c.getValue());
        }
        Ir.Document doc = Lifter.lift(ClassPath.of(List.of(tmp.resolve("probe"))), List.of("gen.Probe#f(I)I"), Ir.Compiler.assembler);
        boolean translated = doc.methods().get(0) instanceof Ir.Lifted;
        if (translated) {
            assertEquals(true, DiffUnits.KOTLIN_SEED_SET,
                    "the lifter translates nop now: set DiffUnits.KOTLIN_SEED_SET to true, so that the gate diffs the seed set under kotlinc (STATUS \"M2-T5b\")");
        }
        assertEquals(DiffUnits.KOTLIN_SEED_SET, DiffUnits.seedSetCompilers().contains("kotlinc"));
    }
}
