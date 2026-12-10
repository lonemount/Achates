package achates.lift;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/** SCRATCH, M2-T1a: an interpreter of docs/ir-spec.md section 4 for structured IR (documents as JSON maps). */
final class Interp {
    static final class Throws extends RuntimeException {
        final String cls;

        Throws(String cls) {
            super(cls, null, false, false);
            this.cls = cls;
        }
    }

    static final class Diverges extends RuntimeException {
        Diverges(String why) {
            super(why, null, false, false);
        }
    }

    private static final int NORMAL = 0, BREAK = 1, CONTINUE = 2, RETURN = 3;

    private static final class C {
        final int kind;
        final long target;
        final Object value;

        C(int kind, long target, Object value) {
            this.kind = kind;
            this.target = target;
            this.value = value;
        }
    }

    private static final C OK = new C(NORMAL, 0, null);

    private final Map<String, Map<String, Object>> methods = new HashMap<>();
    long steps;
    long maxSteps = 4_000_000;
    int depth;
    int maxDepth = 2500;

    Interp(Map<String, Object> doc) {
        for (Object m : Json.l(doc.get("methods"))) {
            methods.put((String) Json.m(m).get("id"), Json.m(m));
        }
    }

    /** Args: Integer, Long, Boolean (for Z). Result: Integer, Long or Boolean. */
    Object invoke(String id, Object[] args) {
        Map<String, Object> m = methods.get(id);
        if (m == null || m.containsKey("refused")) {
            throw new AssertionError("call to a method that is not lifted: " + id);
        }
        if (++depth > maxDepth) {
            depth--;
            throw new Diverges("recursion too deep");
        }
        try {
            Map<String, Object> env = new HashMap<>();
            List<Object> params = Json.l(m.get("params"));
            for (int i = 0; i < params.size(); i++) {
                env.put((String) Json.m(params.get(i)).get("name"), args[i]);
            }
            C c = exec(Json.l(m.get("body")), env, m);
            if (c.kind != RETURN) {
                throw new AssertionError("a run ended without a return: " + id + " kind " + c.kind);
            }
            return c.value;
        } finally {
            depth--;
        }
    }

    private C exec(List<Object> stmts, Map<String, Object> env, Map<String, Object> m) {
        for (Object s : stmts) {
            C c = exec1(Json.m(s), env, m);
            if (c.kind != NORMAL) {
                return c;
            }
        }
        return OK;
    }

    private C exec1(Map<String, Object> s, Map<String, Object> env, Map<String, Object> m) {
        if (++steps > maxSteps) {
            throw new Diverges("steps");
        }
        switch (Json.k(s)) {
            case "assign" -> {
                Map<String, Object> v = Json.m(s.get("value"));
                Object val = "call".equals(v.get("k")) ? call(v, env) : eval(v, env);
                env.put((String) s.get("local"), val);
                return OK;
            }
            case "check.divisor" -> {
                Object d = eval(s.get("divisor"), env);
                if ((d instanceof Integer i && i == 0) || (d instanceof Long l && l == 0)) {
                    throw new Throws("java.lang.ArithmeticException");
                }
                return OK;
            }
            case "return" -> {
                return new C(RETURN, 0, eval(s.get("value"), env));
            }
            case "call" -> {
                call(s, env);
                return OK;
            }
            case "if" -> {
                return exec(Json.l(cond(Json.m(s.get("cond")), env) ? s.get("then") : s.get("else")), env, m);
            }
            case "switch" -> {
                int sel = (Integer) eval(s.get("selector"), env);
                for (Object c : Json.l(s.get("cases"))) {
                    for (Object key : Json.l(Json.m(c).get("keys"))) {
                        if (Integer.parseInt((String) key) == sel) {
                            return exec(Json.l(Json.m(c).get("body")), env, m);
                        }
                    }
                }
                return exec(Json.l(s.get("default")), env, m);
            }
            case "loop" -> {
                long id = (Long) s.get("id");
                while (true) {
                    if (++steps > maxSteps) {
                        throw new Diverges("steps");
                    }
                    C c = exec(Json.l(s.get("body")), env, m);
                    if (c.kind == NORMAL || (c.kind == CONTINUE && c.target == id)) {
                        continue;
                    }
                    if (c.kind == BREAK && c.target == id) {
                        return OK;
                    }
                    return c;
                }
            }
            case "block" -> {
                long id = (Long) s.get("id");
                C c = exec(Json.l(s.get("body")), env, m);
                return c.kind == BREAK && c.target == id ? OK : c;
            }
            case "break" -> {
                return new C(BREAK, (Long) s.get("target"), null);
            }
            case "continue" -> {
                return new C(CONTINUE, (Long) s.get("target"), null);
            }
            case "outlined" -> {
                long id = (Long) s.get("outline");
                for (Object o : Json.l(m.get("outlines"))) {
                    if ((Long) Json.m(o).get("id") == id) {
                        return exec(Json.l(Json.m(o).get("body")), env, m);
                    }
                }
                throw new AssertionError("no outline " + id);
            }
            default -> throw new AssertionError("statement " + s);
        }
    }

