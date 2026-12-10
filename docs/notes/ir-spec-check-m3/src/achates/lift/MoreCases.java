package achates.lift;

import static achates.lift.ValidatorCases.A;
import static achates.lift.ValidatorCases.AS;
import static achates.lift.ValidatorCases.B;
import static achates.lift.ValidatorCases.BLOCK;
import static achates.lift.ValidatorCases.BRK;
import static achates.lift.ValidatorCases.C;
import static achates.lift.ValidatorCases.CALLE;
import static achates.lift.ValidatorCases.CALLV;
import static achates.lift.ValidatorCases.CD;
import static achates.lift.ValidatorCases.CI;
import static achates.lift.ValidatorCases.CMP;
import static achates.lift.ValidatorCases.E;
import static achates.lift.ValidatorCases.I;
import static achates.lift.ValidatorCases.IF;
import static achates.lift.ValidatorCases.J;
import static achates.lift.ValidatorCases.L;
import static achates.lift.ValidatorCases.LE;
import static achates.lift.ValidatorCases.LEN;
import static achates.lift.ValidatorCases.LOOP;
import static achates.lift.ValidatorCases.LP;
import static achates.lift.ValidatorCases.MNA;
import static achates.lift.ValidatorCases.N;
import static achates.lift.ValidatorCases.NA;
import static achates.lift.ValidatorCases.NC;
import static achates.lift.ValidatorCases.NN;
import static achates.lift.ValidatorCases.NS;
import static achates.lift.ValidatorCases.P;
import static achates.lift.ValidatorCases.RET;
import static achates.lift.ValidatorCases.RETV;
import static achates.lift.ValidatorCases.ST;
import static achates.lift.ValidatorCases.U;
import static achates.lift.ValidatorCases.badDoc;
import static achates.lift.ValidatorCases.bad;
import static achates.lift.ValidatorCases.check;
import static achates.lift.ValidatorCases.doc;
import static achates.lift.ValidatorCases.method;
import static achates.lift.ValidatorCases.neg;
import static achates.lift.ValidatorCases.ok;
import static achates.lift.ValidatorCases.one;
import static achates.lift.ValidatorCases.q;

/** SCRATCH, M3-T1a: the one-fault invalid documents, and the finer valid ones, for ValidatorCases. */
final class MoreCases {
    static String withLine(String stmt, long line) {
        return stmt.substring(0, stmt.length() - 1) + ",\"line\":" + line + "}";
    }

    static String add(String node, String member) {
        return node.substring(0, node.length() - 1) + "," + member + "}";
    }

    /** `p.A#f(...)` of the given params that reads a[i] into t, as a valid base to break. */
    static final String RD_P = "a:[I,i:I";
    static final String RD_L = "t:I";

    static void run() {
        syntax();
        kinds();
        document();
        signature();
        flow();
        types();
        booleans();
        arrays();
        guards();
        calls();
        refused();
        outlines();
        nesting();
    }

    /** n ineg over a load of x: depth n + 1, the leaf with its place (the worst leaf for JSON nesting). */
    static String negL(int n) {
        String e = L("x");
        for (int i = 0; i < n; i++) {
            e = U("ineg", e);
        }
        return e;
    }

    /** 3.5: each M3 node keeps the statement's JSON nesting to 66 levels below the statement (the statement object is level 0). */
    static void nesting() {
        String[][] worst = {
            {"heap read, index depth 63", AS("t", LE("a", negL(62)))},
            {"store, index depth 64", ST(E("a", negL(63)), I(0))},
            {"store, value depth 64", ST(E("a", I(0)), negL(63))},
            {"multianewarray, item depth 63", AS("t", MNA("[[I", I(1), negL(62)))},
            {"newarray, length depth 63", AS("t", NA("[I", negL(62)))},
            {"check.index, index depth 64", CI("a", negL(63))},
            {"call as a value, argument depth 63", AS("t", CALLE("p.A#g(I)I", negL(62)))},
            {"if with cmp, operand depth 63", IF(CMP("icmpeq", negL(62), I(0)), A(), A())},
        };
        for (String[] w : worst) {
            int below = Json.nesting(Json.parse(w[1])) - 1;
            if (below > 66) {
                ValidatorCases.fail++;
                System.out.println("FAIL nesting " + w[0] + ": " + below + " levels below the statement, the text says at most 66");
            } else {
                ValidatorCases.pass++;
            }
            System.out.println("nesting below the statement: " + below + " (" + w[0] + ")");
        }
    }

