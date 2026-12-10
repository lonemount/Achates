package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.diff.DiffInputs;
import achates.diff.Unit;
import achates.fixture.ClassFile;
import achates.fixture.HeaderParser;
import achates.fixture.Part;
import achates.fixture.Resolver;
import achates.value.Datum;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueType;
import achates.verify.Profile;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class DiffUnitsBoundsTest {
    @TempDir Path tmp;

    @Test
    void fixtureLengthBoundReachesGeneratedRows() throws Exception {
        Unit unit = lengthUnit("len(a) in 1..3", "int[] a");
        String id = "spec.Lengths#f([I)I";
        List<ValueType> types = ValueCodec.parseTypes("[I");
        String pin = ValueCodec.encodeInput(List.of(new Datum.Arr(List.of())));
        for (Profile profile : List.of(Profile.SMOKE, Profile.QUICK, Profile.DEEP)) {
            List<String> lines = DiffInputs.lines(id, types, profile, 7, List.of(pin), unit.ranges(id),
                    unit.shape(id).orElseThrow().arrays());
            assertEquals(pin, lines.getFirst());
            Set<Integer> lengths = new TreeSet<>();
            for (String line : lines.subList(1, lines.size())) {
                lengths.add(((Datum.Arr) ValueCodec.decodeInput(line, types).getFirst()).elements().size());
            }
            assertEquals(Set.of(1, 2, 3), lengths, profile.name());
        }
    }

    @Test
    void lengthAndElementBoundsReachEveryInnermostArrayAndKeepOtherParametersUnbounded() throws Exception {
        Unit unit = lengthUnit("len(a) in 2..6, elem(a) in -2..40", "int[][][] a, int[] b");
        String id = "spec.Lengths#f([[[I[I)I";
        List<ValueType> types = ValueCodec.parseTypes("[[[I[I");
        assertEquals(Arrays.asList(new DiffInputs.Range(2, 6), null), unit.shape(id).orElseThrow().arrays().lengths());
        for (Profile profile : List.of(Profile.SMOKE, Profile.QUICK, Profile.DEEP)) {
            Set<Integer> lengths = new TreeSet<>();
            Set<Integer> outerLengths = new TreeSet<>();
            Set<Integer> otherLengths = new TreeSet<>();
            Set<Long> elements = new TreeSet<>();
            for (String line : DiffInputs.lines(id, types, profile, 7, List.of(), unit.ranges(id),
                    unit.shape(id).orElseThrow().arrays())) {
                List<Datum> row = ValueCodec.decodeInput(line, types);
                collectLengths(row.getFirst(), 3, lengths);
                outerLengths.add(((Datum.Arr) row.getFirst()).elements().size());
                otherLengths.add(((Datum.Arr) row.get(1)).elements().size());
                collectElements(row.getFirst(), elements);
            }
            assertTrue(lengths.containsAll(Set.of(2, 3, 5, 6)), "range endpoints and neighbours: " + profile.name());
            assertTrue(lengths.stream().allMatch(n -> n >= 2 && n <= 6), profile.name());
            assertTrue(outerLengths.contains(0) && outerLengths.contains(1), "outer arrays keep their lengths");
            assertTrue(otherLengths.contains(0) && otherLengths.contains(17), "other array stays unbounded");
            assertTrue(elements.stream().allMatch(n -> n >= -2 && n <= 40), "element bound also holds");
        }
    }

    private static void collectLengths(Datum datum, int dims, Set<Integer> out) {
        Datum.Arr array = (Datum.Arr) datum;
        if (dims == 1) out.add(array.elements().size());
        else array.elements().forEach(row -> collectLengths(row, dims - 1, out));
    }

    private Unit lengthUnit(String bound, String parameters) throws Exception {
        Path source = tmp.resolve("tests/fixtures/java/spec/Lengths.java");
        Files.createDirectories(source.getParent());
        Files.writeString(source, """
                // achates-fixture
                // source: jvm-spec
                // feature: Lengths
                // compilers: javac
                // milestone: M5
                // method: f
                // verdict: ACCEPT
                // evidence: diff+monitor
                """ + "// bound: " + bound + "\npackage spec;\npublic class Lengths {\n"
                + "public static int f(" + parameters + ") { return a.length; }\n}\n");
        Path built = tmp.resolve("build/fixtures");
        var set = achates.fixture.FixtureSet.load(tmp, List.of());
        assertEquals(List.of(), set.errors());
        var build = achates.fixture.FixtureBuild.build(set, 5, built, null);
        assertEquals(List.of(), build.errors());
        List<Unit> units = new ArrayList<>();
        StringWriter errors = new StringWriter();
        assertEquals(0, new DiffUnits(tmp, 5, built, List.of(), 1, 0, 1, null)
                .fixtures(units, new ArrayList<>(), new PrintWriter(errors)), errors.toString());
        assertEquals(1, units.size());
        return units.getFirst();
    }

    @Test
    void lengthRangesTakeTheHullOrNoneIndependentlyAndAccountForTheReceiver() {
        Resolver.Entry e = entry(ClassFile.ACC_STATIC, "f");
        Map<String, List<DiffInputs.Range>> ranges = new LinkedHashMap<>();
        Map<String, List<DiffInputs.Range>> lengths = new LinkedHashMap<>();
        DiffUnits.addRanges(ranges, lengths, e, bounds("len(a) in 1..3, elem(a) in -2..10, len(b) in 2..4"));
        DiffUnits.addRanges(ranges, lengths, e, bounds("len(#1) in 2..6, elem(#1) in 0..40"));
        assertEquals(Arrays.asList(null, new DiffInputs.Range(1, 6), null), lengths.get(e.id()));
        assertEquals(Arrays.asList(null, new DiffInputs.Range(-2, 40), null), ranges.get(e.id()));
        DiffUnits.addRanges(ranges, lengths, e, bounds("elem(a) in -2..40"));
        assertEquals(Arrays.asList(null, null, null), lengths.get(e.id()), "a part without len cancels the length bound");
        assertEquals(Arrays.asList(null, new DiffInputs.Range(-2, 40), null), ranges.get(e.id()));

        lengths.clear();
        DiffUnits.addRanges(ranges, lengths, e, bounds(""));
        DiffUnits.addRanges(ranges, lengths, e, bounds("len(a) in 1..3"));
        assertEquals(Arrays.asList(null, null, null), lengths.get(e.id()), "unbounded first also cancels the bound");

        ranges.clear();
        lengths.clear();
        Resolver.Entry instance = entry(0, "f");
        DiffUnits.addRanges(ranges, lengths, instance, bounds("len(#1) in 2..4"));
        assertEquals(Arrays.asList(null, null, new DiffInputs.Range(2, 4), null), lengths.get(instance.id()));
        Resolver.Entry constructor = entry(0, "<init>");
        DiffUnits.addRanges(ranges, lengths, constructor, bounds("len(a) in 2..4"));
        assertEquals(Arrays.asList(null, new DiffInputs.Range(2, 4), null), lengths.get(constructor.id()));
    }

    private static List<Part.Bound> bounds(String text) {
        var parsed = HeaderParser.parse("Bounds.java", """
                // achates-fixture
                // source: jvm-spec
                // feature: Bounds
                // compilers: javac
                // milestone: M5
                // verdict: ACCEPT
                // evidence: diff+monitor
                """ + (text.isEmpty() ? "" : "// bound: " + text + "\n") + "\npackage p;\n", "java");
        assertEquals(List.of(), parsed.errors());
        return parsed.header().orElseThrow().parts().getFirst().bounds();
    }

    private static Resolver.Entry entry(int access, String name) {
        String descriptor = name.equals("<init>") ? "(I[[I[J)V" : "(I[[I[J)I";
        return new Resolver.Entry("p/Bounds", new ClassFile.Method(name, descriptor, access, List.of("other", "a", "b")));
    }

    @Test
    void generatedElementsRespectTheHeaderInEveryProfileAndPinsRemainUnbounded() throws Exception {
        Resolver.Entry e = entry(ClassFile.ACC_STATIC, "f");
        Map<String, List<DiffInputs.Range>> ranges = new LinkedHashMap<>();
        DiffUnits.addRanges(ranges, e, bounds("elem(a) in -2..40"));
        assertEquals(Arrays.asList(null, new DiffInputs.Range(-2, 40), null), ranges.get(e.id()));
        List<ValueType> types = ValueCodec.parseTypes("I[[I[J");
        String pin = ValueCodec.encodeInput(List.of(new Value.Int(Integer.MAX_VALUE),
                new Datum.Arr(List.of(new Datum.Arr(List.of(new Value.Int(100))))),
                new Datum.Arr(List.of(new Value.Long(Long.MIN_VALUE)))));
        for (Profile profile : List.of(Profile.SMOKE, Profile.QUICK, Profile.DEEP)) {
            List<String> lines = DiffInputs.lines(e.id(), types, profile, 7, List.of(pin), ranges.get(e.id()));
            List<String> unbounded = DiffInputs.lines(e.id(), types, profile, 7, List.of(pin));
            assertEquals(pin, lines.getFirst(), profile.name());
            List<Datum> other = new ArrayList<>();
            List<Datum> otherUnbounded = new ArrayList<>();
            Set<Long> seen = new TreeSet<>();
            boolean unboundedArrayHasOutsideElement = false;
            for (String line : lines.subList(1, lines.size())) {
                List<Datum> row = ValueCodec.decodeInput(line, types);
                other.add(row.getFirst());
                collectElements(row.get(1), seen);
                Set<Long> control = new TreeSet<>();
                collectElements(row.get(2), control);
                unboundedArrayHasOutsideElement |= control.stream().anyMatch(x -> x < -2 || x > 40);
            }
            for (String line : unbounded.subList(1, unbounded.size())) {
                otherUnbounded.add(ValueCodec.decodeInput(line, types).getFirst());
            }
            assertEquals(otherUnbounded, other, "another parameter's values are unchanged: " + profile.name());
            assertTrue(unboundedArrayHasOutsideElement, "the other array stays unbounded: " + profile.name());
            assertTrue(seen.stream().allMatch(x -> x >= -2 && x <= 40), profile.name() + ": " + seen);
            assertTrue(seen.containsAll(Set.of(-2L, -1L, 0L, 1L, 2L, 39L, 40L)), "range edges: " + profile.name());
            assertTrue(lines.size() >= 1 + profile.randomPerMethod(), "the original profile's draw count: " + profile.name());
        }
    }

    private static void collectElements(Datum datum, Set<Long> out) {
        if (datum instanceof Datum.Arr a) {
            a.elements().forEach(x -> collectElements(x, out));
        } else if (datum instanceof Value.Int i) {
            out.add((long) i.value());
        } else if (datum instanceof Value.Long l) {
            out.add(l.value());
        } else {
            throw new AssertionError("unexpected array element: " + datum);
        }
    }

    @Test
    void partsTakeTheHullOrNoBoundAndPositionsAccountForTheReceiver() {
        Resolver.Entry e = entry(ClassFile.ACC_STATIC, "f");
        Map<String, List<DiffInputs.Range>> ranges = new LinkedHashMap<>();
        DiffUnits.addRanges(ranges, e, bounds("elem(a) in -2..10, other in 0..9"));
        DiffUnits.addRanges(ranges, e, bounds("elem(#1) in 0..40"));
        assertEquals(Arrays.asList(null, new DiffInputs.Range(-2, 40), null), ranges.get(e.id()));
        DiffUnits.addRanges(ranges, e, bounds("len(a) in 0..4"));
        assertEquals(Arrays.asList(null, null, null), ranges.get(e.id()), "a length bound does not constrain elements");

        ranges.clear();
        Resolver.Entry instance = entry(0, "f");
        DiffUnits.addRanges(ranges, instance, bounds("elem(#1) in -2..40"));
        assertEquals(Arrays.asList(null, null, new DiffInputs.Range(-2, 40), null), ranges.get(instance.id()));
        Resolver.Entry constructor = entry(0, "<init>");
        DiffUnits.addRanges(ranges, constructor, bounds("elem(a) in -2..40"));
        assertEquals(Arrays.asList(null, new DiffInputs.Range(-2, 40), null), ranges.get(constructor.id()));
    }
}
