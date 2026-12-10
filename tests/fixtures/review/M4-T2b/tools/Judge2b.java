package achates.own;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.NodeNotHandled;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Stream;

/**
 * The driver of the review set M4-T2b: the product checker ({@code OwnChecker.check}, the CLI's own entry, validator first) over hand-written and
 * generated documents, in one JVM. It is in the package {@code achates.own} so that it can read what no manifest shows: the summaries {@code Σ} of
 * section 5.1 and the resolution's facts (section 9). Not product code.
 *
 * <p>The summaries are recomputed here by the loop of section 5.1 ("Strongly connected components") over the product's own pieces
 * ({@code CallGraph.components}, {@code MethodAnalysis.judge} with the callees' summaries, {@code Summary.union}): {@code OwnChecker} keeps them in a
 * local. The driver checks that the manifest's {@code reads} and {@code writes} are the parameters of these shapes, so a drift between the loop here
 * and the product's is seen.
 *
 * <p>usage: {@code java achates.own.Judge2b <dir> [-emit <probe>]}: for each {@code <dir>/*.ir.json}, one line per method:
 * <pre>
 *   &lt;probe&gt; &lt;id&gt; ACCEPT reads=[..] writes=[..] ret=&lt;kind&gt; assumes=[..] hazards=[..] callees=[..] R=[..] W=[..]
 *   &lt;probe&gt; &lt;id&gt; REJECT [CODE:detail@line, ..] R=[..] W=[..]       (the shapes are absent for a method that names an open class)
 *   &lt;probe&gt; NOMANIFEST &lt;message&gt;                   the checker gave no manifest (OwnException: a name, a limit)
 *   &lt;probe&gt; STOP &lt;task&gt;                            the checker ended its run on a construct it does not handle (NodeNotHandled)
 *   &lt;probe&gt; CRASH &lt;exception&gt;                      any other exception: an internal error on a valid document (a finding)
 *   &lt;probe&gt; INVALID &lt;rule&gt; ..                       the validator refused the document (a mistake of the probe)
 *   &lt;probe&gt; FACTS &lt;id&gt; &lt;addr&gt; uses={..} alloc=.. moves=.. copy     the resolution of an accepted method, as the product hands it over
 *   &lt;probe&gt; DRIFT &lt;id&gt; ..                          the manifest's lists are not the parameters of the recomputed shapes (a driver failure)
 * </pre>
 * and, with {@code -emit <probe>}, {@code EMIT <probe> STOP <task>} or {@code EMIT <probe> WROTE}: the emitter on that document.
 */
public final class Judge2b {
    private Judge2b() {}

    public static void main(String[] args) throws Exception {
        Path dir = Path.of(args[0]);
        String emit = args.length > 2 && args[1].equals("-emit") ? args[2] : null;
        List<Path> files;
        try (Stream<Path> s = Files.list(dir)) {
            files = s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList();
        }
        StringBuilder out = new StringBuilder();
        for (Path f : files) {
            String probe = f.getFileName().toString().replace(".ir.json", "");
            byte[] bytes = Files.readAllBytes(f);
            List<IrError> errors = IrValidator.validate(bytes);
            if (!errors.isEmpty()) {
                out.append(probe).append(" INVALID ").append(errors.get(0)).append('\n');
                continue;
            }
            try {
                one(probe, bytes, out);
            } catch (NodeNotHandled e) {
                out.append(probe).append(" STOP ").append(e.task()).append('\n');
            } catch (OwnException e) {
                out.append(probe).append(" NOMANIFEST ").append(e.getMessage()).append('\n');
            } catch (RuntimeException | StackOverflowError e) {
                out.append(probe).append(" CRASH ").append(e.getClass().getSimpleName()).append(": ").append(e.getMessage()).append('\n');
            }
            if (out.length() > 1 << 16) {
                System.out.print(out);
                out.setLength(0);
            }
        }
        System.out.print(out);
        if (emit != null) {
            try {
                achates.emit.LeanEmitter.emit(IrReader.read(Files.readAllBytes(dir.resolve(emit + ".ir.json"))));
                System.out.println("EMIT " + emit + " WROTE");
            } catch (NodeNotHandled e) {
                System.out.println("EMIT " + emit + " STOP " + e.task());
            }
        }
        System.out.flush();
    }