    static void syntax() {
        String elemNoIdx = "{\"k\":\"elem\",\"array\":" + P("a") + "}";
        bad("V-SYN-2", "elem without index", RD_P, "I", RD_L, NN("a"), CI("a", L("i")), AS("t", LP(elemNoIdx)), RET(L("t")));
        bad("V-SYN-2", "elem with an extra member", RD_P, "I", RD_L, NN("a"), CI("a", L("i")),
                AS("t", LP(add(E("a", L("i")), "\"x\":1"))), RET(L("t")));
        bad("V-SYN-2", "check.index without array", RD_P, "V", "", "{\"k\":\"check.index\",\"index\":" + L("i") + "}", RETV);
        bad("V-SYN-2", "newarray without length", "", "[I", "t:[I", AS("t", "{\"k\":\"newarray\",\"type\":\"[I\"}"), RET(L("t")));
        bad("V-SYN-2", "multianewarray lengths is a string", "", "[[I", "t:[[I",
                AS("t", "{\"k\":\"multianewarray\",\"type\":\"[[I\",\"lengths\":\"ab\"}"), RET(L("t")));
        bad("V-SYN-2", "nullcmp without op", "a:[I", "I", "", IF("{\"k\":\"nullcmp\",\"arg\":" + L("a") + "}", A(RET(I(1))), A(RET(I(0)))));
        bad("V-SYN-2", "alen with an extra member", "a:[I", "I", "", NN("a"), RET(add(LEN("a"), "\"index\":0")));
        bad("V-SYN-2", "store without value", "a:[I,i:I", "V", "", NN("a"), CI("a", L("i")),
                "{\"k\":\"store\",\"place\":" + E("a", L("i")) + "}", RETV);
        bad("V-SYN-2", "return value a string", "", "I", "", "{\"k\":\"return\",\"value\":\"7\"}");
        bad("V-SYN-2", "loop id a string", "", "V", "", "{\"k\":\"loop\",\"id\":\"0\",\"body\":[" + BRK(0) + "]}", RETV);
        bad("V-SYN-2", "const value a number", "", "I", "", RET("{\"k\":\"const\",\"type\":\"I\",\"value\":7}"));
        bad("V-SYN-2", "return with an extra member", "", "V", "", add(RETV, "\"x\":1"));
        bad("V-SYN-2", "line a string", "n:I", "V", "", withLine(NS(L("n")), 1).replace("\"line\":1", "\"line\":\"1\""), RETV);
        bad("V-SYN-2", "check.nonnull with array instead of place", "a:[I", "V", "",
                "{\"k\":\"check.nonnull\",\"array\":" + P("a") + "}", RETV);
        // a param flag that is not a boolean, an array param type that is a number
        String d = one("a:[I", "V", "", RETV);
        badDoc("V-SYN-2", "nullable a string", d.replace("\"nullable\":false,\"unsigned\":false}]", "\"nullable\":\"no\",\"unsigned\":false}]"));
        badDoc("V-SYN-2", "param type a number", d.replace("\"type\":\"[I\"", "\"type\":3"));
        badDoc("V-SYN-2", "extra member of a method", d.replace("\"body\":", "\"extra\":\"x\",\"body\":"));
        // V-SYN-3
        bad("V-SYN-3", "line 0 on check.nonnull", "a:[I", "V", "", withLine(NN("a"), 0), RETV);
        bad("V-SYN-3", "line 65536 on store", "a:[I", "V", "", NN("a"), CI("a", I(0)), withLine(ST(E("a", I(0)), I(1)), 65536), RETV);
        bad("V-BODY-1,V-LBL-2,V-SYN-3", "break target 65536 (no label can have that id: V-LBL-2; the loop is then never left: V-BODY-1)", "", "V", "", "{\"k\":\"loop\",\"id\":0,\"body\":[{\"k\":\"break\",\"target\":65536}]}", RETV);
        // V-SYN-4 (a)
        bad("V-SYN-4", "store value depth 65", "a:[I", "V", "", NN("a"), CI("a", I(0)), ST(E("a", I(0)), neg(64)), RETV);
        bad("V-SYN-4", "store index depth 65", "a:[I", "V", "", NN("a"), CI("a", neg(64)), ST(E("a", neg(64)), I(0)), RETV);
        bad("V-SYN-4", "check.index index depth 65", "a:[I", "V", "", NN("a"), CI("a", neg(64)), RETV);
        bad("V-SYN-4", "check.newsize length depth 65", "", "V", "", NS(neg(64)), RETV);
        bad("V-SYN-4", "heap read depth 65 (index 64)", "a:[I", "I", "t1:I", NN("a"), CI("a", neg(63)), AS("t1", LE("a", neg(63))), RET(L("t1")));
        bad("V-SYN-4", "newarray depth 65", "", "[I", "t1:[I", NS(neg(63)), AS("t1", NA("[I", neg(63))), RET(L("t1")));
        bad("V-SYN-4", "multianewarray depth 65", "", "[[I", "t1:[[I", NS(I(1)), NS(neg(63)), AS("t1", MNA("[[I", I(1), neg(63))), RET(L("t1")));
        bad("V-SYN-4", "return depth 65", "", "I", "", RET(neg(64)));
        bad("V-SYN-4", "cond depth 65", "", "I", "", IF(CMP("icmpeq", neg(64), I(0)), A(RET(I(1))), A(RET(I(0)))));
        // V-SYN-4 (b): the text nests 257 levels: alone
        StringBuilder deep = new StringBuilder();
        for (int i = 0; i < 300; i++) {
            deep.append('[');
        }
        for (int i = 0; i < 300; i++) {
            deep.append(']');
        }
        String base = one("", "V", "", RETV);
        String deepDoc = base.substring(0, base.length() - 1) + ",\"x\":" + deep + "}";
        Map256.check("V-SYN-4 (b) alone", deepDoc);
    }

    /** V-SYN-4 (b) must be the only error. */
    static final class Map256 {
        static void check(String name, String json) {
            java.util.List<String> errs = Validator.validate(Json.m(Json.parse(json)));
            if (errs.size() == 1 && errs.get(0).startsWith("V-SYN-4 - (root):")) {
                ValidatorCases.pass++;
            } else {
                ValidatorCases.fail++;
                System.out.println("FAIL " + name + ": " + errs);
            }
        }
    }

    static void kinds() {
        bad("V-KIND-1", "place field", "", "I", "t:I", AS("t", LP("{\"k\":\"field\",\"name\":\"x\"}")), RET(L("t")));
        bad("V-KIND-1", "place static", "", "I", "t:I", AS("t", LP("{\"k\":\"static\",\"name\":\"x\"}")), RET(L("t")));
        bad("V-KIND-1", "expr new", "", "I", "t:I", AS("t", "{\"k\":\"new\",\"class\":\"p/A\"}"), RET(L("t")));
        bad("V-KIND-1", "stmt throw", "", "V", "", "{\"k\":\"throw\",\"value\":" + I(1) + "}", RETV);
        bad("V-KIND-1", "cmp where an expression stands", "", "I", "", RET(CMP("icmpeq", I(1), I(2))));
        bad("V-KIND-1", "const as cond", "", "I", "", IF(I(1), A(RET(I(1))), A(RET(I(0)))));
        bad("V-KIND-1", "unknown place", "", "I", "t:I", AS("t", LP("{\"k\":\"foo\",\"name\":\"x\"}")), RET(L("t")));
        bad("V-KIND-1", "nullcmp as an expression", "a:[I", "I", "", RET(NC("isnull", L("a"))));
        bad("V-KIND-1", "elem as a statement", "a:[I,i:I", "V", "", E("a", L("i")), RETV);
        bad("V-KIND-1", "missing k (an expression)", "", "I", "", RET("{\"type\":\"I\",\"value\":\"1\"}"));
        bad("V-KIND-1", "k not a string", "", "I", "", RET("{\"k\":1,\"type\":\"I\",\"value\":\"1\"}"));
        bad("V-KIND-1", "store to a field", "", "V", "", "{\"k\":\"store\",\"place\":{\"k\":\"field\",\"name\":\"x\"},\"value\":" + I(1) + "}", RETV);
        bad("V-KIND-1", "acmpeq as cond", "a:[I,b:[I", "I", "", IF("{\"k\":\"acmpeq\",\"left\":" + L("a") + ",\"right\":" + L("b") + "}", A(RET(I(1))), A(RET(I(0)))));
        badDoc("V-KIND-1", "call as a binop operand",
                doc(method("p.A#f(I)I", "x:I", "I", "", A(RET(B("iadd", "{\"k\":\"call\",\"target\":\"p.A#g(I)I\",\"args\":[" + L("x") + "]}", I(1)))), ""),
                        method("p.A#g(I)I", "x:I", "I", "", A(RET(L("x"))), "")));
        bad("V-KIND-1", "call node as the value of a store", "a:[I,i:I", "V", "", NN("a"), CI("a", L("i")),
                ST(E("a", L("i")), "{\"k\":\"call\",\"target\":\"p.A#f(I)I\",\"args\":[" + I(0) + "]}"), RETV);
    }

