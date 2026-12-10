/**
 * The M5-F3b review's hand-written static-table document (a helper program, not a fixture: no marker, no header; not product code).
 * The lifter refuses every store whose array derives from a static (L38, `STATIC_ARRAY_WRITE`, before the checker sees the method), so
 * no lifted program reaches the checker's own `STATIC_ARRAY_WRITE` rule for a store; tools/Plant6.java runs the control's and each
 * planted checker alone on this document. docs/ownership.md section 6 `statics`: a store through any descendant of S(F) is
 * STATIC_ARRAY_WRITE, whether it writes a scalar, replaces a row, or comes through a local alias; local copies, row loads and joins
 * use the existing path rules. Tables `p.T.A` (`[I`) and `p.T.R` (`[[I`), as review/M5-F3a's tools/Statics5.java.
 *
 *   put            t := A; t[0] := 9                           the store's array is the `load static` itself
 *   copyPut        s := A; t := s; t[0] := 1                   through a local copy (an alias)
 *   rowPut         t := R; u := t[0]; u[0] := 1                a row of the load itself
 *   copyRowPut     s := R; t := s; u := t[0]; u[0] := 1        a row reached through a local copy
 *   rowReplace     t := R; t[0] := new int[1]                  a row replaced
 *   copyRowReplace s := R; t := s; t[0] := new int[1]          a row replaced through a local copy
 *   reuse          t := A; t[0] := 1; s := A; t := s; t[1] := 2   t is the load itself at the first store, a copy at the second
 *   sum            t := A; return t[0]                         a read: accepted
 *
 * Usage: java Statics6.java > <file>
 */
public final class Statics6 {
    static String load(String n) { return "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"" + n + "\"}}"; }
    static String local(String n) { return "{\"k\":\"local\",\"name\":\"" + n + "\"}"; }
    static String elem(String a, String idx) { return "{\"k\":\"elem\",\"array\":" + local(a) + ",\"index\":" + idx + "}"; }
    static String loadElem(String a, String idx) { return "{\"k\":\"load\",\"place\":" + elem(a, idx) + "}"; }
    static String cst(String t, String v) { return "{\"k\":\"const\",\"type\":\"" + t + "\",\"value\":\"" + v + "\"}"; }
    static String assign(String l, String v) { return "{\"k\":\"assign\",\"local\":\"" + l + "\",\"value\":" + v + "}"; }
    static String store(String a, String idx, String v) { return "{\"k\":\"store\",\"place\":" + elem(a, idx) + ",\"value\":" + v + "}"; }
    static String chkNN(String a) { return "{\"k\":\"check.nonnull\",\"place\":" + local(a) + "}"; }
    static String chkIdx(String a, String idx) { return "{\"k\":\"check.index\",\"array\":" + local(a) + ",\"index\":" + idx + "}"; }
    static String chkNew(String n) { return "{\"k\":\"check.newsize\",\"length\":" + n + "}"; }
    static String ret(String v) { return "{\"k\":\"return\",\"value\":" + v + "}"; }
    static String local(String n, String t) { return "{\"name\":\"" + n + "\",\"type\":\"" + t + "\"}"; }
    static String newArr(String type, String len) { return "{\"k\":\"newarray\",\"type\":\"" + type + "\",\"length\":" + len + "}"; }
    static String sload(String name, String type) { return "{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"p.T\",\"name\":\"" + name + "\",\"type\":\"" + type + "\"}}"; }
    static String node(int id, String type, String... elements) { return "{\"id\":" + id + ",\"type\":\"" + type + "\",\"elements\":[" + String.join(",", elements) + "]}"; }
    static String arrK(String name, String type, int root, String... nodes) {
        return "{\"class\":\"p.T\",\"name\":\"" + name + "\",\"type\":\"" + type + "\",\"root\":" + root + ",\"arrays\":[" + String.join(",", nodes) + "]}";
    }
    static String m(String id, String ret, String locals, String... body) {
        return "{\"id\":\"" + id + "\",\"compiler\":\"javac\",\"params\":[],\"ret\":{\"type\":\"" + ret + "\",\"nullable\":false,\"unsigned\":false},\"locals\":["
                + locals + "],\"body\":[" + String.join(",", body) + "]}";
    }
    static String locals(String... ls) { return String.join(",", ls); }

