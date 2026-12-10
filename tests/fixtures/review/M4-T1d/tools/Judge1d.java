package achates.own;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.NodeNotHandled;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.TreeMap;
import java.util.stream.Stream;

/**
 * The driver of the review set M4-T1d: the product checker ({@code OwnChecker.check}, the CLI's own entry, validator first) over the hand-written
 * documents of {@code probes1d.py}, in one JVM. It is in the package {@code achates.own} so that it can also read what no manifest shows: the summary
 * of section 5.1 ({@code MethodAnalysis.Judgement.readShapes} and {@code writeShapes}) and the resolution's facts (section 9). Not product code.
 *
 * <p>usage: {@code java achates.own.Judge1d <dir>}: for each {@code <dir>/*.ir.json}, one line per method:
 * <pre>
 *   &lt;probe&gt; &lt;id&gt; ACCEPT reads=[..] writes=[..] ret=&lt;kind&gt; assumes=[..] hazards=[..] callees=[..] R=[..] W=[..]
 *   &lt;probe&gt; &lt;id&gt; REJECT [CODE:detail@line, ..]
 *   &lt;probe&gt; STOP &lt;task&gt;                          the checker ended its run on a construct of M4 (NodeNotHandled)
 *   &lt;probe&gt; INVALID &lt;rule&gt; ..                     the validator refused the document (a mistake of the probe)
 *   &lt;probe&gt; FACTS &lt;id&gt; &lt;addr&gt; uses={..} alloc=.. moves=.. copy
 * </pre>
 * and, with {@code -emit}, {@code EMIT <probe> STOP <task>} or {@code EMIT <probe> WROTE} for the first probe: the emitter must stop on an object.
 */
public final class Judge1d {
    private Judge1d() {}

    public static void main(String[] args) throws Exception {
        boolean emit = false;
        Path dir = null;
        for (String a : args) {
            if (a.equals("-emit")) {
                emit = true;
            } else {
                dir = Path.of(a);
            }
        }
        List<Path> files;
        try (Stream<Path> s = Files.list(dir)) {
            files = s.filter(p -> p.toString().endsWith(".ir.json")).sorted().toList();
        }
        boolean first = true;
        for (Path f : files) {
            String probe = f.getFileName().toString().replace(".ir.json", "");
            byte[] bytes = Files.readAllBytes(f);
            List<IrError> errors = IrValidator.validate(bytes);
            if (!errors.isEmpty()) {
                System.out.println(probe + " INVALID " + errors.get(0));
                continue;
            }
            Ir.Document doc = IrReader.read(bytes);
            Checked checked;
            try {
                checked = OwnChecker.check(bytes);
            } catch (NodeNotHandled e) {
                System.out.println(probe + " STOP " + e.task());
                continue;
            }
            TypeClasses classes = new TypeClasses(doc.classes());
            Map<String, String> shapes = new TreeMap<>();
            Map<String, String> facts = new TreeMap<>();
            // Since M4-T2b a call is judged against its callee's summary: the analysis runs over the components of the call graph, callees first,
            // and the shapes are the summaries (section 5.1); the facts are those of each method's last round.
            Map<String, MethodAnalysis.Judgement> last = new TreeMap<>();
            Map<String, Summary> sigma = sigma(doc, classes, last);
            for (Ir.Method m : doc.methods()) {
                if (m instanceof Ir.Lifted l && !MethodAnalysis.unsupportedTypes(l, classes, Scan.of(l, Scan.typesOf(l), classes).constClasses).isEmpty()) {
                    continue;
                }
                if (m instanceof Ir.Lifted l) {
                    try {
                        MethodAnalysis.Judgement j = last.get(l.id());
                        shapes.put(l.id(), " R=" + sigma.get(l.id()).reads() + " W=" + sigma.get(l.id()).writes());
                        StringBuilder sb = new StringBuilder();
                        j.facts().forEach((addr, sf) -> {
                            sb.append(probe).append(" FACTS ").append(l.id()).append(' ').append(addr).append(" uses=").append(sf.uses());
                            sf.allocates().ifPresent(r -> sb.append(" alloc=").append(r));
                            sf.moves().ifPresent(r -> sb.append(" moves=").append(r));
                            if (sf.copies()) {
                                sb.append(" copy");
                            }
                            sb.append('\n');
                        });
                        facts.put(l.id(), sb.toString());
                    } catch (NodeNotHandled e) {
                        shapes.put(l.id(), " STOP " + e.task());
                    }
                }
            }
            for (Manifest.Entry e : checked.manifest().methods()) {
                StringBuilder sb = new StringBuilder(probe).append(' ').append(e.id()).append(' ');
                switch (e) {
                    case Manifest.Accepted a -> sb.append("ACCEPT reads=").append(a.reads()).append(" writes=").append(a.writes()).append(" ret=").append(a.returns().kind())
                            .append(" assumes=").append(a.assumes()).append(" hazards=").append(a.hazards()).append(" callees=").append(a.callees())
                            .append(shapes.getOrDefault(a.id(), ""));
                    case Manifest.Rejected r -> {
                        List<String> rs = new ArrayList<>();
                        for (Ir.Reason x : r.reasons()) {
                            rs.add(x.code() + x.detail().map(d -> ":" + d).orElse("") + x.line().map(n -> "@" + n).orElse(""));
                        }
                        sb.append("REJECT ").append(rs);
                    }
                }
                System.out.println(sb);
                System.out.print(facts.getOrDefault(e.id(), ""));
            }
            if (emit && first) {
                first = false;
                try {
                    achates.emit.LeanEmitter.emit(doc);
                    System.out.println("EMIT " + probe + " WROTE");
                } catch (NodeNotHandled e) {
                    System.out.println("EMIT " + probe + " STOP " + e.task());
                }
            }
        }
    }