    static void document() {
        String base = one("a:[I", "V", "", RETV);
        badDoc("V-DOC-1", "schema", base.replace("achates-ir/0.1", "achates-ir/0.2"));
        badDoc("V-DOC-2", "empty methods", "{\"schema\":\"achates-ir/0.1\",\"methods\":[]}");
        badDoc("V-CMP-1", "compiler", base.replace("\"javac\"", "\"gcc\""));
        badDoc("V-METH-1", "refused and lifted", base.replace("\"body\":", "\"refused\":[],\"body\":"));
        String m1 = method("p.A#f([I)V", "a:[I", "V", "", A(RETV), "");
        String m2 = method("p.A#g([J)V", "a:[J", "V", "", A(RETV), "");
        check("two methods ordered", "", doc(m1, m2));
        check("V-DOC-2 order", "V-DOC-2", doc(m2, m1));
        check("V-DOC-2 twice", "V-DOC-2", doc(m1, m1));
        // V-ID-1: ids that do not fit 2.2, with a params list that agrees where the descriptor can be read
        String[][] ids = {
                {"p..A#f()V", ""}, {"p.A#()V", ""}, {"#f()V", ""}, {"p.A#f([[)V", ""}, {"p.A#f(I)", ""}, {"p.A#f()[V", ""}, {"p.A#f()V ", ""},
                {"p.A#f(Lp/;)V", ""}, {"p.A#f(Lp//A;)V", ""}, {"p.A#f(" + "[".repeat(256) + "I)V", ""}, {"p.A#f(II", ""}, {"p.A f()V", ""},
                {"p.A#f()VV", ""}, {"p.A#f(V)V", ""}, {"p.A.#f()V", ""}, {"p.A#f<x>()V", ""},
        };
        for (String[] id : ids) {
            badDoc("V-ID-1", "id " + id[0].replace("[".repeat(256), "[x256"), doc(method(id[0], "", "V", "", A(RETV), "")));
        }
        check("id <init> fits", "", doc(method("p.A#<init>()V", "", "V", "", A(RETV), "")));
        check("id with a class in the descriptor fits (type is reserved)", "V-TYP-1",
                doc(method("p.A#f(Lp/A;)V", "x:Lp/A;", "V", "", A(RETV), "")));
    }

    static void signature() {
        badDoc("V-SIG-1", "count", doc(method("p.A#f()V", "a:I", "V", "", A(RETV), "")));
        badDoc("V-SIG-1", "array param vs int", doc(method("p.A#f(I)V", "a:[I", "V", "", A(RETV), "")));
        badDoc("V-SIG-1", "[J vs [I", doc(method("p.A#f([I)V", "a:[J", "V", "", A(RETV), "")));
        badDoc("V-SIG-1", "[[I vs [I", doc(method("p.A#f([I)V", "a:[[I", "V", "", A(RETV), "")));
        badDoc("V-SIG-1", "ret V vs I", doc(method("p.A#f()I", "", "V", "", A(RETV), "")));
        badDoc("V-SIG-1", "ret [I vs [[I", doc(method("p.A#f()[[I", "", "[I", "", A(RET(N("[I"))), "")));
        badDoc("V-SIG-1", "order", doc(method("p.A#f(I[I)V", "a:[I,b:I", "V", "", A(RETV), "")));
        badDoc("V-SIG-1", "B for I", doc(method("p.A#f(I)V", "a:B", "V", "", A(AS("a_1", "{\"k\":\"conv\",\"op\":\"ofByte\",\"arg\":" + L("a") + "}"), RETV), "")
                .replace("\"locals\":[]", "\"locals\":[{\"name\":\"a_1\",\"type\":\"I\"}]")));
        // V-TYP-1
        badDoc("V-TYP-1", "param [F", doc(method("p.A#f([F)V", "a:[F", "V", "", A(RETV), "")));
        badDoc("V-TYP-1", "param [Ljava/lang/String;", doc(method("p.A#f([Ljava/lang/String;)V", "a:[Ljava/lang/String;", "V", "", A(RETV), "")));
        badDoc("V-TYP-1", "param F", doc(method("p.A#f(F)V", "a:F", "V", "", A(RETV), "")));
        badDoc("V-TYP-1", "param D", doc(method("p.A#f(D)V", "a:D", "V", "", A(RETV), "")));
        badDoc("V-TYP-1,V-SIG-1", "param V", doc(method("p.A#f(I)V", "a:V", "V", "", A(RETV), "")));
        badDoc("V-TYP-1", "ret F", doc(method("p.A#f()F", "", "F", "", A(RETV), "")));
        badDoc("V-TYP-1", "ret [[Lp/A;", doc(method("p.A#f()[[Lp/A;", "", "[[Lp/A;", "", A(RETV), "")));
        badDoc("V-TYP-1,V-SIG-1", "param [ alone", doc(method("p.A#f(I)V", "a:[", "V", "", A(RETV), "")));
        for (String t : new String[] {"Z", "B", "S", "C", "V", "[F", "[", "Lp/A;", "F"}) {
            badDoc("V-TYP-1", "local " + t, doc(method("p.A#f()V", "", "V", "t:" + t, A(AS("t", I(0)), RETV), "")));
        }
        check("local [I is fine", "", doc(method("p.A#f()V", "", "V", "t:[I", A(AS("t", N("[I")), RETV), "")));
        // V-FLAG-1, V-NAME-1
        String d = one("a:[I", "V", "", RETV);
        badDoc("V-FLAG-1", "param unsigned", d.replace("\"unsigned\":false}", "\"unsigned\":true}"));
        badDoc("V-FLAG-1", "ret nullable", d.replace("\"ret\":{\"type\":\"V\",\"nullable\":false", "\"ret\":{\"type\":\"V\",\"nullable\":true"));
        badDoc("V-NAME-1", "name 1b", one("1b:[I", "V", "", RETV));
        badDoc("V-NAME-1", "duplicate param and local", one("a:[I", "V", "a:[I", AS("a", N("[I")), RETV));
        badDoc("V-NAME-1", "duplicate params", one("a:[I,a:[J", "V", "", RETV));
    }

