package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.diff.DiffInputs;
import achates.diff.Unit;
import achates.jvmrun.RunShape;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * The per-method bounds of {@code realworld/libs.toml} (M7-T7; decision "M7-T4", item 5 (a)): resolved against the class files of the library's own jar by the
 * build checks of docs/fixture-format.md 9.2, into the ranges and length options a header's {@code bound} gives.
 */
@Tag("fast")
class CorpusBoundsTest {
    @TempDir Path tmp;

    private static final String SOURCE = """
            package p;
            public class A {
                public static int[] make(byte[] key, int n) { return new int[n]; }
                public static char[] chars(int n) { return new char[n]; }
                public static int narrow(byte b, long wide, boolean flag) { return b; }
                public static int deep(int[][] a) { return a.length; }
                public static int names(double d, String s) { return 0; }
                public int instance(int k) { return k; }
                public A() {}
                public A(int seed) {}
                public static class Inner { public static int g(int q) { return q; } }
            }
            """;

    private CorpusBounds.Resolved resolve(String... tables) throws Exception {
        Path jars = java.nio.file.Files.createDirectories(tmp.resolve("jars"));
        Path jar = CorpusTestJars.compiledJar(jars, "lib-1.jar", Map.of("p/A.java", SOURCE));
        StringBuilder toml = new StringBuilder(CorpusTestJars.libsToml("lib", jar, null, null));
        for (String t : tables) {
            toml.append('\n').append(t);
        }
        CorpusLibs.Library lib = CorpusLibs.parse("libs.toml", toml.toString()).get(0);
        return CorpusBounds.resolve("libs.toml", lib, jar);
    }

    private static String bound(String method, String bound) {
        return "[[library.bounds]]\nmethod = \"" + method + "\"\nbound = \"" + bound + "\"\n";
    }

    private static DiffInputs.Range r(long lo, long hi) {
        return new DiffInputs.Range(lo, hi);
    }

    private static List<DiffInputs.Range> list(DiffInputs.Range... ranges) {
        List<DiffInputs.Range> out = new ArrayList<>();
        for (DiffInputs.Range x : ranges) {
            out.add(x);
        }
        return out;
    }

    @Test
    void aLibraryWithoutBoundsHasNone() throws Exception {
        CorpusBounds.Resolved none = resolve();
        assertEquals(Map.of(), none.ranges());
        assertEquals(Map.of(), none.lengths());
    }

    @Test
    void aBoundOnAParameterIsTheRangeAHeaderBoundWouldGiveByPositionOrByDebugName() throws Exception {
        CorpusBounds.Resolved b = resolve(bound("p.A#make([BI)[I", "#1 in -65536..65536"), bound("p.A#chars(I)[C", "n in 0..65536"));
        assertEquals(list(null, r(-65536, 65536)), b.ranges().get("p.A#make([BI)[I"));
        assertEquals(list(r(0, 65536)), b.ranges().get("p.A#chars(I)[C"), "the name comes from the class file's debug names, when it has them");
        assertEquals(list(null, null), b.lengths().get("p.A#make([BI)[I"));
    }

    @Test
    void lengthAndElementBoundsAndAnInstanceMethodsReceiverFollowTheFixturesRules() throws Exception {
        CorpusBounds.Resolved b = resolve(bound("p.A#make([BI)[I", "len(#0) in 1..4"), bound("p.A#deep([[I)I", "elem(#0) in 0..9"), bound("p.A#instance(I)I", "#0 in 1..2"),
                bound("p.A$Inner#g(I)I", "q in 0..7"));
        assertEquals(list(null, null), b.ranges().get("p.A#make([BI)[I"));
        assertEquals(list(r(1, 4), null), b.lengths().get("p.A#make([BI)[I"));
        assertEquals(list(r(0, 9)), b.ranges().get("p.A#deep([[I)I"));
        assertEquals(list(null, r(1, 2)), b.ranges().get("p.A#instance(I)I"), "an instance method's inputs begin with the receiver");
        assertEquals(list(r(0, 7)), b.ranges().get("p.A$Inner#g(I)I"));
    }

    @Test
    void aMethodSupplyingBothAScalarAndALengthBoundKeepsBoth() throws Exception {
        CorpusBounds.Resolved b = resolve(bound("p.A#make([BI)[I", "len(key) in 0..8"), bound("p.A#make([BI)[I", "n in -3..3"));
        assertEquals(list(null, r(-3, 3)), b.ranges().get("p.A#make([BI)[I"));
        assertEquals(list(r(0, 8), null), b.lengths().get("p.A#make([BI)[I"));
    }

    @Test
    void theResolvedBoundsAreRestrictedToTheMethodsOfAUnit() throws Exception {
        CorpusBounds.Resolved b = resolve(bound("p.A#make([BI)[I", "#1 in 0..9"), bound("p.A#chars(I)[C", "#0 in 0..9"));
        CorpusBounds.Resolved mine = b.restrictedTo(Set.of("p.A#chars(I)[C", "p.A#other()V"));
        assertEquals(Set.of("p.A#chars(I)[C"), mine.ranges().keySet());
        assertEquals(Set.of("p.A#chars(I)[C"), mine.lengths().keySet());
        assertEquals(Map.of(), CorpusBounds.Resolved.NONE.restrictedTo(Set.of("x")).ranges());
    }

