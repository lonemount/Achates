package achates.ir;

import static achates.ir.IrValidator.at;
import achates.ir.JsonTree.*;
import achates.ir.IrValidator.Ptr;
import java.math.BigInteger;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** Validation of 2.7 / 9a. No bytecode is run and no unchecked graph edge is followed. */
final class ConstantValidation {
    private final IrValidator.Run run;
    final Map<Ir.FieldKey, Ptr> keys = new java.util.LinkedHashMap<>();
    final Set<Ir.FieldKey> reads = new HashSet<>();

    ConstantValidation(IrValidator.Run run) { this.run = run; }

    void records(Arr records) {
        if (records == null) { return; }
        Ptr p = at(Ptr.ROOT, "constants");
        if (records.items().isEmpty()) { run.err("V-CST-1", p, "constants must be absent when empty"); }
        Ir.FieldKey previous = null;
        Map<String, BigInteger> counts = new HashMap<>();
        for (int i = 0; i < records.items().size(); i++) {
            Ptr rp = at(p, i);
            Node n = records.items().get(i);
            if (!(n instanceof Obj o)) { run.err("V-SYN-2", rp, "expected a constant record"); continue; }
            Ir.FieldKey key = key(o, rp);
            boolean array = key != null && key.type().isArray();
            run.object(o, rp, array ? Set.of("class", "name", "type", "root", "arrays") : Set.of("class", "name", "type", "value"), Set.of());
            if (key == null) { continue; }
            if (keys.putIfAbsent(key, rp) != null || previous != null && compare(previous, key) >= 0) {
                run.err("V-CST-1", rp, "constant triples must be unique and sorted by UTF-8 bytes");
            }
            previous = key;
            if (!array) { scalar(o.members().get("value"), key.type(), at(rp, "value")); }
            else {
                BigInteger count = arrays(o, rp, key.type());
                BigInteger total = counts.merge(key.className(), count, BigInteger::add);
                if (total.compareTo(BigInteger.valueOf(Ir.MAX_CONSTANT_ELEMENTS)) > 0) {
                    run.err("V-CST-4", rp, "more than 1024 constant array elements for " + key.className());
                }
            }
        }
    }

    Ir.FieldKey key(Obj o, Ptr p) {
        String cls = run.string(o, "class", p), name = run.string(o, "name", p), descriptor = run.string(o, "type", p);
        boolean valid = cls != null && name != null && descriptor != null;
        if (cls != null && !Ir.validClassName(cls)) { run.err("V-CST-1", at(p, "class"), "invalid constant holder name"); valid = false; }
        if (name != null && !IrValidator.validPart(name)) { run.err("V-CST-1", at(p, "name"), "invalid constant field name"); valid = false; }
        Ir.Type t = descriptor == null ? null : Ir.Type.of(descriptor).orElse(null);
        if (descriptor != null && (t == null || t == Ir.Type.V || t instanceof Ir.ClassType)) {
            run.err("V-TYP-1", at(p, "type"), "constant type must be a supported primitive or primitive array"); valid = false;
        }
        return valid ? new Ir.FieldKey(cls, name, t) : null;
    }

    void finish() {
        for (var e : keys.entrySet()) {
            if (!reads.contains(e.getKey())) { run.err("V-CST-1", e.getValue(), "constant is read by no lifted method"); }
        }
    }

    private static int compare(Ir.FieldKey a, Ir.FieldKey b) {
        int c = IrValidator.compareUtf8(a.className(), b.className());
        if (c == 0) { c = IrValidator.compareUtf8(a.name(), b.name()); }
        return c != 0 ? c : IrValidator.compareUtf8(a.type().descriptor(), b.type().descriptor());
    }

