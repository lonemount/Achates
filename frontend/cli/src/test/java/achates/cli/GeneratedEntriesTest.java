package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.gen.Generator;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The seed set's entries come from the generator's manifest, in the language each compiler reads (docs/generator.md section 14). */
@Tag("fast")
class GeneratedEntriesTest {
    @TempDir Path tmp;

    private static Generator.Options run(long seed, int count, String lang) {
        return new Generator.Options(seed, count, lang, DiffUnits.SEED_SET_FEATURES, false);
    }

    /** The entries of the manifest that {@code achates gen} writes for {@code options}. */
    private GeneratedEntries entriesOf(Generator.Options options) throws Exception {
        Path file = Files.createTempFile(tmp, "gen-manifest", ".json");
        Files.write(file, Generator.generate(options).files().get(Generator.MANIFEST));
        return GeneratedEntries.read(file);
    }

    /** The methods of {@code program} that a run lists, straight from the generator and not through the manifest's text. */
    private static List<String> listed(Generator.Options options, String program) throws Exception {
        return Generator.generate(options).methods().stream().map(Generator.MethodInfo::id)
                .filter(id -> GeneratedEntries.ID.matcher(id).matches() && id.startsWith(program) && !Character.isDigit(id.charAt(program.length())))
                .toList();
    }

    @Test
    void theKotlinCompilerReadsTheKotlinOnlyNullableReturnAndNeitherJavaCompilerDoes() throws Exception {
        GeneratedEntries both = entriesOf(run(1, 4, "both"));
        for (int i = 0; i < 4; i++) {
            String program = "gen.G%04d".formatted(i);
            String nullableReturn = program + "#nullableReturn([IZ)[I";
            List<String> kotlin = both.ids(program, "kotlinc");
            List<String> javac = both.ids(program, "javac");
            assertTrue(kotlin.contains(nullableReturn), program);
            assertFalse(javac.contains(nullableReturn), program);
            assertEquals(javac, both.ids(program, "ecj"), program);
            assertEquals(javac, kotlin.stream().filter(id -> !id.equals(nullableReturn)).toList(), program + ": the same entries but for that method");
        }
    }

    @Test
    void eachCompilersEntriesAreTheEntriesOfARunWrittenInItsOwnLanguage() throws Exception {
        GeneratedEntries both = entriesOf(run(1, 3, "both"));
        for (int i = 0; i < 3; i++) {
            String program = "gen.G%04d".formatted(i);
            assertEquals(listed(run(1, 3, "java"), program), both.ids(program, "javac"), program + " under javac");
            assertEquals(listed(run(1, 3, "java"), program), both.ids(program, "ecj"), program + " under ecj");
            assertEquals(listed(run(1, 3, "kotlin"), program), both.ids(program, "kotlinc"), program + " under kotlinc");
        }
    }

    @Test
    void theEntriesHoldEveryClassOfTheProgramAndNoCompilerHelper() throws Exception {
        GeneratedEntries both = entriesOf(run(1, 2, "both"));
        for (String compiler : DiffUnits.seedSetCompilers()) {
            List<String> ids = both.ids("gen.G0001", compiler);
            for (String own : List.of("gen.G0001Obj#<init>()V", "gen.G0001Obj#read()J", "gen.G0001#make()Lgen/G0001Obj;", "gen.G0001#makeData(I)Lgen/G0001Data;",
                    "gen.G0001Data#<init>(II)V", "gen.G0001Data#component1()I", "gen.G0001Data#component2()I", "gen.G0001Data#copy(II)Lgen/G0001Data;",
                    "gen.G0001Point#<init>(I)V", "gen.G0001Pair#<init>(II)V", "gen.G0001Empty#<init>()V", "gen.G0001#sealedIf(I)I", "gen.G0001#sealedWhen(I)I",
                    "gen.G0001#defaultValue(II)I", "gen.G0001#defaultValue(I)I", "gen.G0001#useDefault(I)I", "gen.G0001#companionValue(I)I",
                    "gen.G0001#nullableSafe([I)I", "gen.G0001#uintDivide(II)I", "gen.G0001#ulongConvert(J)I")) {
                assertTrue(ids.contains(own), compiler + " lacks " + own);
            }
            assertTrue(ids.stream().anyMatch(id -> id.startsWith("gen.G0001#jdkCopy(")), compiler);
            assertEquals(ids.size(), ids.stream().distinct().count(), compiler);
            assertTrue(ids.stream().noneMatch(id -> id.contains("$default") || id.contains("DefaultConstructorMarker")), compiler);
            assertTrue(ids.stream().allMatch(id -> id.startsWith("gen.G0001")), compiler);
        }
    }

