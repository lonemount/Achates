package review;

import static review.Probes.*;
import static review.Probes5.arrK;
import static review.Probes5.node;
import static review.Probes5.q;
import static review.Probes5.scalarK;
import static review.Probes5.sload;

import achates.ir.Ir;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.OwnChecker;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;

/**
 * Hand-written documents for the checker's `statics` rule and `extracted_constants` (docs/ownership.md sections 2, 4, 5, 5.1, 6
 * "statics (M5)" and 8, item 6), each method with the entry the text gives it: ACCEPTED with its reads, writes and assumes, or
 * REJECTED with the set of its reason codes (and details). The documents name the constants of TABLE that their lifted methods read,
 * in 2.7's order (Probes5.auto). Every verdict is read from the text, never from the checker.
 */
public final class Own5 {
    private Own5() {}

    record Case(String name, String doc, Map<String, String> want) {}

    static final List<Case> ALL = new ArrayList<>();

    static final Map<String, String> TABLE = new LinkedHashMap<>();

    static {
        TABLE.put("p.T#A:[I", arrK("p.T", "A", "[I", 0, node(0, "[I", q("1"), q("2"), q("3"))));
        TABLE.put("p.T#U:[I", arrK("p.T", "U", "[I", 0, node(0, "[I", q("7"))));
        TABLE.put("p.T#R:[[I", arrK("p.T", "R", "[[I", 2, node(0, "[I", q("1"), q("2")), node(1, "[I", q("3")), node(2, "[[I", "0", "1")));
        TABLE.put("p.T#N:I", scalarK("p.T", "N", "I", "5"));
        TABLE.put("p.T#B:B", scalarK("p.T", "B", "B", "-1"));
    }

    static final String S0 = "[clinit_ok, extracted_constants, no_stack_overflow, no_oom]";
    static final String NOK = "[clinit_ok, no_stack_overflow, no_oom]";

    static String withK(String p) {
        return "[nonnull(" + p + "), unshared(" + p + "), clinit_ok, extracted_constants, no_stack_overflow, no_oom]";
    }

    static String noK(String p) {
        return "[nonnull(" + p + "), unshared(" + p + "), clinit_ok, no_stack_overflow, no_oom]";
    }

    static String acc(String reads, String writes, String assumes) {
        return "ACCEPTED reads=" + reads + " writes=" + writes + " assumes=" + assumes;
    }

    static String rej(String... codes) {
        return "REJECTED " + new TreeSet<>(List.of(codes));
    }

    static String m(String id, String params, String ret, String locals, String... body) {
        return lifted(id, params, ret, locals, String.join(",", body), null);
    }

    static String callS(String target, String... args) {
        return "{\"k\":\"call\",\"target\":\"" + target + "\",\"args\":[" + String.join(",", args) + "]}";
    }

    static String newArr(String type, String len) {
        return "{\"k\":\"newarray\",\"type\":\"" + type + "\",\"length\":" + len + "}";
    }

    static final String A_ = sload("p.T", "A", "[I");
    static final String U_ = sload("p.T", "U", "[I");
    static final String R_ = sload("p.T", "R", "[[I");
    static final String N_ = sload("p.T", "N", "I");
    static final String T = load("t");
    static final String NIL = cst("[I", "null");

    static void add(String name, String[] methods, String... want) {
        addC(name, null, methods, want);
    }

    /** With a classes member (2.6) before the constants. */
    static void addC(String name, String classes, String[] methods, String... want) {
        String[] sorted = methods.clone();
        Arrays.sort(sorted, (x, y) -> Arrays.compareUnsigned(id(x).getBytes(StandardCharsets.UTF_8), id(y).getBytes(StandardCharsets.UTF_8)));
        Map<String, String> w = new LinkedHashMap<>();
        for (int i = 0; i < want.length; i += 2) {
            w.put(want[i], want[i + 1]);
        }
        String doc = Probes5.auto(TABLE, sorted);
        if (classes != null) {
            doc = doc.replace(",\"constants\":[", ",\"classes\":[" + classes + "],\"constants\":[");
        }
        ALL.add(new Case(name, doc, w));
    }

    static String id(String method) {
        int a = method.indexOf("\"id\":\"") + 6;
        return method.substring(a, method.indexOf('"', a));
    }