    /**
     * Section 5.1, "Strongly connected components", with the product's pieces (the loop of {@code OwnChecker.run}, which keeps the summaries in a
     * local): callees first, each component from empty summaries, every member judged with the current summaries until none changes. A method that
     * names an open class is not analysed. {@code last} gets each method's judgement of its last round.
     */
    static Map<String, Summary> sigma(Ir.Document doc, TypeClasses classes, Map<String, MethodAnalysis.Judgement> last) {
        Map<String, Ir.Lifted> lifted = new java.util.LinkedHashMap<>();
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l) {
                lifted.put(l.id(), l);
            }
        }
        Map<String, Scan> scans = new java.util.HashMap<>();
        Map<String, Summary> summaries = new java.util.HashMap<>();
        Map<String, MethodAnalysis.Budget> budgets = new java.util.HashMap<>();
        java.util.Set<String> open = new java.util.HashSet<>();
        for (Ir.Lifted l : lifted.values()) {
            Scan scan = Scan.of(l, Scan.typesOf(l), classes);
            scans.put(l.id(), scan);
            summaries.put(l.id(), Summary.EMPTY);
            budgets.put(l.id(), new MethodAnalysis.Budget(MethodAnalysis.MAX_STEPS));
            if (!MethodAnalysis.unsupportedTypes(l, classes, scan.constClasses).isEmpty()) {
                open.add(l.id());
            }
        }
        for (List<String> component : CallGraph.components(lifted.keySet(), scans)) {
            boolean changed;
            do {
                changed = false;
                for (String id : component) {
                    if (open.contains(id)) {
                        continue;
                    }
                    Ir.Lifted l = lifted.get(id);
                    MethodAnalysis.Judgement j = MethodAnalysis.judge(l, Scan.typesOf(l), scans.get(id).allocations, classes, lifted, summaries,
                            budgets.get(id), MethodAnalysis.MAX_DEPTH);
                    Summary after = summaries.get(id).union(j);
                    changed |= !after.equals(summaries.get(id));
                    summaries.put(id, after);
                    last.put(id, j);
                }
            } while (changed);
        }
        return summaries;
    }
}
