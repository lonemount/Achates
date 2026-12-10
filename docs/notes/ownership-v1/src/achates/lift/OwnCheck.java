package achates.lift;

import static achates.lift.Json.l;
import static achates.lift.Json.m;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;

/**
 * SCRATCH, M3-T3a: a prototype of the checker of docs/ownership.md sections 4 and 5, over the kit's JSON IR (maps). It is a literal reading of the
 * text, written to find the places where the text is wrong or unclear, and it is not code to copy into frontend/own.
 */
final class OwnCheck {
    /** A planted fault, from the environment: the harness must see each one (RunOwn). */
    static final String MUT = System.getenv("OWN_MUT") == null ? "" : System.getenv("OWN_MUT");

    // ------------------------------------------------------------------ the domain (section 4)

    /** A path: a root ("P<k>" or "A<n>") and index expressions (IR expression maps, compared as trees). */
    record Path(String root, List<Object> steps) {
        Path plus(Object e) {
            List<Object> s = new ArrayList<>(steps);
            s.add(e);
            return new Path(root, s);
        }

        Path append(List<Object> rest) {
            List<Object> s = new ArrayList<>(steps);
            s.addAll(rest);
            return new Path(root, s);
        }

        boolean rootedAtParam() {
            return root.startsWith("P");
        }

        @Override
        public String toString() {
            StringBuilder sb = new StringBuilder(root);
            for (Object e : steps) {
                sb.append('[').append(e).append(']');
            }
            return sb.toString();
        }
    }

    /** A binding: nullable, paths, stale. */
    record Bind(boolean nullable, Set<Path> paths, boolean stale) {
        static final Bind NONE = new Bind(false, Set.of(), false);
        static final Bind NULL = new Bind(true, Set.of(), false);

        static Bind ref(Path p) {
            return new Bind(false, Set.of(p), false);
        }

        Bind join(Bind o) {
            Set<Path> ps = new LinkedHashSet<>(paths);
            ps.addAll(o.paths);
            return new Bind(nullable || o.nullable, ps, stale || o.stale);
        }

        boolean isNull() {
            return nullable && paths.isEmpty() && !stale;
        }

        boolean isRef() {
            return !nullable && paths.size() == 1 && !stale;
        }

        Path path() {
            return paths.iterator().next();
        }

        Bind makeStale() {
            return new Bind(nullable, paths, true);
        }

        @Override
        public String toString() {
            if (isNull()) {
                return "null";
            }
            if (isRef()) {
                return path().toString();
            }
            return "UNUSABLE{" + (nullable ? "null," : "") + (stale ? "stale," : "") + paths + "}";
        }
    }

    /** The state before a statement: bindings of the reference locals, or unreachable. */
    static final class State {
        final Map<String, Bind> m;

        State(Map<String, Bind> m) {
            this.m = m;
        }

        static final State BOT = new State(null);

        boolean bot() {
            return m == null;
        }

        Bind get(String x) {
            Bind b = m.get(x);
            return b == null ? Bind.NONE : b;
        }

        State with(String x, Bind b) {
            Map<String, Bind> n = new LinkedHashMap<>(m);
            n.put(x, b);
            return new State(n);
        }

        State join(State o) {
            if (bot()) {
                return o;
            }
            if (o.bot()) {
                return this;
            }
            Map<String, Bind> n = new LinkedHashMap<>();
            Set<String> keys = new LinkedHashSet<>(m.keySet());
            keys.addAll(o.m.keySet());
            for (String k : keys) {
                n.put(k, get(k).join(o.get(k)));
            }
            return new State(n);
        }

        @Override
        public boolean equals(Object o) {
            return o instanceof State s && java.util.Objects.equals(m, s.m);
        }

        @Override
        public int hashCode() {
            return java.util.Objects.hashCode(m);
        }
    }

    // ------------------------------------------------------------------ the result

    static final class Result {
        String id;
        boolean accepted;
        final TreeSet<String> reasons = new TreeSet<>();   // "CODE" or "CODE:detail" (lines are kept apart)
        final TreeSet<String> reasonLines = new TreeSet<>();
        final TreeSet<Integer> reads = new TreeSet<>();
        final TreeSet<Integer> writes = new TreeSet<>();
        String retKind;
        /** statement (identity) to local to the binding string at that use */
        final IdentityHashMap<Object, Map<String, String>> resolution = new IdentityHashMap<>();
        final IdentityHashMap<Object, String> allocRoot = new IdentityHashMap<>();
        final Set<Object> moves = java.util.Collections.newSetFromMap(new IdentityHashMap<>());
        final TreeSet<String> callees = new TreeSet<>();
        final List<String[]> calls = new ArrayList<>();

