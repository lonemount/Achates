package achates.scan;

import com.fasterxml.jackson.core.JsonParser;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;

/**
 * The report of {@code achates scan} (PLAN D14; {@code docs/scan.md}): what the scan found, as data. The text of both formats is a function of
 * this value alone: {@link #toJson()} is the document of schema {@code achates-scan/0.2}, {@link #toMarkdown()} the report for a person. Nothing in
 * either depends on the host, the clock or the order the scan ran in, so two scans of the same class path write the same bytes.
 *
 * <p>What is stored is the {@code rows} (one for each method of a run), the {@code units} they come from, the {@code closedWorld} classes and the
 * {@code failures}; the histogram, the near-miss list, the hazard counts and the summary are computed from them ({@link #summary()} and the
 * methods next to it), so a report cannot say one thing in its rows and another in its histogram. {@link #read} checks that the file does not.
 */
public final class ScanReport {
    /** The schema string of the document. */
    public static final String SCHEMA = "achates-scan/0.2";

    /** {@code mode}: every method of every class of every unit is an entry. */
    public static final String ALL = "all";

    /** {@code mode}: the entries are the methods the user named. */
    public static final String ENTRIES = "entries";

    /** A verdict of a row: the manifest's {@code status} ({@code docs/ownership.md} section 8). */
    public static final String ACCEPTED = "ACCEPTED";

    public static final String REJECTED = "REJECTED";

    /**
     * One unit of the scan: a set of classes that were lifted against one search path, by one compiler. A directory with class files directly under
     * it is one unit with every other such element and jar; a build directory of {@code achates fixtures build} has a unit for each fixture.
     */
    public record Unit(String name, String compiler, int classes) {}

    /** A reason of a refusal ({@code docs/ir-spec.md} section 7); {@code at} is a bytecode offset, {@code line} a source line. */
    public record Reason(String code, Optional<String> detail, Optional<Integer> at, Optional<Integer> line) {}

    /**
     * One method of a run. {@code entry} is false for a method that is only in the closure of an entry ({@code docs/ir-spec.md} 7.1) and is not
     * a method of a scanned class. {@code hazards} are the manifest's, so only an accepted method has any.
     */
    public record Row(String unit, String id, boolean entry, String verdict, List<Reason> reasons, List<String> hazards) {
        public Row {
            reasons = List.copyOf(reasons);
            hazards = List.copyOf(hazards);
        }
    }

    /** An in-unit cross-check finding: target/overrider are class names for a leaf, method ids for CHA. */
    public record ClosedWorld(String unit, String target, String overrider) {}

    /** For one accepted entry listing closed_world, what classes loaded from outside the unit must not extend or override. */
    public record Outside(String unit, String id, List<String> leafClasses, List<String> chaTargets) {
        public Outside {
            leafClasses = leafClasses.stream().distinct().sorted(ScanReport::compareUtf8).toList();
            chaTargets = chaTargets.stream().distinct().sorted(ScanReport::compareUtf8).toList();
        }
    }

    /** A class (or {@code ""}, a unit) that the scan could not analyse, and why. It is a failure of the tool or of the class file, never a verdict. */
    public record Failure(String unit, String subject, String message) {}

    /** The counts of {@link #summary()}; the methods counted are the entries. */
    public record Summary(int methods, int accepted, int rejected, int nearMisses, int closureMethods, int failures) {}

    /** How often a reason's detail is met: in how many entry methods, and in how many reasons. */
    public record DetailCount(String detail, int methods, int occurrences) {}

    /** How often a reason code is met by the entries, with the details it comes with. */
    public record CodeCount(String code, int methods, int occurrences, List<DetailCount> details) {}

    /** How many accepted entry methods carry a hazard flag. */
    public record HazardCount(String flag, int methods) {}

    /**
     * A rejected entry whose reasons are all one issue: they have one code and one detail. Fixing that one construct is all the checker asks for.
     *
     * @param lines the source lines of its reasons, ascending, each once
     */
    public record NearMiss(String unit, String id, String code, Optional<String> detail, List<Integer> lines) {}

    private final String mode;
    private final List<String> classpath;
    private final List<String> entries;
    private final List<Unit> units;
    private final List<Row> rows;
    private final List<ClosedWorld> closedWorld;
    private final List<Outside> outside;
    private final List<Failure> failures;

