import achates.ir.Ir;
import achates.own.Bound;
import achates.own.Checked;
import achates.own.MethodResolution;
import achates.own.OwnChecker;
import achates.own.PathStep;
import achates.own.Root;
import achates.own.StatementFacts;
import achates.own.StmtAddr;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;

/**
 * M4-T4b reviewer step: what the emitter reads from the checker (docs/ownership.md section 9; docs/naming.md, "Objects, calls and
 * exceptions (M4)"), taken from the product checker itself and handed to the second emitter of the M4-T4a review (Reemit4) through
 * its {@link Reemit4.Facts}: the type class of each class record, the manifest entry of each method and the resolution of each accepted
 * method. The emitter "runs the checker on the document and reads the resolution of the same analysis" (section 9), so the reading of
 * the emitter's text is judged on the facts the product emitter is given; whether those facts are the text's is the checker's review
 * (M4-T1d, M4-T2b, M4-T16d), and {@code Flow objects} compares them with the M4-T4a stand-in (Facts4) where that one reads the document.
 *
 * <p>The resolution is keyed by the product's statement address ({@link StmtAddr}: the body or an outline, then the index into an array
 * and the choice of array inside a statement, in turn); this class walks the same addresses over the maps of the JSON reader, so an
 * entry lands on the node Reemit4 asks about (by identity: two statements with the same text are two nodes). A path's index expression
 * is written by the IR writer's own node writer (by reflection: {@code IrWriter.node}) and read back as a map, the form Reemit4 renders.
 */
public final class CheckerFacts implements Reemit4.Facts {
    static Map<String, Object> m(Object o) { return Reemit4.m(o); }
    static List<Object> l(Object o) { return Reemit4.l(o); }

    public final Checked checked;
    final Map<String, String> typeClasses = new HashMap<>();
    final Map<String, Map<String, Object>> manifest = new HashMap<>();
    final Map<String, Map<Object, Reemit4.Entry>> resolutions = new HashMap<>();
    final Map<String, Map<String, Object>> methods = new HashMap<>();

    /** The checker on the bytes of a valid document, {@code document} the same bytes as the maps of a JSON reader. */
    public CheckerFacts(byte[] bytes, Map<String, Object> document) throws Exception {
        checked = OwnChecker.check(bytes);
        for (var e : checked.classes().entrySet()) typeClasses.put(e.getKey(), e.getValue().name().toLowerCase(java.util.Locale.ROOT));
        Map<String, Object> man = Spec2.m(Spec2.Json.parse(new String(checked.manifestBytes(), StandardCharsets.UTF_8)));
        for (Object e : Spec2.l(man.get("methods"))) manifest.put((String) m(e).get("id"), m(e));
        for (Object x : l(document.get("methods"))) methods.put((String) m(x).get("id"), m(x));
        for (var e : checked.resolutions().entrySet()) resolutions.put(e.getKey(), resolution(methods.get(e.getKey()), e.getValue()));
    }

    @Override public String typeClass(String cls) {
        String t = typeClasses.get(cls);
        if (t == null) throw new IllegalStateException("the checker gives no type class for the record " + cls);
        return t;
    }
    @Override public Map<String, Object> manifest(String id) {
        Map<String, Object> e = manifest.get(id);
        if (e == null) throw new IllegalStateException("no manifest entry for " + id);
        return e;
    }
    @Override public Map<Object, Reemit4.Entry> resolution(String id) {
        Map<Object, Reemit4.Entry> r = resolutions.get(id);
        if (r == null) throw new IllegalStateException("no resolution for " + id + " (not accepted)");
        return r;
    }

    /**
     * M6-T1c reviewer step (O1): the checker's callable information (docs/ownership.md section 9; {@code Checked.callable}: every method in
     * S*, a marker helper with a rejected entry included), as {"lean", "writes"}; null outside S*.
     */
    @Override public Map<String, Object> callable(String id) {
        Checked.Callable c = checked.callable().get(id);
        if (c == null) return null;
        Map<String, Object> out = new HashMap<>();
        out.put("lean", c.lean());
        out.put("writes", new ArrayList<Object>(c.writes()));
        return out;
    }
    @Override public java.util.Set<String> callableIds() { return new java.util.TreeSet<>(checked.callable().keySet()); }

    /** The manifest's text as the checker writes it. */
    public String manifestText() { return new String(checked.manifestBytes(), StandardCharsets.UTF_8); }

    // ------------------------------------------------------------------ the resolution, on the nodes of the maps

    Map<Object, Reemit4.Entry> resolution(Map<String, Object> method, MethodResolution r) throws Exception {
        Map<Object, Reemit4.Entry> out = new IdentityHashMap<>();
        for (var e : r.statements().entrySet()) {
            Object stmt = node(method, e.getKey());
            StatementFacts f = e.getValue();
            Reemit4.Entry en = new Reemit4.Entry();
            for (var u : f.uses().entrySet()) en.bind.put(u.getKey(), binding(u.getValue()));
            if (f.copies()) en.move = "copy";
            else if (f.moves().isPresent()) en.move = root(f.moves().get());
            if (f.allocates().isPresent()) en.alloc = root(f.allocates().get());
            Object call = callOf(stmt);
            if (call != null) {
                en.callArgs = new ArrayList<>();
                Map<String, Object> callee = methods.get((String) m(call).get("target"));
                List<Object> cparams = callee == null ? null : l(callee.get("params"));
                List<Object> args = Reemit4.arr(call, "args");
                for (int i = 0; i < args.size(); i++) {
                    Object a = args.get(i);
                    String pt = cparams != null ? (String) m(cparams.get(i)).get("type") : null;
                    boolean ref = pt != null ? Reemit4.isRefType(pt) : refArg(method, a);
                    if (!ref) { en.callArgs.add(null); continue; }
                    if (Reemit4.k(a).equals("const")) { en.callArgs.add(Reemit4.Binding.NULL); continue; }
                    String local = Reemit4.placeLocal(m(a).get("place"));
                    Reemit4.Binding b = en.bind.get(local);
                    if (b == null) throw new IllegalStateException(method.get("id") + ": the resolution has no binding of the argument " + local + " at " + e.getKey());
                    en.callArgs.add(b);
                }
            }
            out.put(stmt, en);
        }
        return out;
    }