        @Override
        public String toString() {
            return id + (accepted ? " ACCEPT reads=" + reads + " writes=" + writes + " ret=" + retKind : " REJECT " + reasonLines);
        }
    }

    // ------------------------------------------------------------------ the analysis

    private final Map<String, Object> method;
    private final Map<String, String> types = new LinkedHashMap<>();
    private final List<String> paramNames = new ArrayList<>();
    private final Map<Long, List<Object>> outlines = new TreeMap<>();
    private final Result res = new Result();
    private boolean report = true;
    private final Map<Long, State> brk = new TreeMap<>();
    private final Map<Long, State> cont = new TreeMap<>();
    private int allocs = 0;
    private final String retType;

    private OwnCheck(Map<String, Object> method) {
        this.method = method;
        res.id = (String) method.get("id");
        for (Object p : l(method.get("params"))) {
            Map<String, Object> pm = m(p);
            paramNames.add((String) pm.get("name"));
            types.put((String) pm.get("name"), (String) pm.get("type"));
        }
        for (Object p : l(method.get("locals"))) {
            Map<String, Object> pm = m(p);
            types.put((String) pm.get("name"), (String) pm.get("type"));
        }
        retType = (String) m(method.get("ret")).get("type");
        if (method.containsKey("outlines")) {
            for (Object o : l(method.get("outlines"))) {
                outlines.put((Long) m(o).get("id"), l(m(o).get("body")));
            }
        }
    }

    static Result check(Map<String, Object> method) {
        if (method.containsKey("refused")) {
            Result r = new Result();
            r.id = (String) method.get("id");
            r.accepted = false;
            for (Object x : l(method.get("refused"))) {
                r.reasons.add(m(x).get("code") + (m(x).containsKey("detail") ? ":" + m(x).get("detail") : ""));
                r.reasonLines.add(String.valueOf(m(x)));
            }
            return r;
        }
        OwnCheck c = new OwnCheck(method);
        c.run();
        return c.res;
    }

    /** Section 8, "Callees": the methods the checker accepts are the largest set closed under the callees. */
    static Map<String, Result> checkDocument(Map<String, Object> doc) {
        Map<String, Result> rs = new LinkedHashMap<>();
        for (Object o : l(doc.get("methods"))) {
            Result r = check(m(o));
            rs.put(r.id, r);
        }
        Set<String> accepted = new LinkedHashSet<>();
        for (Result r : rs.values()) {
            if (r.accepted) {
                accepted.add(r.id);
            }
        }
        boolean changed = true;
        while (changed) {
            changed = false;
            for (String id : new ArrayList<>(accepted)) {
                for (String c : rs.get(id).callees) {
                    if (!accepted.contains(c)) {
                        accepted.remove(id);
                        changed = true;
                        break;
                    }
                }
            }
        }
        for (Result r : rs.values()) {
            if (r.accepted && !accepted.contains(r.id)) {
                r.accepted = false;
                for (String[] call : r.calls) {
                    if (!accepted.contains(call[0])) {
                        r.reasons.add("UNKNOWN_EXTERNAL:" + call[0]);
                        r.reasonLines.add("UNKNOWN_EXTERNAL:" + call[0] + "@" + call[1]);
                    }
                }
            }
        }
        return rs;
    }

    private boolean isRef(String x) {
        String t = types.get(x);
        return t != null && t.startsWith("[");
    }

    private int paramPos(String x) {
        return paramNames.indexOf(x);
    }

    private void run() {
        Map<String, Bind> init = new LinkedHashMap<>();
        for (int k = 0; k < paramNames.size(); k++) {
            String n = paramNames.get(k);
            if (isRef(n)) {
                init.put(n, Bind.ref(new Path("P" + k, List.of())));
            }
        }
        for (Map.Entry<String, String> e : types.entrySet()) {
            if (e.getValue().startsWith("[") && !init.containsKey(e.getKey())) {
                init.put(e.getKey(), Bind.NONE);
            }
        }
        assignAllocs(l(method.get("body")));
        collectCalls(l(method.get("body")));
        for (List<Object> b : outlines.values()) {
            assignAllocs(b);
            collectCalls(b);
        }
        seq(l(method.get("body")), new State(init));
        res.accepted = res.reasonLines.isEmpty();
        res.retKind = retType.equals("V") ? "void" : retType.startsWith("[") ? "fresh" : "value";
    }