    @Test
    void aBoundTheJarCannotHoldStopsTheRunNamingTheLineOfTheFile() throws Exception {
        Map<String, String> bad = new java.util.LinkedHashMap<>();
        bad.put("p.Missing#f(I)I|#0 in 0..9", "has no class p.Missing");
        bad.put("p.A#nothing(I)I|#0 in 0..9", "has no method nothing(I)I");
        bad.put("p.A#chars(J)[C|#0 in 0..9", "has no method chars(J)[C");
        bad.put("p.A#chars(I)[C|#3 in 0..9", "bound-target: bound '#3': no such parameter in p.A#chars(I)[C");
        bad.put("p.A#chars(I)[C|k in 0..9", "bound-target");
        bad.put("p.A#make([BI)[I|len(#1) in 0..9", "bound-target: bound 'len(#1)': '#1' is not an array");
        bad.put("p.A#make([BI)[I|elem(#1) in 0..9", "bound-target");
        bad.put("p.A#names(DLjava/lang/String;)I|#0 in 0..9", "bound-target: bound '#0': '#0' has type D, not a primitive integer");
        bad.put("p.A#names(DLjava/lang/String;)I|#1 in 0..9", "bound-target");
        bad.put("p.A#narrow(BJZ)I|#0 in 0..300", "bound-range: bound '#0 in 0..300' is outside -128..127");
        bad.put("p.A#narrow(BJZ)I|#1 in 4..4", "bound-range: bound '#1' holds one value; it needs at least two");
        bad.put("p.A#make([BI)[I|#1 in 0..4294967296", "bound-range");
        bad.forEach((key, why) -> {
            String[] parts = key.split("\\|");
            CorpusLibs.LibsException e = assertThrows(CorpusLibs.LibsException.class, () -> resolve(bound(parts[0], parts[1])), key);
            assertTrue(e.getMessage().startsWith("libs.toml:"), key + ": " + e.getMessage());
            assertTrue(e.getMessage().contains(why), key + ": " + e.getMessage());
        });
    }

    @Test
    void theLineInTheMessageIsTheLineOfTheMethodKeyForAMethodAndTheBoundKeyForATarget() throws Exception {
        String toml = CorpusTestJars.libsToml("lib", CorpusTestJars.compiledJar(java.nio.file.Files.createDirectories(tmp.resolve("jars")), "lib-1.jar", Map.of("p/A.java", SOURCE)), null, null)
                + "\n" + bound("p.A#chars(I)[C", "#0 in 0..9") + bound("p.A#chars(I)[C", "#5 in 0..9") + bound("p.A#zzz()V", "#0 in 0..9");
        String[] lines = toml.split("\n", -1);
        int fifth = -1;
        for (int i = 0; i < lines.length; i++) {
            if (lines[i].equals("bound = \"#5 in 0..9\"")) {
                fifth = i + 1;
            }
        }
        CorpusLibs.Library lib = CorpusLibs.parse("libs.toml", toml).get(0);
        CorpusLibs.LibsException e = assertThrows(CorpusLibs.LibsException.class, () -> CorpusBounds.resolve("libs.toml", lib, tmp.resolve("jars/lib-1.jar")));
        assertTrue(e.getMessage().startsWith("libs.toml:" + fifth + ": lib: bound-target"), "the target of the second bound: " + e.getMessage());
        String without = toml.substring(0, toml.indexOf(bound("p.A#chars(I)[C", "#5 in 0..9")));
        String zzzOnly = without + bound("p.A#zzz()V", "#0 in 0..9");
        CorpusLibs.Library lib2 = CorpusLibs.parse("libs.toml", zzzOnly).get(0);
        CorpusLibs.LibsException e2 = assertThrows(CorpusLibs.LibsException.class, () -> CorpusBounds.resolve("libs.toml", lib2, tmp.resolve("jars/lib-1.jar")));
        int zzzLine = -1;
        String[] l2 = zzzOnly.split("\n", -1);
        for (int i = 0; i < l2.length; i++) {
            if (l2[i].contains("p.A#zzz()V")) {
                zzzLine = i + 1;
            }
        }
        assertTrue(e2.getMessage().startsWith("libs.toml:" + zzzLine + ": lib:"), e2.getMessage());
    }

    @Test
    void everyShapeOfTheUnitsOfTheCorpusRunCarriesTheAllocationOptionAndNothingElseChanges() {
        RunShape plain = RunShape.STATIC;
        Unit.Shape shape = new Unit.Shape(List.of(0), DiffInputs.ArrayOptions.NONE, plain);
        Map<String, Unit.Shape> out = CorpusUnits.allocating(Map.of("p.A#f(I)I", shape));
        Unit.Shape made = out.get("p.A#f(I)I");
        assertTrue(made.run().withoutConstructors());
        assertEquals(List.of(0), made.writes());
        assertEquals(DiffInputs.ArrayOptions.NONE, made.arrays());
        assertTrue(!plain.withoutConstructors(), "the shape that was given is not changed");
    }
}