    static final String ZERO = cst("I", "0"), ONE = cst("I", "1"), RET_VOID = "{\"k\":\"return\"}";
    static final String A = sload("A", "[I"), R = sload("R", "[[I");

    /** u[idx] := v, with its checks. */
    static String[] put(String u, String idx, String v) {
        return new String[] {chkNN(u), chkIdx(u, idx), store(u, idx, v)};
    }

    static String[] cat(String[]... parts) {
        return java.util.Arrays.stream(parts).flatMap(java.util.Arrays::stream).toArray(String[]::new);
    }

    public static void main(String[] args) {
        String[] methods = {
            m("p.S#put()V", "V", local("t", "[I"), cat(new String[] {assign("t", A)}, put("t", ZERO, cst("I", "9")), new String[] {RET_VOID})),
            m("p.S#copyPut()V", "V", locals(local("s", "[I"), local("t", "[I")),
                    cat(new String[] {assign("s", A), assign("t", load("s"))}, put("t", ZERO, ONE), new String[] {RET_VOID})),
            m("p.S#rowPut()V", "V", locals(local("t", "[[I"), local("u", "[I")),
                    cat(new String[] {assign("t", R), chkNN("t"), chkIdx("t", ZERO), assign("u", loadElem("t", ZERO))}, put("u", ZERO, ONE), new String[] {RET_VOID})),
            m("p.S#copyRowPut()V", "V", locals(local("s", "[[I"), local("t", "[[I"), local("u", "[I")),
                    cat(new String[] {assign("s", R), assign("t", load("s")), chkNN("t"), chkIdx("t", ZERO), assign("u", loadElem("t", ZERO))}, put("u", ZERO, ONE),
                            new String[] {RET_VOID})),
            m("p.S#rowReplace()V", "V", locals(local("t", "[[I"), local("n", "[I")),
                    cat(new String[] {assign("t", R), chkNew(ONE), assign("n", newArr("[I", ONE))}, put("t", ZERO, load("n")), new String[] {RET_VOID})),
            m("p.S#copyRowReplace()V", "V", locals(local("s", "[[I"), local("t", "[[I"), local("n", "[I")),
                    cat(new String[] {assign("s", R), assign("t", load("s")), chkNew(ONE), assign("n", newArr("[I", ONE))}, put("t", ZERO, load("n")), new String[] {RET_VOID})),
            m("p.S#reuse()V", "V", locals(local("t", "[I"), local("s", "[I")),
                    cat(new String[] {assign("t", A)}, put("t", ZERO, ONE), new String[] {assign("s", A), assign("t", load("s"))}, put("t", ONE, cst("I", "2")),
                            new String[] {RET_VOID})),
            m("p.S#sum()I", "I", locals(local("t", "[I"), local("x", "I")),
                    assign("t", A), chkNN("t"), chkIdx("t", ZERO), assign("x", loadElem("t", ZERO)), ret(load("x"))),
        };
        java.util.Arrays.sort(methods, (x, y) -> java.util.Arrays.compareUnsigned(id(x).getBytes(java.nio.charset.StandardCharsets.UTF_8), id(y).getBytes(java.nio.charset.StandardCharsets.UTF_8)));
        String constants = arrK("A", "[I", 0, node(0, "[I", "\"1\"", "\"2\"", "\"3\"")) + ","
                + arrK("R", "[[I", 2, node(0, "[I", "\"1\"", "\"2\""), node(1, "[I", "\"3\""), node(2, "[[I", "0", "1"));
        System.out.println("{\"schema\":\"achates-ir/0.1\",\"methods\":[" + String.join(",", methods) + "],\"constants\":[" + constants + "]}");
    }

    static String id(String method) {
        int a = method.indexOf("\"id\":\"") + 6;
        return method.substring(a, method.indexOf('"', a));
    }
}