    static void flow() {
        // V-LOC-1, V-BODY-1, V-USE-2, V-LBL
        bad("V-LOC-1", "array local never assigned", "", "V", "t:[I", RETV);
        bad("V-LOC-1", "order of first assignment", "", "V", "u:[I,t:I", AS("t", I(0)), AS("u", N("[I")), RETV);
        ok("order of first assignment, arrays", "", "V", "t:I,u:[I", AS("t", I(0)), AS("u", N("[I")), RETV);
        bad("V-BODY-1", "statement after return", "", "V", "", RETV, NS(I(1)));
        badDoc("V-BODY-1", "empty body", one("", "V", ""));
        bad("V-BODY-1", "the body completes", "a:[I", "V", "", NN("a"));
        ok("void return in an if", "n:I", "V", "", IF(CMP("icmpgt", L("n"), I(0)), A(RETV), A()), RETV);
        bad("V-BODY-1", "return after a void return in an if arm", "n:I", "V", "", IF(CMP("icmpgt", L("n"), I(0)), A(RETV, RETV), A()), RETV);
        // V-USE-2 with array locals and the new statements
        bad("V-USE-2", "nonnull of a local assigned in one arm", "a:[I,n:I", "V", "t:[I",
                IF(CMP("icmpgt", L("n"), I(0)), A(AS("t", L("a"))), A()), NN("t"), RETV);
        bad("V-USE-2", "alen of a local assigned in one arm", "a:[I,n:I", "I", "t:[I",
                IF(CMP("icmpgt", L("n"), I(0)), A(AS("t", L("a"))), A()), NN("t"), RET(LEN("t")));
        bad("V-USE-2", "an index local assigned in one arm", "a:[I,n:I", "V", "i:I",
                IF(CMP("icmpgt", L("n"), I(0)), A(AS("i", I(0))), A()), NN("a"), CI("a", L("i")), RETV);
        bad("V-USE-2", "the value of an assign read before the assign", "a:[I", "V", "t:[I", AS("t", L("t")), RETV);
        bad("V-USE-2", "a check.newsize reads", "", "V", "n:I", NS(L("n")), AS("n", I(1)), RETV);
        ok("assigned in a loop that breaks", "a:[I", "V", "t:[I", LOOP(0, AS("t", L("a")), BRK(0)), NN("t"), RETV);
        ok("assigned in both arms", "a:[I,n:I", "V", "t:[I",
                IF(CMP("icmpgt", L("n"), I(0)), A(AS("t", L("a"))), A(AS("t", N("[I")))), NN("t"), RETV);
        ok("assigned before a block break", "a:[I,n:I", "V", "t:[I",
                BLOCK(0, IF(CMP("icmpgt", L("n"), I(0)), A(AS("t", L("a")), BRK(0)), A()), AS("t", N("[I"))), NN("t"), RETV);
        bad("V-USE-2", "block break before the assign", "a:[I,n:I", "V", "t:[I",
                BLOCK(0, IF(CMP("icmpgt", L("n"), I(0)), A(BRK(0)), A()), AS("t", N("[I"))), NN("t"), RETV);
    }

    static void types() {
        bad("V-TYPE-1", "i2b of a long", "", "B", "", RET(C("toByte", C("i2b", J(1)))));
        bad("V-TYPE-1", "unop with op i2b", "x:I", "I", "", RET(U("i2b", L("x"))));
        bad("V-TYPE-1", "conv with op ineg", "x:I", "I", "", RET(C("ineg", L("x"))));
        bad("V-TYPE-1", "iadd of an array", "a:[I", "I", "", RET(B("iadd", L("a"), I(1))));
        bad("V-TYPE-1", "ofByte of an int", "", "I", "t:I", AS("t", C("ofByte", I(1))), RET(L("t")));
        bad("V-TYPE-1", "toChar of a long", "", "C", "", RET(C("toChar", J(1))));
        bad("V-TYPE-1", "unknown binop op", "x:I", "I", "", RET(B("fadd", L("x"), L("x"))));
        bad("V-TYPE-2", "lcmp of ints", "x:I", "I", "", RET(B("lcmp", L("x"), L("x"))));
        ok("narrow conversions", "x:I", "I", "", RET(C("i2c", C("i2s", C("i2b", L("x"))))));
        bad("V-TYPE-1", "i2l of an array", "a:[I", "J", "", RET(C("i2l", L("a"))));
        // V-ASG-1
        bad("V-ASG-1", "[J null into [I", "", "V", "t:[I", AS("t", N("[J")), RETV);
        bad("V-ASG-1", "heap read of [I into J", "a:[I,i:I", "V", "t:J", NN("a"), CI("a", L("i")), AS("t", LE("a", L("i"))), RETV);
        bad("V-ASG-1", "newarray into an int", "n:I", "V", "t:I", NS(L("n")), AS("t", NA("[I", L("n"))), RETV);
        bad("V-ASG-1", "row read into an int", "m:[[I,i:I", "V", "t:I", NN("m"), CI("m", L("i")), AS("t", LE("m", L("i"))), RETV);
        bad("V-ASG-1", "[B into [Z", "a:[B", "V", "t:[Z", AS("t", L("a")), RETV);
        bad("V-ASG-1", "heap read of [J into [I", "m:[[J,i:I", "V", "t:[I", NN("m"), CI("m", L("i")), AS("t", LE("m", L("i"))), RETV);
        ok("row read into a row", "m:[[J,i:I", "V", "t:[J", NN("m"), CI("m", L("i")), AS("t", LE("m", L("i"))), RETV);
        bad("V-ASG-1", "assign to an undeclared local", "", "V", "", AS("zz", I(1)), RETV);
        // V-CHK-1, V-COND-1, V-NULL-1
        bad("V-CHK-1", "divisor an array", "a:[I", "V", "", CD(L("a")), RETV);
        bad("V-CHK-1", "check.newsize of a long (no rule of the text; V-CHK-1 chosen)", "", "V", "", NS(J(1)), RETV);
        ok("check.divisor of a long", "x:J", "V", "", CD(L("x")), RETV);
        bad("V-COND-1", "cmp of an array", "a:[I", "I", "", IF(CMP("icmpeq", L("a"), I(0)), A(RET(I(1))), A(RET(I(0)))));
        bad("V-COND-1", "cmp op isnull", "x:I", "I", "", IF(CMP("isnull", L("x"), I(0)), A(RET(I(1))), A(RET(I(0)))));
        bad("V-NULL-1", "nullcmp op", "a:[I", "I", "", IF(NC("icmpeq", L("a")), A(RET(I(1))), A(RET(I(0)))));
        bad("V-NULL-1", "nullcmp of an int", "x:I", "I", "", IF(NC("isnull", L("x")), A(RET(I(1))), A(RET(I(0)))));
        bad("V-NULL-1", "nullcmp of a long constant", "", "I", "", IF(NC("isnull", J(0)), A(RET(I(1))), A(RET(I(0)))));
        // V-CONST-1
        bad("V-CONST-1", "[I const with value 0", "", "[I", "", RET("{\"k\":\"const\",\"type\":\"[I\",\"value\":\"0\"}"));
        bad("V-CONST-1", "[F const", "", "I", "", RET("{\"k\":\"const\",\"type\":\"[F\",\"value\":\"null\"}"));
        bad("V-CONST-1", "I const with value null", "", "I", "", RET("{\"k\":\"const\",\"type\":\"I\",\"value\":\"null\"}"));
        bad("V-CONST-1", "B const", "", "I", "", RET("{\"k\":\"const\",\"type\":\"B\",\"value\":\"1\"}"));
        bad("V-CONST-1", "[I const with empty value", "", "[I", "", RET("{\"k\":\"const\",\"type\":\"[I\",\"value\":\"\"}"));
        bad("V-CONST-1", "256-dimension const", "", "[I", "", RET("{\"k\":\"const\",\"type\":\"" + "[".repeat(256) + "I\",\"value\":\"null\"}"));
        ok("255-dimension const", "", "V", "t:" + "[".repeat(255) + "I", AS("t", N("[".repeat(255) + "I")), RETV);
    }

