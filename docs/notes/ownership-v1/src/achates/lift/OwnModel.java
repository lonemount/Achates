package achates.lift;

import static achates.lift.Json.l;
import static achates.lift.Json.m;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/**
 * SCRATCH, M3-T3a: the value model of docs/ownership.md section 2, as an interpreter of the kit's JSON IR for the int-and-int-array subset
 * that GenOwn writes. Reference locals hold *bindings* (a root and index expressions that are evaluated where the binding is used), roots hold
 * trees by value, and a move transfers the tree of a fresh root into the slot and rewrites the bindings. A store of a row that is not a move has
 * no meaning in the model; here it copies the tree (what a naive Lean model does), so that a rejected program shows its divergence.
 */
final class OwnModel {
    /** A tree: a leaf array of ints, or rows (null entries are the model's way to hold what a `null` store leaves). */
    static final class Tree {
        final String type;
        final int[] leaf;
        final Tree[] rows;

        Tree(String type, int[] leaf, Tree[] rows) {
            this.type = type;
            this.leaf = leaf;
            this.rows = rows;
        }

        int length() {
            return leaf != null ? leaf.length : rows.length;
        }

        Tree copy() {
            if (leaf != null) {
                return new Tree(type, leaf.clone(), null);
            }
            Tree[] r = new Tree[rows.length];
            for (int i = 0; i < r.length; i++) {
                r[i] = rows[i] == null ? null : rows[i].copy();
            }
            return new Tree(type, null, r);
        }

        static Tree alloc(String type, int[] dims, int d) {
            if (dims[d] < 0) {
                throw new JvmThrows("java.lang.NegativeArraySizeException");
            }
            if (d == dims.length - 1) {
                return new Tree(type, new int[dims[d]], null);
            }
            Tree[] r = new Tree[dims[d]];
            for (int i = 0; i < r.length; i++) {
                r[i] = alloc(type.substring(1), dims, d + 1);
            }
            return new Tree(type, null, r);
        }

        static Tree of(Object o) {
            if (o == null) {
                return null;
            }
            if (o instanceof int[] a) {
                return new Tree("[I", a.clone(), null);
            }
            Object[] a = (Object[]) o;
            Tree[] r = new Tree[a.length];
            for (int i = 0; i < r.length; i++) {
                r[i] = of(a[i]);
            }
            String leaf = o.getClass().getSimpleName().replace("int", "I").replace("[]", "[");
            return new Tree(typeOf(o), null, r);
        }

        static String typeOf(Object o) {
            String n = o.getClass().getName();   // [[I
            return n;
        }

        /** A canonical string of the value, for comparison. */
        String show() {
            if (leaf != null) {
                return Arrays.toString(leaf);
            }
            StringBuilder sb = new StringBuilder("[");
            for (int i = 0; i < rows.length; i++) {
                sb.append(i == 0 ? "" : ",").append(rows[i] == null ? "null" : rows[i].show());
            }
            return sb.append("]").toString();
        }
    }

    static final class JvmThrows extends RuntimeException {
        final String cls;

        JvmThrows(String cls) {
            super(cls, null, false, false);
            this.cls = cls;
        }
    }

    static final class ModelCrash extends RuntimeException {
        ModelCrash(String msg) {
            super(msg, null, false, false);
        }
    }

    /** A dynamic binding. */
    record DB(String root, List<Object> exprs) {
        @Override
        public String toString() {
            StringBuilder sb = new StringBuilder(root);
            for (Object e : exprs) {
                sb.append('[').append(e).append(']');
            }
            return sb.toString();
        }
    }

    // ------------------------------------------------------------------ the run

    private final Map<String, Object> method;
    private final Map<String, Tree> roots = new LinkedHashMap<>();
    private final Map<String, Integer> ints = new LinkedHashMap<>();
    private final Map<String, DB> refs = new LinkedHashMap<>();
    private final Map<String, String> types = new LinkedHashMap<>();
    private final Map<Long, List<Object>> outlines = new TreeMap<>();
    private final OwnCheck.Result checker;
    /** at each use, the dynamic binding of the local, as text, to compare with the checker's static one */
    final List<String> bindingMismatches = new ArrayList<>();
    private final java.util.IdentityHashMap<Object, String> allocRoot;
    private int steps = 0;

    // completions
    private static final Object NORMAL = new Object();