    public ScanReport(String mode, List<String> classpath, List<String> entries, List<Unit> units, List<Row> rows, List<ClosedWorld> closedWorld, List<Failure> failures) {
        this(mode, classpath, entries, units, rows, List.of(), closedWorld, failures);
    }

    public ScanReport(String mode, List<String> classpath, List<String> entries, List<Unit> units, List<Row> rows, List<Outside> outside,
            List<ClosedWorld> closedWorld, List<Failure> failures) {
        if (!mode.equals(ALL) && !mode.equals(ENTRIES)) {
            throw new IllegalArgumentException("mode is " + ALL + " or " + ENTRIES + ", not " + mode);
        }
        this.mode = mode;
        this.classpath = List.copyOf(classpath);
        this.entries = List.copyOf(entries);
        this.units = units.stream().sorted(Comparator.comparing(Unit::name, ScanReport::compareUtf8)).toList();
        this.rows = rows.stream().sorted(Comparator.comparing(Row::unit, ScanReport::compareUtf8).thenComparing(Row::id, ScanReport::compareUtf8)).toList();
        this.outside = outside.stream().distinct().sorted(Comparator.comparing(Outside::unit, ScanReport::compareUtf8)
                .thenComparing(Outside::id, ScanReport::compareUtf8)).toList();
        this.closedWorld =
                closedWorld.stream()
                        .distinct()
                        .sorted(Comparator.comparing(ClosedWorld::unit, ScanReport::compareUtf8).thenComparing(ClosedWorld::target, ScanReport::compareUtf8)
                                .thenComparing(ClosedWorld::overrider, ScanReport::compareUtf8))
                        .toList();
        this.failures =
                failures.stream()
                        .sorted(Comparator.comparing(Failure::unit, ScanReport::compareUtf8).thenComparing(Failure::subject, ScanReport::compareUtf8)
                                .thenComparing(Failure::message, ScanReport::compareUtf8))
                        .toList();
    }

    public String mode() {
        return mode;
    }

    /** The class path as the user gave it. */
    public List<String> classpath() {
        return classpath;
    }

    /** The entries the user named; empty for {@link #ALL}. */
    public List<String> entries() {
        return entries;
    }

    public List<Unit> units() {
        return units;
    }

    /** Every method of every run, by unit and id. */
    public List<Row> rows() {
        return rows;
    }

    public List<ClosedWorld> closedWorld() {
        return closedWorld;
    }

    public List<Outside> outside() {
        return outside;
    }

    public List<Failure> failures() {
        return failures;
    }

    // ---- what is computed --------------------------------------------------------------------------------------------

    private List<Row> entryRows() {
        return rows.stream().filter(Row::entry).toList();
    }

    public Summary summary() {
        List<Row> es = entryRows();
        int accepted = (int) es.stream().filter(r -> r.verdict().equals(ACCEPTED)).count();
        return new Summary(es.size(), accepted, es.size() - accepted, nearMisses().size(), rows.size() - es.size(), failures.size());
    }

    /** The reason codes of the entries, most frequent first (by methods, then occurrences, then code). */
    public List<CodeCount> reasons() {
        Map<String, int[]> byCode = new TreeMap<>(ScanReport::compareUtf8);
        Map<String, Map<String, int[]>> byDetail = new TreeMap<>(ScanReport::compareUtf8);
        for (Row r : entryRows()) {
            Set<String> codes = new HashSet<>();
            Set<String> pairs = new HashSet<>();
            for (Reason x : r.reasons()) {
                int[] c = byCode.computeIfAbsent(x.code(), k -> new int[2]);
                c[1]++;
                if (codes.add(x.code())) {
                    c[0]++;
                }
                if (x.detail().isPresent()) {
                    int[] d = byDetail.computeIfAbsent(x.code(), k -> new TreeMap<>(ScanReport::compareUtf8)).computeIfAbsent(x.detail().get(), k -> new int[2]);
                    d[1]++;
                    if (pairs.add(x.code() + "\u0000" + x.detail().get())) {
                        d[0]++;
                    }
                }
            }
        }
        List<CodeCount> out = new ArrayList<>();
        for (Map.Entry<String, int[]> e : byCode.entrySet()) {
            List<DetailCount> details = new ArrayList<>();
            byDetail.getOrDefault(e.getKey(), Map.of()).forEach((d, n) -> details.add(new DetailCount(d, n[0], n[1])));
            details.sort(Comparator.comparingInt(DetailCount::methods).reversed().thenComparing(Comparator.comparingInt(DetailCount::occurrences).reversed())
                    .thenComparing(DetailCount::detail, ScanReport::compareUtf8));
            out.add(new CodeCount(e.getKey(), e.getValue()[0], e.getValue()[1], details));
        }
        out.sort(Comparator.comparingInt(CodeCount::methods).reversed().thenComparing(Comparator.comparingInt(CodeCount::occurrences).reversed())
                .thenComparing(CodeCount::code, ScanReport::compareUtf8));
        return out;
    }

