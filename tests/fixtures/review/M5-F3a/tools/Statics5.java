/**
 * The M5-F3a review's static-table probes (a helper program, not a fixture: no header; not product code). Prints one hand-written IR
 * document (docs/ir-spec.md 2.7 constants, 3.1 `static` places; the shapes of review/M5-T1b's Own5) whose methods read the frozen
 * tables `p.T.A` (`[I`) and `p.T.R` (`[[I`). The lifter extracts no constant before M5-T1d, so the pipeline cannot make these; Plant5
 * runs the control's and each planted checker alone on this document (`stat.manifest.json`). Each method stands at the S(F) boundary
 * of a re-based patch (docs/reviews/M5-T1b.md, "The M5-F3a patch rebases"): docs/ownership.md section 6 "statics (M5)" gives
 * ALIAS_RETURN for a static-derived array returned and STATIC_ARRAY_WRITE for a store through any descendant of S(F) and for a callee's
 * summary write to a static-rooted argument, and section 4 says S(F) has no parameter index and is in no `writes`.
 *
 * Usage: java Statics5.java > <file>
 */
public final class Statics5 {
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
    static String call(String target, String... args) { return "{\"k\":\"call\",\"target\":\"" + target + "\",\"args\":[" + String.join(",", args) + "]}"; }
    static String param(String n, String t) { return "{\"name\":\"" + n + "\",\"type\":\"" + t + "\",\"nullable\":false,\"unsigned\":false}"; }
    static String local(String n, String t) { return "{\"name\":\"" + n + "\",\"type\":\"" + t + "\"}"; }
    static String newArr(String type, String len) { return "{\"k\":\"newarray\",\"type\":\"" + type + "\",\"length\":" + len + "}"; }
    static String sload(String name, String type) { return "{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"p.T\",\"name\":\"" + name + "\",\"type\":\"" + type + "\"}}"; }
    static String node(int id, String type, String... elements) { return "{\"id\":" + id + ",\"type\":\"" + type + "\",\"elements\":[" + String.join(",", elements) + "]}"; }
    static String arrK(String name, String type, int root, String... nodes) {
        return "{\"class\":\"p.T\",\"name\":\"" + name + "\",\"type\":\"" + type + "\",\"root\":" + root + ",\"arrays\":[" + String.join(",", nodes) + "]}";
    }
    static String m(String id, String params, String ret, String locals, String... body) {
        return "{\"id\":\"" + id + "\",\"compiler\":\"javac\",\"params\":[" + params + "],\"ret\":{\"type\":\"" + ret + "\",\"nullable\":false,\"unsigned\":false},\"locals\":["
                + locals + "],\"body\":[" + String.join(",", body) + "]}";
    }
    static String locals(String... ls) { return String.join(",", ls); }

    static final String ZERO = cst("I", "0"), ONE = cst("I", "1"), RET_VOID = "{\"k\":\"return\"}";
    static final String A = sload("A", "[I"), R = sload("R", "[[I"), T = load("t");

    public static void main(String[] args) {
        String[] methods = {
            // ALIAS_RETURN of a static-derived array (params-borrowed, fresh-moved: the frozen clause of the return condition)
            m("p.S#retTable()[I", "", "[I", local("t", "[I"), assign("t", A), ret(T)),
            m("p.S#retRow(I)[I", param("i", "I"), "[I", locals(local("t", "[[I"), local("u", "[I")),
                    assign("t", R), chkNN("t"), chkIdx("t", load("i")), assign("u", loadElem("t", load("i"))), ret(load("u"))),
            // a fresh row moved into the table's slot, then returned: the slot is written (STATIC_ARRAY_WRITE) and the row is static-rooted (ALIAS_RETURN)
            m("p.S#moveRet()[I", "", "[I", locals(local("t", "[[I"), local("n", "[I")),
                    assign("t", R), chkNN("t"), chkIdx("t", ZERO), chkNew(ONE), assign("n", newArr("[I", ONE)), store("t", ZERO, load("n")), ret(load("n"))),
            // STATIC_ARRAY_WRITE: a scalar store into the table, through a copy of a row, and a parameter's store beside it (store-readonly)
            m("p.S#put()V", "", "V", local("t", "[I"), assign("t", A), chkNN("t"), chkIdx("t", ZERO), store("t", ZERO, cst("I", "9")), RET_VOID),
            m("p.S#aliasPut()V", "", "V", locals(local("t", "[[I"), local("u", "[I"), local("v", "[I")),
                    assign("t", R), chkNN("t"), chkIdx("t", ZERO), assign("u", loadElem("t", ZERO)), assign("v", load("u")), chkNN("v"), chkIdx("v", ZERO), store("v", ZERO, ONE), RET_VOID),
            m("p.S#both([I)V", param("a", "[I"), "V", local("t", "[I"),
                    chkNN("a"), chkIdx("a", ZERO), store("a", ZERO, ONE), assign("t", A), chkNN("t"), chkIdx("t", ZERO), store("t", ZERO, cst("I", "2")), RET_VOID),
            // the table given to a callee whose summary writes its parameter by a scalar store (store-readonly reaches the call's STATIC_ARRAY_WRITE)
            m("p.S#fill([I)V", param("a", "[I"), "V", "", chkNN("a"), chkIdx("a", ZERO), store("a", ZERO, ONE), RET_VOID),
            m("p.S#callFill()V", "", "V", local("t", "[I"), assign("t", A), call("p.S#fill([I)V", T), RET_VOID),
            // the table given to a callee whose summary writes its parameter by a move (move-readonly reaches the call's STATIC_ARRAY_WRITE)
            m("p.S#putRow([[I)V", param("m", "[[I"), "V", local("n", "[I"),
                    chkNN("m"), chkIdx("m", ZERO), chkNew(ONE), assign("n", newArr("[I", ONE)), store("m", ZERO, load("n")), RET_VOID),
            m("p.S#callPutRow()V", "", "V", local("t", "[[I"), assign("t", R), call("p.S#putRow([[I)V", T), RET_VOID),
            // a read: accepted, no writes
            m("p.S#sum()I", "", "I", locals(local("t", "[I"), local("x", "I")), assign("t", A), chkNN("t"), chkIdx("t", ZERO), assign("x", loadElem("t", ZERO)), ret(load("x"))),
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