    static boolean refArg(Map<String, Object> method, Object a) {
        if (Reemit4.k(a).equals("const")) return Reemit4.isRefType((String) m(a).get("type"));
        if (!Reemit4.isLoadOf(a, "local")) return false;
        String name = Reemit4.placeLocal(m(a).get("place"));
        for (String key : List.of("params", "locals")) for (Object p : l(method.get(key))) if (m(p).get("name").equals(name)) return Reemit4.isRefType((String) m(p).get("type"));
        return false;
    }

    static Object callOf(Object stmt) {
        Map<String, Object> s = m(stmt);
        String k = Reemit4.k(stmt);
        if (k.equals("call")) return s.get("call") != null ? s.get("call") : stmt;
        if (k.equals("assign") && Reemit4.isCall(s.get("value"))) return s.get("value");
        return null;
    }

    /** The node at a statement address: the body or the outline, an index, then the array inside the statement (then 0 / else 1;
     *  case k / default = the number of cases; the body of a loop or a block), and so on. */
    static Object node(Map<String, Object> method, StmtAddr a) {
        List<Object> list;
        if (a.outline() < 0) list = l(method.get("body"));
        else {
            list = null;
            for (Object o : Reemit4.arr(method, "outlines")) if (Reemit4.num(o, "id") == a.outline()) list = l(m(o).get("body"));
            if (list == null) throw new IllegalStateException(method.get("id") + ": no outline " + a.outline());
        }
        List<Integer> steps = a.steps();
        Object stmt = null;
        for (int i = 0; i < steps.size(); i++) {
            if (i % 2 == 0) { stmt = list.get(steps.get(i)); continue; }
            int which = steps.get(i);
            switch (Reemit4.k(stmt)) {
                case "if" -> list = Reemit4.arr(stmt, which == 0 ? "then" : "else");
                case "switch" -> {
                    List<Object> cases = Reemit4.arr(stmt, "cases");
                    list = which < cases.size() ? Reemit4.arr(cases.get(which), "body") : Reemit4.arr(stmt, "default");
                }
                case "loop", "block" -> list = Reemit4.arr(stmt, "body");
                default -> throw new IllegalStateException(method.get("id") + ": the address " + a + " goes into a " + Reemit4.k(stmt));
            }
        }
        if (stmt == null || steps.size() % 2 == 0) throw new IllegalStateException(method.get("id") + ": " + a + " is not the address of a statement");
        return stmt;
    }

    static String root(Root r) {
        // M5-T1b reviewer step: S(F) has no index, and "A0" would read it as the first allocation. M5-T1c reviewer step: Reemit4's own form of S(F)
        if (r.frozen()) { Ir.FieldKey k = r.constant().orElseThrow(); return Reemit4.staticRoot(k.className(), k.name(), k.type().descriptor()); }
        return (r.parameter() ? "P" : "A") + r.index();
    }

    static Reemit4.Binding binding(Bound b) throws Exception {
        if (b instanceof Bound.Null) return Reemit4.Binding.NULL;
        // M6-T1e reviewer step: M(p) (docs/ownership.md section 9, "M6 resolution and emission"): Reemit4 reads it at a null test only
        if (b instanceof Bound.Maybe mb) { Reemit4.Binding r = binding(new Bound.Ref(mb.path())); return Reemit4.Binding.maybe(r.root(), r.steps()); }
        achates.own.Path p = ((Bound.Ref) b).path();
        List<Reemit4.Step> steps = new ArrayList<>();
        for (PathStep s : p.parts()) {
            switch (s) {
                case PathStep.Index i -> steps.add(Reemit4.Step.idx(expr(i.expr())));
                case PathStep.Field f -> steps.add(Reemit4.Step.fld(f.name()));
            }
        }
        return Reemit4.Binding.path(root(p.root()), steps);
    }

    static Method NODE;
    static Object WRITER;
    /**
     * An IR expression as the maps of the JSON reader: the IR writer's own text of the node, read back. M12-T4 sets before the gate: the
     * writer's node is an instance method since M12-T4 (its projection flag, design m12-t1 section 7); the full canonical text is the
     * instance with the flag off, as {@code IrWriter.text} makes it.
     */
    static Object expr(Ir.Expr e) throws Exception {
        if (NODE == null) {
            NODE = achates.ir.IrWriter.class.getDeclaredMethod("node", StringBuilder.class, Object.class);
            NODE.setAccessible(true);
            if (!java.lang.reflect.Modifier.isStatic(NODE.getModifiers())) {
                var make = achates.ir.IrWriter.class.getDeclaredConstructor(boolean.class);
                make.setAccessible(true);
                WRITER = make.newInstance(false);
            }
        }
        StringBuilder sb = new StringBuilder();
        NODE.invoke(WRITER, sb, e);
        return Spec2.Json.parse(sb.toString());
    }
}