    /**
     * Section 8, "Callees": the callees of a method are the targets of every {@code call} of its IR, in the body and in the
     * bodies of its outlines, whatever the state of the analysis at the statement (a statement in the state ⊥ included): they are
     * read from the IR with no analysis, as the hazards are. A call is a statement or the whole value of an assign (V-CALL-1,
     * docs/ir-spec.md 3.2 and 3.3), so that is where this looks; a reason of the closure is at the line of the statement.
     */
    private void collectCalls(List<Object> stmts) {
        for (Object o : stmts) {
            Map<String, Object> s = m(o);
            String k = (String) s.get("k");
            Map<String, Object> call = null;
            if (k.equals("call")) {
                call = s;
            } else if (k.equals("assign") && Json.k(s.get("value")).equals("call")) {
                call = m(s.get("value"));
            }
            if (call != null) {
                res.callees.add((String) call.get("target"));
                res.calls.add(new String[] {(String) call.get("target"), String.valueOf(s.get("line"))});
            } else if (k.equals("if")) {
                collectCalls(l(s.get("then")));
                collectCalls(l(s.get("else")));
            } else if (k.equals("loop") || k.equals("block")) {
                collectCalls(l(s.get("body")));
            } else if (k.equals("switch")) {
                for (Object c : l(s.get("cases"))) {
                    collectCalls(l(m(c).get("body")));
                }
                collectCalls(l(s.get("default")));
            }
        }
    }

    private void assignAllocs(List<Object> stmts) {
        for (Object o : stmts) {
            Map<String, Object> s = m(o);
            String k = (String) s.get("k");
            if (k.equals("assign")) {
                Object v = s.get("value");
                String vk = Json.k(v);
                if (vk.equals("newarray") || vk.equals("multianewarray")) {
                    res.allocRoot.put(s, "A" + allocs++);
                }
            } else if (k.equals("if")) {
                assignAllocs(l(s.get("then")));
                assignAllocs(l(s.get("else")));
            } else if (k.equals("loop") || k.equals("block")) {
                assignAllocs(l(s.get("body")));
            } else if (k.equals("switch")) {
                for (Object c : l(s.get("cases"))) {
                    assignAllocs(l(m(c).get("body")));
                }
                assignAllocs(l(s.get("default")));
            }
        }
    }

    private void rep(String code, String detail, Map<String, Object> stmt) {
        if (!report) {
            return;
        }
        res.reasons.add(code + (detail == null ? "" : ":" + detail));
        res.reasonLines.add(code + (detail == null ? "" : ":" + detail) + "@" + stmt.get("line"));
    }

    private void readRoot(Path p) {
        if (report && p.rootedAtParam()) {
            res.reads.add(Integer.parseInt(p.root().substring(1)));
        }
    }

    private void writeRoot(Path p) {
        if (report && p.rootedAtParam()) {
            res.writes.add(Integer.parseInt(p.root().substring(1)));
        }
    }

    // ---- expression helpers

    static void mentions(Object e, Set<String> out) {
        if (e instanceof Map<?, ?> mm) {
            if ("local".equals(mm.get("k"))) {
                out.add((String) mm.get("name"));
            }
            for (Object v : mm.values()) {
                mentions(v, out);
            }
        } else if (e instanceof List<?> ll) {
            for (Object v : ll) {
                mentions(v, out);
            }
        }
    }

    private static void collectAlen(Object e, List<String> out) {
        if (e instanceof Map<?, ?> mm) {
            if ("alen".equals(mm.get("k"))) {
                out.add((String) m(mm.get("array")).get("name"));
            }
            for (Object v : mm.values()) {
                collectAlen(v, out);
            }
        } else if (e instanceof List<?> ll) {
            for (Object v : ll) {
                collectAlen(v, out);
            }
        }
    }

