package achates.cli;

import achates.scan.ScanReport;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/**
 * The report of {@code achates eval-corpus} ({@code docs/scan.md} section 8): per library and package, what the scan accepted and refused, the near-misses, the hazard
 * flags, the callee-closure sizes, the three counts, the differential's results with the case file of each mismatch or violation, and the times. Markdown for a
 * person, JSON ({@code achates-eval-corpus/0.1}) for the next task. The times are the only members that depend on the host, and they are in their own section and
 * member; everything else is a function of the class files, the code and the memo's contents.
 */
final class CorpusReport {
    private CorpusReport() {}

    static final String SCHEMA = "achates-eval-corpus/0.1";

    /** The differential's classes of result, in the order of the report. */
    static final List<String> KINDS = List.of("pass", "mismatch", "violation", "timeout", "failure");

    /** A result that is not a pass: {@code kind} is one of {@link #KINDS}; {@code casePath} is the pin file of the failing inputs, or empty. */
    record Problem(String method, String kind, String detail, String casePath) {}

    /** The totals of the differential over one set of methods. */
    record Totals(Map<String, Integer> kinds, long rows, int memoized, long jvmMillis, long modelMillis) {
        int count(String kind) {
            return kinds.getOrDefault(kind, 0);
        }

        int all() {
            return kinds.values().stream().mapToInt(Integer::intValue).sum();
        }
    }

    record PackageRow(String name, int methods, int accepted, int rejected, int nearMisses, Map<String, Integer> diff) {}

    record Times(long scanMillis, long countMillis, long extractMillis, long leanBuildMillis, long diffMillis) {}

    /** A failure of the pipeline for a method or a unit before the differential (a lift failure, a stop of a unit). */
    record Failure(String subject, String kind, String message) {}

    /** A per-method bound of {@code realworld/libs.toml} that the differential applied: the method's id and the bound as written. */
    record Bounded(String method, String bound) {}

    record Library(String name, String language, String jar, String sha256, List<String> classPath, int classes, ScanReport scan, List<PackageRow> packages,
            CorpusCounts.Census census, CorpusCounts.Refusals refusals, String intrinsicsFile, String scanFile, Map<String, Integer> closureBuckets,
            int closureMethods, int closureMax, double closureMean, boolean differential, Totals totals, List<Problem> problems, List<Failure> failures, Times times, int staticInitializers,
            List<Bounded> bounds) {
        int intrinsicSites() {
            return census.intrinsicSites();
        }
    }

    /** The package of a method id ({@code p.q.C$D#m(I)V} is {@code p.q}); the unnamed package is {@code (default)}. */
    static String packageOf(String id) {
        int hash = id.indexOf('#');
        String cls = hash < 0 ? id : id.substring(0, hash);
        int dot = cls.lastIndexOf('.');
        return dot < 0 ? "(default)" : cls.substring(0, dot);
    }

    /** The details of a reason code that the Markdown lists (most frequent first); the JSON and the scan report hold all of them. */
    static final int DETAIL_LIMIT = 100;

    static final List<String> BUCKETS = List.of("0", "1", "2-4", "5-9", "10-19", "20-49", "50+");

    static String bucket(int size) {
        return size == 0 ? "0" : size == 1 ? "1" : size <= 4 ? "2-4" : size <= 9 ? "5-9" : size <= 19 ? "10-19" : size <= 49 ? "20-49" : "50+";
    }

    // ---- Markdown ------------------------------------------------------------------------------------------------------------------

