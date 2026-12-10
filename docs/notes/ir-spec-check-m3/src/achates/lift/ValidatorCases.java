package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/**
 * SCRATCH, M3-T1a: cases of the M3 validator written from the text of docs/ir-spec.md alone. Usage: ValidatorCases <spec>. Runs the
 * 18 examples of section 11 (all valid), the valid documents of M3 below, and one-fault invalid documents, each with the exact set of
 * rules the text makes it violate (more than one only where the text says one fault breaks two rules, noted at the case).
 */
final class ValidatorCases {
    static int pass;
    static int fail;
    static int validDocs;
    static int invalidDocs;

    // ------------------------------------------------------------------ builders (compact JSON)

    static String q(String s) {
        return "\"" + s + "\"";
    }

    static String join(String... xs) {
        return String.join(",", xs);
    }

    static String A(String... xs) {
        return "[" + join(xs) + "]";
    }

    static String P(String n) {
        return "{\"k\":\"local\",\"name\":" + q(n) + "}";
    }

    static String L(String n) {
        return "{\"k\":\"load\",\"place\":" + P(n) + "}";
    }

    static String I(long v) {
        return "{\"k\":\"const\",\"type\":\"I\",\"value\":" + q("" + v) + "}";
    }

    static String J(long v) {
        return "{\"k\":\"const\",\"type\":\"J\",\"value\":" + q("" + v) + "}";
    }

    static String N(String t) {
        return "{\"k\":\"const\",\"type\":" + q(t) + ",\"value\":\"null\"}";
    }

    static String E(String a, String idx) {
        return "{\"k\":\"elem\",\"array\":" + P(a) + ",\"index\":" + idx + "}";
    }

    static String LP(String place) {
        return "{\"k\":\"load\",\"place\":" + place + "}";
    }

    static String LE(String a, String idx) {
        return LP(E(a, idx));
    }

    static String B(String op, String l, String r) {
        return "{\"k\":\"binop\",\"op\":" + q(op) + ",\"left\":" + l + ",\"right\":" + r + "}";
    }

    static String U(String op, String a) {
        return "{\"k\":\"unop\",\"op\":" + q(op) + ",\"arg\":" + a + "}";
    }

    static String C(String op, String a) {
        return "{\"k\":\"conv\",\"op\":" + q(op) + ",\"arg\":" + a + "}";
    }

    static String LEN(String a) {
        return "{\"k\":\"alen\",\"array\":" + P(a) + "}";
    }

    static String NA(String t, String len) {
        return "{\"k\":\"newarray\",\"type\":" + q(t) + ",\"length\":" + len + "}";
    }

    static String MNA(String t, String... lens) {
        return "{\"k\":\"multianewarray\",\"type\":" + q(t) + ",\"lengths\":" + A(lens) + "}";
    }

    static String CMP(String op, String l, String r) {
        return "{\"k\":\"cmp\",\"op\":" + q(op) + ",\"left\":" + l + ",\"right\":" + r + "}";
    }

    static String NC(String op, String a) {
        return "{\"k\":\"nullcmp\",\"op\":" + q(op) + ",\"arg\":" + a + "}";
    }

    static String AS(String local, String value) {
        return "{\"k\":\"assign\",\"local\":" + q(local) + ",\"value\":" + value + "}";
    }

    static String ST(String place, String value) {
        return "{\"k\":\"store\",\"place\":" + place + ",\"value\":" + value + "}";
    }

    static String CD(String div) {
        return "{\"k\":\"check.divisor\",\"divisor\":" + div + "}";
    }

    static String NN(String a) {
        return "{\"k\":\"check.nonnull\",\"place\":" + P(a) + "}";
    }

    static String CI(String a, String idx) {
        return "{\"k\":\"check.index\",\"array\":" + P(a) + ",\"index\":" + idx + "}";
    }

    static String NS(String len) {
        return "{\"k\":\"check.newsize\",\"length\":" + len + "}";
    }

    static String RET(String v) {
        return "{\"k\":\"return\",\"value\":" + v + "}";
    }

    static final String RETV = "{\"k\":\"return\"}";

    static String IF(String cond, String then, String els) {
        return "{\"k\":\"if\",\"cond\":" + cond + ",\"then\":" + then + ",\"else\":" + els + "}";
    }