    private static void one(String probe, byte[] bytes, StringBuilder out) throws Exception {
        Ir.Document doc = IrReader.read(bytes);
        StringBuilder sb = new StringBuilder();
        Checked checked = null;
        OwnException naming = null;
        try {
            checked = OwnChecker.check(bytes);
        } catch (OwnException e) {
            if (e.getMessage() == null || !e.getMessage().contains("overload suffix")) {
                throw e;   // a limit: no manifest (the driver's own loop below would only meet it again)
            }
            naming = e;
        }
        Map<String, MethodAnalysis.Judgement> last = new HashMap<>();
        Map<String, Summary> sigma = sigma(doc, last);
        if (naming != null) {
            // docs/naming.md has no name yet for this overload (M4-T4a/T4b): the product's own pipeline without FunctionNames, by reflection
            sb.append(probe).append(" UNNAMED ").append(naming.getMessage()).append('\n');
            checked = unnamed(doc, bytes, sigma, last);
        }
        for (Manifest.Entry e : checked.manifest().methods()) {
            sb.append(probe).append(' ').append(e.id()).append(' ');
            Summary s = sigma.get(e.id());
            String shapes = s == null ? "" : " R=" + s.reads() + " W=" + s.writes();
            switch (e) {
                case Manifest.Accepted a -> {
                    sb.append("ACCEPT reads=").append(a.reads()).append(" writes=").append(a.writes()).append(" ret=").append(a.returns().kind())
                            .append(" assumes=").append(a.assumes()).append(" hazards=").append(a.hazards()).append(" callees=").append(a.callees())
                            .append(shapes).append('\n');
                    drift(probe, doc, a, s, sb);
                    checked.resolutions().get(a.id()).statements().forEach((addr, sf) -> {
                        sb.append(probe).append(" FACTS ").append(a.id()).append(' ').append(addr).append(" uses=").append(sf.uses());
                        sf.allocates().ifPresent(r -> sb.append(" alloc=").append(r));
                        sf.moves().ifPresent(r -> sb.append(" moves=").append(r));
                        if (sf.copies()) {
                            sb.append(" copy");
                        }
                        sb.append('\n');
                    });
                }
                case Manifest.Rejected r -> {
                    List<String> rs = new ArrayList<>();
                    for (Ir.Reason x : r.reasons()) {
                        rs.add(x.code() + x.detail().map(d -> ":" + d).orElse("") + x.line().map(n -> "@" + n).orElse(""));
                    }
                    sb.append("REJECT ").append(rs).append(shapes).append('\n');
                }
            }
        }
        out.append(sb);
    }

    /** The manifest's lists must be the parameters (but a constructor's receiver) that occur in the shapes recomputed here (section 8). */
    private static void drift(String probe, Ir.Document doc, Manifest.Accepted a, Summary s, StringBuilder sb) {
        Ir.Lifted l = null;
        for (Ir.Method m : doc.methods()) {
            if (m.id().equals(a.id())) {
                l = (Ir.Lifted) m;
            }
        }
        boolean ctor = MethodAnalysis.isConstructor(l);
        List<String> reads = new ArrayList<>();
        List<String> writes = new ArrayList<>();
        for (int k = 0; k < l.params().size(); k++) {
            if (ctor && k == 0) {
                continue;
            }
            final int kk = k;
            if (s.reads().stream().anyMatch(x -> x.param() == kk)) {
                reads.add(l.params().get(k).name());
            }
            if (s.writes().stream().anyMatch(x -> x.param() == kk)) {
                writes.add(l.params().get(k).name());
            }
        }
        if (!reads.equals(a.reads()) || !writes.equals(a.writes())) {
            sb.append(probe).append(" DRIFT ").append(a.id()).append(" shapes give reads=").append(reads).append(" writes=").append(writes).append('\n');
        }
    }