    static byte[] markdown(String profile, long seed, long timeoutMs, String libs, List<Library> libraries) {
        StringBuilder sb = new StringBuilder();
        sb.append("# achates eval-corpus\n\n");
        sb.append("Libraries: `").append(libs).append("`. Profile `").append(profile).append("`, seed ").append(seed).append(", per-call timeout ").append(timeoutMs)
                .append(" ms. The format is `docs/scan.md` section 8. Everything but the times is a function of the class files, the code and the memo; the times are in the last section.\n\n");
        sb.append("## Summary\n\n");
        sb.append("| Library | Methods | Accepted | Rejected | Rate | Near-misses | Scan failures | Differential: pass | mismatch | violation | timeout | failure |\n");
        sb.append("|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|\n");
        for (Library l : libraries) {
            ScanReport.Summary s = l.scan().summary();
            sb.append("| ").append(l.name()).append(" | ").append(s.methods()).append(" | ").append(s.accepted()).append(" | ").append(s.rejected()).append(" | ")
                    .append(percent(s.accepted(), s.methods())).append(" | ").append(s.nearMisses()).append(" | ").append(s.failures()).append(" | ");
            if (l.differential()) {
                for (String k : KINDS) {
                    sb.append(l.totals().count(k)).append(k.equals("failure") ? " |\n" : " | ");
                }
            } else {
                sb.append("not run | | | | |\n");
            }
        }
        sb.append("\n");
        for (Library l : libraries) {
            library(sb, l);
        }
        sb.append("## Times\n\nWall milliseconds of this run (a memoized result costs no differential time here; its stored JVM and model times are in the totals above).\n\n");
        sb.append("| Library | Scan | Counts | Units (lift, check, emit) | Lean builds | Differential |\n|---|---:|---:|---:|---:|---:|\n");
        for (Library l : libraries) {
            Times t = l.times();
            sb.append("| ").append(l.name()).append(" | ").append(t.scanMillis()).append(" | ").append(t.countMillis()).append(" | ").append(t.extractMillis()).append(" | ")
                    .append(t.leanBuildMillis()).append(" | ").append(t.diffMillis()).append(" |\n");
        }
        return sb.toString().getBytes(StandardCharsets.UTF_8);
    }

