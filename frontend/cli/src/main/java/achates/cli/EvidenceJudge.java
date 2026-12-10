package achates.cli;

import achates.conformance.Hashes;
import achates.diff.Fingerprints;
import achates.diff.MethodResult;
import achates.evidence.EvidenceFile.Check;
import achates.evidence.EvidenceFile.Judged;
import achates.evidence.MonitorRun;
import achates.evidence.ReasonMatch;
import achates.evidence.SharingChecks;
import achates.fixture.Fixture;
import achates.fixture.FixtureError;
import achates.fixture.FixtureSet;
import achates.fixture.Part;
import achates.fixture.ReasonCodes;
import achates.fixture.Resolver;
import achates.ir.JsonTree;
import achates.jvmrun.HeapMonitor;
import achates.jvmrun.JvmRunner;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.TreeSet;

/**
 * What {@code achates evidence} judges for one fixture under one compiler (docs/fixture-format.md section 6.2): for every judged method of every active part,
 * the part's verdict and reasons against the manifest's entry, and each evidence kind of the part.
 *
 * <ul>
 *   <li>{@code diff+monitor} reads the differential's result for the method ({@code diff}, from {@code Diff} under its key). It runs nothing of its own:
 *       the JVM side of every differential row is under the heap-shape monitor, so the result already says the monitor reported nothing.
 *   <li>{@code monitor} runs the part's witness with the monitor attached to every activation of the part's methods ({@link MonitorRun}); for each sharing code in the
 *       reasons it needs a violation of a check that section 6.1 names for the code, in an activation of that method.
 *   <li>{@code none} runs nothing.
 *   <li>{@code static-write} snapshots initialized fixture statics around each activation; {@code shared-vs-copied} compares two isolated witness results.
 *   <li>{@code static-read} reads SR1/SR2 directly from the fixture's class files, without loading or running them.
 * </ul>
 */
final class EvidenceJudge {
    private final MemoCache store;
    private final Map<String, MethodResult> diff;
    private final String tool;
    private final String jdk = Fingerprints.evidenceJdkIdentity();
    private java.io.PrintWriter progress;
    private MutationHits.Trace trace;
    private final Map<Check, List<String>> usedResults = new java.util.IdentityHashMap<>();
    private DiffUnits.PreparationFailures preparationFailures = new DiffUnits.PreparationFailures();
    private final java.util.Set<Check> harnessChecks = java.util.Collections.newSetFromMap(new java.util.IdentityHashMap<>());

    enum MutationKind { PASS, FAIL, ERROR, DEFERRED }

    /** Reporting metadata only: no stored check, result, key or keep decision changes. */
    MutationKind mutationKind(String unit, Judged judged) {
        if (judged.checks().stream().anyMatch(harnessChecks::contains)) return MutationKind.ERROR;
        for (Check check : judged.checks()) if (check.kind().equals("diff+monitor")) {
            MethodResult result = diff.get(diffKey(unit, judged.id()));
            if (result == null) return MutationKind.ERROR;
            if (result.status() == MethodResult.Status.ERROR) {
                return preparationFailures.kind(result) == LeanBuild.FailureKind.L1 ? MutationKind.FAIL : MutationKind.ERROR;
            }
        }
        return judged.failed() ? MutationKind.FAIL : judged.passed() ? MutationKind.PASS : MutationKind.DEFERRED;
    }

    private Check harnessCheck(String kind, String detail) {
        Check check = new Check(kind, Check.FAIL, detail);
        harnessChecks.add(check);
        return check;
    }

    EvidenceJudge progress(java.io.PrintWriter err) {
        progress = err;
        return this;
    }

    EvidenceJudge trace(MutationHits.Trace trace) {
        this.trace = trace;
        return this;
    }

    List<String> resultsUsed(Judged judged) {
        var ids = new java.util.LinkedHashSet<String>();
        for (Check check : judged.checks()) ids.addAll(usedResults.getOrDefault(check, List.of()));
        return new ArrayList<>(ids);
    }

