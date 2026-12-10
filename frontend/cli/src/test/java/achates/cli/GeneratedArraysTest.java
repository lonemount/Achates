package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.fixture.Compilers;
import achates.fixture.SourceSet;
import achates.gen.GenRun;
import achates.gen.Generator;
import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import achates.own.OwnChecker;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * "Every program is accepted by the checker" (M3-T8, docs/generator.md section 9): the programs of feature set m3 are generated, built,
 * lifted and checked, and no method of one is rejected. A method the checker rejects would fail the differential as "not modeled", and a
 * generator that makes near misses is M4's.
 */
@Tag("gate")
class GeneratedArraysTest {
    @TempDir Path tmp;

    private static final Pattern REJECTED = Pattern.compile("\"id\": \"([^\"]+)\",\\s*\"status\": \"REJECTED\"[^}]*");

    /** The ids of the methods of {@code count} programs of {@code seed} that the checker rejects (with the reasons), and the number of methods checked in {@code counted[0]}. */
    private List<String> rejected(long seed, int count, String compiler, int[] counted) throws Exception {
        Path dir = tmp.resolve(compiler + seed);
        String extension = DiffUnits.SEED_SET_COMPILERS.get(compiler);
        GenRun.run(new Generator.Options(seed, count, compiler.equals("kotlinc") ? "kotlin" : "java", Generator.FEATURES_M3, false), dir, null);
        Path classes = Files.createDirectories(dir.resolve("classes"));
        List<Path> sources;
        try (Stream<Path> s = Files.list(dir.resolve("src/gen"))) {
            sources = s.filter(p -> p.toString().endsWith(extension)).sorted().toList();
        }
        SourceSet.Outcome built = SourceSet.compile(compiler, sources, classes, null);
        assertEquals(List.of(), built.errors(), compiler);
        ClassPath classPath = ClassPath.of(Compilers.classPath(compiler, classes));
        List<String> out = new ArrayList<>();
        for (Path source : sources) {
            String name = source.getFileName().toString();
            String cls = "gen." + name.substring(0, name.length() - extension.length());
            List<String> ids = new ArrayList<>();
            for (Lifter.MethodInfo m : Lifter.methods(classPath, cls)) {
                if (m.isStatic() && !m.hasNoCode() && !m.id().contains("#<")) {
                    ids.add(m.id());
                }
            }
            Ir.Document doc = Lifting.document(classPath, ids, Ir.Compiler.valueOf(compiler), false);
            String manifest = new String(OwnChecker.check(IrWriter.write(doc)).manifestBytes(), StandardCharsets.UTF_8);
            Matcher m = REJECTED.matcher(manifest);
            while (m.find()) {
                out.add(m.group(1) + " " + m.group(0).replaceAll("\\s+", " "));
            }
            counted[0] += ids.size();
        }
        return out;
    }

    @Test
    @Tag("fast")
    void everyMethodOfFeaturesM3IsAcceptedUnderJavacAndEcj() throws Exception {
        int[] counted = {0};
        for (long seed : new long[] {1, 2, 3}) {
            for (String compiler : new String[] {"javac", "ecj"}) {
                assertEquals(List.of(), rejected(seed, 25, compiler, counted), compiler + " seed " + seed);
            }
        }
        assertTrue(counted[0] > 600, "methods checked: " + counted[0]);
    }

    /** kotlinc: the first compile of a process is slow (docs/generator.md section 8.1), so this is deep, as the twin test is. */
    @Test
    @Tag("deep")
    void everyMethodOfFeaturesM3IsAcceptedUnderKotlinc() throws Exception {
        int[] counted = {0};
        for (long seed : new long[] {1, 2, 3, 4}) {
            assertEquals(List.of(), rejected(seed, 50, "kotlinc", counted), "kotlinc seed " + seed);
        }
        assertTrue(counted[0] > 1500, "methods checked: " + counted[0]);
    }

    /**
     * The scan of M3-T8b: the checker accepts every method of the programs of feature set m3 under {@code javac}, {@code ecj} and {@code kotlinc}, at
     * the size of the generator step of {@code make deep} (9,999 programs, one seed). Lift and check only; no differential. Which programs: the
     * environment variable {@code ACHATES_SCAN_SEEDS} (comma separated, default 12), the first {@code ACHATES_SCAN_COUNT} programs of each (default 600),
     * the compilers of {@code ACHATES_SCAN_COMPILERS} (default all three). {@code kotlinc} builds about two programs a second on four cores.
     */
    @Test
    @Tag("deep")
    void everyMethodOfTheScanIsAccepted() throws Exception {
        int count = Integer.parseInt(System.getenv().getOrDefault("ACHATES_SCAN_COUNT", "600"));
        List<String> failures = new ArrayList<>();
        int[] counted = {0};
        for (String seed : System.getenv().getOrDefault("ACHATES_SCAN_SEEDS", "12").split(",")) {
            for (String compiler : System.getenv().getOrDefault("ACHATES_SCAN_COMPILERS", "javac,ecj,kotlinc").split(",")) {
                for (String r : rejected(Long.parseLong(seed.trim()), count, compiler.trim(), counted)) {
                    failures.add(compiler + " seed " + seed + ": " + r);
                }
            }
        }
        System.out.println("scan: " + counted[0] + " methods checked, " + failures.size() + " rejected");
        assertEquals(List.of(), failures);
    }
}