    private static void library(StringBuilder sb, Library l) {
        ScanReport scan = l.scan();
        ScanReport.Summary s = scan.summary();
        sb.append("## ").append(l.name()).append("\n\n");
        sb.append("`").append(l.jar()).append("` (SHA-256 `").append(l.sha256()).append("`), ").append(l.language()).append(", ").append(l.classes()).append(" classes. Class path: ")
                .append(String.join(" ", l.classPath().stream().map(p -> "`" + p + "`").toList())).append(". Scan report: `").append(l.scanFile()).append("`.\n\n");
        sb.append("**Scan.** ").append(s.methods()).append(" methods: ").append(s.accepted()).append(" accepted (").append(percent(s.accepted(), s.methods())).append("), ")
                .append(s.rejected()).append(" rejected, ").append(s.nearMisses()).append(" near-misses, ").append(s.failures()).append(" failures.\n\n");

        sb.append("### Packages\n\n| Package | Methods | Accepted | Rejected | Rate | Near-misses | pass | mismatch | violation | timeout | failure |\n|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|\n");
        for (PackageRow p : l.packages()) {
            sb.append("| `").append(p.name()).append("` | ").append(p.methods()).append(" | ").append(p.accepted()).append(" | ").append(p.rejected()).append(" | ")
                    .append(percent(p.accepted(), p.methods())).append(" | ").append(p.nearMisses());
            for (String k : KINDS) {
                sb.append(" | ").append(l.differential() ? String.valueOf(p.diff().getOrDefault(k, 0)) : "-");
            }
            sb.append(" |\n");
        }

        sb.append("\n### Reason codes\n\nMethods with the code, and reasons. `UNSUPPORTED_INSN` and `UNKNOWN_EXTERNAL` keep their details (the most frequent "+ DETAIL_LIMIT +" here; the JSON and the scan report hold all of them).\n\n");
        sb.append("| Code | Methods | Reasons |\n|---|---:|---:|\n");
        for (ScanReport.CodeCount c : scan.reasons()) {
            sb.append("| `").append(c.code()).append("` | ").append(c.methods()).append(" | ").append(c.occurrences()).append(" |\n");
        }
        for (ScanReport.CodeCount c : scan.reasons()) {
            if (c.code().equals("UNSUPPORTED_INSN") || c.code().equals("UNKNOWN_EXTERNAL")) {
                sb.append("\n`").append(c.code()).append("` by detail:\n\n| Detail | Methods | Reasons |\n|---|---:|---:|\n");
                for (ScanReport.DetailCount d : c.details().stream().limit(DETAIL_LIMIT).toList()) {
                    sb.append("| `").append(d.detail().replace("|", "\\|")).append("` | ").append(d.methods()).append(" | ").append(d.occurrences()).append(" |\n");
                }
                if (c.details().size() > DETAIL_LIMIT) {
                    sb.append("\n").append(c.details().size() - DETAIL_LIMIT).append(" more details, each in at most ").append(c.details().get(DETAIL_LIMIT).methods())
                            .append(" methods, are in the JSON and the scan report.\n");
                }
            }
        }

        sb.append("\n### Near-misses\n\nRejected methods whose reasons are one code and one detail, grouped by it (`docs/scan.md` section 3), largest first.\n\n");
        Map<String, Integer> groups = new TreeMap<>();
        for (ScanReport.NearMiss n : scan.nearMisses()) {
            groups.merge(n.code() + n.detail().map(d -> ":" + d).orElse(""), 1, Integer::sum);
        }
        if (groups.isEmpty()) {
            sb.append("None.\n");
        } else {
            sb.append("| Reason | Methods |\n|---|---:|\n");
            groups.entrySet().stream().sorted(Map.Entry.<String, Integer>comparingByValue().reversed().thenComparing(Map.Entry.comparingByKey()))
                    .forEach(e -> sb.append("| `").append(e.getKey().replace("|", "\\|")).append("` | ").append(e.getValue()).append(" |\n"));
        }

        sb.append("\n### Hazard flags\n\n");
        if (scan.hazards().isEmpty()) {
            sb.append("None on an accepted method.\n");
        } else {
            sb.append("| Flag | Accepted methods |\n|---|---:|\n");
            scan.hazards().forEach(h -> sb.append("| `").append(h.flag()).append("` | ").append(h.methods()).append(" |\n"));
        }

        sb.append("\n### Callee-closure sizes\n\nThe methods a differential unit holds for each accepted method it could build, itself not counted (").append(l.closureMethods())
                .append(" methods; largest ").append(l.closureMax()).append(", mean ").append(String.format(java.util.Locale.ROOT, "%.1f", l.closureMean())).append(").\n\n");
        sb.append("| Size | ");
        sb.append(String.join(" | ", BUCKETS)).append(" |\n|---|").append("---:|".repeat(BUCKETS.size())).append("\n| Methods | ");
        sb.append(String.join(" | ", BUCKETS.stream().map(b -> String.valueOf(l.closureBuckets().getOrDefault(b, 0))).toList())).append(" |\n");

        CorpusCounts.Census c = l.census();
        CorpusCounts.Refusals r = l.refusals();
        sb.append("\n### The three counts\n\n");
        sb.append("- **(a) `typeSwitch` sites:** ").append(c.typeSwitchSites()).append(" `invokedynamic` sites with bootstrap `java/lang/runtime/SwitchBootstraps.typeSwitch` in ").append(c.classes())
                .append(" classes. All bootstraps: ").append(c.bootstraps().isEmpty() ? "none" : String.join(", ", c.bootstraps().entrySet().stream().map(e -> "`" + e.getKey() + "` " + e.getValue()).toList())).append(".\n");
        sb.append("- **(b) `kotlin/jvm/internal/Intrinsics` call sites:** ").append(l.intrinsicSites()).append(" in all; per descriptor in `").append(l.intrinsicsFile()).append("`.\n");
        sb.append("- **(c) Refusals of reducible code:** ").append(r.deadCode()).append(" rejected methods whose one reason is an `UNSUPPORTED_INSN` at an instruction no path reaches (dead code")
                .append(r.deadMnemonics().isEmpty() ? "" : "; by mnemonic " + String.join(", ", r.deadMnemonics().entrySet().stream().map(e -> "`" + e.getKey() + "` " + e.getValue()).toList()))
                .append("); ").append(r.unitReasons()).append(" `UNSUPPORTED_INSN:getstatic` refusals at `kotlin/Unit.INSTANCE` in ").append(r.unitMethods()).append(" methods.\n");
        if (!c.unreadable().isEmpty() || !r.unreadable().isEmpty()) {
            sb.append("- Not counted: ").append(c.unreadable().size() + r.unreadable().size()).append(" class files or methods the readers could not analyse (the JSON lists them).\n");
        }

        sb.append("\n### Differential\n\n");
        if (!l.differential()) {
            sb.append("Not run (`--no-diff`).\n");
        } else {
            Totals t = l.totals();
            sb.append(t.all()).append(" accepted methods compared (").append(l.staticInitializers()).append(" accepted static initializers are not: a class runs one, with no input): ").append(t.count("pass")).append(" pass, ").append(t.count("mismatch")).append(" mismatch, ").append(t.count("violation"))
                    .append(" monitor violation, ").append(t.count("timeout")).append(" timeout, ").append(t.count("failure")).append(" failure; ").append(t.rows()).append(" rows, ")
                    .append(t.memoized()).append(" results memoized. JVM ").append(t.jvmMillis()).append(" ms, model ").append(t.modelMillis()).append(" ms (stored times included).\n\n");
            if (!l.bounds().isEmpty()) {
                sb.append("Bounds on the inputs of ").append(l.bounds().size()).append(" method(s), from the libs file (docs/fixture-format.md 9.2: not an assumption of the verdict; pinned inputs are not bounded):\n\n");
                for (Bounded b : l.bounds()) {
                    sb.append("- `").append(b.method()).append("`: `").append(b.bound()).append("`\n");
                }
                sb.append("\n");
            }
            if (l.problems().isEmpty() && l.failures().isEmpty()) {
                sb.append("Every method passed.\n");
            } else {
                if (!l.problems().isEmpty()) {
                    sb.append("| Result | Method | Detail | Case |\n|---|---|---|---|\n");
                    for (Problem p : l.problems()) {
                        sb.append("| ").append(p.kind()).append(" | `").append(p.method()).append("` | ").append(p.detail().replace("|", "\\|")).append(" | ")
                                .append(p.casePath().isEmpty() ? "" : "`" + p.casePath() + "`").append(" |\n");
                    }
                    sb.append("\nA case file is the failing input rows in the pin format of `corpora/regression/` (`achates.diff.Pins`), as the differential found them: not reduced. A mismatch or violation is classified, reduced and pinned by M7-T3.\n");
                }
                if (!l.failures().isEmpty()) {
                    sb.append("\nBefore the differential, ").append(l.failures().size()).append(" methods or units failed:\n\n| Subject | Kind | Message |\n|---|---|---|\n");
                    for (Failure f : l.failures()) {
                        sb.append("| `").append(f.subject()).append("` | ").append(f.kind()).append(" | ").append(f.message().replace("|", "\\|")).append(" |\n");
                    }
                }
            }
        }
        sb.append("\n");
    }

