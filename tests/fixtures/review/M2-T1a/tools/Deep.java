import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * Reviewer's writer of the valid documents that press the reader's bounds (docs/ir-spec.md 3.5, section 9, question 2 of
 * the review): the deepest valid document in `body` (195 levels of JSON) and in an outline (197), a nest of exactly 32
 * levels of `if` in `body` and in an outline, and a chain of outlines as long as the id allows (65,536) with a shorter one
 * (3,000). Each must be accepted by `achates validate-ir` and by Spec2's rules; run.sh checks both.
 */
public final class Deep {
    private Deep() {}

    static Map<String, Object> o(Object... kv) {
        Map<String, Object> m = new LinkedHashMap<>();
        for (int i = 0; i < kv.length; i += 2) if (kv[i + 1] != null) m.put((String) kv[i], kv[i + 1]);
        return m;
    }

    static Map<String, Object> load(String n) { return o("k", "load", "place", o("k", "local", "name", n)); }
    static Map<String, Object> cst(String v) { return o("k", "const", "type", "I", "value", v); }
    static Map<String, Object> ret(Object v) { return o("k", "return", "value", v); }
    static Map<String, Object> param(String n) { return o("name", n, "type", "I", "nullable", false, "unsigned", false); }

    /** A method record with the given body and outlines (null for none). */
    static Map<String, Object> method(String id, List<Object> locals, List<Object> body, List<Object> outlines) {
        return o("id", id, "compiler", "assembler", "params", new ArrayList<>(List.of(param("x"))), "ret", o("type", "I", "nullable", false, "unsigned", false),
                "locals", locals, "body", body, "outlines", outlines);
    }

    static Map<String, Object> doc(Map<String, Object>... methods) {
        List<Object> ms = new ArrayList<>(List.of(methods));
        return o("schema", "achates-ir/0.1", "methods", ms);
    }

    /** `p.A#f(I)I`: the callee, `return x`. */
    static Map<String, Object> callee() { return method("p.A#f(I)I", new ArrayList<>(), new ArrayList<>(List.of(ret(load("x")))), null); }

    /** A nest of `levels` switch statements (one case each), the innermost case body holding `inner`. */
    static List<Object> switchNest(int levels, List<Object> inner) {
        List<Object> body = inner;
        for (int i = levels; i >= 1; i--) {
            List<Object> cases = new ArrayList<>(List.of(o("keys", new ArrayList<>(List.of(Integer.toString(i))), "body", body)));
            body = new ArrayList<>(List.of(o("k", "switch", "selector", load("x"), "cases", cases, "default", new ArrayList<>(List.of(ret(cst("0")))))));
        }
        return body;
    }

    /** `t := f(arg)` with the argument `depth` levels deep (ineg over a load), then `return t`. */
    static List<Object> deepCall(int depth) {
        Object arg = load("x");
        for (int i = 1; i < depth; i++) arg = o("k", "unop", "op", "ineg", "arg", arg);
        Map<String, Object> call = o("k", "call", "target", "p.A#f(I)I", "args", new ArrayList<>(List.of(arg)));
        return new ArrayList<>(List.of(o("k", "assign", "local", "t1", "value", call), ret(load("t1"))));
    }

    static List<Object> ifNest(int levels, List<Object> inner) {
        List<Object> body = inner;
        for (int i = levels; i >= 1; i--) {
            Map<String, Object> cond = o("k", "cmp", "op", "icmpeq", "left", load("x"), "right", cst(Integer.toString(i)));
            body = new ArrayList<>(List.of(o("k", "if", "cond", cond, "then", body, "else", new ArrayList<>(List.of(ret(cst("0")))))));
        }
        return body;
    }

    public static void write(Path out) throws Exception {
        Files.createDirectories(out);
        List<Object> t1 = new ArrayList<>(List.of(o("name", "t1", "type", "I")));
        // 1. the deepest document in body: 31 switches, then the call at level 32 with an argument 63 deep (the call is the 64th)
        write(out.resolve("deepest-body.ir.json"), doc(callee(), method("p.A#g(I)I", t1, switchNest(31, deepCall(63)), null)), 195);
        // 2. the same nest in an outline: 197 levels
        List<Object> t1b = new ArrayList<>(List.of(o("name", "t1", "type", "I")));
        List<Object> outlines = new ArrayList<>(List.of(o("id", 0L, "body", switchNest(31, deepCall(63)))));
        write(out.resolve("deepest-outline.ir.json"), doc(callee(), method("p.A#g(I)I", t1b, new ArrayList<>(List.of(o("k", "outlined", "outline", 0L))), outlines)), 197);
        // 3. exactly 32 levels of if, in body and in an outline (V-NEST-1's bound from below)
        write(out.resolve("nest-32-body.ir.json"), doc(method("p.A#g(I)I", new ArrayList<>(), ifNest(31, new ArrayList<>(List.of(ret(cst("1"))))), null)), 0);
        List<Object> outs2 = new ArrayList<>(List.of(o("id", 0L, "body", ifNest(31, new ArrayList<>(List.of(ret(cst("1"))))))));
        write(out.resolve("nest-32-outline.ir.json"), doc(method("p.A#g(I)I", new ArrayList<>(), new ArrayList<>(List.of(o("k", "outlined", "outline", 0L))), outs2)), 0);
        // 4. chains of outlines: body -> outline 0 -> 1 -> ... -> last, which returns
        for (int len : new int[] {3000, 65536}) {
            List<Object> chain = new ArrayList<>();
            for (int i = 0; i < len; i++) {
                Object s = i + 1 < len ? o("k", "outlined", "outline", (long) (i + 1)) : ret(load("x"));
                chain.add(o("id", (long) i, "body", new ArrayList<>(List.of(s))));
            }
            write(out.resolve("chain-" + len + ".ir.json"), doc(method("p.A#g(I)I", new ArrayList<>(), new ArrayList<>(List.of(o("k", "outlined", "outline", 0L))), chain)), 0);
        }
    }

    static void write(Path p, Map<String, Object> doc, int wantNesting) throws Exception {
        String text = Spec2.Canonical.document(doc);
        Files.write(p, text.getBytes(StandardCharsets.UTF_8));
        int nest = Spec2.Json.nesting(text);
        if (wantNesting > 0 && nest != wantNesting) Judge.fail(p.getFileName() + ": nests " + nest + " levels, the spec's count is " + wantNesting);
        else Judge.ok(p.getFileName() + ": written (" + nest + " levels of JSON, " + text.length() + " bytes)");
        List<String> errs = Spec2.Validator.validate(text);
        if (errs.isEmpty()) Judge.ok(p.getFileName() + ": valid under this reader's rules"); else Judge.fail(p.getFileName() + ": " + errs.subList(0, Math.min(3, errs.size())));
    }
}