    /**
     * Section 4, "Index expressions": a path may mention a reference local only through `alen`, and only a local bound to `Ref((P(k)))`, a
     * parameter's own array with no step: its length is the same whatever else happens, so the expression has no other dependence.
     */
    private boolean indexOk(Object e, State st) {
        if (MUT.equals("noindexok")) {
            return true;
        }
        List<String> as = new ArrayList<>();
        collectAlen(e, as);
        for (String a : as) {
            Bind b = st.get(a);
            if (!(b.isRef() && b.path().rootedAtParam() && b.path().steps().isEmpty())) {
                return false;
            }
        }
        return true;
    }

    /** Uses of `alen(x)` inside an expression: a use of x and a read of its root. */
    private void alens(Object e, State st, Map<String, Object> stmt) {
        List<String> as = new ArrayList<>();
        collectAlen(e, as);
        for (String a : as) {
            Bind b = use(a, st, stmt);
            if (b.isRef()) {
                readRoot(b.path());
            }
        }
    }

    // ---- uses

    /** A use of x: classified; unusable bindings are reported. Returns the binding as it is. */
    private Bind use(String x, State st, Map<String, Object> stmt) {
        Bind b = st.get(x);
        if (report) {
            res.resolution.computeIfAbsent(stmt, k -> new TreeMap<>()).put(x, b.toString());
        }
        if (b.isRef() || b.isNull()) {
            return b;
        }
        if (b.stale() || (b.paths().size() >= 2 && !MUT.equals("nojoin"))) {
            rep("AMBIGUOUS_PATH", null, stmt);
        }
        if (b.nullable() && !b.paths().isEmpty() && !MUT.equals("nomaybenull")) {
            rep("NULL_ELEMENTS", null, stmt);
        }
        return b;
    }

    // ---- statements

    private State seq(List<Object> stmts, State st) {
        for (Object o : stmts) {
            st = stmt(m(o), st);
        }
        return st;
    }

    private State stmt(Map<String, Object> s, State st) {
        if (st.bot()) {
            return st;
        }
        switch ((String) s.get("k")) {
            case "assign":
                return assign(s, st);
            case "store":
                return store(s, st);
            case "check.nonnull": {
                Bind b = use((String) m(s.get("place")).get("name"), st, s);
                return b.isNull() ? State.BOT : st;
            }
            case "check.index": {
                String a = (String) m(s.get("array")).get("name");
                alens(s.get("index"), st, s);
                Bind b = use(a, st, s);
                if (b.isRef()) {
                    readRoot(b.path());
                }
                return b.isNull() ? State.BOT : st;
            }
            case "check.newsize":
                alens(s.get("length"), st, s);
                return st;
            case "check.divisor":
                alens(s.get("divisor"), st, s);
                return st;
            case "call":
                alens(s.get("args"), st, s);
                return st;
            case "return": {
                if (!s.containsKey("value")) {
                    return State.BOT;
                }
                Map<String, Object> v = m(s.get("value"));
                if (retType.startsWith("[")) {
                    if (v.get("k").equals("const")) {
                        if (!MUT.equals("nonullret")) {
                            rep("NULL_ELEMENTS", null, s);
                        }
                    } else {
                        Bind b = use((String) m(v.get("place")).get("name"), st, s);
                        if (b.isRef() && b.path().rootedAtParam() && !MUT.equals("noaliasreturn")) {
                            rep("ALIAS_RETURN", null, s);
                        } else if (b.isNull()) {
                            rep("NULL_ELEMENTS", null, s);
                        }
                    }
                } else {
                    alens(v, st, s);
                }
                return State.BOT;
            }
            case "if":
                return ifStmt(s, st);
            case "switch": {
                alens(s.get("selector"), st, s);
                State out = State.BOT;
                for (Object c : l(s.get("cases"))) {
                    out = out.join(seq(l(m(c).get("body")), st));
                }
                return out.join(seq(l(s.get("default")), st));
            }
            case "loop":
                return loop(s, st);
            case "block": {
                long id = (Long) s.get("id");
                brk.remove(id);
                State end = seq(l(s.get("body")), st);
                State out = end.join(brk.getOrDefault(id, State.BOT));
                brk.remove(id);
                return out;
            }
            case "break": {
                long t = (Long) s.get("target");
                brk.put(t, brk.getOrDefault(t, State.BOT).join(st));
                return State.BOT;
            }
            case "continue": {
                long t = (Long) s.get("target");
                cont.put(t, cont.getOrDefault(t, State.BOT).join(st));
                return State.BOT;
            }
            case "outlined":
                return seq(outlines.get((Long) s.get("outline")), st);
            default:
                throw new IllegalStateException("statement " + s.get("k"));
        }
    }