    private static String percent(int part, int whole) {
        return whole == 0 ? "-" : String.format(java.util.Locale.ROOT, "%.1f%%", 100.0 * part / whole);
    }

    // ---- JSON ----------------------------------------------------------------------------------------------------------------------

    static byte[] json(String profile, long seed, long timeoutMs, String libs, List<Library> libraries) {
        Map<String, Object> top = new LinkedHashMap<>();
        top.put("schema", SCHEMA);
        top.put("libs", libs);
        top.put("profile", profile);
        top.put("seed", seed);
        top.put("timeout_ms", timeoutMs);
        List<Object> libs2 = new ArrayList<>();
        for (Library l : libraries) {
            Map<String, Object> m = new LinkedHashMap<>();
            ScanReport.Summary s = l.scan().summary();
            m.put("name", l.name());
            m.put("language", l.language());
            m.put("jar", l.jar());
            m.put("sha256", l.sha256());
            m.put("class_path", l.classPath());
            m.put("classes", l.classes());
            m.put("scan_report", l.scanFile());
            m.put("scan", map("methods", s.methods(), "accepted", s.accepted(), "rejected", s.rejected(), "near_misses", s.nearMisses(), "closure_methods", s.closureMethods(),
                    "failures", s.failures()));
            List<Object> pk = new ArrayList<>();
            for (PackageRow p : l.packages()) {
                pk.add(map("package", p.name(), "methods", p.methods(), "accepted", p.accepted(), "rejected", p.rejected(), "near_misses", p.nearMisses(), "differential", p.diff()));
            }
            m.put("packages", pk);
            List<Object> reasons = new ArrayList<>();
            for (ScanReport.CodeCount c : l.scan().reasons()) {
                List<Object> details = new ArrayList<>();
                for (ScanReport.DetailCount d : c.details()) {
                    details.add(map("detail", d.detail(), "methods", d.methods(), "occurrences", d.occurrences()));
                }
                reasons.add(map("code", c.code(), "methods", c.methods(), "occurrences", c.occurrences(), "details", details));
            }
            m.put("reasons", reasons);
            Map<String, Integer> groups = new TreeMap<>();
            for (ScanReport.NearMiss n : l.scan().nearMisses()) {
                groups.merge(n.code() + n.detail().map(d -> ":" + d).orElse(""), 1, Integer::sum);
            }
            m.put("near_misses", groups);
            Map<String, Object> hazards = new LinkedHashMap<>();
            l.scan().hazards().forEach(h -> hazards.put(h.flag(), h.methods()));
            m.put("hazards", hazards);
            m.put("closure", map("methods", l.closureMethods(), "max", l.closureMax(), "sum", Math.round(l.closureMean() * l.closureMethods()), "buckets", l.closureBuckets()));
            CorpusCounts.Census c = l.census();
            CorpusCounts.Refusals r = l.refusals();
            m.put("counts", map("type_switch_sites", c.typeSwitchSites(), "bootstraps", c.bootstraps(), "intrinsic_sites", c.intrinsicSites(), "intrinsics_file", l.intrinsicsFile(),
                    "dead_code_methods", r.deadCode(), "dead_code_mnemonics", r.deadMnemonics(), "unit_getstatic_reasons", r.unitReasons(), "unit_getstatic_methods", r.unitMethods(),
                    "not_counted", concat(c.unreadable(), r.unreadable())));
            if (l.differential()) {
                Totals t = l.totals();
                List<Object> problems = new ArrayList<>();
                for (Problem p : l.problems()) {
                    problems.add(map("method", p.method(), "result", p.kind(), "detail", p.detail(), "case", p.casePath()));
                }
                List<Object> failures = new ArrayList<>();
                for (Failure f : l.failures()) {
                    failures.add(map("subject", f.subject(), "kind", f.kind(), "message", f.message()));
                }
                List<Object> bounds = new ArrayList<>();
                for (Bounded b : l.bounds()) {
                    bounds.add(map("method", b.method(), "bound", b.bound()));
                }
                Map<String, Object> kinds = new LinkedHashMap<>();
                for (String k : KINDS) {
                    kinds.put(k, t.count(k));
                }
                m.put("differential", map("results", kinds, "static_initializers_not_compared", l.staticInitializers(), "rows", t.rows(), "memoized", t.memoized(), "jvm_ms", t.jvmMillis(), "model_ms", t.modelMillis(), "problems", problems,
                        "failures_before_diff", failures, "bounds", bounds));
            }
            Times t = l.times();
            m.put("times_ms", map("scan", t.scanMillis(), "counts", t.countMillis(), "units", t.extractMillis(), "lean_builds", t.leanBuildMillis(), "differential", t.diffMillis()));
            libs2.add(m);
        }
        top.put("libraries", libs2);
        StringBuilder sb = new StringBuilder();
        write(sb, top, 0);
        sb.append('\n');
        return sb.toString().getBytes(StandardCharsets.UTF_8);
    }