    private void scalar(Node n, Ir.Type t, Ptr p) {
        if (n == null) { return; } // required-member error is reported by object()
        if (!(n instanceof Str s)) { run.err("V-SYN-2", p, "constant scalar must be a string"); return; }
        if (!IrValidator.DECIMAL.matcher(s.value()).matches()) { run.err("V-CST-2", p, "noncanonical scalar"); return; }
        long lo = switch ((Ir.Prim) t) {
            case Z, C -> 0;
            case B -> Byte.MIN_VALUE;
            case S -> Short.MIN_VALUE;
            case I -> Integer.MIN_VALUE;
            case J -> Long.MIN_VALUE;
            case V -> throw new IllegalStateException("unsupported constant type");
        };
        long hi = switch ((Ir.Prim) t) {
            case Z -> 1;
            case B -> Byte.MAX_VALUE;
            case S -> Short.MAX_VALUE;
            case C -> Character.MAX_VALUE;
            case I -> Integer.MAX_VALUE;
            case J -> Long.MAX_VALUE;
            case V -> throw new IllegalStateException("unsupported constant type");
        };
        BigInteger v = new BigInteger(s.value());
        if (v.compareTo(BigInteger.valueOf(lo)) < 0 || v.compareTo(BigInteger.valueOf(hi)) > 0) { run.err("V-CST-2", p, "scalar outside descriptor range"); }
    }

    private BigInteger arrays(Obj o, Ptr p, Ir.Type fieldType) {
        Integer root = run.integer(o, "root", p, 0, Integer.MAX_VALUE);
        Arr ns = run.array(o, "arrays", p);
        if (ns == null) { return BigInteger.ZERO; }
        Ptr ap = at(p, "arrays");
        int size = ns.items().size();
        if (size == 0 || root == null || root != size - 1) { run.err("V-CST-3", p, "root must be the last id of a nonempty postorder tree"); }
        Ir.Type[] types = new Ir.Type[size];
        List<List<Integer>> children = new java.util.ArrayList<>();
        BigInteger count = BigInteger.ZERO;
        boolean graphOk = true;
        for (int i = 0; i < size; i++) {
            Ptr np = at(ap, i);
            Obj node = run.object(ns.items().get(i), np, Set.of("id", "type", "elements"), Set.of());
            List<Integer> edges = new java.util.ArrayList<>();
            children.add(edges);
            if (node == null) { graphOk = false; continue; }
            Integer id = run.integer(node, "id", np, 0, Integer.MAX_VALUE);
            if (id == null || id != i) { run.err("V-CST-3", at(np, "id"), "node id must equal its postorder position"); graphOk = false; }
            String desc = run.string(node, "type", np);
            Ir.Type t = desc == null ? null : Ir.Type.of(desc).orElse(null);
            types[i] = t;
            if (!(t instanceof Ir.ArrayType)) { if (desc != null) { run.err("V-TYP-1", at(np, "type"), "node must have an array descriptor"); } graphOk = false; }
            Arr elements = run.array(node, "elements", np);
            if (elements == null) { graphOk = false; continue; }
            count = count.add(BigInteger.valueOf(elements.items().size()));
            if (!(t instanceof Ir.ArrayType arr)) { continue; }
            for (int j = 0; j < elements.items().size(); j++) {
                Node e = elements.items().get(j);
                Ptr ep = at(at(np, "elements"), j);
                if (!arr.element().isArray()) { scalar(e, arr.element(), ep); continue; }
                if (!(e instanceof Int ref)) { run.err("V-SYN-2", ep, "array child must be an integer id"); graphOk = false; continue; }
                if (ref.value().signum() < 0 || ref.value().compareTo(BigInteger.valueOf(i)) >= 0) { run.err("V-CST-3", ep, "child must precede parent"); graphOk = false; continue; }
                int child = ref.value().intValue();
                edges.add(child);
                if (!arr.element().equals(types[child])) { run.err("V-CST-3", ep, "child descriptor must equal parent component descriptor"); graphOk = false; }
            }
        }
        if (size > 0 && !fieldType.equals(types[size - 1])) { run.err("V-CST-3", p, "root descriptor must equal field descriptor"); }
        // All references were checked before traversal. An iterative DFS verifies exact postorder and uniqueness.
        if (graphOk && root != null && root == size - 1 && size > 0) {
            ArrayDeque<Integer> todo = new ArrayDeque<>();
            boolean[] seen = new boolean[size];
            todo.push(root);
            int expected = size - 1;
            while (!todo.isEmpty()) {
                int id = todo.pop();
                if (seen[id] || id != expected--) { run.err("V-CST-3", ap, "nodes must occur once in index-ordered postorder"); return count; }
                seen[id] = true;
                // Reverse postorder visits the last child first: push children in index order.
                for (int child : children.get(id)) { todo.push(child); }
            }
            if (expected != -1) { run.err("V-CST-3", ap, "unreachable constant array node"); }
        }
        return count;
    }
}