    private Check uses(Check check, Object... results) {
        if (trace != null) {
            List<String> ids = new ArrayList<>();
            for (Object result : results) if (result != null) ids.add(trace.id(result));
            usedResults.put(check, ids);
        }
        return check;
    }

    /** Outside M: the target and its serializer remain byte-for-byte unchanged. */
    private MonitorRun.Result bracketRun(List<Path> classPath, String cls, String method, List<MonitorRun.Target> targets,
            MonitorRun.Options options) throws IOException {
        var bracket = MutationHits.open(trace);
        try {
            MonitorRun.Result result = run(classPath, cls, method, targets, options);
            if (trace != null) trace.result(bracket, result, "evidence", cls + "#" + method + "|" + options.mode(), false, write(result));
            return result;
        } finally { MutationHits.close(bracket); }
    }

    EvidenceJudge preparationFailures(DiffUnits.PreparationFailures failures) {
        preparationFailures = failures;
        return this;
    }

    /** @param diff the differential's results by {@code <unit>|<method id>} ({@link #diffKey}) */
    EvidenceJudge(MemoCache store, Map<String, MethodResult> diff) {
        this.store = new MemoCache(store.root().resolve("evidence"));
        this.diff = diff;
        this.tool = Hashes.code(java.util.stream.Stream.concat(java.util.Arrays.stream(MonitorRun.codeClasses()), java.util.stream.Stream.of(HeapMonitor.class)).toArray(Class<?>[]::new));
    }

    static String diffKey(String unit, String method) {
        return unit + "|" + method;
    }

    /** One entry of a manifest: its status and its reasons (a rejected one's). */
    private record ManifestEntry(boolean accepted, List<ReasonMatch.Found> reasons) {}

    /** The entries of a manifest by method id. */
    private static Map<String, ManifestEntry> entries(byte[] manifest) {
        Map<String, ManifestEntry> out = new HashMap<>();
        try {
            JsonTree.Arr methods = (JsonTree.Arr) ((JsonTree.Obj) JsonTree.parse(manifest)).members().get("methods");
            for (JsonTree.Node n : methods.items()) {
                JsonTree.Obj o = (JsonTree.Obj) n;
                String id = ((JsonTree.Str) o.members().get("id")).value();
                boolean accepted = ((JsonTree.Str) o.members().get("status")).value().equals("ACCEPTED");
                List<ReasonMatch.Found> reasons = new ArrayList<>();
                if (o.members().get("reasons") instanceof JsonTree.Arr rs) {
                    for (JsonTree.Node r : rs.items()) {
                        JsonTree.Obj ro = (JsonTree.Obj) r;
                        reasons.add(new ReasonMatch.Found(((JsonTree.Str) ro.members().get("code")).value(),
                                ro.members().get("detail") instanceof JsonTree.Str d ? d.value() : null));
                    }
                }
                out.put(id, new ManifestEntry(accepted, reasons));
            }
        } catch (JsonTree.SyntaxException | ClassCastException | NullPointerException e) {
            throw new IllegalStateException("the checker wrote a manifest that cannot be read: " + e, e);
        }
        return out;
    }