    static String LOOP(int id, String... body) {
        return "{\"k\":\"loop\",\"id\":" + id + ",\"body\":" + A(body) + "}";
    }

    static String BLOCK(int id, String... body) {
        return "{\"k\":\"block\",\"id\":" + id + ",\"body\":" + A(body) + "}";
    }

    static String BRK(int t) {
        return "{\"k\":\"break\",\"target\":" + t + "}";
    }

    static String CALLV(String target, String... args) {
        return "{\"k\":\"call\",\"target\":" + q(target) + ",\"args\":" + A(args) + "}";
    }

    static String CALLE(String target, String... args) {
        return "{\"k\":\"call\",\"target\":" + q(target) + ",\"args\":" + A(args) + "}";
    }

    static String params(String spec) {
        List<String> out = new ArrayList<>();
        if (!spec.isEmpty()) {
            for (String p : spec.split(",")) {
                String[] nt = p.split(":");
                out.add("{\"name\":" + q(nt[0]) + ",\"type\":" + q(nt[1]) + ",\"nullable\":false,\"unsigned\":false}");
            }
        }
        return A(out.toArray(new String[0]));
    }

    static String locals(String spec) {
        List<String> out = new ArrayList<>();
        if (!spec.isEmpty()) {
            for (String p : spec.split(",")) {
                String[] nt = p.split(":");
                out.add("{\"name\":" + q(nt[0]) + ",\"type\":" + q(nt[1]) + "}");
            }
        }
        return A(out.toArray(new String[0]));
    }

    /** The descriptor of a parameter spec. */
    static String desc(String paramSpec, String ret) {
        StringBuilder sb = new StringBuilder("(");
        if (!paramSpec.isEmpty()) {
            for (String p : paramSpec.split(",")) {
                sb.append(p.split(":")[1]);
            }
        }
        return sb.append(')').append(ret).toString();
    }

    static String method(String id, String paramSpec, String ret, String localSpec, String bodyArr, String extra) {
        return "{\"id\":" + q(id) + ",\"compiler\":\"javac\",\"params\":" + params(paramSpec) + ",\"ret\":{\"type\":" + q(ret)
                + ",\"nullable\":false,\"unsigned\":false},\"locals\":" + locals(localSpec) + ",\"body\":" + bodyArr + extra + "}";
    }

    static String doc(String... methods) {
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":" + A(methods) + "}";
    }

    /** A document of one method `p.A#f<descriptor>`. */
    static String one(String paramSpec, String ret, String localSpec, String... body) {
        return doc(method("p.A#f" + desc(paramSpec, ret), paramSpec, ret, localSpec, A(body), ""));
    }

    // ------------------------------------------------------------------ runner

    static void check(String name, String want, String json) {
        Map<String, Object> d;
        try {
            d = Json.m(Json.parse(json));
        } catch (RuntimeException e) {
            fail++;
            System.out.println("BAD CASE (does not parse) " + name + ": " + e);
            return;
        }
        List<String> errs = Validator.validate(d);
        Set<String> got = Validator.rules(errs);
        Set<String> exp = want.isEmpty() ? Set.of() : new TreeSet<>(Arrays.asList(want.split(",")));
        if (want.isEmpty()) {
            validDocs++;
        } else {
            invalidDocs++;
        }
        if (got.equals(exp)) {
            pass++;
        } else {
            fail++;
            System.out.println("FAIL " + name + ": want " + exp + " got " + got);
            errs.forEach(e -> System.out.println("     " + e));
        }
    }

    /** Every document that `ok` has seen, for the fuzzer. */
    static final List<String> VALID = new ArrayList<>();

    static void ok(String name, String paramSpec, String ret, String localSpec, String... body) {
        String d = one(paramSpec, ret, localSpec, body);
        VALID.add(d);
        check("valid " + name, "", d);
    }

    static void bad(String want, String name, String paramSpec, String ret, String localSpec, String... body) {
        check(want + " " + name, want, one(paramSpec, ret, localSpec, body));
    }

    static void badDoc(String want, String name, String json) {
        check(want + " " + name, want, json);
    }

    // ------------------------------------------------------------------ main