    private static void restore(Map<Long, State> target, Map<Long, State> snapshot) {
        target.clear();
        target.putAll(snapshot);
    }

    private State loop(Map<String, Object> s, State in) {
        long id = (Long) s.get("id");
        List<Object> body = l(s.get("body"));
        boolean saved = report;
        State head = in;
        // A statement in a loop is judged with the state that the fixpoint gives it (section 5), so a break or a continue
        // whose target is outside the loop sends the state of the last pass only: the sends that the passes before it made
        // are dropped, as the loop's own are.
        Map<Long, State> brk0 = new TreeMap<>(brk);
        Map<Long, State> cont0 = new TreeMap<>(cont);
        report = false;
        while (true) {
            restore(brk, brk0);
            restore(cont, cont0);
            brk.remove(id);
            cont.remove(id);
            State end = seq(body, head);
            State back = end.join(cont.getOrDefault(id, State.BOT));
            State nh = in.join(back);
            if (nh.equals(head)) {
                break;
            }
            head = nh;
        }
        report = saved;
        restore(brk, brk0);
        restore(cont, cont0);
        brk.remove(id);
        cont.remove(id);
        seq(body, head);
        State out = brk.getOrDefault(id, State.BOT);
        brk.remove(id);
        cont.remove(id);
        return out;
    }

    private State ifStmt(Map<String, Object> s, State st) {
        Map<String, Object> c = m(s.get("cond"));
        State thenSt = st;
        State elseSt = st;
        if (c.get("k").equals("cmp")) {
            alens(c.get("left"), st, s);
            alens(c.get("right"), st, s);
        } else {
            boolean isnull = c.get("op").equals("isnull");
            Map<String, Object> arg = m(c.get("arg"));
            Boolean definitelyNull = null;
            if (arg.get("k").equals("const")) {
                definitelyNull = true;
            } else {
                Bind b = use((String) m(arg.get("place")).get("name"), st, s);
                if (b.isNull()) {
                    definitelyNull = true;
                }
            }
            if (definitelyNull != null) {
                // the arm in which the argument is null keeps the state; the other is unreachable
                if (isnull) {
                    elseSt = State.BOT;
                } else {
                    thenSt = State.BOT;
                }
            }
        }
        State a = seq(l(s.get("then")), thenSt);
        State b = seq(l(s.get("else")), elseSt);
        return a.join(b);
    }

    private State assign(Map<String, Object> s, State st) {
        String x = (String) s.get("local");
        Map<String, Object> v = m(s.get("value"));
        String vk = (String) v.get("k");
        boolean ref = isRef(x);
        State out = st;
        if (vk.equals("const")) {
            if (ref) {
                out = st.with(x, Bind.NULL);
            }
        } else if (vk.equals("load")) {
            Map<String, Object> pl = m(v.get("place"));
            if (pl.get("k").equals("local")) {
                if (ref) {
                    out = st.with(x, st.get((String) pl.get("name")));
                }
            } else {
                String a = (String) m(pl.get("array")).get("name");
                Object idx = pl.get("index");
                alens(idx, st, s);
                Bind ba = use(a, st, s);
                String elemType = types.get(a).substring(1);
                if (elemType.startsWith("[")) {
                    Bind nb;
                    if (ba.isRef()) {
                        nb = Bind.ref(ba.path().plus(idx));
                        readRoot(ba.path());
                    } else {
                        Set<Path> ps = new LinkedHashSet<>();
                        for (Path p : ba.paths()) {
                            ps.add(p.plus(idx));
                        }
                        nb = new Bind(false, ps, ba.stale());
                    }
                    if (!indexOk(idx, st)) {
                        nb = nb.makeStale();
                    }
                    out = st.with(x, nb);
                } else if (ba.isRef()) {
                    readRoot(ba.path());
                }
            }
        } else if (vk.equals("newarray") || vk.equals("multianewarray")) {
            alens(v, st, s);
            String root = res.allocRoot.get(s);
            Map<String, Bind> n = new LinkedHashMap<>(st.m);
            for (Map.Entry<String, Bind> e : st.m.entrySet()) {
                if (!MUT.equals("noallockill") && !e.getKey().equals(x) && e.getValue().paths().stream().anyMatch(p -> p.root().equals(root))) {
                    n.put(e.getKey(), e.getValue().makeStale());
                }
            }
            n.put(x, Bind.ref(new Path(root, List.of())));
            out = new State(n);
        } else {
            alens(v, st, s);
        }
        // every binding with a path that mentions x: stale
        Map<String, Bind> n = new LinkedHashMap<>(out.m);
        for (Map.Entry<String, Bind> e : out.m.entrySet()) {
            if (!MUT.equals("nokillassign") && stepsMention(e.getValue(), x)) {
                n.put(e.getKey(), e.getValue().makeStale());
            }
        }
        return new State(n);
    }

