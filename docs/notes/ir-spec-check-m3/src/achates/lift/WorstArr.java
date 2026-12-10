package achates.lift;

import static achates.lift.Json.a;
import static achates.lift.Json.o;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/**
 * SCRATCH, M3-T1a: the deepest valid documents of M3 (3.5): 32 levels of switch cases around a statement of each new kind whose
 * expression is as deep as 3.4 allows. The claim of 3.5 is that none nests more than the 197 levels of JSON of M2.
 */
final class WorstArr {
    static Object ld(String n) {
        return o("k", "load", "place", o("k", "local", "name", n));
    }

    static Object negs(int n, Object e) {
        Object x = e;
        for (int i = 0; i < n; i++) {
            x = o("k", "unop", "op", "ineg", "arg", x);
        }
        return x;
    }

    static Object local(String n) {
        return o("k", "local", "name", n);
    }

    static List<Object> nest(int levels, List<Object> leaf) {
        List<Object> inner = leaf;
        for (int l = levels - 1; l >= 1; l--) {
            Object sw = o("k", "switch", "selector", ld("a"), "cases", a(o("keys", a("1"), "body", inner)), "default", new ArrayList<>());
            inner = a(sw);
        }
        return inner;
    }

    static Object elem(String array, Object index) {
        return o("k", "elem", "array", local(array), "index", index);
    }

    /** The statements of the innermost array for each kind. */
    static List<Object> leaf(String kind) {
        switch (kind) {
            case "heap read": {
                Object idx = negs(62, ld("a")); // depth 63, so the load of the elem is 64
                return a(o("k", "check.nonnull", "place", local("v")), o("k", "check.index", "array", local("v"), "index", idx),
                        o("k", "assign", "local", "r", "value", o("k", "load", "place", elem("v", idx))));
            }
            case "store": {
                Object idx = negs(63, ld("a")); // depth 64
                Object val = negs(63, ld("a"));
                return a(o("k", "check.nonnull", "place", local("v")), o("k", "check.index", "array", local("v"), "index", idx),
                        o("k", "store", "place", elem("v", idx), "value", val));
            }
            case "check.index": {
                Object idx = negs(63, ld("a"));
                return a(o("k", "check.nonnull", "place", local("v")), o("k", "check.index", "array", local("v"), "index", idx));
            }
            case "newarray": {
                Object len = negs(62, ld("a")); // depth 63: the node is 64
                return a(o("k", "check.newsize", "length", len), o("k", "assign", "local", "w", "value", o("k", "newarray", "type", "[I", "length", len)));
            }
            case "multianewarray": {
                Object n1 = negs(62, ld("a"));
                Object n2 = negs(62, ld("a"));
                return a(o("k", "check.newsize", "length", n1), o("k", "check.newsize", "length", n2),
                        o("k", "assign", "local", "m", "value", o("k", "multianewarray", "type", "[[I", "lengths", a(n1, n2))));
            }
            case "check.newsize": {
                return a(o("k", "check.newsize", "length", negs(63, ld("a"))));
            }
            case "nullcmp": {
                Object cond = o("k", "nullcmp", "op", "isnull", "arg", ld("v"));
                return a(o("k", "if", "cond", cond, "then", new ArrayList<>(), "else", new ArrayList<>()));
            }
            default:
                throw new IllegalArgumentException(kind);
        }
    }

    public static void main(String[] args) {
        int worst = 0;
        for (String kind : new String[] {"heap read", "store", "check.index", "newarray", "multianewarray", "check.newsize", "nullcmp"}) {
            for (int variant = 0; variant < 2; variant++) {
                List<Object> leaf = leaf(kind);
                Object init = o("k", "assign", "local", "r", "value", o("k", "const", "type", "I", "value", "0"));
                List<Object> locals = a(o("name", "r", "type", "I"));
                if (kind.equals("newarray")) {
                    locals.add(o("name", "w", "type", "[I"));
                }
                if (kind.equals("multianewarray")) {
                    locals.add(o("name", "m", "type", "[[I"));
                }
                List<Object> main = nest(32, leaf);
                List<Object> nested = nest(32, leaf);
                List<Object> body;
                if (variant == 0) {
                    body = new ArrayList<>();
                    body.add(init);
                    body.addAll(main);
                    body.add(o("k", "return", "value", ld("r")));
                } else {
                    body = a(init, o("k", "outlined", "outline", 0L), o("k", "return", "value", ld("r")));
                }
                Map<String, Object> f = o("id", "p.A#f(I[I)I", "compiler", "javac",
                        "params", a(o("name", "a", "type", "I", "nullable", false, "unsigned", false), o("name", "v", "type", "[I", "nullable", false, "unsigned", false)),
                        "ret", o("type", "I", "nullable", false, "unsigned", false),
                        "locals", locals,
                        "body", body,
                        "outlines", variant == 0 ? null : a(o("id", 0L, "body", nested)));
                Map<String, Object> doc = o("schema", "achates-ir/0.1", "methods", a(f));
                String text = Json.write(doc);
                int nesting = Json.nesting(doc);
                worst = Math.max(worst, nesting);
                System.out.println(String.format("%-15s %-9s nesting %3d errors %s bytes %d", kind, variant == 0 ? "main body" : "outline", nesting,
                        Validator.validate(doc).stream().limit(3).toList(), text.length()));
            }
        }
        System.out.println("deepest: " + worst + " (the bound of 3.5 is 197)");
    }
}