    private record Brk(long id) {}

    private record Cnt(long id) {}

    private record Ret(Object v) {}

    OwnModel(Map<String, Object> method, OwnCheck.Result checker) {
        this.method = method;
        this.checker = checker;
        this.allocRoot = checker.allocRoot;
        for (Object p : l(method.get("params"))) {
            types.put((String) m(p).get("name"), (String) m(p).get("type"));
        }
        for (Object p : l(method.get("locals"))) {
            types.put((String) m(p).get("name"), (String) m(p).get("type"));
        }
        if (method.containsKey("outlines")) {
            for (Object o : l(method.get("outlines"))) {
                outlines.put((Long) m(o).get("id"), l(m(o).get("body")));
            }
        }
    }

    /** Outcome: the result tree or int, or the exception class; the final trees of the parameter roots. */
    static final class Out {
        String kind;        // "ok" or "throw"
        String value;       // shown result
        String cls;
        final List<String> params = new ArrayList<>();
        String crash;

        @Override
        public String toString() {
            return kind.equals("throw") ? "throw " + cls : "ok " + value + " params=" + params;
        }
    }

    Out run(Object[] args) {
        Out out = new Out();
        List<Object> ps = l(method.get("params"));
        for (int k = 0; k < ps.size(); k++) {
            String n = (String) m(ps.get(k)).get("name");
            if (args[k] instanceof Integer i) {
                ints.put(n, i);
            } else {
                roots.put("P" + k, Tree.of(args[k]));
                refs.put(n, new DB("P" + k, List.of()));
            }
        }
        try {
            Object c = seq(l(method.get("body")));
            if (!(c instanceof Ret r)) {
                throw new ModelCrash("body completed with " + c);
            }
            out.kind = "ok";
            out.value = r.v == null ? "void" : r.v instanceof Tree t ? t.show() : String.valueOf(r.v);
            for (int k = 0; k < ps.size(); k++) {
                Tree t = roots.get("P" + k);
                if (!(args[k] instanceof Integer)) {
                    out.params.add(t == null ? "null" : t.show());
                }
            }
        } catch (JvmThrows e) {
            out.kind = "throw";
            out.cls = e.cls;
        } catch (ModelCrash e) {
            out.kind = "crash";
            out.crash = e.getMessage();
        } catch (StackOverflowError e) {
            out.kind = "crash";
            out.crash = "a path that mentions the local it is bound to";
        }
        return out;
    }

    // ---- evaluation

    private int eval(Object e) {
        Map<String, Object> x = m(e);
        switch ((String) x.get("k")) {
            case "const":
                return Integer.parseInt((String) x.get("value"));
            case "load": {
                Map<String, Object> pl = m(x.get("place"));
                String n = (String) pl.get("name");
                Integer v = ints.get(n);
                if (v == null) {
                    throw new ModelCrash("unassigned int " + n);
                }
                return v;
            }
            case "alen":
                return resolve(refs.get((String) m(x.get("array")).get("name"))).length();
            case "unop":
                return -eval(x.get("arg"));
            case "conv":
                return eval(x.get("arg"));
            case "binop": {
                int a = eval(x.get("left"));
                int b = eval(x.get("right"));
                switch ((String) x.get("op")) {
                    case "iadd":
                        return a + b;
                    case "isub":
                        return a - b;
                    case "imul":
                        return a * b;
                    case "iand":
                        return a & b;
                    case "ior":
                        return a | b;
                    case "ixor":
                        return a ^ b;
                    default:
                        throw new ModelCrash("op " + x.get("op"));
                }
            }
            default:
                throw new ModelCrash("expr " + x.get("k"));
        }
    }

    private boolean cmp(Map<String, Object> c) {
        int a = eval(c.get("left"));
        int b = eval(c.get("right"));
        switch ((String) c.get("op")) {
            case "icmpeq":
                return a == b;
            case "icmpne":
                return a != b;
            case "icmplt":
                return a < b;
            case "icmpge":
                return a >= b;
            case "icmpgt":
                return a > b;
            case "icmple":
                return a <= b;
            default:
                throw new ModelCrash("cmp " + c.get("op"));
        }
    }