    /**
     * The judged methods of {@code f} under {@code compiler}, in the order of its parts and of the class file.
     *
     * @param classes the build output of the fixture under the compiler
     * @param classPath the class path of a run ({@code Compilers.classPath})
     * @param manifest the checker's manifest for the fixture's document, or {@code null} when there is no document (no judged method has code)
     * @param unit the name of the fixture's differential unit
     */
    List<Judged> judge(Fixture f, String compiler, Path classes, List<Path> classPath, byte[] manifest, String unit, int milestone, List<FixtureError> errors,
            achates.ir.Ir.Document document) throws IOException {
        String shown = FixtureSet.DIRECTORY + "/" + f.key();
        Map<String, ManifestEntry> manifestOf = manifest == null ? Map.of() : entries(manifest);
        Resolver resolver = new Resolver(f, classes);
        List<Resolver.Resolved> resolved = resolver.resolve(shown, milestone, errors);
        List<String> classNames;
        if (f.document()) classNames = List.of();
        else try (var files = java.nio.file.Files.walk(classes)) {
            classNames = files.filter(path -> path.toString().endsWith(".class"))
                    .map(path -> classes.relativize(path).toString().replace(java.io.File.separatorChar, '.').replaceFirst("\\.class$", "")).sorted().toList();
        }
        var owned = new TreeSet<String>();
        var values = new TreeSet<String>();
        if (!f.document() && document != null) {
            var kinds = achates.own.OwnChecker.classify(document.classes());
            for (var record : document.classes()) {
                var kind = kinds.kind(record.name());
                if (kind == achates.own.TypeClasses.Kind.OWNED) owned.add(record.name());
                if (kind == achates.own.TypeClasses.Kind.VALUE) values.add(record.name());
            }
        }
        var options = f.document() ? null : new MonitorRun.Options(MonitorRun.Mode.MONITOR, resolver.primary(), classNames, owned, values);
        List<Judged> out = new ArrayList<>();
        StaticReadEvidence staticReads = null;
        for (Resolver.Resolved r : resolved) {
            Part p = r.part();
            if (r.entries().isEmpty()) {
                continue;
            }
            if (p.evidence().contains(ReasonCodes.STATIC_READ) && staticReads == null) {
                staticReads = new StaticReadEvidence(classes);
            }
            MonitorOutcome monitor = null;
            if (p.evidence().contains(ReasonCodes.MONITOR)) {
                monitor = monitor(resolver, shown, p, r.entries(), classPath, options);
            }
            Map<String, Map<String, Check>> witnesses = new HashMap<>();
            for (String kind : List.of("static-write", "shared-vs-copied")) {
                if (p.evidence().contains(kind)) witnesses.put(kind, witness(resolver, shown, p, r.entries(), classPath, options, kind));
            }
            for (Resolver.Entry e : r.entries()) {
                String id = e.id();
                ManifestEntry m = manifestOf.get(id);
                List<String> problems = new ArrayList<>();
                List<String> reasons = new ArrayList<>();
                if (m == null) {
                    problems.add("the manifest has no entry for it" + (manifest == null ? " (no judged method of the fixture has code, so there is no document)" : ""));
                } else {
                    m.reasons().forEach(x -> reasons.add(x.toString()));
                    if (p.accept() && !m.accepted()) {
                        problems.add("the header says ACCEPT, the manifest says REJECTED (" + String.join(", ", reasons) + ")");
                    } else if (!p.accept() && m.accepted()) {
                        problems.add("the header says REJECT (" + p.reasons().stream().map(Part.Reason::toString).toList() + "), the manifest says ACCEPTED");
                    } else if (!p.accept()) {
                        problems.addAll(ReasonMatch.compare(p.reasons(), m.reasons()));
                    }
                }
                List<Check> checks = new ArrayList<>();
                for (String kind : new TreeSet<>(p.evidence())) {
                    checks.add(witnesses.containsKey(kind) ? witnesses.get(kind).get(e.id()) : check(kind, p, e, unit, monitor, staticReads));
                }
                Judged judged = new Judged(id, p.verdict(), m == null ? "NONE" : m.accepted() ? "ACCEPTED" : "REJECTED", reasons, problems, checks);
                out.add(judged);
                if (progress != null) {
                    MutationRows.evidence(unit, judged, progress);
                    MutationRows.progress(progress, "judged\t" + id);
                }
            }
        }
        return out;
    }