    private static boolean stepsMention(Bind b, String x) {
        for (Path p : b.paths()) {
            for (Object e : p.steps()) {
                Set<String> ms = new HashSet<>();
                mentions(e, ms);
                if (ms.contains(x)) {
                    return true;
                }
            }
        }
        return false;
    }

    private static boolean mayEqual(Object e1, Object e2) {
        if (MUT.equals("coverexact")) {
            return e1.equals(e2);
        }
        if (e1 instanceof Map<?, ?> a && e2 instanceof Map<?, ?> b && "const".equals(a.get("k")) && "const".equals(b.get("k"))) {
            return a.equals(b);
        }
        return true;
    }

    private static boolean covered(Path q, Path p) {
        if (!q.root().equals(p.root()) || p.steps().size() < q.steps().size()) {
            return false;
        }
        for (int i = 0; i < q.steps().size(); i++) {
            if (!mayEqual(q.steps().get(i), p.steps().get(i))) {
                return false;
            }
        }
        return true;
    }

    private State store(Map<String, Object> s, State st) {
        Map<String, Object> pl = m(s.get("place"));
        String a = (String) m(pl.get("array")).get("name");
        Object idx = pl.get("index");
        Map<String, Object> v = m(s.get("value"));
        alens(idx, st, s);
        Bind ba = use(a, st, s);
        boolean rowStore = types.get(a).substring(1).startsWith("[");
        if (!rowStore) {
            alens(v, st, s);
            if (ba.isRef()) {
                writeRoot(ba.path());
            }
            return st;
        }
        if (v.get("k").equals("const")) {
            if (!MUT.equals("nonullstore")) {
                rep("NULL_ELEMENTS", null, s);
            }
            return st;
        }
        String t = (String) m(v.get("place")).get("name");
        Bind bt = use(t, st, s);
        if (bt.isNull()) {
            if (!MUT.equals("nonullstore")) {
                rep("NULL_ELEMENTS", null, s);
            }
            return st;
        }
        if (!bt.isRef()) {
            return st;
        }
        Path pt = bt.path();
        boolean owner = pt.root().startsWith("A") && pt.steps().isEmpty();
        if (!owner) {
            if (!MUT.equals("noaliasstore")) {
                rep("ALIAS_STORE", null, s);
            }
            return st;
        }
        if (!ba.isRef()) {
            return st;
        }
        // the move
        if (report) {
            res.moves.add(s);
        }
        if (!MUT.equals("nomovewrite")) {
            writeRoot(ba.path());
        }
        Path q = ba.path().plus(idx);
        boolean idxOk = indexOk(idx, st);
        Map<String, Bind> n = new LinkedHashMap<>();
        for (Map.Entry<String, Bind> e : st.m.entrySet()) {
            Bind b = e.getValue();
            boolean kill = false;
            for (Path p : b.paths()) {
                if (!p.root().equals(pt.root()) && covered(q, p)) {
                    kill = true;
                }
            }
            if (kill && !MUT.equals("nokillmove")) {
                b = b.makeStale();
            }
            Set<Path> ps = new LinkedHashSet<>();
            boolean rewritten = false;
            for (Path p : b.paths()) {
                boolean rw = p.root().equals(pt.root()) && !MUT.equals("norewrite");
                rewritten |= rw;
                ps.add(rw ? q.append(p.steps()) : p);
            }
            n.put(e.getKey(), new Bind(b.nullable(), ps, b.stale() || (rewritten && !idxOk)));
        }
        return new State(n);
    }
}
