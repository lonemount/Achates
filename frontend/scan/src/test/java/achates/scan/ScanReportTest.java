package achates.scan;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The report of {@code achates scan}: what is computed from the rows, the JSON and that it reads back, the Markdown. */
@Tag("fast")
class ScanReportTest {
    private static ScanReport.Reason reason(String code, String detail, Integer line) {
        return new ScanReport.Reason(code, Optional.ofNullable(detail), Optional.of(7), Optional.ofNullable(line));
    }

    private static ScanReport.Row accepted(String id, String... hazards) {
        return new ScanReport.Row("u", id, true, ScanReport.ACCEPTED, List.of(), List.of(hazards));
    }

    private static ScanReport.Row rejected(String id, ScanReport.Reason... reasons) {
        return new ScanReport.Row("u", id, true, ScanReport.REJECTED, List.of(reasons), List.of());
    }

    /** Three accepted, four rejected: two near-misses (one code and detail), one method with two details, one with two codes; and one closure method. */
    private static ScanReport sample() {
        List<ScanReport.Row> rows = List.of(
                accepted("p.A#add(II)I"),
                accepted("p.A#div(II)I", "division"),
                accepted("p.A#shl(II)I", "shift", "narrowing"),
                rejected("p.A#d(D)D", reason("UNSUPPORTED_TYPE", "D", 12)),
                rejected("p.A#e(DD)D", reason("UNSUPPORTED_TYPE", "D", 20), reason("UNSUPPORTED_TYPE", "D", 21)),
                rejected("p.A#two(D)V", reason("UNSUPPORTED_TYPE", "D", 30), reason("UNSUPPORTED_TYPE", "F", 31)),
                rejected("p.A#mixed()V", reason("UNSUPPORTED_INSN", "new", 40), reason("UNKNOWN_EXTERNAL", "p.B#g()V", null)),
                new ScanReport.Row("u", "p.B#g()V", false, ScanReport.REJECTED, List.of(reason("UNSUPPORTED_INSN", "new", 3)), List.of()));
        return new ScanReport(ScanReport.ALL, List.of("classes"), List.of(), List.of(new ScanReport.Unit("u", "javac", 2)), rows,
                List.of(new ScanReport.ClosedWorld("u", "p.A#add(II)I", "p.C#add(II)I")), List.of(new ScanReport.Failure("u", "p.Bad", "VerifyError: x")));
    }

    @Test
    void theSummaryCountsEntriesAndKeepsTheClosureApart() {
        ScanReport.Summary s = sample().summary();
        assertEquals(new ScanReport.Summary(7, 3, 4, 2, 1, 1), s);
    }

    @Test
    void aNearMissHasOneCodeAndOneDetail() {
        List<ScanReport.NearMiss> n = sample().nearMisses();
        assertEquals(List.of("p.A#d(D)D", "p.A#e(DD)D"), n.stream().map(ScanReport.NearMiss::id).toList(), "two details or two codes are two issues; a closure method is not listed");
        assertEquals(List.of(20, 21), n.get(1).lines());
        assertEquals(Optional.of("D"), n.get(0).detail());
    }

    @Test
    void theHistogramCountsMethodsAndReasonsAndOrdersByMethods() {
        List<ScanReport.CodeCount> h = sample().reasons();
        assertEquals(List.of("UNSUPPORTED_TYPE", "UNKNOWN_EXTERNAL", "UNSUPPORTED_INSN"), h.stream().map(ScanReport.CodeCount::code).toList());
        ScanReport.CodeCount type = h.get(0);
        assertEquals(3, type.methods());
        assertEquals(5, type.occurrences());
        assertEquals(List.of(new ScanReport.DetailCount("D", 3, 4), new ScanReport.DetailCount("F", 1, 1)), type.details());
        assertEquals(1, h.stream().filter(c -> c.code().equals("UNSUPPORTED_INSN")).findFirst().orElseThrow().methods(), "the closure method's reason is not counted");
    }

    @Test
    void hazardsAreCountedOverAcceptedEntries() {
        assertEquals(List.of(new ScanReport.HazardCount("division", 1), new ScanReport.HazardCount("narrowing", 1), new ScanReport.HazardCount("shift", 1)), sample().hazards());
    }