    /**
     * Section 5.1, "Strongly connected components", with the product's pieces: callees first, each component from empty summaries, every member
     * judged with the current summaries until none changes; a method that names an open class is not analysed (its summary stays empty, and it has
     * none here). The same loop as {@code OwnChecker.run}, which keeps the summaries in a local.
     */
    static Map<String, Summary> sigma(Ir.Document doc, Map<String, MethodAnalysis.Judgement> last) {
        TypeClasses classes = new TypeClasses(doc.classes());
        Map<String, Ir.Lifted> lifted = new LinkedHashMap<>();
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l) {
                lifted.put(l.id(), l);
            }
        }
        Map<String, Scan> scans = new HashMap<>();
        Map<String, Summary> summaries = new HashMap<>();
        Map<String, MethodAnalysis.Budget> budgets = new HashMap<>();
        Map<String, Boolean> open = new HashMap<>();
        for (Ir.Lifted l : lifted.values()) {
            Scan scan = Scan.of(l, Scan.typesOf(l), classes);
            scans.put(l.id(), scan);
            summaries.put(l.id(), Summary.EMPTY);
            budgets.put(l.id(), new MethodAnalysis.Budget(MethodAnalysis.MAX_STEPS));
            open.put(l.id(), !MethodAnalysis.unsupportedTypes(l, classes, scan.constClasses).isEmpty());
        }
        for (List<String> component : CallGraph.components(lifted.keySet(), scans)) {
            boolean changed;
            do {
                changed = false;
                for (String id : component) {
                    if (open.get(id)) {
                        continue;
                    }
                    Ir.Lifted l = lifted.get(id);
                    MethodAnalysis.Judgement j = MethodAnalysis.judge(l, Scan.typesOf(l), scans.get(id).allocations, classes, lifted, summaries,
                            budgets.get(id), MethodAnalysis.MAX_DEPTH);
                    Summary before = summaries.get(id);
                    Summary after = before.union(j);
                    changed |= !before.equals(after);
                    summaries.put(id, after);
                    last.put(id, j);
                }
            } while (changed);
        }
        Map<String, Summary> out = new TreeMap<>();
        summaries.forEach((id, s) -> {
            if (!open.get(id)) {
                out.put(id, s);
            }
        });
        return out;
    }

    /**
     * {@code OwnChecker.run} after the analysis, for a document whose overloads {@code FunctionNames} cannot name yet: the same steps with the product's
     * own private methods ({@code closure}, {@code closureReasons}, {@code entry}) and {@code CallGraph.closedWorld}; the Lean name is {@code ?}.
     */
    private static Checked unnamed(Ir.Document doc, byte[] bytes, Map<String, Summary> sigma, Map<String, MethodAnalysis.Judgement> last) throws Exception {
        TypeClasses classes = new TypeClasses(doc.classes());
        Map<String, Scan> scans = new HashMap<>();
        Map<String, List<Ir.Reason>> own = new HashMap<>();
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l) {
                Scan scan = Scan.of(l, Scan.typesOf(l), classes);
                scans.put(l.id(), scan);
                List<Ir.Reason> typeReasons = MethodAnalysis.unsupportedTypes(l, classes, scan.constClasses);
                own.put(l.id(), typeReasons.isEmpty() ? new ArrayList<>(last.get(l.id()).reasons()) : typeReasons);
            }
        }
        java.util.Set<String> inS = new java.util.HashSet<>();
        own.forEach((id, rs) -> {
            if (rs.isEmpty()) {
                inS.add(id);
            }
        });
        var closure = OwnChecker.class.getDeclaredMethod("closure", java.util.Set.class, Map.class);
        var closureReasons = OwnChecker.class.getDeclaredMethod("closureReasons", Scan.class, java.util.Set.class);
        var entry = OwnChecker.class.getDeclaredMethod("entry", Ir.Lifted.class, String.class, Scan.class, MethodAnalysis.Judgement.class, TypeClasses.class, boolean.class);
        closure.setAccessible(true);
        closureReasons.setAccessible(true);
        entry.setAccessible(true);
        @SuppressWarnings("unchecked")
        java.util.Set<String> accepted = (java.util.Set<String>) closure.invoke(null, inS, scans);
        java.util.Set<String> closedWorld = CallGraph.closedWorld(scans);
        List<Manifest.Entry> entries = new ArrayList<>();
        Map<String, MethodResolution> resolutions = new TreeMap<>();
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Refused r) {
                entries.add(new Manifest.Rejected(r.id(), r.reasons()));
                continue;
            }
            Ir.Lifted l = (Ir.Lifted) m;
            if (accepted.contains(l.id())) {
                MethodAnalysis.Judgement j = last.get(l.id());
                Summary s = sigma.get(l.id());
                MethodAnalysis.Judgement js = new MethodAnalysis.Judgement(j.reasons(), s.reads(), s.writes(), j.facts());
                entries.add((Manifest.Accepted) entry.invoke(null, l, "?", scans.get(l.id()), js, classes, closedWorld.contains(l.id())));
                resolutions.put(l.id(), new MethodResolution(l.id(), j.facts()));
            } else if (inS.contains(l.id())) {
                @SuppressWarnings("unchecked")
                List<Ir.Reason> rs = (List<Ir.Reason>) closureReasons.invoke(null, scans.get(l.id()), accepted);
                entries.add(new Manifest.Rejected(l.id(), rs));
            } else {
                entries.add(new Manifest.Rejected(l.id(), own.get(l.id())));
            }
        }
        return new Checked(new Manifest("-", entries), new TreeMap<>(resolutions));
    }
}