    static String[] ms(String... m) {
        return m;
    }

    // ---- helpers that the cases call ----

    static final String FILL = m("p.R#fill([I)V", param("a", "[I"), "V", "", chkNN("a"), chkIdx("a", ZERO), store("a", ZERO, ONE), RET_VOID);
    static final String SUM = m("p.R#sum([I)I", param("a", "[I"), "I", local("x", "I"), chkNN("a"), chkIdx("a", ZERO), assign("x", loadElem("a", ZERO)), ret(load("x")));
    static final String PEEK = m("p.R#peek([I)I", param("a", "[I"), "I", local("u", "[I") + "," + local("x", "I"),
            assign("u", U_), chkNN("u"), chkIdx("u", ZERO), assign("x", loadElem("u", ZERO)), ret(load("x")));

    static {
        add("a scalar read", ms(m("p.R#n()I", "", "I", local("x", "I"), assign("x", N_), ret(load("x")))),
                "p.R#n()I", acc("[]", "[]", S0));
        add("a narrow scalar read (B) into an I", ms(m("p.R#b()I", "", "I", local("x", "I"), assign("x", sload("p.T", "B", "B")), ret(load("x")))),
                "p.R#b()I", acc("[]", "[]", S0));
        add("an element read", ms(m("p.R#get(I)I", param("i", "I"), "I", local("t", "[I") + "," + local("r", "I"),
                assign("t", A_), chkNN("t"), chkIdx("t", load("i")), assign("r", loadElem("t", load("i"))), ret(load("r")))),
                "p.R#get(I)I", acc("[]", "[]", S0));
        add("a row reborrow read", ms(m("p.R#cell(II)I", param("i", "I") + "," + param("j", "I"), "I", local("t", "[[I") + "," + local("u", "[I") + "," + local("r", "I"),
                assign("t", R_), chkNN("t"), chkIdx("t", load("i")), assign("u", loadElem("t", load("i"))), chkNN("u"), chkIdx("u", load("j")), assign("r", loadElem("u", load("j"))), ret(load("r")))),
                "p.R#cell(II)I", acc("[]", "[]", S0));
        // STATIC_ARRAY_WRITE: a scalar, a row through an alias, a row replaced; at a call, directly and through a callee's callee
        add("a scalar write", ms(m("p.R#put()V", "", "V", local("t", "[I"), assign("t", A_), chkNN("t"), chkIdx("t", ZERO), store("t", ZERO, cst("I", "9")), RET_VOID)),
                "p.R#put()V", rej("STATIC_ARRAY_WRITE"));
        add("a write through a copy of a row", ms(m("p.R#rowPut()V", "", "V", local("t", "[[I") + "," + local("u", "[I") + "," + local("v", "[I"),
                assign("t", R_), chkNN("t"), chkIdx("t", ZERO), assign("u", loadElem("t", ZERO)), assign("v", load("u")), chkNN("v"), chkIdx("v", ZERO), store("v", ZERO, ONE), RET_VOID)),
                "p.R#rowPut()V", rej("STATIC_ARRAY_WRITE"));
        add("a row replaced by a fresh array", ms(m("p.R#rowSwap()V", "", "V", local("t", "[[I") + "," + local("n", "[I"),
                assign("t", R_), chkNN("t"), chkIdx("t", ZERO), chkNew(ONE), assign("n", newArr("[I", ONE)), store("t", ZERO, load("n")), RET_VOID)),
                "p.R#rowSwap()V", rej("STATIC_ARRAY_WRITE"));
        add("a callee that writes its parameter, given a table", ms(FILL, m("p.R#callFill()V", "", "V", local("t", "[I"), assign("t", A_), callS("p.R#fill([I)V", T), RET_VOID)),
                "p.R#fill([I)V", acc("[a]", "[a]", noK("a")), "p.R#callFill()V", rej("STATIC_ARRAY_WRITE"));
        add("a callee of a callee that writes, given a row", ms(FILL, m("p.R#fill2([I)V", param("a", "[I"), "V", "", callS("p.R#fill([I)V", load("a")), RET_VOID),
                m("p.R#callFill2()V", "", "V", local("t", "[[I") + "," + local("u", "[I"), assign("t", R_), chkNN("t"), chkIdx("t", ONE), assign("u", loadElem("t", ONE)), callS("p.R#fill2([I)V", load("u")), RET_VOID)),
                "p.R#fill2([I)V", acc("[a]", "[a]", noK("a")), "p.R#callFill2()V", rej("STATIC_ARRAY_WRITE"));
        add("a recursive writer given a table", ms(m("p.R#rec([II)V", param("a", "[I") + "," + param("i", "I"), "V", local("k", "I"),
                        iff(cmp("icmple", load("i"), ZERO), RET_VOID, ""), chkNN("a"), chkIdx("a", ZERO), store("a", ZERO, load("i")), assign("k", bin("isub", load("i"), ONE)),
                        callS("p.R#rec([II)V", load("a"), load("k")), RET_VOID),
                m("p.R#callRec()V", "", "V", local("t", "[I"), assign("t", A_), callS("p.R#rec([II)V", T, cst("I", "3")), RET_VOID)),
                "p.R#callRec()V", rej("STATIC_ARRAY_WRITE"));
        add("a table passed for the written parameter of a two-parameter callee", ms(m("p.R#wr2([I[I)V", param("a", "[I") + "," + param("b", "[I"), "V", local("x", "I"),
                        chkNN("b"), chkIdx("b", ZERO), assign("x", loadElem("b", ZERO)), chkNN("a"), chkIdx("a", ZERO), store("a", ZERO, load("x")), RET_VOID),
                m("p.R#callWr2([I)V", param("p", "[I"), "V", local("t", "[I"), assign("t", A_), callS("p.R#wr2([I[I)V", load("p"), T), RET_VOID),
                m("p.R#callWr2Rev([I)V", param("p", "[I"), "V", local("t", "[I"), assign("t", A_), callS("p.R#wr2([I[I)V", T, load("p")), RET_VOID)),
                "p.R#wr2([I[I)V", acc("[a, b]", "[a]", "[nonnull(a), nonnull(b), unshared(a), unshared(b), disjoint(a, b), clinit_ok, no_stack_overflow, no_oom]"),
                "p.R#callWr2([I)V", acc("[p]", "[p]", withK("p")), "p.R#callWr2Rev([I)V", rej("STATIC_ARRAY_WRITE"));
        // ALIAS_RETURN and ALIAS_STORE
        add("the table returned", ms(m("p.R#all()[I", "", "[I", local("t", "[I"), assign("t", A_), ret(T))),
                "p.R#all()[I", rej("ALIAS_RETURN"));
        add("a row returned", ms(m("p.R#row(I)[I", param("i", "I"), "[I", local("t", "[[I") + "," + local("u", "[I"),
                assign("t", R_), chkNN("t"), chkIdx("t", load("i")), assign("u", loadElem("t", load("i"))), ret(load("u")))),
                "p.R#row(I)[I", rej("ALIAS_RETURN"));
        add("the table stored into a parameter's row", ms(m("p.R#keep([[I)V", param("m", "[[I"), "V", local("t", "[I"),
                assign("t", A_), chkNN("m"), chkIdx("m", ZERO), store("m", ZERO, T), RET_VOID)),
                "p.R#keep([[I)V", rej("ALIAS_STORE"));
        add("a row stored into a fresh array, then returned", ms(m("p.R#wrap()[[I", "", "[[I", local("t", "[[I") + "," + local("u", "[I") + "," + local("w", "[[I"),
                assign("t", R_), chkNN("t"), chkIdx("t", ZERO), assign("u", loadElem("t", ZERO)), chkNew(ONE),
                assign("w", "{\"k\":\"multianewarray\",\"type\":\"[[I\",\"lengths\":[" + ONE + "," + ONE + "]}"), chkNN("w"), chkIdx("w", ZERO), store("w", ZERO, load("u")), ret(load("w")))),
                "p.R#wrap()[[I", rej("ALIAS_STORE"));
        addC("the table stored into a field of an owned class", "{\"name\":\"p.Box\",\"kind\":\"final\",\"super\":\"java.lang.Object\",\"fields\":[{\"name\":\"w\",\"type\":\"[I\",\"final\":false,\"nullable\":false,\"unsigned\":false}]}", ms(m("p.R#keepF(Lp/Box;)V", param("b", "Lp/Box;"), "V", local("t", "[I"),
                assign("t", A_), chkNN("b"), "{\"k\":\"store\",\"place\":{\"k\":\"field\",\"base\":" + local("b") + ",\"class\":\"p.Box\",\"name\":\"w\"},\"value\":" + T + "}", RET_VOID)),
                "p.R#keepF(Lp/Box;)V", rej("ALIAS_STORE"));
        add("a fresh copy of the table's scalars returned", ms(m("p.R#copy()[I", "", "[I", local("t", "[I") + "," + local("n", "I") + "," + local("c", "[I") + "," + local("x", "I"),
                assign("t", A_), chkNN("t"), assign("n", alen("t")), chkNew(load("n")), assign("c", newArr("[I", load("n"))), chkNN("c"), chkIdx("t", ZERO), assign("x", loadElem("t", ZERO)),
                chkIdx("c", ZERO), store("c", ZERO, load("x")), ret(load("c")))),
                "p.R#copy()[I", acc("[]", "[]", S0));
        // calls: a read-only helper; a helper whose closure reads a reference static (directly, the same table, dead code, an outline, a callee)
        add("a read-only helper given the table", ms(SUM, m("p.R#callSum()I", "", "I", local("t", "[I") + "," + local("r", "I"), assign("t", A_), assign("r", call("p.R#sum([I)I", T)), ret(load("r")))),
                "p.R#sum([I)I", acc("[a]", "[]", noK("a")), "p.R#callSum()I", acc("[]", "[]", S0));
        add("one table passed twice to a helper that reads both", ms(m("p.R#two([I[I)I", param("a", "[I") + "," + param("b", "[I"), "I", local("x", "I") + "," + local("y", "I"),
                        chkNN("a"), chkIdx("a", ZERO), assign("x", loadElem("a", ZERO)), chkNN("b"), chkIdx("b", ZERO), assign("y", loadElem("b", ZERO)), ret(bin("iadd", load("x"), load("y")))),
                m("p.R#callTwo()I", "", "I", local("t", "[I") + "," + local("r", "I"), assign("t", A_), assign("r", call("p.R#two([I[I)I", T, T)), ret(load("r")))),
                "p.R#callTwo()I", acc("[]", "[]", S0));
        add("a helper that reads another table", ms(PEEK, m("p.R#callPeek()I", "", "I", local("t", "[I") + "," + local("r", "I"), assign("t", A_), assign("r", call("p.R#peek([I)I", T)), ret(load("r")))),
                "p.R#peek([I)I", acc("[]", "[]", withK("a")), "p.R#callPeek()I", rej("ALIAS_ARGS"));
        add("a helper that reads the same table", ms(m("p.R#peekA([I)I", param("a", "[I"), "I", local("u", "[I") + "," + local("x", "I"), assign("u", A_), chkNN("u"), chkIdx("u", ZERO), assign("x", loadElem("u", ZERO)), ret(load("x"))),
                m("p.R#callPeekA()I", "", "I", local("t", "[I") + "," + local("r", "I"), assign("t", A_), assign("r", call("p.R#peekA([I)I", T)), ret(load("r")))),
                "p.R#callPeekA()I", rej("ALIAS_ARGS"));
        add("a helper that reads another table in an arm that never runs", ms(m("p.R#peekDead([I)I", param("a", "[I"), "I", local("u", "[I"),
                        iff(nullcmp("isnull", NIL), RET_0, assign("u", U_) + "," + RET_0)),
                m("p.R#callPeekDead()I", "", "I", local("t", "[I") + "," + local("r", "I"), assign("t", A_), assign("r", call("p.R#peekDead([I)I", T)), ret(load("r")))),
                "p.R#peekDead([I)I", acc("[]", "[]", withK("a")), "p.R#callPeekDead()I", rej("ALIAS_ARGS"));
        add("a helper that reads another table in an outline", ms(lifted("p.R#peekOut([I)I", param("a", "[I"), "I", local("u", "[I"), outlined(0) + "," + RET_0, outline(0, assign("u", U_))),
                m("p.R#callPeekOut()I", "", "I", local("t", "[I") + "," + local("r", "I"), assign("t", A_), assign("r", call("p.R#peekOut([I)I", T)), ret(load("r")))),
                "p.R#peekOut([I)I", acc("[]", "[]", withK("a")), "p.R#callPeekOut()I", rej("ALIAS_ARGS"));
        add("a helper whose callee reads another table", ms(PEEK, m("p.R#peek2([I)I", param("a", "[I"), "I", local("x", "I"), assign("x", call("p.R#peek([I)I", load("a"))), ret(load("x"))),
                m("p.R#callPeek2()I", "", "I", local("t", "[I") + "," + local("r", "I"), assign("t", A_), assign("r", call("p.R#peek2([I)I", T)), ret(load("r")))),
                "p.R#peek2([I)I", acc("[]", "[]", withK("a")), "p.R#callPeek2()I", rej("ALIAS_ARGS"));
        add("a helper that reads another table, given a parameter (no static-rooted argument)", ms(PEEK,
                m("p.R#callPeekP([I)I", param("p", "[I"), "I", local("r", "I"), assign("r", call("p.R#peek([I)I", load("p"))), ret(load("r")))),
                "p.R#callPeekP([I)I", acc("[]", "[]", withK("p")));
        add("a helper that reads a scalar static only, given the table", ms(m("p.R#scal([I)I", param("a", "[I"), "I", local("n", "I") + "," + local("x", "I"),
                        assign("n", N_), chkNN("a"), chkIdx("a", ZERO), assign("x", loadElem("a", ZERO)), ret(bin("iadd", load("x"), load("n")))),
                m("p.R#callScal()I", "", "I", local("t", "[I") + "," + local("r", "I"), assign("t", A_), assign("r", call("p.R#scal([I)I", T)), ret(load("r")))),
                "p.R#scal([I)I", acc("[a]", "[]", withK("a")), "p.R#callScal()I", acc("[]", "[]", S0));
        // joins and index invalidation, with the existing path rules
        add("two tables joined, then used", ms(m("p.R#pick(I)I", param("c", "I"), "I", local("t", "[I") + "," + local("x", "I"),
                iff(cmp("icmpeq", load("c"), ZERO), assign("t", A_), assign("t", U_)), chkNN("t"), chkIdx("t", ZERO), assign("x", loadElem("t", ZERO)), ret(load("x")))),
                "p.R#pick(I)I", rej("AMBIGUOUS_PATH"));
        add("one table read in both arms, then used", ms(m("p.R#same(I)I", param("c", "I"), "I", local("t", "[I") + "," + local("x", "I"),
                iff(cmp("icmpeq", load("c"), ZERO), assign("t", A_), assign("t", A_)), chkNN("t"), chkIdx("t", ZERO), assign("x", loadElem("t", ZERO)), ret(load("x")))),
                "p.R#same(I)I", acc("[]", "[]", S0));
        add("a row whose index reads the table's length (alen of a root that is no parameter)", ms(m("p.R#last()I", "", "I", local("t", "[[I") + "," + local("u", "[I") + "," + local("x", "I"),
                assign("t", R_), chkNN("t"), chkIdx("t", bin("isub", alen("t"), ONE)), assign("u", loadElem("t", bin("isub", alen("t"), ONE))), chkNN("u"), chkIdx("u", ZERO),
                assign("x", loadElem("u", ZERO)), ret(load("x")))),
                "p.R#last()I", rej("AMBIGUOUS_PATH"));
        add("a row whose index local is assigned after the read", ms(m("p.R#moved(I)I", param("i", "I"), "I", local("k", "I") + "," + local("t", "[[I") + "," + local("u", "[I") + "," + local("x", "I"),
                assign("k", load("i")), assign("t", R_), chkNN("t"), chkIdx("t", load("k")), assign("u", loadElem("t", load("k"))), assign("k", ZERO), chkNN("u"), chkIdx("u", ZERO),
                assign("x", loadElem("u", ZERO)), ret(load("x")))),
                "p.R#moved(I)I", rej("AMBIGUOUS_PATH"));
        // extracted_constants: exactly when the activation can read a static, reachable or not, through any chain of callees
        add("a chain a -> b -> c, c reads a scalar", ms(m("p.C#a()I", "", "I", local("x", "I"), assign("x", call("p.C#b()I")), ret(load("x"))),
                        m("p.C#b()I", "", "I", local("x", "I"), assign("x", call("p.C#c()I")), ret(load("x"))), m("p.C#c()I", "", "I", local("x", "I"), assign("x", N_), ret(load("x"))),
                        m("p.C#plain()I", "", "I", "", RET_0)),
                "p.C#a()I", acc("[]", "[]", S0), "p.C#b()I", acc("[]", "[]", S0), "p.C#c()I", acc("[]", "[]", S0), "p.C#plain()I", acc("[]", "[]", NOK));
        add("a chain z -> y -> x, x reads a scalar (the other order of ids)", ms(m("p.C#z()I", "", "I", local("v", "I"), assign("v", call("p.C#y()I")), ret(load("v"))),
                        m("p.C#y()I", "", "I", local("v", "I"), assign("v", call("p.C#x()I")), ret(load("v"))), m("p.C#x()I", "", "I", local("v", "I"), assign("v", N_), ret(load("v")))),
                "p.C#z()I", acc("[]", "[]", S0), "p.C#y()I", acc("[]", "[]", S0), "p.C#x()I", acc("[]", "[]", S0));
        add("mutual recursion e <-> o, o reads a scalar, top calls e", ms(
                        m("p.D#e(I)I", param("c", "I"), "I", local("k", "I") + "," + local("r", "I"), iff(cmp("icmple", load("c"), ZERO), RET_0, ""), assign("k", bin("isub", load("c"), ONE)),
                                assign("r", call("p.D#o(I)I", load("k"))), ret(load("r"))),
                        m("p.D#o(I)I", param("c", "I"), "I", local("n", "I") + "," + local("k", "I") + "," + local("r", "I"), assign("n", N_), iff(cmp("icmple", load("c"), ZERO), ret(load("n")), ""),
                                assign("k", bin("isub", load("c"), ONE)), assign("r", call("p.D#e(I)I", load("k"))), ret(load("r"))),
                        m("p.D#top()I", "", "I", local("r", "I"), assign("r", call("p.D#e(I)I", cst("I", "3"))), ret(load("r")))),
                "p.D#e(I)I", acc("[]", "[]", S0), "p.D#o(I)I", acc("[]", "[]", S0), "p.D#top()I", acc("[]", "[]", S0));
        add("a read in an arm that never runs lists the word, and so does its caller", ms(m("p.E#dead()I", "", "I", local("x", "I"), iff(nullcmp("isnull", NIL), RET_0, assign("x", N_) + "," + ret(load("x")))),
                        m("p.E#up()I", "", "I", local("r", "I"), assign("r", call("p.E#dead()I")), ret(load("r")))),
                "p.E#dead()I", acc("[]", "[]", S0), "p.E#up()I", acc("[]", "[]", S0));
    }