    private Check check(String kind, Part p, Resolver.Entry e, String unit, MonitorOutcome monitor, StaticReadEvidence staticReads) {
        switch (kind) {
            case "diff+monitor" -> {
                MethodResult result = diff.get(diffKey(unit, e.id()));
                if (result == null) {
                    return harnessCheck(kind, "the differential has no result for it");
                }
                return uses(result.passed() ? new Check(kind, Check.PASS, "") : new Check(kind, Check.FAIL, describe(result)), result);
            }
            case "monitor" -> {
                return uses(monitor.check(kind, p, e), monitor.result);
            }
            case "none" -> {
                return new Check(kind, Check.PASS, "");
            }
            case "static-read" -> {
                return staticReads.check(e);
            }
            default -> {
                return harnessCheck(kind, "unknown evidence kind " + kind);
            }
        }
    }

    private static String describe(MethodResult r) {
        StringBuilder sb = new StringBuilder("the differential: ").append(r.status().name().toLowerCase(java.util.Locale.ROOT));
        if (r.mismatchCount() > 0) {
            sb.append(", ").append(r.mismatchCount()).append(" mismatch(es) in ").append(r.rows()).append(" row(s)");
        }
        if (r.modelNotRun() > 0) {
            sb.append(", ").append(r.modelNotRun()).append(" model row(s) not run; batch stopped after ")
                    .append(r.modelStoppedAfterFailures()).append(" failure(s)");
        }
        if (!r.note().isEmpty()) {
            sb.append(": ").append(r.note());
        }
        if (!r.mismatches().isEmpty()) {
            MethodResult.Mismatch m = r.mismatches().get(0);
            sb.append("; first: row ").append(m.row()).append(" (").append(m.verdict().id()).append(") input ").append(clip(m.input())).append(" jvm ").append(clip(m.jvm()))
                    .append(" model ").append(clip(m.model()));
        }
        return sb.toString();
    }

    private static String clip(String s) {
        return s.length() <= 200 ? s : s.substring(0, 197) + "...";
    }

    // ---- the monitor ------------------------------------------------------------------------------------------------

    /** The run of a part's witness: what the monitor saw of each of the part's methods, or why there is nothing. */
    private final class MonitorOutcome {
        private MonitorRun.Result result;
        private final String witness;
        private final String failure;
        private final Map<String, MonitorRun.Seen> seen = new HashMap<>();

        MonitorOutcome(String witness, String failure, List<MonitorRun.Seen> list) {
            this.witness = witness;
            this.failure = failure;
            list.forEach(s -> seen.put(s.target().id(), s));
        }

        Check check(String kind, Part p, Resolver.Entry e) {
            if (failure != null) {
                return harnessCheck(kind, "the witness " + witness + ": " + failure);
            }
            MonitorRun.Seen s = seen.get(e.id());
            if (s == null) {
                return harnessCheck(kind, "the witness " + witness + " did not run for it");
            }
            if (s.activations() == 0) {
                return harnessCheck(kind, "the witness " + witness + " ran no activation of the method (a call from another method does not count)");
            }
            for (Part.Reason r : p.reasons()) {
                List<Integer> checks = SharingChecks.of(r.code());
                if (checks != null && s.rules().stream().noneMatch(checks::contains)) {
                    return new Check(kind, Check.FAIL, "no violation of check " + checks + " (" + r.code() + ") in " + s.activations() + " activation(s) of the method by "
                            + witness + "; the monitor reported " + (s.rules().isEmpty() ? "nothing" : "checks " + s.rules()));
                }
            }
            return new Check(kind, Check.PASS, "witness " + witness + ": " + s.activations() + " activation(s), checks " + s.rules());
        }
    }