    /** The tree at a dynamic binding, now. */
    private Tree resolve(DB b) {
        if (b == null) {
            throw new JvmThrows("java.lang.NullPointerException");
        }
        Tree t = roots.get(b.root);
        if (t == null) {
            throw new ModelCrash("dangling root " + b.root);
        }
        for (Object e : b.exprs) {
            int i = eval(e);
            if (t.rows == null || i < 0 || i >= t.rows.length) {
                throw new ModelCrash("path " + b + " does not lead to a row");
            }
            t = t.rows[i];
            if (t == null) {
                throw new JvmThrows("java.lang.NullPointerException");
            }
        }
        return t;
    }

    private void note(Map<String, Object> stmt, String x) {
        Map<String, String> want = checker.resolution.get(stmt);
        if (want == null || !want.containsKey(x)) {
            return;
        }
        String w = want.get(x);
        DB b = refs.get(x);
        String got = b == null ? "null" : b.toString();
        if (!w.startsWith("UNUSABLE") && !w.equals(got)) {
            bindingMismatches.add(stmt.get("k") + "@" + stmt.get("line") + " " + x + ": checker " + w + " model " + got);
        }
    }

    // ---- statements

    private Object seq(List<Object> stmts) {
        for (Object o : stmts) {
            Object c = stmt(m(o));
            if (c != NORMAL) {
                return c;
            }
        }
        return NORMAL;
    }

    private Object stmt(Map<String, Object> s) {
        if (++steps > 100000) {
            throw new ModelCrash("steps");
        }
        switch ((String) s.get("k")) {
            case "assign":
                assign(s);
                return NORMAL;
            case "store":
                store(s);
                return NORMAL;
            case "check.nonnull": {
                String x = (String) m(s.get("place")).get("name");
                note(s, x);
                if (refs.get(x) == null) {
                    throw new JvmThrows("java.lang.NullPointerException");
                }
                return NORMAL;
            }
            case "check.index": {
                String a = (String) m(s.get("array")).get("name");
                note(s, a);
                int i = eval(s.get("index"));
                Tree t = resolve(refs.get(a));
                if (i < 0 || i >= t.length()) {
                    throw new JvmThrows("java.lang.ArrayIndexOutOfBoundsException");
                }
                return NORMAL;
            }
            case "check.newsize":
                if (eval(s.get("length")) < 0) {
                    throw new JvmThrows("java.lang.NegativeArraySizeException");
                }
                return NORMAL;
            case "check.divisor":
                if (eval(s.get("divisor")) == 0) {
                    throw new JvmThrows("java.lang.ArithmeticException");
                }
                return NORMAL;
            case "return": {
                if (!s.containsKey("value")) {
                    return new Ret(null);
                }
                Map<String, Object> v = m(s.get("value"));
                String rt = (String) m(method.get("ret")).get("type");
                if (rt.startsWith("[")) {
                    if (v.get("k").equals("const")) {
                        throw new ModelCrash("a null result: the value model has none");
                    }
                    String x = (String) m(v.get("place")).get("name");
                    note(s, x);
                    DB b = refs.get(x);
                    if (b == null) {
                        throw new ModelCrash("a null result: the value model has none");
                    }
                    return new Ret(resolve(b).copy());
                }
                return new Ret(eval(v));
            }
            case "if": {
                Map<String, Object> c = m(s.get("cond"));
                boolean holds;
                if (c.get("k").equals("cmp")) {
                    holds = cmp(c);
                } else {
                    Map<String, Object> arg = m(c.get("arg"));
                    boolean isnull;
                    if (arg.get("k").equals("const")) {
                        isnull = true;
                    } else {
                        String x = (String) m(arg.get("place")).get("name");
                        note(s, x);
                        isnull = refs.get(x) == null;
                    }
                    holds = c.get("op").equals("isnull") ? isnull : !isnull;
                }
                return seq(l(holds ? s.get("then") : s.get("else")));
            }
            case "switch": {
                int sel = eval(s.get("selector"));
                for (Object c : l(s.get("cases"))) {
                    for (Object key : l(m(c).get("keys"))) {
                        if (Integer.parseInt((String) key) == sel) {
                            return seq(l(m(c).get("body")));
                        }
                    }
                }
                return seq(l(s.get("default")));
            }
            case "loop": {
                long id = (Long) s.get("id");
                while (true) {
                    Object c = seq(l(s.get("body")));
                    if (c == NORMAL) {
                        continue;
                    }
                    if (c instanceof Cnt k && k.id == id) {
                        continue;
                    }
                    if (c instanceof Brk b && b.id == id) {
                        return NORMAL;
                    }
                    return c;
                }
            }
            case "block": {
                long id = (Long) s.get("id");
                Object c = seq(l(s.get("body")));
                if (c instanceof Brk b && b.id == id) {
                    return NORMAL;
                }
                return c;
            }
            case "break":
                return new Brk((Long) s.get("target"));
            case "continue":
                return new Cnt((Long) s.get("target"));
            case "outlined":
                return seq(outlines.get((Long) s.get("outline")));
            default:
                throw new ModelCrash("statement " + s.get("k"));
        }
    }

