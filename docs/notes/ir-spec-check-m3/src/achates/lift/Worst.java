package achates.lift;

import static achates.lift.Json.o;
import static achates.lift.Json.a;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** SCRATCH, M2-T1a: the deepest valid document (3.5): 32 levels of switch cases, a call with an argument 64 deep. */
final class Worst {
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

    static List<Object> nest(int levels, Object leaf) {
        List<Object> inner = a(leaf);
        for (int l = levels - 1; l >= 1; l--) {
            Object sw = o("k", "switch", "selector", ld("a"), "cases", a(o("keys", a("1"), "body", inner)), "default", new ArrayList<>());
            inner = a(sw);
        }
        return inner;
    }

    public static void main(String[] args) {
        Object arg = negs(62, ld("a")); // depth 63: the call is the 64th level
        Object leaf = o("k", "assign", "local", "r", "value", o("k", "call", "target", "p.A#g(I)I", "args", a(arg)));
        Object init = o("k", "assign", "local", "r", "value", o("k", "const", "type", "I", "value", "0"));
        List<Object> main = nest(32, leaf);
        main.add(0, init);
        main.add(o("k", "return", "value", ld("r")));
        // the nest as an outline: body = [ outlined 0 ]
        List<Object> nested = nest(32, leaf);
        List<Object> body2 = a(init, o("k", "outlined", "outline", 0L), o("k", "return", "value", ld("r")));
        for (int variant = 0; variant < 2; variant++) {
            Map<String, Object> f = o("id", "p.A#f(I)I", "compiler", "javac",
                    "params", a(o("name", "a", "type", "I", "nullable", false, "unsigned", false)),
                    "ret", o("type", "I", "nullable", false, "unsigned", false),
                    "locals", a(o("name", "r", "type", "I")),
                    "body", variant == 0 ? main : body2,
                    "outlines", variant == 0 ? null : a(o("id", 0L, "body", nested)));
            Map<String, Object> g = o("id", "p.A#g(I)I", "compiler", "javac",
                    "params", a(o("name", "a", "type", "I", "nullable", false, "unsigned", false)),
                    "ret", o("type", "I", "nullable", false, "unsigned", false),
                    "locals", new ArrayList<>(),
                    "body", a(o("k", "return", "value", ld("a"))));
            Map<String, Object> doc = o("schema", "achates-ir/0.1", "methods", a(f, g));
            // the switch levels hold no statement that completes: make the nest complete by returning inside? the innermost leaf assigns; check validity
            String text = Json.write(doc);
            System.out.println((variant == 0 ? "main body" : "outline") + ": nesting " + Json.nesting(doc) + " errors " + Validator.validate(doc).stream().limit(4).toList() + " bytes " + text.length());
        }
    }
}