    private static List<String> concat(List<String> a, List<String> b) {
        List<String> out = new ArrayList<>(a);
        out.addAll(b);
        return out;
    }

    private static Map<String, Object> map(Object... kv) {
        Map<String, Object> m = new LinkedHashMap<>();
        for (int i = 0; i < kv.length; i += 2) {
            m.put((String) kv[i], kv[i + 1]);
        }
        return m;
    }

    private static void write(StringBuilder sb, Object v, int depth) {
        String pad = "  ".repeat(depth + 1);
        if (v instanceof Map<?, ?> m) {
            if (m.isEmpty()) {
                sb.append("{}");
                return;
            }
            sb.append("{\n");
            int i = 0;
            for (Map.Entry<?, ?> e : m.entrySet()) {
                sb.append(pad);
                string(sb, String.valueOf(e.getKey()));
                sb.append(": ");
                write(sb, e.getValue(), depth + 1);
                sb.append(++i < m.size() ? ",\n" : "\n");
            }
            sb.append("  ".repeat(depth)).append('}');
        } else if (v instanceof List<?> l) {
            if (l.isEmpty()) {
                sb.append("[]");
                return;
            }
            sb.append("[\n");
            for (int i = 0; i < l.size(); i++) {
                sb.append(pad);
                write(sb, l.get(i), depth + 1);
                sb.append(i + 1 < l.size() ? ",\n" : "\n");
            }
            sb.append("  ".repeat(depth)).append(']');
        } else if (v instanceof String s) {
            string(sb, s);
        } else {
            sb.append(v);
        }
    }