    private MonitorOutcome monitor(Resolver resolver, String shown, Part p, List<Resolver.Entry> entries, List<Path> classPath, MonitorRun.Options options) throws IOException {
        List<FixtureError> own = new ArrayList<>();
        Resolver.Witness w = resolver.witnesses(shown, p, own).stream().filter(x -> x.kind().equals(ReasonCodes.MONITOR)).findFirst().orElse(null);
        if (w == null) {
            return new MonitorOutcome("(none)", own.isEmpty() ? "the part has no monitor witness" : own.get(0).message(), List.of());
        }
        String name = w.cls().replace('/', '.') + "#" + w.method().name();
        List<MonitorRun.Target> targets = new ArrayList<>();
        for (Resolver.Entry e : entries) {
            // A rejected method has no summary, so none of its parameters is "unwritten" (rule 4 is off): every reference parameter counts as written.
            List<Integer> writes = new ArrayList<>();
            int receiver = !e.method().isStatic() && !e.method().name().equals("<init>") ? 1 : 0;
            if (receiver != 0) writes.add(0);
            List<String> types = e.method().paramTypes();
            for (int i = 0; i < types.size(); i++) {
                if (types.get(i).startsWith("L") || types.get(i).startsWith("[")) {
                    writes.add(i + receiver);
                }
            }
            targets.add(new MonitorRun.Target(e.cls(), e.method().name(), e.method().desc(), writes));
        }
        MonitorRun.Result result = bracketRun(classPath, w.cls(), w.method().name(), targets, options);
        MonitorOutcome outcome = new MonitorOutcome(name, result.failure(), result.seen());
        outcome.result = result;
        return outcome;
    }

    private Map<String, Check> witness(Resolver resolver, String shown, Part p, List<Resolver.Entry> entries, List<Path> classPath,
            MonitorRun.Options base, String kind) throws IOException {
        var errors = new ArrayList<FixtureError>();
        var witness = resolver.witnesses(shown, p, errors).stream().filter(w -> w.kind().equals(kind)).findFirst().orElse(null);
        var out = new HashMap<String, Check>();
        if (witness == null) {
            for (var entry : entries) out.put(entry.id(), harnessCheck(kind, errors.isEmpty() ? "no witness" : errors.get(0).message()));
            return out;
        }
        var targets = entries.stream().map(e -> new MonitorRun.Target(e.cls(), e.method().name(), e.method().desc(), List.of())).toList();
        var mode = kind.equals("static-write") ? MonitorRun.Mode.STATIC_WRITE : MonitorRun.Mode.SHARED;
        var options = new MonitorRun.Options(mode, base.primary(), base.classes(), base.owned(), base.values());
        var first = bracketRun(classPath, witness.cls(), witness.method().name(), targets, options);
        MonitorRun.Result second = null;
        if (mode == MonitorRun.Mode.SHARED) {
            second = bracketRun(classPath, witness.cls(), witness.method().name(), targets,
                    new MonitorRun.Options(MonitorRun.Mode.COPIED, base.primary(), base.classes(), base.owned(), base.values()));
        }
        for (int i = 0; i < entries.size(); i++) {
            String failure = first.failure() != null ? first.failure() : second != null ? second.failure() : null;
            if (failure == null && (first.seen().get(i).activations() == 0 || second != null && second.seen().get(i).activations() == 0))
                failure = "ran no activation of the method" + (second == null ? "" : " in one or both runs");
            boolean harness = failure != null;
            if (failure == null && second == null && !first.seen().get(i).staticChanged()) failure = "no static value changed during an activation";
            if (failure == null && second != null && java.util.Objects.equals(first.value(), second.value())) failure = "shared and copied witness results are equal";
            String detail = "witness " + witness.cls().replace('/', '.') + "#" + witness.method().name() + ": ";
            if (failure == null) detail += first.seen().get(i).activations() + " activation(s), " + (second == null ? "static value changed" : "shared and copied results differ");
            else detail += failure;
            out.put(entries.get(i).id(), uses(harness ? harnessCheck(kind, detail) : new Check(kind, failure == null ? Check.PASS : Check.FAIL, detail), first, second));
        }
        return out;
    }

    /** The witness run, memoized under the hash of everything it reads: the code of the run, the classes, the witness and the targets. */
    static CacheKey witnessKey(String tool, String jdk, String classpath, String witness, String options, String targets) {
        return new CacheKey().string("kind", "evidence-witness/2").string("tool", tool).string("jdk", jdk)
                .string("classpath", classpath).string("witness", witness).string("options", options).string("targets", targets);
    }