    @Test
    void theGateSeedHasEntriesForEveryProgramInBothLanguages() throws Exception {
        GeneratedEntries both = entriesOf(run(1, 50, "both"));
        int javac = 0;
        int kotlin = 0;
        for (int i = 0; i < 50; i++) {
            String program = "gen.G%04d".formatted(i);
            javac += both.ids(program, "javac").size();
            kotlin += both.ids(program, "kotlinc").size();
        }
        assertEquals(50, kotlin - javac, "one Kotlin-only entry for each program");
        assertEquals(2907, kotlin, "the methods that `achates gen --features m6 --lang both --seed 1 --count 50` writes");
    }

    @Test
    void aProgramTheManifestDoesNotListIsAnErrorAndNotAnEmptyChunk() throws Exception {
        GeneratedEntries two = entriesOf(run(1, 2, "both"));
        assertTrue(assertThrows(IOException.class, () -> two.ids("gen.G0002", "javac")).getMessage().contains("gen.G0002"));
        assertThrows(IllegalArgumentException.class, () -> two.ids("gen.G0000", "scalac"));
    }

    private IOException refused(String methods) throws Exception {
        Path file = Files.createTempFile(tmp, "manifest", ".json");
        Files.writeString(file, "{\"schema\": \"" + Generator.SCHEMA + "\", \"methods\": [" + methods + "]}\n");
        return assertThrows(IOException.class, () -> GeneratedEntries.read(file));
    }

    @Test
    void aManifestTheGeneratorCouldNotHaveWrittenIsRefused() throws Exception {
        assertTrue(refused("{\"id\": \"gen.G0000#f()I\", \"focus\": \"x\"}, {\"id\": \"gen.G0000#f()I\", \"focus\": \"y\"}").getMessage().contains("twice"));
        assertTrue(refused("{\"id\": \"gen.G0000#f()I\", \"focus\": \"x\", \"lang\": \"scala\"}").getMessage().contains("neither java nor kotlin"));
        assertTrue(refused("{\"id\": \"gen.G0000#f()I\", \"focus\": \"x\", \"lang\": 3}").getMessage().contains("neither java nor kotlin"));
        assertTrue(refused("{\"id\": \"gen.G0000Other#f()I\", \"focus\": \"x\"}").getMessage().contains("outside the seed set"));
        assertTrue(refused("{\"id\": \"java.lang.Object#hashCode()I\", \"focus\": \"x\"}").getMessage().contains("outside the seed set"));
        assertTrue(refused("{\"focus\": \"x\"}").getMessage().contains("without an id"));
        Path wrongSchema = tmp.resolve("schema.json");
        Files.writeString(wrongSchema, "{\"schema\": \"other/1\", \"methods\": []}\n");
        assertTrue(assertThrows(IOException.class, () -> GeneratedEntries.read(wrongSchema)).getMessage().contains(Generator.SCHEMA));
        Path notJson = tmp.resolve("not.json");
        Files.writeString(notJson, "{");
        assertThrows(IOException.class, () -> GeneratedEntries.read(notJson));
    }

    @Test
    void theLanguageOfACompilerIsTheLanguageOfTheSourceItReads() {
        assertEquals("java", GeneratedEntries.language("javac"));
        assertEquals("java", GeneratedEntries.language("ecj"));
        assertEquals("kotlin", GeneratedEntries.language("kotlinc"));
        assertThrows(IllegalArgumentException.class, () -> GeneratedEntries.language("scalac"));
    }

    @Test
    void anIdNamesTheIndexOfItsProgramWhateverClassHoldsTheMethod() {
        for (String suffix : List.of("", "Obj", "Data", "Constants", "Shape", "Point", "Pair", "Empty")) {
            assertEquals(42, DiffUnits.generatedIndex("gen.G0042" + suffix + "#f()I", 43), suffix);
        }
        assertEquals(-1, DiffUnits.generatedIndex("gen.G0042Other#f()I", 43));
        assertEquals(-1, DiffUnits.generatedIndex("gen.G0042#f()I", 42));
    }
}