    private Object call(Map<String, Object> c, Map<String, Object> env) {
        String target = (String) c.get("target");
        List<Object> args = Json.l(c.get("args"));
        Object[] vals = new Object[args.size()];
        for (int i = 0; i < vals.length; i++) {
            vals[i] = eval(args.get(i), env);
        }
        Object r = invoke(target, vals);
        return r instanceof Boolean b ? (b ? 1 : 0) : r;
    }

    private boolean cond(Map<String, Object> c, Map<String, Object> env) {
        int a = (Integer) eval(c.get("left"), env);
        int b = (Integer) eval(c.get("right"), env);
        return switch ((String) c.get("op")) {
            case "icmpeq" -> a == b;
            case "icmpne" -> a != b;
            case "icmplt" -> a < b;
            case "icmpge" -> a >= b;
            case "icmpgt" -> a > b;
            case "icmple" -> a <= b;
            default -> throw new AssertionError(c);
        };
    }

    private Object eval(Object x, Map<String, Object> env) {
        Map<String, Object> e = Json.m(x);
        switch (Json.k(e)) {
            case "const" -> {
                String v = (String) e.get("value");
                return "I".equals(e.get("type")) ? (Object) Integer.parseInt(v) : (Object) Long.parseLong(v);
            }
            case "load" -> {
                Object v = env.get((String) Json.m(e.get("place")).get("name"));
                if (v == null) {
                    throw new AssertionError("read of unassigned " + e);
                }
                return v;
            }
            case "unop" -> {
                Object a = eval(e.get("arg"), env);
                return switch ((String) e.get("op")) {
                    case "ineg" -> (Object) (-(Integer) a);
                    case "lneg" -> (Object) (-(Long) a);
                    default -> throw new AssertionError(e);
                };
            }
            case "conv" -> {
                Object a = eval(e.get("arg"), env);
                return switch ((String) e.get("op")) {
                    case "i2l" -> (Object) (long) (Integer) a;
                    case "l2i" -> (Object) (int) (long) (Long) a;
                    case "ofBool" -> (Object) (((Boolean) a) ? 1 : 0);
                    case "toBool" -> (Object) ((((Integer) a) & 1) == 1);
                    default -> throw new AssertionError(e);
                };
            }
            case "binop" -> {
                Object l = eval(e.get("left"), env);
                Object r = eval(e.get("right"), env);
                return binop((String) e.get("op"), l, r);
            }
            default -> throw new AssertionError("expression " + e);
        }
    }

    private static Object binop(String op, Object l, Object r) {
        switch (op) {
            case "iadd": return (Integer) l + (Integer) r;
            case "isub": return (Integer) l - (Integer) r;
            case "imul": return (Integer) l * (Integer) r;
            case "idiv": if ((Integer) r == 0) throw new AssertionError("unguarded idiv by 0"); return (Integer) l / (Integer) r;
            case "irem": if ((Integer) r == 0) throw new AssertionError("unguarded irem by 0"); return (Integer) l % (Integer) r;
            case "iand": return (Integer) l & (Integer) r;
            case "ior": return (Integer) l | (Integer) r;
            case "ixor": return (Integer) l ^ (Integer) r;
            case "ishl": return (Integer) l << (Integer) r;
            case "ishr": return (Integer) l >> (Integer) r;
            case "iushr": return (Integer) l >>> (Integer) r;
            case "ladd": return (Long) l + (Long) r;
            case "lsub": return (Long) l - (Long) r;
            case "lmul": return (Long) l * (Long) r;
            case "ldiv": if ((Long) r == 0) throw new AssertionError("unguarded ldiv by 0"); return (Long) l / (Long) r;
            case "lrem": if ((Long) r == 0) throw new AssertionError("unguarded lrem by 0"); return (Long) l % (Long) r;
            case "land": return (Long) l & (Long) r;
            case "lor": return (Long) l | (Long) r;
            case "lxor": return (Long) l ^ (Long) r;
            case "lshl": return (Long) l << (Integer) r;
            case "lshr": return (Long) l >> (Integer) r;
            case "lushr": return (Long) l >>> (Integer) r;
            case "lcmp": return Long.compare((Long) l, (Long) r);
            default: throw new AssertionError(op);
        }
    }
}