    static void booleans() {
        String cp = "p:Z,b:B";
        String cl = "p_1:I,b_1:I";
        String copies = join(AS("p_1", C("ofBool", L("p"))), AS("b_1", C("ofByte", L("b"))));
        ok("Z and B params", cp, "I", cl, AS("p_1", C("ofBool", L("p"))), AS("b_1", C("ofByte", L("b"))), RET(B("iadd", L("p_1"), L("b_1"))));
        bad("V-BOOL-1", "a second load of the B parameter", cp, "I", cl + ",u:I", AS("p_1", C("ofBool", L("p"))), AS("b_1", C("ofByte", L("b"))),
                AS("u", C("ofByte", L("b"))), RET(L("u")));
        bad("V-ASG-1,V-BOOL-1", "toByte not at the return", "", "I", "t:I", AS("t", C("toByte", I(1))), RET(L("t")));
        bad("V-BOOL-1,V-RET-1", "toShort in a B method", "", "B", "", RET(C("toShort", I(1))));
        bad("V-BOOL-1", "the copy of the second parameter is missing", "b:B,s:S", "I", "b_1:I",
                AS("b_1", C("ofByte", L("b"))), RET(L("b_1")));
        bad("V-BOOL-1", "copies in the wrong order", "b:B,s:S", "I", "s_1:I,b_1:I",
                AS("s_1", C("ofShort", L("s"))), AS("b_1", C("ofByte", L("b"))), RET(L("b_1")));
        bad("V-BOOL-1,V-TYPE-1", "ofShort for a C parameter", "c:C", "I", "c_1:I", AS("c_1", C("ofShort", L("c"))), RET(L("c_1")));
        bad("V-ASG-1", "assign to a B parameter", "b:B", "I", "b_1:I", AS("b_1", C("ofByte", L("b"))), AS("b", I(1)), RET(L("b_1")));
        bad("V-BOOL-1", "copy target is a parameter", "b:B,x:I", "I", "", AS("x", C("ofByte", L("b"))), RET(L("x")));
        bad("V-BOOL-1", "no copy at all (a body that only returns)", "c:C", "I", "", RET(I(1)));
        // V-RET-1
        bad("V-RET-1", "value in a V method", "", "V", "", RET(I(1)));
        bad("V-RET-1", "no value in an I method", "", "I", "", RETV);
        bad("V-RET-1", "[J null for [I", "", "[I", "", RET(N("[J")));
        bad("V-RET-1", "int for a B method", "x:I", "B", "", RET(L("x")));
        bad("V-BOOL-1,V-RET-1", "toBool in a B method", "x:I", "B", "", RET(C("toBool", L("x"))));
        bad("V-RET-1", "array of another type", "a:[J", "[I", "", RET(L("a")));
        bad("V-RET-1", "an array for an int", "a:[J", "I", "", RET(L("a")));
        bad("V-RET-1", "an int for an array", "x:I", "[I", "", RET(L("x")));
        bad("V-RET-1", "Z method returns toByte-less node", "x:I", "Z", "", RET(L("x")));
    }

    static String join(String... xs) {
        return String.join(",", xs);
    }

    static void arrays() {
        // V-ELEM-1
        bad("V-ELEM-1", "elem of an int local", "x:I", "I", "t:I", NN("x"), CI("x", I(0)), AS("t", LE("x", I(0))), RET(L("t")));
        bad("V-ELEM-1,V-IDX-1", "nested elem as an array (no check.index can match it: V-IDX-1 follows)", "m:[[I", "I", "t:I", NN("m"), CI("m", I(0)),
                AS("t", LP("{\"k\":\"elem\",\"array\":" + E("m", I(0)) + ",\"index\":" + I(0) + "}")), RET(L("t")));
        bad("V-ELEM-1", "elem index a long", "a:[I", "I", "t:I", NN("a"), CI("a", J(0)), AS("t", LE("a", J(0))), RET(L("t")));
        bad("V-ELEM-1", "alen of an int", "x:I", "I", "", NN("x"), RET(LEN("x")));
        bad("V-ELEM-1", "check.nonnull of an int", "x:I", "V", "", NN("x"), RETV);
        bad("V-ELEM-1", "check.nonnull of an elem place", "m:[[I", "V", "", NN("m"), CI("m", I(0)),
                "{\"k\":\"check.nonnull\",\"place\":" + E("m", I(0)) + "}", RETV);
        bad("V-ELEM-1", "check.index array an int", "x:I", "V", "", NN("x"), CI("x", I(0)), RETV);
        bad("V-ELEM-1", "check.index index a long", "a:[I", "V", "", NN("a"), CI("a", J(0)), RETV);
        bad("V-ELEM-1", "alen of an elem", "m:[[I", "I", "", "{\"k\":\"return\",\"value\":{\"k\":\"alen\",\"array\":" + E("m", I(0)) + "}}");
        bad("V-ELEM-1", "alen of a Z parameter", "z:Z", "I", "z_1:I", AS("z_1", C("ofBool", L("z"))), NN("z"), RET(LEN("z")));
        // V-HEAP-1
        String rd = "a:[I,i:I";
        String pre = join(NN("a"), CI("a", L("i")));
        bad("V-HEAP-1", "heap read inside iadd", rd, "I", "", NN("a"), CI("a", L("i")), RET(B("iadd", LE("a", L("i")), I(1))));
        bad("V-HEAP-1", "heap read as a store value", rd, "V", "", NN("a"), CI("a", L("i")), ST(E("a", L("i")), LE("a", L("i"))), RETV);
        bad("V-HEAP-1", "heap read as a return value", rd, "I", "", NN("a"), CI("a", L("i")), RET(LE("a", L("i"))));
        bad("V-HEAP-1", "heap read as a cond operand", rd, "I", "", NN("a"), CI("a", L("i")),
                IF(CMP("icmpeq", LE("a", L("i")), I(0)), A(RET(I(1))), A(RET(I(0)))));
        bad("V-HEAP-1", "heap read as a selector", rd, "V", "", NN("a"), CI("a", L("i")),
                "{\"k\":\"switch\",\"selector\":" + LE("a", L("i")) + ",\"cases\":[],\"default\":[" + RETV + "]}");
        bad("V-HEAP-1", "heap read in an index", "a:[I,b:[I,i:I", "I", "t:I", NN("b"), CI("b", L("i")), NN("a"), CI("a", LE("b", L("i"))),
                AS("t", LE("a", LE("b", L("i")))), RET(L("t")));
        bad("V-HEAP-1", "heap read as a newarray length", "a:[I,i:I", "[I", "t:[I", NN("a"), CI("a", L("i")), NS(LE("a", L("i"))),
                AS("t", NA("[I", LE("a", L("i")))), RET(L("t")));
        bad("V-HEAP-1", "heap read as a multianewarray item", "a:[I,i:I", "[[I", "t:[[I", NN("a"), CI("a", L("i")), NS(LE("a", L("i"))), NS(I(1)),
                AS("t", MNA("[[I", LE("a", L("i")), I(1))), RET(L("t")));
        bad("V-HEAP-1", "heap read as a divisor", rd, "V", "", NN("a"), CI("a", L("i")), CD(LE("a", L("i"))), RETV);
        bad("V-HEAP-1", "heap read as a check.newsize length", rd, "V", "", NN("a"), CI("a", L("i")), NS(LE("a", L("i"))), RETV);
        bad("V-HEAP-1", "heap read as a check.index index", "a:[I,b:[I,i:I", "V", "", NN("b"), CI("b", L("i")), NN("a"), CI("a", LE("b", L("i"))), RETV);
        bad("V-HEAP-1", "newarray in a return", "n:I", "[I", "", NS(L("n")), RET(NA("[I", L("n"))));
        bad("V-HEAP-1", "newarray as a store value", "m:[[I,i:I", "V", "", NN("m"), CI("m", L("i")), ST(E("m", L("i")), NA("[I", I(1))), RETV);
        bad("V-HEAP-1", "multianewarray inside nullcmp", "", "I", "", IF(NC("isnull", MNA("[[I", I(1), I(1))), A(RET(I(1))), A(RET(I(0)))));
        bad("V-CALL-1,V-HEAP-1", "multianewarray as a call argument (the arity is wrong too)", "", "V", "",
                "{\"k\":\"call\",\"target\":\"p.A#f()V\",\"args\":[" + MNA("[[I", I(1), I(1)) + "]}", RETV);
        // V-STORE-1
        bad("V-STORE-1", "store to a local place", "", "V", "t:I", AS("t", I(0)), "{\"k\":\"store\",\"place\":" + P("t") + ",\"value\":" + I(1) + "}", RETV);
        bad("V-STORE-1", "long into [I", "a:[I,i:I", "V", "", NN("a"), CI("a", L("i")), ST(E("a", L("i")), J(1)), RETV);
        bad("V-STORE-1", "int into [J", "a:[J,i:I", "V", "", NN("a"), CI("a", L("i")), ST(E("a", L("i")), I(1)), RETV);
        bad("V-STORE-1", "[J row into [[I", "m:[[I,r:[J,i:I", "V", "", NN("m"), CI("m", L("i")), ST(E("m", L("i")), L("r")), RETV);
        bad("V-STORE-1", "int into [[I", "m:[[I,i:I", "V", "", NN("m"), CI("m", L("i")), ST(E("m", L("i")), I(0)), RETV);
        bad("V-STORE-1", "array into [I", "a:[I,r:[I,i:I", "V", "", NN("a"), CI("a", L("i")), ST(E("a", L("i")), L("r")), RETV);
        bad("V-STORE-1", "[I null into [[J", "m:[[J,i:I", "V", "", NN("m"), CI("m", L("i")), ST(E("m", L("i")), N("[I")), RETV);
        ok("[[I null row, [[J row", "m:[[J,r:[J,i:I", "V", "", NN("m"), CI("m", L("i")), ST(E("m", L("i")), L("r")), RETV);
        // V-NEW-1 (types and counts)
        bad("V-NEW-1", "newarray of two dimensions", "n:I", "[[I", "t:[[I", NS(L("n")), AS("t", NA("[[I", L("n"))), RET(L("t")));
        bad("V-NEW-1", "newarray of a non-array type", "n:I", "I", "t:I", NS(L("n")), AS("t", NA("I", L("n"))), RET(L("t")));
        bad("V-NEW-1", "newarray [F", "n:I", "V", "t:[I", NS(L("n")), AS("t", NA("[F", L("n"))), RETV);
    }

