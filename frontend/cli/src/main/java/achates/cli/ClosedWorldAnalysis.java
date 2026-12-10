package achates.cli;

import achates.ir.Ir;
import achates.own.Checked;
import achates.own.Manifest;
import achates.scan.ScanReport;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/** Report facts only: the checker supplies acceptance and the assumption; IR supplies its named classes and CHA sites. */
final class ClosedWorldAnalysis {
    private ClosedWorldAnalysis() {}

    static List<ScanReport.Outside> outside(String unit, Ir.Document doc, Checked checked, Set<String> entries) {
        Map<String, Ir.ClassRecord> classes = new HashMap<>();
        Set<String> extended = new HashSet<>();
        doc.classes().forEach(c -> {
            classes.put(c.name(), c);
            extended.add(c.superName());
        });
        Map<String, Ir.Lifted> methods = new HashMap<>();
        doc.methods().forEach(m -> {
            if (m instanceof Ir.Lifted l) {
                methods.put(l.id(), l);
            }
        });
        List<ScanReport.Outside> result = new ArrayList<>();
        for (Manifest.Entry e : checked.manifest().methods()) {
            if (!(e instanceof Manifest.Accepted a) || !entries.contains(a.id()) || !a.assumes().contains("closed_world")) {
                continue;
            }
            Set<String> names = new HashSet<>();
            Set<String> cha = new TreeSet<>(ScanReport::compareUtf8);
            Set<String> visited = new HashSet<>();
            var todo = new ArrayDeque<>(List.of(a.id()));
            while (!todo.isEmpty()) {
                String id = todo.remove();
                if (!visited.add(id)) {
                    continue;
                }
                Ir.Lifted m = methods.get(id);
                if (m == null) {
                    throw new IllegalStateException("accepted closure has no lifted method: " + id);
                }
                m.params().forEach(p -> name(p.type(), names));
                m.locals().forEach(l -> name(l.type(), names));
                name(m.ret().type(), names);
                if (m.hasReceiver()) {
                    names.add(id.substring(0, id.indexOf('#')));
                }
                scan(m.code(), names, cha);
                m.outlines().forEach(o -> scan(o.body(), names, cha));
                todo.addAll(checked.accepted(id).orElseThrow().callees());
            }
            Set<String> leaves = new TreeSet<>(ScanReport::compareUtf8);
            var fields = new ArrayDeque<>(names);
            Set<String> seen = new HashSet<>();
            while (!fields.isEmpty()) {
                String n = fields.remove();
                if (!seen.add(n)) {
                    continue;
                }
                Ir.ClassRecord c = classes.get(n);
                if (c == null) {
                    continue;
                }
                if (c.kind() == Ir.ClassKind.CLASS && c.superName().equals("java.lang.Object") && !extended.contains(n)) {
                    leaves.add(n);
                }
                c.fields().forEach(f -> Ir.Type.of(f.type()).ifPresent(t -> {
                    if (t instanceof Ir.ClassType ct) {
                        fields.add(ct.name());
                    }
                }));
            }
            if (leaves.isEmpty() && cha.isEmpty()) {
                throw new IllegalStateException(a.id() + ": closed_world has no leaf class or CHA site in its activation");
            }
            result.add(new ScanReport.Outside(unit, a.id(), List.copyOf(leaves), List.copyOf(cha)));
        }
        return result;
    }

    private static void name(Ir.Type t, Set<String> names) {
        if (t instanceof Ir.ClassType c) {
            names.add(c.name());
        }
    }

    private static void call(Ir.Call c, Set<String> cha) {
        if (c.dispatch().orElse(null) == Ir.Dispatch.cha) {
            cha.add(c.target());
        }
    }

    /** Every statement counts, including unreachable statements; outlines are scanned once, separately. */
    private static void scan(List<Ir.Code> code, Set<String> names, Set<String> cha) {
        var todo = new ArrayDeque<>(code);
        while (!todo.isEmpty()) {
            switch (todo.remove()) {
                case Ir.Assign a -> {
                    if (a.value() instanceof Ir.New n) {
                        names.add(n.className());
                    }
                }
                case Ir.CallStmt c -> call(c.call(), cha);
                case Ir.AssignCall c -> call(c.call(), cha);
                case Ir.If i -> { todo.addAll(i.then()); todo.addAll(i.els()); }
                case Ir.Switch s -> { s.cases().forEach(c -> todo.addAll(c.body())); todo.addAll(s.dflt()); }
                case Ir.Loop l -> todo.addAll(l.body());
                case Ir.Block b -> todo.addAll(b.body());
                default -> { }
            }
        }
    }
}