    /** The hazard flags of the accepted entries, most frequent first (then by name). */
    public List<HazardCount> hazards() {
        Map<String, Integer> n = new TreeMap<>(ScanReport::compareUtf8);
        for (Row r : entryRows()) {
            for (String h : new LinkedHashSet<>(r.hazards())) {
                n.merge(h, 1, Integer::sum);
            }
        }
        List<HazardCount> out = new ArrayList<>();
        n.forEach((h, c) -> out.add(new HazardCount(h, c)));
        out.sort(Comparator.comparingInt(HazardCount::methods).reversed().thenComparing(HazardCount::flag, ScanReport::compareUtf8));
        return out;
    }

    /** The rejected entries whose reasons are one issue, by unit and id. */
    public List<NearMiss> nearMisses() {
        List<NearMiss> out = new ArrayList<>();
        for (Row r : entryRows()) {
            if (!r.verdict().equals(REJECTED) || r.reasons().isEmpty()) {
                continue;
            }
            Reason first = r.reasons().get(0);
            boolean one = r.reasons().stream().allMatch(x -> x.code().equals(first.code()) && x.detail().equals(first.detail()));
            if (one) {
                TreeSet<Integer> lines = new TreeSet<>();
                r.reasons().forEach(x -> x.line().ifPresent(lines::add));
                out.add(new NearMiss(r.unit(), r.id(), first.code(), first.detail(), List.copyOf(lines)));
            }
        }
        return out;
    }