    static void guards() {
        // V-NN-1
        bad("V-NN-1", "alen without nonnull", "a:[I", "I", "", RET(LEN("a")));
        bad("V-NN-1", "check.index without nonnull", "a:[I", "V", "", CI("a", I(0)), RETV);
        bad("V-NN-1", "store without nonnull", "a:[I", "V", "", CI("a", I(0)), ST(E("a", I(0)), I(1)), RETV);
        bad("V-NN-1", "heap read without nonnull", "a:[I", "I", "t:I", CI("a", I(0)), AS("t", LE("a", I(0))), RET(L("t")));
        bad("V-NN-1", "nonnull of another array", "a:[I,b:[I", "I", "", NN("b"), RET(LEN("a")));
        bad("V-NN-1", "nonnull after the use", "a:[I", "I", "t:I", AS("t", LEN("a")), NN("a"), RET(L("t")));
        bad("V-NN-1", "array assigned between the check and alen", "a:[I,b:[I", "I", "", NN("a"), AS("a", L("b")), RET(LEN("a")));
        bad("V-NN-1", "check in the outer array, use in the loop body", "a:[I", "V", "i:I",
                AS("i", I(0)), NN("a"), LOOP(0, IF(CMP("icmpge", L("i"), LEN("a")), A(BRK(0)), A()), AS("i", I(1))), RETV);
        bad("V-NN-1", "check in the then arm, use in the if cond", "a:[I", "I", "", IF(CMP("icmpgt", LEN("a"), I(0)), A(NN("a"), RET(I(1))), A(RET(I(0)))));
        bad("V-NN-1", "array assigned in a nested statement between", "a:[I,b:[I,n:I", "I", "",
                NN("a"), IF(CMP("icmpgt", L("n"), I(0)), A(AS("a", L("b"))), A()), RET(LEN("a")));
        ok("array assigned between but checked again", "a:[I,b:[I", "I", "", NN("a"), AS("a", L("b")), NN("a"), RET(LEN("a")));
        ok("store between a check and alen", "a:[I", "I", "", NN("a"), CI("a", I(0)), ST(E("a", I(0)), I(1)), RET(LEN("a")));
        ok("alen in a cond after the check", "a:[I", "I", "", NN("a"), IF(CMP("icmpgt", LEN("a"), I(0)), A(RET(I(1))), A(RET(I(0)))));
        bad("V-NN-1", "alen in a divisor", "a:[I,x:I", "I", "", CD(LEN("a")), RET(B("idiv", L("x"), LEN("a"))));
        bad("V-NN-1", "alen in a check.newsize", "a:[I", "V", "", NS(LEN("a")), RETV);
        // V-IDX-1
        bad("V-IDX-1", "store without check.index", "a:[I,i:I", "V", "", NN("a"), ST(E("a", L("i")), I(1)), RETV);
        bad("V-IDX-1", "heap read without check.index", "a:[I,i:I", "I", "t:I", NN("a"), AS("t", LE("a", L("i"))), RET(L("t")));
        bad("V-IDX-1", "check.index of another index", "a:[I,i:I,j:I", "V", "", NN("a"), CI("a", L("j")), ST(E("a", L("i")), I(1)), RETV);
        bad("V-IDX-1", "index assigned between", "a:[I,i:I", "V", "", NN("a"), CI("a", L("i")), AS("i", I(0)), ST(E("a", L("i")), I(1)), RETV);
        bad("V-NN-1,V-IDX-1", "array assigned between (the nonnull is stale too)", "a:[I,b:[I,i:I", "V", "", NN("a"), CI("a", L("i")), AS("a", L("b")),
                ST(E("a", L("i")), I(1)), RETV);
        bad("V-IDX-1", "check.index after the use", "a:[I,i:I", "V", "", NN("a"), ST(E("a", L("i")), I(1)), CI("a", L("i")), RETV);
        bad("V-IDX-1", "check in the outer array, store in the loop body", "a:[I,i:I", "V", "",
                NN("a"), CI("a", L("i")), LOOP(0, NN("a"), ST(E("a", L("i")), I(1)), BRK(0)), RETV);
        bad("V-IDX-1", "check.index of another array", "a:[I,b:[I,i:I", "V", "", NN("a"), NN("b"), CI("b", L("i")), ST(E("a", L("i")), I(1)), RETV);
        ok("store of the same index twice", "a:[I,i:I", "V", "", NN("a"), CI("a", L("i")), ST(E("a", L("i")), I(1)), ST(E("a", L("i")), I(2)), RETV);
        bad("V-IDX-1", "index tree differs: i+0", "a:[I,i:I", "V", "", NN("a"), CI("a", L("i")), ST(E("a", B("iadd", L("i"), I(0))), I(1)), RETV);
        ok("the check is the same JSON tree with members in another order", "a:[I,i:I", "V", "", NN("a"),
                CI("a", "{\"place\":" + P("i") + ",\"k\":\"load\"}"), ST(E("a", L("i")), I(1)), RETV);
        // V-NEW-1 (checks)
        bad("V-NEW-1", "newarray without check.newsize", "n:I", "[I", "t:[I", AS("t", NA("[I", L("n"))), RET(L("t")));
        bad("V-NEW-1", "check.newsize of another count", "n:I,m:I", "[I", "t:[I", NS(L("m")), AS("t", NA("[I", L("n"))), RET(L("t")));
        bad("V-NEW-1", "count assigned between", "n:I", "[I", "t:[I", NS(L("n")), AS("n", I(1)), AS("t", NA("[I", L("n"))), RET(L("t")));
        bad("V-NEW-1", "only the first of two counts checked", "n:I,m:I", "[[I", "t:[[I", NS(L("n")), AS("t", MNA("[[I", L("n"), L("m"))), RET(L("t")));
        bad("V-NEW-1", "only the second of two counts checked", "n:I,m:I", "[[I", "t:[[I", NS(L("m")), AS("t", MNA("[[I", L("n"), L("m"))), RET(L("t")));
        bad("V-NEW-1", "dimensions and lengths differ", "n:I", "[[I", "t:[[I", NS(L("n")), AS("t", MNA("[[I", L("n"))), RET(L("t")));
        bad("V-NEW-1", "more lengths than dimensions", "n:I", "[I", "t:[I", NS(L("n")), AS("t", MNA("[I", L("n"), L("n"))), RET(L("t")));
        bad("V-NEW-1", "empty lengths", "", "[I", "t:[I", AS("t", MNA("[I")), RET(L("t")));
        bad("V-CHK-1,V-NEW-1", "newarray length a long (the check.newsize of a long is V-CHK-1 by choice)", "", "[I", "t:[I", NS(J(1)), AS("t", NA("[I", J(1))), RET(L("t")));
        bad("V-CHK-1,V-NEW-1", "multianewarray count a long (same)", "", "[[I", "t:[[I", NS(I(1)), NS(J(1)), AS("t", MNA("[[I", I(1), J(1))), RET(L("t")));
        bad("V-NEW-1", "multianewarray of a non-array type", "", "I", "t:I", AS("t", MNA("I", I(1))), RET(L("t")));
        ok("allocation count checked once for two allocations", "n:I", "V", "t:[I,u:[I", NS(L("n")), AS("t", NA("[I", L("n"))), AS("u", NA("[I", L("n"))), RETV);
        // V-DIV-1
        bad("V-DIV-1", "division in a store value", "a:[I,x:I,y:I", "V", "", NN("a"), CI("a", I(0)), ST(E("a", I(0)), B("idiv", L("x"), L("y"))), RETV);
        bad("V-DIV-1", "division in a newarray length", "x:I,y:I", "[I", "t:[I", NS(B("idiv", L("x"), L("y"))), AS("t", NA("[I", B("idiv", L("x"), L("y")))), RET(L("t")));
        ok("division in a newarray length, guarded", "x:I,y:I", "[I", "t:[I", CD(L("y")), NS(B("idiv", L("x"), L("y"))),
                AS("t", NA("[I", B("idiv", L("x"), L("y")))), RET(L("t")));
        bad("V-DIV-1", "division in a multianewarray item", "x:I,y:I", "[[I", "t:[[I", NS(I(1)), NS(B("idiv", L("x"), L("x"))),
                AS("t", MNA("[[I", I(1), B("idiv", L("x"), L("x")))), RET(L("t")));
        bad("V-DIV-1", "division in a check.index index", "a:[I,x:I,y:I", "V", "", NN("a"), CI("a", B("irem", L("x"), L("y"))), RETV);
        bad("V-DIV-1,V-IDX-1", "division in a heap read index (y is read by the index tree)", "a:[I,x:I,y:I", "I", "t:I", NN("a"), CD(L("y")), CI("a", B("irem", L("x"), L("y"))),
                AS("y", I(1)), AS("t", LE("a", B("irem", L("x"), L("y")))), RET(L("t")));
        bad("V-DIV-1", "check in the then arm, division in the if cond", "x:I,y:I", "I", "",
                IF(CMP("icmpgt", B("idiv", L("x"), L("y")), I(0)), A(CD(L("y")), RET(I(1))), A(RET(I(0)))));
        bad("V-DIV-1", "divisor assigned between", "x:I,y:I", "I", "", CD(L("y")), AS("y", I(0)), RET(B("idiv", L("x"), L("y"))));
        bad("V-DIV-1", "divisor reads alen, array assigned between", "a:[I,b:[I,x:I", "I", "",
                NN("a"), CD(LEN("a")), AS("a", L("b")), NN("a"), RET(B("idiv", L("x"), LEN("a"))));
        ok("divisor reads alen, guarded", "a:[I,x:I", "I", "", NN("a"), CD(LEN("a")), RET(B("idiv", L("x"), LEN("a"))));
        bad("V-DIV-1", "ldiv with the check of the int narrowing", "x:J,y:J", "J", "", CD(C("l2i", L("y"))), RET(B("ldiv", L("x"), L("y"))));
    }