    @Test
    void theJsonReadsBackToTheSameBytes() throws Exception {
        byte[] json = sample().toJson();
        ScanReport back = ScanReport.read(json);
        assertArrayEquals(json, back.toJson());
        assertEquals(sample().rows(), back.rows());
        assertEquals(sample().closedWorld(), back.closedWorld());
        assertEquals(sample().failures(), back.failures());
        assertTrue(new String(json, StandardCharsets.UTF_8).endsWith("}\n"));
    }

    @Test
    void theTextDoesNotDependOnTheOrderOfTheRows() {
        ScanReport s = sample();
        ScanReport shuffled = new ScanReport(s.mode(), s.classpath(), s.entries(), s.units(), s.rows().reversed(), s.closedWorld(), s.failures());
        assertArrayEquals(s.toJson(), shuffled.toJson());
        assertEquals(s.toMarkdown(), shuffled.toMarkdown());
    }

    @Test
    void stringsAreEscapedAndSurviveTheRoundTrip() throws Exception {
        ScanReport r = new ScanReport(ScanReport.ENTRIES, List.of("a\"b"), List.of("p.A#m()V"), List.of(new ScanReport.Unit("u\\1", "javac", 1)),
                List.of(new ScanReport.Row("u\\1", "p.A#m()V", true, ScanReport.REJECTED, List.of(reason("X", "tab\there \u0001 é", null)), List.of())), List.of(),
                List.of(new ScanReport.Failure("u\\1", "", "line\nbreak")));
        ScanReport back = ScanReport.read(r.toJson());
        assertEquals(r.rows(), back.rows());
        assertEquals(r.failures(), back.failures());
        assertEquals(r.classpath(), back.classpath());
    }

    private static String edit(String from, String to) {
        String json = new String(sample().toJson(), StandardCharsets.UTF_8);
        assertTrue(json.contains(from), from);
        return json.replace(from, to);
    }

    private static String readFails(String json) {
        return assertThrows(ScanException.class, () -> ScanReport.read(json.getBytes(StandardCharsets.UTF_8))).getMessage();
    }

    @Test
    void aReaderRefusesWhatIsNotAReport() {
        assertTrue(readFails("[]").contains("not a JSON object"));
        assertTrue(readFails("{").contains("not JSON"));
        assertTrue(readFails(edit("achates-scan/0.2", "achates-scan/0.1")).contains("achates-scan/0.1"));
        assertTrue(readFails(edit("\"mode\": \"all\"", "\"mode\": \"some\"")).contains("$.mode"));
        assertTrue(readFails(edit("\"failures\": [", "\"extra\": 1, \"failures\": [")).contains("unknown member \"extra\""));
        assertTrue(readFails(edit("\"entry\":false", "\"entry\":1")).contains("true or false"));
        assertTrue(readFails(edit("\"verdict\":\"ACCEPTED\",\"reasons\":[]", "\"verdict\":\"MAYBE\",\"reasons\":[]")).contains("MAYBE"));
        assertTrue(readFails(edit("\"unit\":\"u\",\"id\":\"p.A#add(II)I\"", "\"unit\":\"nowhere\",\"id\":\"p.A#add(II)I\"")).contains("not in units"));
    }

    @Test
    void aReaderRefusesAReportWhoseCountsAreNotThoseOfItsRows() {
        assertTrue(readFails(edit("\"accepted\":3", "\"accepted\":4")).contains("computed from the methods"));
        assertTrue(readFails(edit("{\"code\":\"UNSUPPORTED_TYPE\",\"methods\":3", "{\"code\":\"UNSUPPORTED_TYPE\",\"methods\":2")).contains("computed from the methods"));
        assertTrue(readFails(edit("\"near_misses\":2", "\"near_misses\":3")).contains("computed from the methods"));
    }

    @Test
    void aRowMustAgreeWithItsVerdict() {
        assertTrue(readFails(edit("\"verdict\":\"ACCEPTED\",\"reasons\":[]", "\"verdict\":\"REJECTED\",\"reasons\":[]")).contains("at least one reason"));
        assertTrue(readFails(edit("\"verdict\":\"ACCEPTED\",\"reasons\":[]", "\"verdict\":\"ACCEPTED\",\"reasons\":[{\"code\":\"X\"}]")).contains("ACCEPTED method has reasons"));
    }