    private void assign(Map<String, Object> s) {
        String x = (String) s.get("local");
        Map<String, Object> v = m(s.get("value"));
        boolean ref = types.get(x).startsWith("[");
        switch ((String) v.get("k")) {
            case "const":
                if (ref) {
                    refs.put(x, null);
                } else {
                    ints.put(x, eval(v));
                }
                return;
            case "load": {
                Map<String, Object> pl = m(v.get("place"));
                if (pl.get("k").equals("local")) {
                    String y = (String) pl.get("name");
                    if (ref) {
                        refs.put(x, refs.get(y));
                    } else {
                        ints.put(x, ints.get(y));
                    }
                    return;
                }
                String a = (String) m(pl.get("array")).get("name");
                note(s, a);
                int i = eval(pl.get("index"));
                DB ba = refs.get(a);
                Tree t = resolve(ba);
                if (i < 0 || i >= t.length()) {
                    throw new ModelCrash("heap read out of range");
                }
                if (ref) {
                    List<Object> es = new ArrayList<>(ba.exprs);
                    es.add(pl.get("index"));
                    refs.put(x, new DB(ba.root, es));
                } else {
                    ints.put(x, t.leaf[i]);
                }
                return;
            }
            case "newarray": {
                int n = eval(v.get("length"));
                String root = allocRoot.get(s);
                roots.put(root, Tree.alloc((String) v.get("type"), new int[] {n}, 0));
                refs.put(x, new DB(root, List.of()));
                return;
            }
            case "multianewarray": {
                List<Object> ls = l(v.get("lengths"));
                int[] dims = new int[ls.size()];
                for (int k = 0; k < dims.length; k++) {
                    dims[k] = eval(ls.get(k));
                }
                String root = allocRoot.get(s);
                roots.put(root, Tree.alloc((String) v.get("type"), dims, 0));
                refs.put(x, new DB(root, List.of()));
                return;
            }
            default:
                ints.put(x, eval(v));
        }
    }

    private void store(Map<String, Object> s) {
        Map<String, Object> pl = m(s.get("place"));
        String a = (String) m(pl.get("array")).get("name");
        note(s, a);
        int i = eval(pl.get("index"));
        Map<String, Object> v = m(s.get("value"));
        DB ba = refs.get(a);
        Tree t = resolve(ba);
        if (i < 0 || i >= t.length()) {
            throw new ModelCrash("store out of range");
        }
        if (t.leaf != null) {
            t.leaf[i] = eval(v);
            return;
        }
        if (v.get("k").equals("const")) {
            throw new ModelCrash("a null row: a tree holds no null (section 2)");
        }
        String x = (String) m(v.get("place")).get("name");
        note(s, x);
        DB bt = refs.get(x);
        if (bt != null && bt.exprs.isEmpty() && bt.root.startsWith("A") && roots.containsKey(bt.root)) {
            // the move
            Tree moved = roots.remove(bt.root);
            List<Object> es = new ArrayList<>(ba.exprs);
            es.add(pl.get("index"));
            DB slot = new DB(ba.root, es);
            t.rows[i] = moved;
            for (Map.Entry<String, DB> e : refs.entrySet()) {
                DB b = e.getValue();
                if (b != null && b.root.equals(bt.root)) {
                    List<Object> ns = new ArrayList<>(slot.exprs);
                    ns.addAll(b.exprs);
                    e.setValue(new DB(slot.root, ns));
                }
            }
        } else {
            // not in the value model: what a naive model does, a copy of the value
            if (bt == null) {
                throw new ModelCrash("a null row: a tree holds no null (section 2)");
            }
            t.rows[i] = resolve(bt).copy();
        }
    }
}
