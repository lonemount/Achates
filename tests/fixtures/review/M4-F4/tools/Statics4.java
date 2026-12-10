/**
 * The M4-F4 review's static-table probes (a helper program, not a fixture: no header; not product code), since M5-T2c's merge of M5-T1b's
 * constants with its JDK rows. Prints one hand-written IR document (docs/ir-spec.md 2.7 constants, 3.1 `static` places; the shapes of
 * review/M5-F3a's Statics5) whose methods give a frozen root S(F) to a lifted callee, to a lifted wrapper of a JDK row and to the JDK rows
 * themselves, and one that gives it to a helper that reads a static. The lifter extracts no constant before M5-T1d, so the document is
 * written by hand. tools/Plant4.java runs the checker alone on it for the product and each own patch (`--statics`); the table is
 * expected/stat.tsv.
 *
 * <p>What the table holds: the section 6 "statics (M5)" checks at a call are not rule 3 of 5.1, so no M4-F4 patch moves them
 * (STATIC_ARRAY_WRITE for any summary write to a static-rooted argument, a JDK row's included, 5.2 "Writes into statics"; ALIAS_ARGS
 * for a callee whose closure reads a reference-valued static), and they come before 5.2's equal-path arraycopy exception. A patch moves
 * a row only where its bug reaches: rule 3 for two rows of the table, a summary's writes for the wrapper.
 *
 * Usage: java Statics4.java > <file>
 */
public final class Statics4 {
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
    static String add(String l, String r) { return "{\"k\":\"binop\",\"op\":\"iadd\",\"left\":" + l + ",\"right\":" + r + "}"; }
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

    static final String ZERO = cst("I", "0"), ONE = cst("I", "1"), THREE = cst("I", "3"), RET_VOID = "{\"k\":\"return\"}";
    static final String A = sload("A", "[I"), R = sload("R", "[[I"), T = load("t");
    static final String FILL = "java.util.Arrays#fill([II)V", COPY_OF = "java.util.Arrays#copyOf([II)[I",
            ARRAYCOPY = "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V";

    public static void main(String[] args) {
        String[] methods = {
            // callees: a lifted writer (a scalar store), a helper that reads the static A, a lifted wrapper of Arrays.fill
            m("p.S#fill([I)V", param("a", "[I"), "V", "", chkNN("a"), chkIdx("a", ZERO), store("a", ZERO, ONE), RET_VOID),
            m("p.S#readA([I)I", param("a", "[I"), "I", locals(local("t", "[I"), local("x", "I"), local("y", "I")),
                    assign("t", A), chkNN("t"), chkIdx("t", ZERO), assign("x", loadElem("t", ZERO)),
                    chkNN("a"), chkIdx("a", ZERO), assign("y", loadElem("a", ZERO)), ret(add(load("x"), load("y")))),
            m("p.S#wrapFill([I)V", param("a", "[I"), "V", "", chkNN("a"), call(FILL, load("a"), ONE), RET_VOID),
            // the table given to a lifted callee that writes it, and to the wrapper (W transitively): STATIC_ARRAY_WRITE at the call
            m("p.S#callFill()V", "", "V", local("t", "[I"), assign("t", A), call("p.S#fill([I)V", T), RET_VOID),
            m("p.S#callWrapFill()V", "", "V", local("t", "[I"), assign("t", A), call("p.S#wrapFill([I)V", T), RET_VOID),
            // the table given to a helper whose closure reads a reference-valued static: ALIAS_ARGS, not rule 3; a parameter given: accepted
            m("p.S#callReadA()I", "", "I", locals(local("t", "[I"), local("x", "I")), assign("t", A), assign("x", call("p.S#readA([I)I", T)), ret(load("x"))),
            m("p.S#callReadAParam([I)I", param("a", "[I"), "I", local("x", "I"), assign("x", call("p.S#readA([I)I", load("a"))), ret(load("x"))),
            // the JDK rows on the table: fill and arraycopy's destination write it (even at equal paths), copyOf and the source read it
            m("p.S#fillTable()V", "", "V", local("t", "[I"), assign("t", A), chkNN("t"), call(FILL, T, ONE), RET_VOID),
            m("p.S#copySelf()V", "", "V", local("t", "[I"), assign("t", A), chkNN("t"), chkNN("t"), call(ARRAYCOPY, T, ZERO, T, ONE, ONE), RET_VOID),
            m("p.S#copyOut()[I", "", "[I", locals(local("t", "[I"), local("n", "[I")), assign("t", A), chkNew(THREE), assign("n", newArr("[I", THREE)),
                    chkNN("t"), chkNN("n"), call(ARRAYCOPY, T, ZERO, load("n"), ZERO, THREE), ret(load("n"))),
            m("p.S#copyOfTable()[I", "", "[I", locals(local("t", "[I"), local("c", "[I")), assign("t", A), chkNN("t"),
                    assign("c", call(COPY_OF, T, THREE)), ret(load("c"))),
            // two rows of the table R, R[i] into R[j]: STATIC_ARRAY_WRITE (the destination), and rule 3a (the rows may be one)
            m("p.S#copyRows(II)V", locals(param("i", "I"), param("j", "I")), "V", locals(local("t", "[[I"), local("u", "[I"), local("v", "[I")),
                    assign("t", R), chkNN("t"), chkIdx("t", load("i")), assign("u", loadElem("t", load("i"))), chkIdx("t", load("j")),
                    assign("v", loadElem("t", load("j"))), chkNN("u"), chkNN("v"), call(ARRAYCOPY, load("u"), ZERO, load("v"), ZERO, ONE), RET_VOID),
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