    private MonitorRun.Result run(List<Path> classPath, String cls, String method, List<MonitorRun.Target> targets, MonitorRun.Options options) throws IOException {
        CacheKey key = null;
        try {
            key = witnessKey(tool, jdk, JvmRunner.classpathHash(classPath), cls + "#" + method,
                    options.mode() + "|" + options.primary() + "|" + options.classes() + "|" + new TreeSet<>(options.owned()) + "|" + new TreeSet<>(options.values()),
                    targets.stream().map(t -> t.id() + t.writes()).toList().toString());
        } catch (achates.jvmrun.JvmRunException | RuntimeException e) {
            key = null;   // no key: the run is made and nothing is stored
        }
        if (key != null) {
            Optional<byte[]> hit = store.get(key);
            if (hit.isPresent()) {
                return read(hit.get(), targets);
            }
        }
        MonitorRun.Result r;
        try {
            r = MonitorRun.run(classPath, cls, method, targets, options);
        } catch (IllegalArgumentException e) {
            r = new MonitorRun.Result(e.getMessage(), List.of());
        }
        boolean storable = r.failure() == null || !(r.failure().startsWith("did not finish") || r.failure().equals("interrupted"));   // the machine can cause those
        if (key != null && storable) {
            store.put(key, write(r));
        }
        return r;
    }

    private static byte[] write(MonitorRun.Result r) {
        StringBuilder sb = new StringBuilder("achates-evidence-witness/2\n");
        sb.append("failure\t").append(r.failure() == null ? "" : "!" + r.failure().replace('\n', ' ').replace('\t', ' ')).append('\n');
        sb.append("value\t").append(r.value() == null ? "" : java.util.Base64.getEncoder().encodeToString(r.value().getBytes(StandardCharsets.UTF_8))).append('\n');
        for (MonitorRun.Seen s : r.seen()) {
            sb.append("seen\t").append(s.activations()).append('\t').append(String.join(",", s.rules().stream().map(String::valueOf).toList())).append('\t')
                    .append(s.staticChanged()).append('\t').append(String.join(" | ", s.findings()).replace('\n', ' ').replace('\t', ' ')).append('\n');
        }
        return sb.toString().getBytes(StandardCharsets.UTF_8);
    }

    private static MonitorRun.Result read(byte[] bytes, List<MonitorRun.Target> targets) {
        String[] lines = new String(bytes, StandardCharsets.UTF_8).split("\n", -1);
        if (lines.length < 3 || !lines[0].equals("achates-evidence-witness/2") || !lines[1].startsWith("failure\t") || !lines[2].startsWith("value\t")) {
            throw new IllegalStateException("not a stored monitor run");
        }
        String failure = lines[1].substring("failure\t".length());
        List<MonitorRun.Seen> seen = new ArrayList<>();
        for (int i = 3; i < lines.length && !lines[i].isEmpty(); i++) {
            String[] f = lines[i].split("\t", -1);
            List<Integer> rules = new ArrayList<>();
            for (String x : f[2].split(",")) {
                if (!x.isEmpty()) {
                    rules.add(Integer.parseInt(x));
                }
            }
            seen.add(new MonitorRun.Seen(targets.get(seen.size()), Integer.parseInt(f[1]), rules, !f[4].isEmpty() ? List.of(f[4].split(" \\| ")) : List.of(), Boolean.parseBoolean(f[3])));
        }
        String value = lines[2].substring("value\t".length());
        return new MonitorRun.Result(failure.isEmpty() ? null : failure.substring(1), seen,
                value.isEmpty() ? null : new String(java.util.Base64.getDecoder().decode(value), StandardCharsets.UTF_8));
    }

    /** For a caller that only has the files: the path of a fixture's result under {@code expected/evidence}. */
    static String relative(String compiler, Fixture f) {
        return compiler + "/" + f.stem() + ".evidence.json";
    }
}