    @Test
    void theMarkdownHasTheSectionsOfTheDocInOrder() {
        String md = sample().toMarkdown();
        int last = -1;
        for (String h : List.of("# Achates scan report", "## Summary", "## Reason codes", "## Near-misses", "## Hazard flags", "## closed_world", "## Failures", "## Units", "## Methods")) {
            int at = md.indexOf(h + "\n");
            assertTrue(at > last, h + " in order: " + md);
            last = at;
        }
        assertTrue(md.contains("| `UNSUPPORTED_TYPE` | 3 | 5 |"), md);
        assertTrue(md.contains("`UNSUPPORTED_TYPE:D` (12)"), "the reason and its source line: " + md);
        assertTrue(md.contains("| `u` | `p.A#d(D)D` | 12 |"), md);
        assertTrue(md.contains("`p.B#g()V` (closure)"), md);
        assertTrue(md.contains("| `u` | `p.A#add(II)I` | `p.C#add(II)I` |"), md);
        assertFalse(md.contains("None. A near-miss"), md);
    }

    @Test
    void anEmptyReportSaysSoInEverySection() throws Exception {
        ScanReport r = new ScanReport(ScanReport.ALL, List.of(), List.of(), List.of(), List.of(), List.of(), List.of());
        assertEquals(r.rows(), ScanReport.read(r.toJson()).rows());
        String md = r.toMarkdown();
        assertTrue(md.contains("No entry is rejected."), md);
        assertTrue(md.contains("No accepted entry carries a flag."), md);
    }

    @Test
    void outsideConstraintsAreSortedRoundTripAndRequireAnAcceptedEntry() throws Exception {
        ScanReport r = new ScanReport(ScanReport.ENTRIES, List.of("classes"), List.of("p.A#m()I"),
                List.of(new ScanReport.Unit("u", "javac", 3)), List.of(accepted("p.A#m()I")),
                List.of(new ScanReport.Outside("u", "p.A#m()I", List.of("p.Z", "p.C", "p.C"), List.of("p.Z#f()I"))),
                List.of(new ScanReport.ClosedWorld("u", "p.C", "p.Sub")), List.of());
        ScanReport back = ScanReport.read(r.toJson());
        assertEquals(List.of("p.C", "p.Z"), back.outside().getFirst().leafClasses());
        assertEquals(r.outside(), back.outside());
        assertArrayEquals(r.toJson(), back.toJson());
        assertTrue(r.toMarkdown().contains("### Outside constraints"));
        assertTrue(r.toMarkdown().contains("findings against the lifter"));
        String json = new String(r.toJson(), StandardCharsets.UTF_8);
        assertTrue(readFails(json.replace("\"leaf_classes\":[\"p.C\",\"p.Z\"]", "\"leaf_classes\":[\"p.Z\",\"p.C\"]")).contains("order of a list"));
        assertTrue(readFails(json.replace("\"id\":\"p.A#m()I\",\"leaf_classes\"", "\"id\":\"p.Nope#m()I\",\"leaf_classes\"")).contains("accepted entry"));
        assertTrue(readFails(json.replace("\"cha_targets\":[\"p.Z#f()I\"]", "\"cha_targets\":[\"p.Z#f()I\"],\"extra\":1")).contains("unknown member"));
    }

    @Test
    void theMarkdownListsTheMostFrequentDetailsAndTheJsonAllOfThem() throws Exception {
        java.util.List<ScanReport.Row> rows = new java.util.ArrayList<>();
        for (int i = 0; i < 30; i++) {
            rows.add(rejected("p.A#m" + i + "()V", reason("UNSUPPORTED_INSN", "op" + i, i)));
        }
        ScanReport r = new ScanReport(ScanReport.ALL, List.of(), List.of(), List.of(new ScanReport.Unit("u", "javac", 1)), rows, List.of(), List.of());
        assertEquals(30, r.reasons().get(0).details().size());
        assertTrue(r.toMarkdown().contains("... 10 more detail(s), in the JSON"), r.toMarkdown());
        assertEquals(30, ScanReport.read(r.toJson()).reasons().get(0).details().size());
    }
}