    /** UTF-8 byte order, the order of method ids ({@code docs/ir-spec.md} 2.1). */
    public static int compareUtf8(String a, String b) {
        return java.util.Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));
    }

    // ---- JSON --------------------------------------------------------------------------------------------------------

    /**
     * The document of {@code docs/scan.md}: UTF-8, {@code \n} line ends and one after the closing brace; the members in a fixed order; each member on
     * its own line, an array of rows with one row to a line. A string is escaped as {@code docs/ir-spec.md} section 9 says: {@code "} and {@code \}
     * and the controls below U+0020 only.
     */
    public byte[] toJson() {
        StringBuilder b = new StringBuilder();
        Summary s = summary();
        b.append("{\n");
        b.append("  \"schema\": ").append(str(SCHEMA)).append(",\n");
        b.append("  \"mode\": ").append(str(mode)).append(",\n");
        b.append("  \"classpath\": ").append(strings(classpath)).append(",\n");
        b.append("  \"entries\": ").append(strings(entries)).append(",\n");
        lines(b, "units", units.stream().map(u -> "{\"name\":" + str(u.name()) + ",\"compiler\":" + str(u.compiler()) + ",\"classes\":" + u.classes() + "}").toList(), true);
        b.append("  \"summary\": {\"methods\":").append(s.methods()).append(",\"accepted\":").append(s.accepted()).append(",\"rejected\":").append(s.rejected())
                .append(",\"near_misses\":").append(s.nearMisses()).append(",\"closure_methods\":").append(s.closureMethods()).append(",\"failures\":").append(s.failures())
                .append("},\n");
        lines(b, "reasons", reasons().stream().map(c -> "{\"code\":" + str(c.code()) + ",\"methods\":" + c.methods() + ",\"occurrences\":" + c.occurrences()
                + ",\"details\":[" + String.join(",", c.details().stream().map(d -> "{\"detail\":" + str(d.detail()) + ",\"methods\":" + d.methods() + ",\"occurrences\":" + d.occurrences() + "}").toList()) + "]}").toList(), true);
        lines(b, "hazards", hazards().stream().map(h -> "{\"flag\":" + str(h.flag()) + ",\"methods\":" + h.methods() + "}").toList(), true);
        lines(b, "near_misses", nearMisses().stream().map(n -> "{\"unit\":" + str(n.unit()) + ",\"id\":" + str(n.id()) + ",\"code\":" + str(n.code())
                + n.detail().map(d -> ",\"detail\":" + str(d)).orElse("") + ",\"lines\":" + n.lines() .toString().replace(" ", "") + "}").toList(), true);
        b.append("  \"closed_world\": {\n");
        lines(b, "outside", outside.stream().map(c -> "{\"unit\":" + str(c.unit()) + ",\"id\":" + str(c.id())
                + ",\"leaf_classes\":" + strings(c.leafClasses()) + ",\"cha_targets\":" + strings(c.chaTargets()) + "}").toList(), true);
        lines(b, "cross_check", closedWorld.stream().map(c -> "{\"unit\":" + str(c.unit()) + ",\"target\":" + str(c.target()) + ",\"overrider\":" + str(c.overrider()) + "}").toList(), false);
        b.append("  },\n");
        lines(b, "failures", failures.stream().map(f -> "{\"unit\":" + str(f.unit()) + ",\"subject\":" + str(f.subject()) + ",\"message\":" + str(f.message()) + "}").toList(), true);
        lines(b, "methods", rows.stream().map(ScanReport::rowJson).toList(), false);
        b.append("}\n");
        return b.toString().getBytes(StandardCharsets.UTF_8);
    }

    private static String rowJson(Row r) {
        StringBuilder b = new StringBuilder();
        b.append("{\"unit\":").append(str(r.unit())).append(",\"id\":").append(str(r.id())).append(",\"entry\":").append(r.entry()).append(",\"verdict\":").append(str(r.verdict()));
        b.append(",\"reasons\":[");
        for (int i = 0; i < r.reasons().size(); i++) {
            Reason x = r.reasons().get(i);
            b.append(i == 0 ? "" : ",").append("{\"code\":").append(str(x.code()));
            x.detail().ifPresent(d -> b.append(",\"detail\":").append(str(d)));
            x.at().ifPresent(a -> b.append(",\"at\":").append(a));
            x.line().ifPresent(l -> b.append(",\"line\":").append(l));
            b.append("}");
        }
        return b.append("],\"hazards\":").append(strings(r.hazards())).append("}").toString();
    }

    private static void lines(StringBuilder b, String name, List<String> elements, boolean comma) {
        b.append("  \"").append(name).append("\": ");
        if (elements.isEmpty()) {
            b.append("[]");
        } else {
            b.append("[\n");
            for (int i = 0; i < elements.size(); i++) {
                b.append("    ").append(elements.get(i)).append(i + 1 < elements.size() ? ",\n" : "\n");
            }
            b.append("  ]");
        }
        b.append(comma ? ",\n" : "\n");
    }

    private static String strings(List<String> xs) {
        return "[" + String.join(",", xs.stream().map(ScanReport::str).toList()) + "]";
    }

    private static String str(String s) {
        StringBuilder b = new StringBuilder("\"");
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '"' -> b.append("\\\"");
                case '\\' -> b.append("\\\\");
                case '\n' -> b.append("\\n");
                case '\r' -> b.append("\\r");
                case '\t' -> b.append("\\t");
                case '\b' -> b.append("\\b");
                case '\f' -> b.append("\\f");
                default -> {
                    if (c < 0x20) {
                        b.append(String.format("\\u%04x", (int) c));
                    } else {
                        b.append(c);
                    }
                }
            }
        }
        return b.append('"').toString();
    }

    // ---- reading -----------------------------------------------------------------------------------------------------

    /**
     * Reads a document. It is strict: the schema string is exact, every member is known and present (an optional one only where {@code docs/scan.md}
     * says), and what is computed from the rows (the summary, the histogram, the hazard counts, the near-misses) is what the file says, so a
     * report that was edited by hand does not read.
     *
     * @throws ScanException the bytes are not a report
     */
    public static ScanReport read(byte[] bytes) throws ScanException {
        JsonNode root;
        try (JsonParser p = MAPPER.getFactory().createParser(bytes)) {
            root = MAPPER.readTree(p);
        } catch (IOException e) {
            throw new ScanException("not JSON: " + e.getMessage());
        }
        if (root == null || !root.isObject()) {
            throw new ScanException("the document is not a JSON object");
        }
        members(root, "$", "schema", "mode", "classpath", "entries", "units", "summary", "reasons", "hazards", "near_misses", "closed_world", "failures", "methods");
        String schema = text(root, "$", "schema");
        if (!schema.equals(SCHEMA)) {
            throw new ScanException("schema is \"" + schema + "\"; this reader reads \"" + SCHEMA + "\"");
        }
        String mode = text(root, "$", "mode");
        if (!mode.equals(ALL) && !mode.equals(ENTRIES)) {
            throw new ScanException("$.mode: \"" + mode + "\" is neither \"" + ALL + "\" nor \"" + ENTRIES + "\"");
        }
        List<String> classpath = textArray(root, "$", "classpath");
        List<String> entries = textArray(root, "$", "entries");
        List<Unit> units = new ArrayList<>();
        Set<String> unitNames = new HashSet<>();
        int i = 0;
        for (JsonNode u : array(root, "$", "units")) {
            String at = "$.units[" + i++ + "]";
            members(u, at, "name", "compiler", "classes");
            Unit unit = new Unit(text(u, at, "name"), text(u, at, "compiler"), integer(u, at, "classes"));
            if (!unitNames.add(unit.name())) {
                throw new ScanException(at + ": the unit " + unit.name() + " is listed twice");
            }
            units.add(unit);
        }
        List<Row> rows = new ArrayList<>();
        i = 0;
        for (JsonNode m : array(root, "$", "methods")) {
            String at = "$.methods[" + i++ + "]";
            members(m, at, "unit", "id", "entry", "verdict", "reasons", "hazards");
            String verdict = text(m, at, "verdict");
            if (!verdict.equals(ACCEPTED) && !verdict.equals(REJECTED)) {
                throw new ScanException(at + ".verdict: \"" + verdict + "\" is neither ACCEPTED nor REJECTED");
            }
            List<Reason> reasons = new ArrayList<>();
            int j = 0;
            for (JsonNode x : array(m, at, "reasons")) {
                String rat = at + ".reasons[" + j++ + "]";
                members(x, rat, "code", "detail?", "at?", "line?");
                reasons.add(new Reason(text(x, rat, "code"), x.has("detail") ? Optional.of(text(x, rat, "detail")) : Optional.empty(),
                        x.has("at") ? Optional.of(integer(x, rat, "at")) : Optional.empty(), x.has("line") ? Optional.of(integer(x, rat, "line")) : Optional.empty()));
            }
            List<String> hazards = textArray(m, at, "hazards");
            if (verdict.equals(ACCEPTED) && !reasons.isEmpty()) {
                throw new ScanException(at + ": an ACCEPTED method has reasons");
            }
            if (verdict.equals(REJECTED) && (reasons.isEmpty() || !hazards.isEmpty())) {
                throw new ScanException(at + ": a REJECTED method has at least one reason and no hazard flags");
            }
            Row row = new Row(text(m, at, "unit"), text(m, at, "id"), bool(m, at, "entry"), verdict, reasons, hazards);
            if (!unitNames.contains(row.unit())) {
                throw new ScanException(at + ".unit: \"" + row.unit() + "\" is not in units");
            }
            rows.add(row);
        }
        List<ClosedWorld> closedWorld = new ArrayList<>();
        JsonNode cw = root.get("closed_world");
        members(cw, "$.closed_world", "outside", "cross_check");
        List<Outside> outside = new ArrayList<>();
        Set<String> outsideEntries = new HashSet<>();
        i = 0;
        for (JsonNode c : array(cw, "$.closed_world", "outside")) {
            String at = "$.closed_world.outside[" + i++ + "]";
            members(c, at, "unit", "id", "leaf_classes", "cha_targets");
            Outside o = new Outside(text(c, at, "unit"), text(c, at, "id"), textArray(c, at, "leaf_classes"), textArray(c, at, "cha_targets"));
            if (rows.stream().noneMatch(r -> r.unit().equals(o.unit()) && r.id().equals(o.id()) && r.entry() && r.verdict().equals(ACCEPTED))) {
                throw new ScanException(at + ": outside constraints require an accepted entry");
            }
            if (!outsideEntries.add(o.unit() + "\u0000" + o.id()) || (o.leafClasses().isEmpty() && o.chaTargets().isEmpty())) {
                throw new ScanException(at + ": duplicate or empty outside constraints");
            }
            outside.add(o);
        }
        i = 0;
        for (JsonNode c : array(cw, "$.closed_world", "cross_check")) {
            String at = "$.closed_world.cross_check[" + i++ + "]";
            members(c, at, "unit", "target", "overrider");
            ClosedWorld finding = new ClosedWorld(text(c, at, "unit"), text(c, at, "target"), text(c, at, "overrider"));
            if (!unitNames.contains(finding.unit())) {
                throw new ScanException(at + ": unit is not in units");
            }
            closedWorld.add(finding);
        }
        List<Failure> failures = new ArrayList<>();
        i = 0;
        for (JsonNode f : array(root, "$", "failures")) {
            String at = "$.failures[" + i++ + "]";
            members(f, at, "unit", "subject", "message");
            failures.add(new Failure(text(f, at, "unit"), text(f, at, "subject"), text(f, at, "message")));
        }
        ScanReport report = new ScanReport(mode, classpath, entries, units, rows, outside, closedWorld, failures);
        try {
            if (!MAPPER.readTree(report.toJson()).equals(root)) {
                throw new ScanException("the members computed from the methods (summary, reasons, hazards, near_misses) or the order of a list are not what the file says");
            }
        } catch (IOException e) {
            throw new IllegalStateException(e);
        }
        return report;
    }

    private static final ObjectMapper MAPPER = new ObjectMapper();

    /** The members of {@code o} are exactly {@code names}; a name that ends in {@code ?} is optional. */
    private static void members(JsonNode o, String at, String... names) throws ScanException {
        if (!o.isObject()) {
            throw new ScanException(at + ": expected an object");
        }
        Set<String> known = new HashSet<>();
        for (String n : names) {
            boolean optional = n.endsWith("?");
            String name = optional ? n.substring(0, n.length() - 1) : n;
            known.add(name);
            if (!optional && !o.has(name)) {
                throw new ScanException(at + ": member \"" + name + "\" is missing");
            }
        }
        for (Iterator<String> it = o.fieldNames(); it.hasNext(); ) {
            String f = it.next();
            if (!known.contains(f)) {
                throw new ScanException(at + ": unknown member \"" + f + "\"");
            }
        }
    }

    private static String text(JsonNode o, String at, String name) throws ScanException {
        JsonNode v = o.get(name);
        if (v == null || !v.isTextual()) {
            throw new ScanException(at + "." + name + ": expected a string");
        }
        return v.asText();
    }

    private static int integer(JsonNode o, String at, String name) throws ScanException {
        JsonNode v = o.get(name);
        if (v == null || !v.isInt() || v.intValue() < 0) {
            throw new ScanException(at + "." + name + ": expected a non-negative integer");
        }
        return v.intValue();
    }

    private static boolean bool(JsonNode o, String at, String name) throws ScanException {
        JsonNode v = o.get(name);
        if (v == null || !v.isBoolean()) {
            throw new ScanException(at + "." + name + ": expected true or false");
        }
        return v.booleanValue();
    }

    private static JsonNode array(JsonNode o, String at, String name) throws ScanException {
        JsonNode v = o.get(name);
        if (v == null || !v.isArray()) {
            throw new ScanException(at + "." + name + ": expected an array");
        }
        return v;
    }

    private static List<String> textArray(JsonNode o, String at, String name) throws ScanException {
        List<String> out = new ArrayList<>();
        int i = 0;
        for (JsonNode v : array(o, at, name)) {
            if (!v.isTextual()) {
                throw new ScanException(at + "." + name + "[" + i + "]: expected a string");
            }
            out.add(v.asText());
            i++;
        }
        return out;
    }

    // ---- Markdown ----------------------------------------------------------------------------------------------------

    /** The details listed under a reason code in the Markdown: the most frequent; the JSON has all of them. */
    static final int MARKDOWN_DETAILS = 20;

    /** The report for a person: the sections of {@code docs/scan.md}, in that order. */
    public String toMarkdown() {
        StringBuilder b = new StringBuilder();
        Summary s = summary();
        b.append("# Achates scan report\n\n");
        b.append("- schema: `").append(SCHEMA).append("`\n");
        b.append("- class path: ").append(classpath.isEmpty() ? "none" : String.join(" ", classpath.stream().map(ScanReport::code).toList())).append("\n");
        b.append("- mode: ").append(mode.equals(ALL) ? "every method of every class (`--all`)" : "the entries " + String.join(", ", entries.stream().map(ScanReport::code).toList())).append("\n");
        b.append("- units: ").append(units.size()).append(", classes: ").append(units.stream().mapToInt(Unit::classes).sum()).append("\n\n");

        b.append("## Summary\n\n");
        b.append("| methods | accepted | rejected | near-misses | closure methods | failures |\n|---:|---:|---:|---:|---:|---:|\n");
        b.append("| ").append(s.methods()).append(" | ").append(s.accepted()).append(" | ").append(s.rejected()).append(" | ").append(s.nearMisses()).append(" | ")
                .append(s.closureMethods()).append(" | ").append(s.failures()).append(" |\n\n");
        b.append("Closure methods are methods that an entry calls and that are not entries: they are listed under Methods, and counted in no other section.\n\n");

        b.append("## Reason codes\n\n");
        List<CodeCount> reasons = reasons();
        if (reasons.isEmpty()) {
            b.append("No entry is rejected.\n\n");
        } else {
            b.append("| code | methods | reasons |\n|---|---:|---:|\n");
            for (CodeCount c : reasons) {
                b.append("| `").append(cell(c.code())).append("` | ").append(c.methods()).append(" | ").append(c.occurrences()).append(" |\n");
                for (DetailCount d : c.details().subList(0, Math.min(MARKDOWN_DETAILS, c.details().size()))) {
                    b.append("| &nbsp;&nbsp;`").append(cell(d.detail())).append("` | ").append(d.methods()).append(" | ").append(d.occurrences()).append(" |\n");
                }
                if (c.details().size() > MARKDOWN_DETAILS) {
                    b.append("| &nbsp;&nbsp;... ").append(c.details().size() - MARKDOWN_DETAILS).append(" more detail(s), in the JSON | | |\n");
                }
            }
            b.append("\n");
        }

        b.append("## Near-misses\n\n");
        List<NearMiss> near = nearMisses();
        if (near.isEmpty()) {
            b.append("None. A near-miss is a rejected entry whose reasons are one code with one detail (`docs/scan.md`).\n\n");
        } else {
            b.append("A near-miss is a rejected entry whose reasons are one code with one detail: the checker asks for one change. Grouped by the reason, the largest group first.\n\n");
            Map<String, List<NearMiss>> byReason = new TreeMap<>(ScanReport::compareUtf8);
            for (NearMiss n : near) {
                byReason.computeIfAbsent(n.code() + n.detail().map(d -> ":" + d).orElse(""), k -> new ArrayList<>()).add(n);
            }
            List<Map.Entry<String, List<NearMiss>>> groups = new ArrayList<>(byReason.entrySet());
            groups.sort(Comparator.comparingInt((Map.Entry<String, List<NearMiss>> g) -> g.getValue().size()).reversed());   // stable: ties stay in the order of the reason
            for (Map.Entry<String, List<NearMiss>> g : groups) {
                b.append("### `").append(cell(g.getKey())).append("` (").append(g.getValue().size()).append(")\n\n");
                b.append("| unit | method | source lines |\n|---|---|---|\n");
                for (NearMiss n : g.getValue()) {
                    b.append("| `").append(cell(n.unit())).append("` | `").append(cell(n.id())).append("` | ").append(n.lines().isEmpty() ? "-" : String.join(", ", n.lines().stream().map(String::valueOf).toList())).append(" |\n");
                }
                b.append("\n");
            }
        }

        b.append("## Hazard flags\n\n");
        List<HazardCount> hazards = hazards();
        if (hazards.isEmpty()) {
            b.append("No accepted entry carries a flag.\n\n");
        } else {
            b.append("Operations that tend to be modeled wrongly, counted over the accepted entries (`docs/ownership.md` section 8):\n\n| flag | methods |\n|---|---:|\n");
            hazards.forEach(h -> b.append("| `").append(cell(h.flag())).append("` | ").append(h.methods()).append(" |\n"));
            b.append("\n");
        }

        b.append("## closed_world\n\n");
        b.append("### Outside constraints\n\n");
        b.append("Objects met by these activations must satisfy the leaf-class and CHA conditions of `closed_world` (`docs/promise/assumptions.md` section 1). An outside subclass or override matters when the activation meets its object.\n\n");
        if (outside.isEmpty()) {
            b.append("No accepted entry lists `closed_world`.\n\n");
        } else {
            b.append("| unit | entry | leaf classes (no outside subclass) | CHA targets (no outside override) |\n|---|---|---|---|\n");
            outside.forEach(c -> b.append("| `").append(cell(c.unit())).append("` | `").append(cell(c.id())).append("` | ")
                    .append(c.leafClasses().isEmpty() ? "-" : "`" + cell(String.join(", ", c.leafClasses())) + "`").append(" | ")
                    .append(c.chaTargets().isEmpty() ? "-" : "`" + cell(String.join(", ", c.chaTargets())) + "`").append(" |\n"));
            b.append("\n");
        }
        b.append("### Class-file cross-check\n\n");
        if (closedWorld.isEmpty()) {
            b.append("No in-unit subclass of a reported leaf class or override of a CHA target was found.\n\n");
        } else {
            b.append("These in-unit classes contradict the lifter's leaf or CHA facts. Record them under Findings in `STATUS.md`; they are findings against the lifter, not scan verdicts. Class names denote leaf extensions; method ids denote overrides.\n\n");
            b.append("| unit | target | overrider |\n|---|---|---|\n");
            closedWorld.forEach(c -> b.append("| `").append(cell(c.unit())).append("` | `").append(cell(c.target())).append("` | `").append(cell(c.overrider())).append("` |\n"));
            b.append("\n");
        }

        b.append("## Failures\n\n");
        if (failures.isEmpty()) {
            b.append("None.\n\n");
        } else {
            b.append("The scan could not analyse these; they have no verdict (a failure of the tool or of the class file, never a refusal):\n\n| unit | class | message |\n|---|---|---|\n");
            failures.forEach(f -> b.append("| `").append(cell(f.unit())).append("` | ").append(f.subject().isEmpty() ? "(the unit)" : "`" + cell(f.subject()) + "`").append(" | ").append(cell(f.message())).append(" |\n"));
            b.append("\n");
        }

        b.append("## Units\n\n| unit | compiler | classes |\n|---|---|---:|\n");
        units.forEach(u -> b.append("| `").append(cell(u.name())).append("` | ").append(u.compiler()).append(" | ").append(u.classes()).append(" |\n"));
        b.append("\n");

        b.append("## Methods\n\n| unit | method | verdict | reasons (source line) | hazards |\n|---|---|---|---|---|\n");
        for (Row r : rows) {
            List<String> rs = new ArrayList<>();
            for (Reason x : r.reasons()) {
                rs.add("`" + cell(x.code() + x.detail().map(d -> ":" + d).orElse("")) + "`" + x.line().map(l -> " (" + l + ")").orElse(""));
            }
            b.append("| `").append(cell(r.unit())).append("` | `").append(cell(r.id())).append("`").append(r.entry() ? "" : " (closure)").append(" | ").append(r.verdict()).append(" | ")
                    .append(rs.isEmpty() ? "-" : String.join(", ", rs)).append(" | ").append(r.hazards().isEmpty() ? "-" : String.join(", ", r.hazards())).append(" |\n");
        }
        return b.toString();
    }

    private static String code(String s) {
        return "`" + cell(s) + "`";
    }

    /** A table cell: no pipe, no line end, no backtick (a backtick would end the code span). */
    private static String cell(String s) {
        return s.replace("|", "\\|").replace("`", "'").replace("\r", " ").replace("\n", " ");
    }
}