    static String callee(String id, String paramSpec, String ret) {
        String body = switch (ret) {
            case "V" -> A(RETV);
            case "I" -> A(RET(I(0)));
            case "J" -> A(RET(J(0)));
            default -> A(RET(N(ret)));
        };
        return method(id, paramSpec, ret, "", body, "");
    }

    static void calls() {
        String f = "p.A#f(I[I)I";
        check("call of g(I)I", "", doc(method("p.A#f(I)I", "x:I", "I", "t:I", A(AS("t", CALLE("p.A#g(I)I", L("x"))), RET(L("t"))), ""), callee("p.A#g(I)I", "x:I", "I")));
        check("V-CALL-1 array parameter", "V-CALL-1",
                doc(method("p.A#f([I)V", "a:[I", "V", "", A(CALLV("p.A#g([I)I", L("a")), RETV), ""), callee("p.A#g([I)I", "a:[I", "I")));
        check("V-CALL-1 void callee", "V-CALL-1",
                doc(method("p.A#f(I)V", "x:I", "V", "", A(CALLV("p.A#g(I)V", L("x")), RETV), ""), callee("p.A#g(I)V", "x:I", "V")));
        check("V-CALL-1 array result", "V-CALL-1",
                doc(method("p.A#f(I)V", "x:I", "V", "", A(CALLV("p.A#g(I)[I", L("x")), RETV), ""), callee("p.A#g(I)[I", "x:I", "[I")));
        check("V-CALL-1 byte parameter, int argument", "V-CALL-1",
                doc(method("p.A#f()V", "", "V", "", A(CALLV("p.A#g(B)I", I(0)), RETV), ""),
                        method("p.A#g(B)I", "b:B", "I", "b_1:I", A(AS("b_1", C("ofByte", L("b"))), RET(L("b_1"))), "")));
        check("V-CALL-1 argument count", "V-CALL-1",
                doc(method("p.A#f()I", "", "I", "t:I", A(AS("t", CALLE("p.A#g(I)I")), RET(L("t"))), ""), callee("p.A#g(I)I", "x:I", "I")));
        check("V-CALL-1 an array argument for an int", "V-CALL-1",
                doc(method("p.A#f([I)I", "a:[I", "I", "t:I", A(AS("t", CALLE("p.A#g(I)I", L("a"))), RET(L("t"))), ""), callee("p.A#g(I)I", "x:I", "I")));
        check("V-CALL-2 target missing", "V-CALL-2",
                doc(method("p.A#f(I)I", "x:I", "I", "t:I", A(AS("t", CALLE("p.A#h(I)I", L("x"))), RET(L("t"))), "")));
        check("V-CALL-1 target not an id", "V-CALL-1,V-CALL-2",
                doc(method("p.A#f(I)I", "x:I", "I", "t:I", A(AS("t", CALLE("nope", L("x"))), RET(L("t"))), "")));
        check("call depth 64 is valid (argument depth 63)", "",
                doc(method("p.A#f()I", "", "I", "t:I", A(AS("t", CALLE("p.A#g(I)I", neg(62))), RET(L("t"))), ""), callee("p.A#g(I)I", "x:I", "I")));
        check("call depth 65 (argument depth 64) is V-SYN-4", "V-SYN-4",
                doc(method("p.A#f()I", "", "I", "t:I", A(AS("t", CALLE("p.A#g(I)I", neg(63))), RET(L("t"))), ""), callee("p.A#g(I)I", "x:I", "I")));
        check("argument depth 65 is V-SYN-4", "V-SYN-4",
                doc(method("p.A#f()I", "", "I", "t:I", A(AS("t", CALLE("p.A#g(I)I", neg(64))), RET(L("t"))), ""), callee("p.A#g(I)I", "x:I", "I")));
    }