    public static void main(String[] args) throws Exception {
        List<String> lines = Files.readAllLines(Path.of(args[0]));
        Map<String, String> examples = PatchCheck.blocks(lines, "<!-- example: valid/");
        for (var e : examples.entrySet()) {
            check("example " + e.getKey(), "", e.getValue());
        }
        System.out.println("examples: " + examples.size());
        validCases();
        MoreCases.run();
        System.out.println("documents: " + validDocs + " expected valid (18 of them the examples), " + invalidDocs + " expected invalid");
        System.out.println("cases passed: " + pass + ", failed: " + fail);
        System.exit(fail == 0 ? 0 : 1);
    }

    static void validCases() {
        // a loop over an array: alen after a check.nonnull of the same array (the one inside the loop body, the array of the if)
        ok("fill", "a:[I,v:I", "V", "i:I",
                AS("i", I(0)),
                LOOP(0, NN("a"), IF(CMP("icmpge", L("i"), LEN("a")), A(BRK(0)), A()), CI("a", L("i")), ST(E("a", L("i")), L("v")),
                        AS("i", B("iadd", L("i"), I(1)))),
                RETV);
        for (String t : new String[] {"[I", "[J", "[Z", "[B", "[C", "[S"}) {
            String r = t.equals("[J") ? "J" : "I";
            ok("get " + t, "a:" + t + ",i:I", r, "t1:" + r, NN("a"), CI("a", L("i")), AS("t1", LE("a", L("i"))), RET(L("t1")));
            ok("set " + t, "a:" + t + ",i:I,v:" + r, "V", "", NN("a"), CI("a", L("i")), ST(E("a", L("i")), L("v")), RETV);
        }
        ok("length", "a:[[[J", "I", "", NN("a"), RET(LEN("a")));
        ok("alloc", "n:I", "[I", "t1:[I", NS(L("n")), AS("t1", NA("[I", L("n"))), RET(L("t1")));
        for (String t : new String[] {"[Z", "[B", "[C", "[S", "[I", "[J"}) {
            ok("newarray " + t, "n:I", t, "t1:" + t, NS(L("n")), AS("t1", NA(t, L("n"))), RET(L("t1")));
        }
        ok("multi", "n:I,m:I", "[[I", "t1:[[I", NS(L("n")), NS(L("m")), AS("t1", MNA("[[I", L("n"), L("m"))), RET(L("t1")));
        ok("multi3", "n:I", "[[[J", "t1:[[[J", NS(L("n")), NS(I(2)), NS(I(0)), AS("t1", MNA("[[[J", L("n"), I(2), I(0))), RET(L("t1")));
        bad("V-NEW-1", "multianewarray with one count: a newarray says it", "n:I", "[I", "t1:[I", NS(L("n")), AS("t1", MNA("[I", L("n"))), RET(L("t1")));
        ok("matrix cell", "m:[[I,i:I,j:I", "I", "t1:[I,t2:I", NN("m"), CI("m", L("i")), AS("t1", LE("m", L("i"))), NN("t1"), CI("t1", L("j")),
                AS("t2", LE("t1", L("j"))), RET(L("t2")));
        ok("nullcmp param", "a:[I", "I", "", IF(NC("isnull", L("a")), A(RET(I(1))), A(RET(I(0)))));
        ok("nullcmp const", "a:[I", "I", "", IF(NC("notnull", N("[J")), A(RET(I(1))), A(RET(I(0)))));
        ok("narrow params", "p:Z,b:B,s:S,c:C", "S", "p_1:I,b_1:I,s_1:I,c_1:I",
                AS("p_1", C("ofBool", L("p"))), AS("b_1", C("ofByte", L("b"))), AS("s_1", C("ofShort", L("s"))), AS("c_1", C("ofChar", L("c"))),
                RET(C("toShort", C("i2s", B("iadd", L("p_1"), B("iadd", L("b_1"), B("iadd", L("s_1"), L("c_1"))))))));
        ok("ret Z", "x:I", "Z", "", RET(C("toBool", L("x"))));
        ok("ret B", "x:I", "B", "", RET(C("toByte", C("i2b", L("x")))));
        ok("ret C", "x:I", "C", "", RET(C("toChar", C("i2c", L("x")))));
        ok("ret S", "x:I", "S", "", RET(C("toShort", L("x"))));
        ok("void store", "a:[J", "V", "", NN("a"), CI("a", I(0)), ST(E("a", I(0)), J(0)), RETV);
        ok("array locals", "a:[I", "[I", "b:[I", AS("b", L("a")), AS("a", N("[I")), RET(L("b")));
        ok("null result", "", "[I", "", RET(N("[I")));
        ok("aastore", "m:[[I,r:[I,i:I", "V", "", NN("m"), CI("m", L("i")), ST(E("m", L("i")), L("r")), RETV);
        ok("aastore null", "m:[[I,i:I", "V", "", NN("m"), CI("m", L("i")), ST(E("m", L("i")), N("[I")), RETV);
        ok("param assigned", "a:[I,n:I", "V", "t1:[I", NS(L("n")), AS("t1", NA("[I", L("n"))), AS("a", L("t1")), RETV);
        ok("255 dims", "a:" + "[".repeat(255) + "I", "V", "", RETV);
        ok("division in a store", "a:[I,i:I,j:I", "V", "", CD(L("j")), NN("a"), CI("a", B("idiv", L("i"), L("j"))),
                ST(E("a", B("idiv", L("i"), L("j"))), I(0)), RETV);
        ok("depth 64 store value", "a:[I", "V", "", NN("a"), CI("a", I(0)), ST(E("a", I(0)), neg(63)), RETV);
        ok("depth 64 store index", "a:[I", "V", "", NN("a"), CI("a", neg(63)), ST(E("a", neg(63)), I(0)), RETV);
        ok("depth 64 heap read (index 63)", "a:[I", "I", "t1:I", NN("a"), CI("a", neg(62)), AS("t1", LE("a", neg(62))), RET(L("t1")));
        ok("depth 64 check.index", "a:[I", "V", "", NN("a"), CI("a", neg(63)), RETV);
        ok("depth 64 newarray (length 63)", "", "[I", "t1:[I", NS(neg(62)), AS("t1", NA("[I", neg(62))), RET(L("t1")));
        // shapes that a lifter writes
        ok("sum of an array", "a:[I", "I", "s:I,i:I,t1:I", AS("s", I(0)), AS("i", I(0)),
                LOOP(0, NN("a"), IF(CMP("icmpge", L("i"), LEN("a")), A(BRK(0)), A()), NN("a"), CI("a", L("i")), AS("t1", LE("a", L("i"))),
                        AS("s", B("iadd", L("s"), L("t1"))), AS("i", B("iadd", L("i"), I(1)))),
                RET(L("s")));
        ok("swap", "a:[I,i:I,j:I", "V", "t1:I,t2:I", NN("a"), CI("a", L("i")), AS("t1", LE("a", L("i"))), NN("a"), CI("a", L("j")),
                AS("t2", LE("a", L("j"))), NN("a"), CI("a", L("i")), ST(E("a", L("i")), L("t2")), NN("a"), CI("a", L("j")),
                ST(E("a", L("j")), L("t1")), RETV);
        ok("a[i] += x (dup2)", "a:[I,i:I,x:I", "V", "t1:I", NN("a"), CI("a", L("i")), AS("t1", LE("a", L("i"))),
                ST(E("a", L("i")), B("iadd", L("t1"), L("x"))), RETV);
        ok("i = a[i]", "a:[I,i:I", "I", "", NN("a"), CI("a", L("i")), AS("i", LE("a", L("i"))), RET(L("i")));
        ok("a = a[0] for a [[[I param into a [[I local", "a:[[[I", "I", "r:[[I", NN("a"), CI("a", I(0)), AS("r", LE("a", I(0))), NN("r"), RET(LEN("r")));
        ok("new int[n][m] guarded after a division", "x:I,y:I", "[[I", "t1:[[I", CD(L("y")), NS(B("idiv", L("x"), L("y"))), NS(L("y")),
                AS("t1", MNA("[[I", B("idiv", L("x"), L("y")), L("y"))), RET(L("t1")));
        ok("depth 64 multianewarray", "", "[[I", "t1:[[I", NS(I(1)), NS(neg(62)), AS("t1", MNA("[[I", I(1), neg(62))), RET(L("t1")));
    }

    /** n ineg over a constant: depth n + 1. */
    static String neg(int n) {
        String e = I(1);
        for (int i = 0; i < n; i++) {
            e = U("ineg", e);
        }
        return e;
    }
}