    private static void string(StringBuilder sb, String s) {
        sb.append('"');
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            switch (c) {
                case '"' -> sb.append("\\\"");
                case '\\' -> sb.append("\\\\");
                default -> {
                    if (c < 0x20) {
                        sb.append(String.format("\\u%04x", (int) c));
                    } else {
                        sb.append(c);
                    }
                }
            }
        }
        sb.append('"');
    }

    /** The package rows of a scan, in the order of the package names (UTF-8 bytes), with the differential's classes of result by method id. */
    static List<PackageRow> packages(ScanReport scan, Map<String, String> diffKind) {
        Map<String, int[]> counts = new TreeMap<>(ScanReport::compareUtf8);
        Map<String, Map<String, Integer>> diff = new TreeMap<>(ScanReport::compareUtf8);
        for (ScanReport.Row row : scan.rows()) {
            if (!row.entry()) {
                continue;
            }
            String p = packageOf(row.id());
            int[] c = counts.computeIfAbsent(p, k -> new int[3]);
            c[0]++;
            if (row.verdict().equals(ScanReport.ACCEPTED)) {
                c[1]++;
                String kind = diffKind.get(row.id());
                if (kind != null) {
                    diff.computeIfAbsent(p, k -> new LinkedHashMap<>()).merge(kind, 1, Integer::sum);
                }
            } else {
                c[2]++;
            }
        }
        Map<String, Integer> nearByPackage = new TreeMap<>();
        for (ScanReport.NearMiss n : scan.nearMisses()) {
            nearByPackage.merge(packageOf(n.id()), 1, Integer::sum);
        }
        List<PackageRow> out = new ArrayList<>();
        counts.forEach((p, c) -> out.add(new PackageRow(p, c[0], c[1], c[2], nearByPackage.getOrDefault(p, 0), diff.getOrDefault(p, Map.of()))));
        out.sort(Comparator.comparing(PackageRow::name, ScanReport::compareUtf8));
        return out;
    }
}