    static void refused() {
        String h = "\"id\":\"p.A#f()V\",\"compiler\":\"javac\",\"refused\":";
        check("refused NULL_ELEMENTS with at", "", doc("{" + h + "[{\"code\":\"NULL_ELEMENTS\",\"at\":3,\"line\":4}]}"));
        check("V-RSN-3 NULL_ELEMENTS with a detail", "V-RSN-3", doc("{" + h + "[{\"code\":\"NULL_ELEMENTS\",\"detail\":\"x\",\"at\":3}]}"));
        check("V-RSN-3 FLOAT without detail", "V-RSN-3", doc("{" + h + "[{\"code\":\"FLOAT\"}]}"));
        check("V-RSN-3 unknown code", "V-RSN-3", doc("{" + h + "[{\"code\":\"ARRAYS\"}]}"));
        check("V-RSN-4 NULL_ELEMENTS without at", "V-RSN-4", doc("{" + h + "[{\"code\":\"NULL_ELEMENTS\"}]}"));
        check("V-RSN-4 UNKNOWN_EXTERNAL detail not an id", "V-RSN-4", doc("{" + h + "[{\"code\":\"UNKNOWN_EXTERNAL\",\"detail\":\"abs\",\"at\":1}]}"));
        check("V-RSN-1 empty", "V-RSN-1", doc("{" + h + "[]}"));
        check("V-RSN-2 order", "V-RSN-2",
                doc("{" + h + "[{\"code\":\"FLOAT\",\"detail\":\"F\",\"at\":9},{\"code\":\"FLOAT\",\"detail\":\"D\",\"at\":2}]}"));
        check("UNSUPPORTED_TYPE and FLOAT without at come first", "",
                doc("{" + h + "[{\"code\":\"FLOAT\",\"detail\":\"[F\"},{\"code\":\"UNSUPPORTED_TYPE\",\"detail\":\"Lp/A;\"},{\"code\":\"NULL_ELEMENTS\",\"at\":4}]}"));
        check("V-RSN-2 duplicate", "V-RSN-2",
                doc("{" + h + "[{\"code\":\"NULL_ELEMENTS\",\"at\":4},{\"code\":\"NULL_ELEMENTS\",\"at\":4,\"line\":7}]}"));
    }

    static void outlines() {
        String ol = "[{\"id\":0,\"body\":" + A(NN("a"), CI("a", I(0)), ST(E("a", I(0)), I(1)), RETV) + "}]";
        check("guards inside an outline body", "",
                doc(method("p.A#f([I)V", "a:[I", "V", "", A("{\"k\":\"outlined\",\"outline\":0}"), ",\"outlines\":" + ol)));
        String ol2 = "[{\"id\":0,\"body\":" + A(CI("a", I(0)), ST(E("a", I(0)), I(1)), RETV) + "}]";
        check("nonnull before the outlined statement does not count in the outline (same array rule)", "V-NN-1",
                doc(method("p.A#f([I)V", "a:[I", "V", "", A(NN("a"), "{\"k\":\"outlined\",\"outline\":0}"), ",\"outlines\":" + ol2)));
        String ol3 = "[{\"id\":0,\"body\":" + A("{\"k\":\"assign\",\"local\":\"a\",\"value\":" + N("[I") + "}") + "}]";
        check("an outlined statement writes what its outline writes", "V-NN-1",
                doc(method("p.A#f([I)I", "a:[I", "I", "", A(NN("a"), "{\"k\":\"outlined\",\"outline\":0}", RET(LEN("a"))),
                        ",\"outlines\":" + ol3)));
    }
}