    /** The entry as one line: ACCEPTED with reads, writes and assumes; REJECTED with its codes (and details), each once. */
    static String render(Manifest.Entry e) {
        return switch (e) {
            case Manifest.Accepted a -> acc(a.reads().toString(), a.writes().toString(), a.assumes().toString());
            case Manifest.Rejected r -> {
                TreeSet<String> codes = new TreeSet<>();
                for (Ir.Reason x : r.reasons()) {
                    codes.add(x.code() + x.detail().map(d -> ":" + d).orElse(""));
                }
                yield "REJECTED " + codes;
            }
        };
    }

    /** The case's failures, one line each; empty when every pinned entry is the text's. */
    static List<String> judge(Case c) {
        List<String> out = new ArrayList<>();
        Checked checked;
        try {
            checked = OwnChecker.check(c.doc().getBytes(StandardCharsets.UTF_8));
        } catch (Exception e) {
            out.add("no manifest: " + e);
            return out;
        }
        Map<String, String> got = new LinkedHashMap<>();
        for (Manifest.Entry e : checked.manifest().methods()) {
            got.put(e instanceof Manifest.Accepted a ? a.id() : ((Manifest.Rejected) e).id(), render(e));
        }
        for (var w : c.want().entrySet()) {
            String g = got.get(w.getKey());
            if (!w.getValue().equals(g)) {
                out.add(w.getKey() + ": want " + w.getValue() + ", got " + g);
            }
        }
        return out;
    }
}
