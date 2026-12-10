import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * The reviewer's derivation of the depth rule of docs/ir-spec.md (3.4, L13, V-SYN-4, section 9) for M1-T1d.
 * Written from the spec alone: a small IR builder, the canonical writer of section 9, and
 *
 *   expected <fixture dir> <out dir>   the documents a lifter that follows L1-L13 writes for Deep.java and
 *                                      DeepDiv.java (the `line` of each method is read from the source)
 *   docs <out dir>                     the documents and texts of the validator cases, with cases.tsv:
 *                                      file, nesting, valid|invalid, error count (-1: any), substrings that the
 *                                      output of `achates validate-ir` must contain (separated by `|`)
 *   nesting <file>                     prints the nesting of the objects and arrays of a text, the root being 1
 */
public class Depth {
    // ------------------------------------------------------------------ the IR, as in section 3

    sealed interface E permits Const, Load, Un, Bin, Conv {}
    record Const(String type, String value) implements E {}
    record Load(String name) implements E {}
    record Un(String op, E arg) implements E {}
    record Bin(String op, E left, E right) implements E {}
    record Conv(String op, E arg) implements E {}

    sealed interface S permits Assign, Check, Ret {}
    record Assign(String local, E value, Integer line) implements S {}
    record Check(E divisor, Integer line) implements S {}
    record Ret(E value, Integer line) implements S {}

    record Var(String name, String type) {}
    record Reason(String code, String detail) {}
    record M(String id, List<Var> params, String ret, List<Var> locals, List<S> body, List<Reason> refused) {
        static M lifted(String id, List<Var> params, String ret, List<Var> locals, List<S> body) {
            return new M(id, params, ret, locals, body, null);
        }
    }

    /** 3.4. */
    static int depth(E e) {
        if (e instanceof Const || e instanceof Load) return 1;
        if (e instanceof Un u) return 1 + depth(u.arg());
        if (e instanceof Conv c) return 1 + depth(c.arg());
        Bin b = (Bin) e;
        return 1 + Math.max(depth(b.left()), depth(b.right()));
    }

    // ------------------------------------------------------------------ builders

    static E ld(String n) { return new Load(n); }
    static E cI(long v) { return new Const("I", Long.toString(v)); }
    static E ineg(E e) { return new Un("ineg", e); }
    static E lneg(E e) { return new Un("lneg", e); }
    static E bin(String op, E l, E r) { return new Bin(op, l, r); }
    static E conv(String op, E e) { return new Conv(op, e); }
    /** n negations over e (n = 0 gives e). */
    static E negs(int n, E e) { for (int i = 0; i < n; i++) e = ineg(e); return e; }
    static E lnegs(int n, E e) { for (int i = 0; i < n; i++) e = lneg(e); return e; }
    /** The left-nested sum of n loads of x: x + x + ... (javac's shape for `x + x + ...`). */
    static E sum(int n, String x) { E e = ld(x); for (int i = 1; i < n; i++) e = bin("iadd", e, ld(x)); return e; }
    /** The left-nested chain of n `^ true` over the load: javac's `p ^ true ^ true ...` is `ixor` with the constant 1. */
    static E xors(int n, E e) { for (int i = 0; i < n; i++) e = bin("ixor", e, cI(1)); return e; }
    static Var v(String n, String t) { return new Var(n, t); }
    static List<Var> vars(Var... vs) { return List.of(vs); }
    static List<S> body(S... ss) { return List.of(ss); }

    // ------------------------------------------------------------------ the canonical writer of section 9

    static String expr(E e) {
        if (e instanceof Const c) return "{\"k\":\"const\",\"type\":\"" + c.type() + "\",\"value\":\"" + c.value() + "\"}";
        if (e instanceof Load l) return "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"" + l.name() + "\"}}";
        if (e instanceof Un u) return "{\"k\":\"unop\",\"op\":\"" + u.op() + "\",\"arg\":" + expr(u.arg()) + "}";
        if (e instanceof Conv c) return "{\"k\":\"conv\",\"op\":\"" + c.op() + "\",\"arg\":" + expr(c.arg()) + "}";
        Bin b = (Bin) e;
        return "{\"k\":\"binop\",\"op\":\"" + b.op() + "\",\"left\":" + expr(b.left()) + ",\"right\":" + expr(b.right()) + "}";
    }

    static String line(Integer l) { return l == null ? "" : ",\"line\":" + l; }

    static String stmt(S s) {
        if (s instanceof Assign a) return "{\"k\":\"assign\",\"local\":\"" + a.local() + "\",\"value\":" + expr(a.value()) + line(a.line()) + "}";
        if (s instanceof Check c) return "{\"k\":\"check.divisor\",\"divisor\":" + expr(c.divisor()) + line(c.line()) + "}";
        Ret r = (Ret) s;
        return "{\"k\":\"return\",\"value\":" + expr(r.value()) + line(r.line()) + "}";
    }

    static String param(Var p) { return "{\"name\":\"" + p.name() + "\",\"type\":\"" + p.type() + "\",\"nullable\":false,\"unsigned\":false}"; }
    static String local(Var l) { return "{\"name\":\"" + l.name() + "\",\"type\":\"" + l.type() + "\"}"; }
    static String reason(Reason r) { return "{\"code\":\"" + r.code() + "\"" + (r.detail() == null ? "" : ",\"detail\":\"" + r.detail() + "\"") + "}"; }

    static String expanded(List<String> items, String indent) {
        if (items.isEmpty()) return "[]";
        StringBuilder sb = new StringBuilder("[\n");
        for (int i = 0; i < items.size(); i++) sb.append(indent).append("  ").append(items.get(i)).append(i + 1 < items.size() ? ",\n" : "\n");
        return sb.append(indent).append("]").toString();
    }

    static String method(M m) {
        String in = "    ";
        StringBuilder sb = new StringBuilder(in + "{\n");
        sb.append(in).append("  \"id\": \"").append(m.id()).append("\",\n");
        sb.append(in).append("  \"compiler\": \"javac\",\n");
        if (m.refused() != null) {
            sb.append(in).append("  \"refused\": ").append(expanded(m.refused().stream().map(Depth::reason).toList(), in + "  ")).append("\n");
        } else {
            sb.append(in).append("  \"params\": ").append(expanded(m.params().stream().map(Depth::param).toList(), in + "  ")).append(",\n");
            sb.append(in).append("  \"ret\": {\"type\":\"").append(m.ret()).append("\",\"nullable\":false,\"unsigned\":false},\n");
            sb.append(in).append("  \"locals\": ").append(expanded(m.locals().stream().map(Depth::local).toList(), in + "  ")).append(",\n");
            sb.append(in).append("  \"body\": ").append(expanded(m.body().stream().map(Depth::stmt).toList(), in + "  ")).append("\n");
        }
        return sb.append(in).append("}").toString();
    }

    /** Methods in the order of the UTF-8 bytes of their ids (2.1). */
    static String doc(List<M> methods) {
        List<M> sorted = new ArrayList<>(methods);
        sorted.sort((a, b) -> Arrays.compareUnsigned(a.id().getBytes(StandardCharsets.UTF_8), b.id().getBytes(StandardCharsets.UTF_8)));
        StringBuilder sb = new StringBuilder("{\n  \"schema\": \"achates-ir/0.1\",\n  \"methods\": [\n");
        for (int i = 0; i < sorted.size(); i++) sb.append(method(sorted.get(i))).append(i + 1 < sorted.size() ? ",\n" : "\n");
        return sb.append("  ]\n}\n").toString();
    }

    /** Nesting of the objects and arrays of a text, the root being level 1 (section 9); strings are skipped. */
    static int nesting(String text) {
        int d = 0, max = 0;
        boolean inString = false;
        for (int i = 0; i < text.length(); i++) {
            char c = text.charAt(i);
            if (inString) {
                if (c == '\\') i++;
                else if (c == '"') inString = false;
            } else if (c == '"') inString = true;
            else if (c == '{' || c == '[') { d++; if (d > max) max = d; }
            else if (c == '}' || c == ']') d--;
        }
        return max;
    }

    // ------------------------------------------------------------------ expected documents for the Java fixtures

    /** The line of the one declaration ` name(` in the source. */
    static int lineOf(String[] src, String name) {
        int at = -1;
        for (int i = 0; i < src.length; i++) if (src[i].contains(" " + name + "(")) { if (at >= 0) throw new IllegalStateException(name + " declared twice"); at = i + 1; }
        if (at < 0) throw new IllegalStateException(name + " not declared");
        return at;
    }

    static List<M> deep(String[] src) {
        List<M> ms = new ArrayList<>();
        Var x = v("x", "I");
        int L;
        // sum64: 63 iadd over 64 loads, depth 64: one expression, no temporary.
        L = lineOf(src, "sum64");
        ms.add(M.lifted("p.Deep#sum64(I)I", vars(x), "I", vars(), body(new Ret(sum(64, "x"), L))));
        // sum65: the 64th iadd pops a left operand of depth 64 (L13: t1 := it), then iadd(load t1, load x).
        L = lineOf(src, "sum65");
        ms.add(M.lifted("p.Deep#sum65(I)I", vars(x), "I", vars(v("t1", "I")),
                body(new Assign("t1", sum(64, "x"), L), new Ret(bin("iadd", ld("t1"), ld("x")), L))));
        // neg63: 63 ineg over x, depth 64, one expression.
        L = lineOf(src, "neg63");
        ms.add(M.lifted("p.Deep#neg63(I)I", vars(x), "I", vars(), body(new Ret(negs(63, ld("x")), L))));
        // neg64: the 64th ineg pops depth 64: t1 := 63 ineg over x; return ineg(load t1).
        L = lineOf(src, "neg64");
        ms.add(M.lifted("p.Deep#neg64(I)I", vars(x), "I", vars(v("t1", "I")),
                body(new Assign("t1", negs(63, ld("x")), L), new Ret(ineg(ld("t1")), L))));
        // neg126: floor(125 / 63) = 1 temporary, at the 64th ineg; the rest is 63 ineg over load t1, depth 64.
        L = lineOf(src, "neg126");
        ms.add(M.lifted("p.Deep#neg126(I)I", vars(x), "I", vars(v("t1", "I")),
                body(new Assign("t1", negs(63, ld("x")), L), new Ret(negs(63, ld("t1")), L))));
        // neg127: floor(126 / 63) = 2 temporaries, at the 64th and the 127th ineg.
        L = lineOf(src, "neg127");
        ms.add(M.lifted("p.Deep#neg127(I)I", vars(x), "I", vars(v("t1", "I"), v("t2", "I")),
                body(new Assign("t1", negs(63, ld("x")), L), new Assign("t2", negs(63, ld("t1")), L), new Ret(ineg(ld("t2")), L))));
        // storeDeep: `int y = x + ... (65)`: the temporary of the 64th iadd comes before y (order of first assignment).
        L = lineOf(src, "storeDeep");
        ms.add(M.lifted("p.Deep#storeDeep(I)I", vars(x), "I", vars(v("t1", "I"), v("y", "I")),
                body(new Assign("t1", sum(64, "x"), L), new Assign("y", bin("iadd", ld("t1"), ld("x")), L), new Ret(ld("y"), L))));
        // convDeep: i2l pops a depth-64 entry: stored (a conv builds a node from a popped entry).
        L = lineOf(src, "convDeep");
        ms.add(M.lifted("p.Deep#convDeep(I)J", vars(x), "J", vars(v("t1", "I")),
                body(new Assign("t1", sum(64, "x"), L), new Ret(conv("i2l", ld("t1")), L))));
        // shiftDeep: lshl pops a J of depth 1 and an I count of depth 64: the count is stored, with its type I (L11).
        L = lineOf(src, "shiftDeep");
        ms.add(M.lifted("p.Deep#shiftDeep(JI)J", vars(v("a", "J"), v("n", "I")), "J", vars(v("t1", "I")),
                body(new Assign("t1", sum(64, "n"), L), new Ret(bin("lshl", ld("a"), ld("t1")), L))));
        // longNeg64: the same as neg64 at 64 bits; the temporary has type J.
        L = lineOf(src, "longNeg64");
        ms.add(M.lifted("p.Deep#longNeg64(J)J", vars(v("a", "J")), "J", vars(v("t1", "J")),
                body(new Assign("t1", lnegs(63, ld("a")), L), new Ret(lneg(ld("t1")), L))));
        // dupAdd: `(y = d) + y` is d; dup; istore y; iload y; iadd. The istore assigns y from the popped copy (the
        // other copy reads x, not y: no L3 store); iadd then pops the remaining copy, depth 64: t1 := d (L13).
        L = lineOf(src, "dupAdd");
        ms.add(M.lifted("p.Deep#dupAdd(I)I", vars(x), "I", vars(v("y", "I"), v("t1", "I")),
                body(new Assign("y", negs(63, ld("x")), L), new Assign("t1", negs(63, ld("x")), L), new Ret(bin("iadd", ld("t1"), ld("y")), L))));
        // postDeep: `d + x++` is d; iload x; iinc x 1; iadd. At the iinc, L3 stores every entry that reads x, bottom
        // first: t1 := d (depth 64, an assign of depth 64 is valid), t2 := x. The iadd then pops two loads.
        L = lineOf(src, "postDeep");
        ms.add(M.lifted("p.Deep#postDeep(I)I", vars(x), "I", vars(v("t1", "I"), v("t2", "I")),
                body(new Assign("t1", negs(63, ld("x")), L), new Assign("t2", ld("x"), L),
                        new Assign("x", bin("iadd", ld("x"), cI(1)), L), new Ret(bin("iadd", ld("t1"), ld("t2")), L))));
        // negAddPost: `(d + 1) + x++`: the first iadd pops d (depth 64): t1 := d (L13), pushes iadd(load t1, 1).
        // At the iinc only `load x` reads x: t2 := x (L3). The entry iadd(load t1, 1) reads t1, not x.
        L = lineOf(src, "negAddPost");
        ms.add(M.lifted("p.Deep#negAddPost(I)I", vars(x), "I", vars(v("t1", "I"), v("t2", "I")),
                body(new Assign("t1", negs(63, ld("x")), L), new Assign("t2", ld("x"), L),
                        new Assign("x", bin("iadd", ld("x"), cI(1)), L),
                        new Ret(bin("iadd", bin("iadd", ld("t1"), cI(1)), ld("t2")), L))));
        // boolDeep: p_1 := ofBool(p) (L7, no line); 63 ixor over load p_1 is depth 64; the ireturn of a Z method
        // builds toBool from the popped entry, so L13 stores it first (example 3 of L13).
        L = lineOf(src, "boolDeep");
        ms.add(M.lifted("p.Deep#boolDeep(Z)Z", vars(v("p", "Z")), "Z", vars(v("p_1", "I"), v("t1", "I")),
                body(new Assign("p_1", conv("ofBool", ld("p")), null), new Assign("t1", xors(63, ld("p_1")), L),
                        new Ret(conv("toBool", ld("t1")), L))));
        // boolDeep63: 62 ixor is depth 63; toBool over it is depth 64; nothing is stored.
        L = lineOf(src, "boolDeep63");
        ms.add(M.lifted("p.Deep#boolDeep63(Z)Z", vars(v("p", "Z")), "Z", vars(v("p_1", "I")),
                body(new Assign("p_1", conv("ofBool", ld("p")), null), new Ret(conv("toBool", xors(62, ld("p_1"))), L))));
        return ms;
    }

    static List<M> deepDiv(String[] src) {
        List<M> ms = new ArrayList<>();
        Var a = v("a", "I"), b = v("b", "I");
        int L;
        // divDeep: the divisor is depth 64: t1 := d; check.divisor(load t1); idiv(load a, load t1) (example 1).
        L = lineOf(src, "divDeep");
        ms.add(M.lifted("p.DeepDiv#divDeep(II)I", vars(a, b), "I", vars(v("t1", "I")),
                body(new Assign("t1", negs(63, ld("b")), L), new Check(ld("t1"), L), new Ret(bin("idiv", ld("a"), ld("t1")), L))));
        // deepDiv: only the dividend is deep: stores first, then the check of the shallow divisor.
        L = lineOf(src, "deepDiv");
        ms.add(M.lifted("p.DeepDiv#deepDiv(II)I", vars(a, b), "I", vars(v("t1", "I")),
                body(new Assign("t1", negs(63, ld("a")), L), new Check(ld("b"), L), new Ret(bin("idiv", ld("t1"), ld("b")), L))));
        // bothDeep: both stored, the left one first; the check tests load t2.
        L = lineOf(src, "bothDeep");
        ms.add(M.lifted("p.DeepDiv#bothDeep(II)I", vars(a, b), "I", vars(v("t1", "I"), v("t2", "I")),
                body(new Assign("t1", negs(63, ld("a")), L), new Assign("t2", negs(63, ld("b")), L), new Check(ld("t2"), L),
                        new Ret(bin("idiv", ld("t1"), ld("t2")), L))));
        // innerDiv: `c / (62 negations over a / b)`: the inner division is checked at its own instruction (check of
        // load b), the tree of depth 64 is stored at the outer idiv, then checked as load t1. V-DIV-1 holds for the
        // idiv inside t1's value: check(b) is earlier and nothing between assigns b.
        L = lineOf(src, "innerDiv");
        ms.add(M.lifted("p.DeepDiv#innerDiv(III)I", vars(a, b, v("c", "I")), "I", vars(v("t1", "I")),
                body(new Check(ld("b"), L), new Assign("t1", negs(62, bin("idiv", ld("a"), ld("b"))), L), new Check(ld("t1"), L),
                        new Ret(bin("idiv", ld("c"), ld("t1")), L))));
        // dupDiv: `(y = d) / y`: y := d at the istore; the idiv pops the remaining copy (depth 64) as its dividend:
        // t1 := d, then the check of load y, then idiv(load t1, load y). The same tree is stored twice.
        L = lineOf(src, "dupDiv");
        ms.add(M.lifted("p.DeepDiv#dupDiv(I)I", vars(v("x", "I")), "I", vars(v("y", "I"), v("t1", "I")),
                body(new Assign("y", negs(63, ld("x")), L), new Assign("t1", negs(63, ld("x")), L), new Check(ld("y"), L),
                        new Ret(bin("idiv", ld("t1"), ld("y")), L))));
        // remDeep: lrem at 64 bits; the temporary has type J and the check tests all 64 bits of load t1.
        L = lineOf(src, "remDeep");
        ms.add(M.lifted("p.DeepDiv#remDeep(JJ)J", vars(v("a", "J"), v("b", "J")), "J", vars(v("t1", "J")),
                body(new Assign("t1", lnegs(63, ld("b")), L), new Check(ld("t1"), L), new Ret(bin("lrem", ld("a"), ld("t1")), L))));
        // divPost: `a / d + b++`: at the idiv, t1 := d; check(load t1); the quotient idiv(load a, load t1) reads a
        // and t1, not b. At the iinc of b, L3 stores only `load b` (t2). The quotient stays in the expression, and
        // V-DIV-1 sees no assignment to t1 between its check and the return.
        L = lineOf(src, "divPost");
        ms.add(M.lifted("p.DeepDiv#divPost(II)I", vars(a, b), "I", vars(v("t1", "I"), v("t2", "I")),
                body(new Assign("t1", negs(63, ld("b")), L), new Check(ld("t1"), L), new Assign("t2", ld("b"), L),
                        new Assign("b", bin("iadd", ld("b"), cI(1)), L),
                        new Ret(bin("iadd", bin("idiv", ld("a"), ld("t1")), ld("t2")), L))));
        // divDeepDividendPost: `d / b + b++`: t1 := d (L13); check(load b); the quotient idiv(load t1, load b) reads
        // b, so at the iinc L3 stores it (t2, bottom of the stack) and then load b (t3). V-DIV-1 for t2's value:
        // the check of load b is earlier and nothing between assigns b.
        L = lineOf(src, "divDeepDividendPost");
        ms.add(M.lifted("p.DeepDiv#divDeepDividendPost(II)I", vars(a, b), "I", vars(v("t1", "I"), v("t2", "I"), v("t3", "I")),
                body(new Assign("t1", negs(63, ld("a")), L), new Check(ld("b"), L), new Assign("t2", bin("idiv", ld("t1"), ld("b")), L),
                        new Assign("t3", ld("b"), L), new Assign("b", bin("iadd", ld("b"), cI(1)), L),
                        new Ret(bin("iadd", ld("t2"), ld("t3")), L))));
        return ms;
    }

    // ------------------------------------------------------------------ validator cases

    record Case(String file, String text, String verdict, int errors, String... contains) {}

    static M f(List<Var> locals, S... body) { return M.lifted("p.A#f(II)I", vars(v("a", "I"), v("b", "I")), "I", locals, List.of(body)); }
    static M f3(List<Var> locals, S... body) { return M.lifted("p.A#f(III)I", vars(v("a", "I"), v("b", "I"), v("c", "I")), "I", locals, List.of(body)); }
    static String one(M m) { return doc(List.of(m)); }
    static String ptr(int stmt, String member) { return "/methods/0/body/" + stmt + "/" + member; }
    static final String F = "p.A#f(II)I";

    static List<Case> cases() {
        List<Case> cs = new ArrayList<>();
        // 3.4: the four shapes that reach depth 64 are valid; a load leaf nests 70 levels, a const leaf 69.
        cs.add(new Case("valid-return-64.json", one(f(vars(), new Ret(negs(63, ld("a")), 3))), "valid", 0));
        cs.add(new Case("valid-assign-64.json", one(f(vars(v("y", "I")), new Assign("y", negs(63, ld("a")), 3), new Ret(ld("y"), 3))), "valid", 0));
        // (A division node over a depth-64 divisor would be depth 65: with L13 such a check tests `load t`. A check
        // with no division is valid, V-DIV-1 constrains divisions only.)
        cs.add(new Case("valid-divisor-64.json", one(f(vars(), new Check(negs(63, ld("b")), 3), new Ret(ld("a"), 3))), "valid", 0));
        cs.add(new Case("valid-binop-right-64.json", one(f(vars(), new Ret(bin("iadd", ld("a"), negs(62, ld("b"))), 3))), "valid", 0));
        cs.add(new Case("valid-const-leaf-64.json", one(f(vars(), new Ret(negs(63, cI(1)), 3))), "valid", 0));
        // L13's order at a division, judged by V-DIV-1 (question 2 of the request).
        cs.add(new Case("valid-l13-divisor-stored.json", one(f(vars(v("t1", "I")),
                new Assign("t1", negs(63, ld("b")), 3), new Check(ld("t1"), 3), new Ret(bin("idiv", ld("a"), ld("t1")), 3))), "valid", 0));
        cs.add(new Case("valid-l13-dividend-stored-store-first.json", one(f(vars(v("t1", "I")),
                new Assign("t1", negs(63, ld("a")), 3), new Check(ld("b"), 3), new Ret(bin("idiv", ld("t1"), ld("b")), 3))), "valid", 0));
        cs.add(new Case("valid-l13-dividend-stored-check-first.json", one(f(vars(v("t1", "I")),
                new Check(ld("b"), 3), new Assign("t1", negs(63, ld("a")), 3), new Ret(bin("idiv", ld("t1"), ld("b")), 3))), "valid", 0));
        cs.add(new Case("valid-l13-both-stored.json", one(f(vars(v("t1", "I"), v("t2", "I")),
                new Assign("t1", negs(63, ld("a")), 3), new Assign("t2", negs(63, ld("b")), 3), new Check(ld("t2"), 3),
                new Ret(bin("idiv", ld("t1"), ld("t2")), 3))), "valid", 0));
        cs.add(new Case("valid-l13-inner-division.json", one(f3(vars(v("t1", "I")),
                new Check(ld("b"), 3), new Assign("t1", negs(62, bin("idiv", ld("a"), ld("b"))), 3), new Check(ld("t1"), 3),
                new Ret(bin("idiv", ld("c"), ld("t1")), 3))), "valid", 0));
        // The check before the store of the divisor: the check tested the deep tree, the node's right is load t1.
        cs.add(new Case("invalid-l13-check-before-store.json", one(f(vars(v("t1", "I")),
                new Check(negs(63, ld("b")), 3), new Assign("t1", negs(63, ld("b")), 3), new Ret(bin("idiv", ld("a"), ld("t1")), 3))),
                "invalid", -1, "V-DIV-1 " + F + " " + ptr(2, "value")));
        // A store of a deep tree after an assignment to a local that a divisor inside it reads (a lifter that stores
        // later than L3 allows): V-DIV-1 at the idiv inside the stored value.
        cs.add(new Case("invalid-l13-store-after-assignment.json", one(f(vars(v("t1", "I")),
                new Check(ld("b"), 3), new Assign("b", cI(0), 3), new Assign("t1", negs(62, bin("idiv", ld("a"), ld("b"))), 3), new Ret(ld("t1"), 3))),
                "invalid", -1, "V-DIV-1 " + F + " " + ptr(2, "value")));
        // V-SYN-4 (a): depth 65 in each kind of statement, at the member's pointer, with the method's id.
        cs.add(new Case("invalid-return-65.json", one(f(vars(), new Ret(negs(64, ld("a")), 3))), "invalid", 1, "V-SYN-4 " + F + " " + ptr(0, "value")));
        cs.add(new Case("invalid-assign-65.json", one(f(vars(v("y", "I")), new Assign("y", negs(64, ld("a")), 3), new Ret(ld("y"), 3))),
                "invalid", 1, "V-SYN-4 " + F + " " + ptr(0, "value")));
        cs.add(new Case("invalid-divisor-65.json", one(f(vars(), new Check(negs(64, ld("b")), 3), new Ret(ld("a"), 3))),
                "invalid", 1, "V-SYN-4 " + F + " " + ptr(0, "divisor")));
        cs.add(new Case("invalid-two-deep.json", one(f(vars(v("y", "I")), new Assign("y", negs(64, ld("a")), 3), new Ret(negs(64, ld("b")), 3))),
                "invalid", 2, "V-SYN-4 " + F + " " + ptr(0, "value"), "V-SYN-4 " + F + " " + ptr(1, "value")));
        // Section 9 against 3.4: an expression of depth 250 nests exactly 256 levels and is read; it is V-SYN-4 (a)
        // at the member, with the method's id. Depth 251 nests 257: V-SYN-4 alone, `-` for the method.
        cs.add(new Case("invalid-expr-250-nesting-256.json", one(f(vars(), new Ret(negs(249, ld("a")), 3))), "invalid", 1, "V-SYN-4 " + F + " " + ptr(0, "value")));
        cs.add(new Case("invalid-expr-251-nesting-257.json", one(f(vars(), new Ret(negs(250, ld("a")), 3))), "invalid", 1, "V-SYN-4 - "));
        cs.add(new Case("invalid-arrays-257.json", "[".repeat(257) + "]".repeat(257) + "\n", "invalid", 1, "V-SYN-4 - "));
        // 256 nested arrays are read and judged by the other rules: not V-SYN-4.
        cs.add(new Case("invalid-arrays-256.json", "[".repeat(256) + "]".repeat(256) + "\n", "invalid", -1, "!V-SYN-4"));
        // No member of section 3 nests more than a statement: a refused method, params and locals are level 5.
        cs.add(new Case("valid-refused-and-params.json", doc(List.of(
                f(vars(v("y", "I")), new Assign("y", bin("iadd", ld("a"), ld("b")), 3), new Ret(ld("y"), 3)),
                new M("p.A#g(F)I", null, null, null, null, List.of(new Reason("FLOAT", "F"))))), "valid", 0));
        return cs;
    }

    // ------------------------------------------------------------------ main

    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "expected" -> {
                Path fixtures = Path.of(args[1]), out = Path.of(args[2]);
                Files.createDirectories(out);
                for (String name : List.of("Deep", "DeepDiv")) {
                    String[] src = Files.readString(fixtures.resolve(name + ".java"), StandardCharsets.UTF_8).split("\n", -1);
                    List<M> ms = name.equals("Deep") ? deep(src) : deepDiv(src);
                    for (M m : ms) for (S s : m.body()) {
                        E e = s instanceof Assign a ? a.value() : s instanceof Check c ? c.divisor() : ((Ret) s).value();
                        if (depth(e) > 64) throw new IllegalStateException(m.id() + ": the derivation itself is " + depth(e) + " deep");
                    }
                    String text = doc(ms);
                    Files.writeString(out.resolve(name + ".ir.json"), text, StandardCharsets.UTF_8);
                    System.out.println(name + ".ir.json: " + ms.size() + " methods, nesting " + nesting(text));
                }
            }
            case "docs" -> {
                Path out = Path.of(args[1]);
                Files.createDirectories(out);
                StringBuilder tsv = new StringBuilder();
                for (Case c : cases()) {
                    Files.writeString(out.resolve(c.file()), c.text(), StandardCharsets.UTF_8);
                    tsv.append(c.file()).append('\t').append(nesting(c.text())).append('\t').append(c.verdict()).append('\t').append(c.errors())
                       .append('\t').append(String.join("|", c.contains())).append('\n');
                }
                Files.writeString(out.resolve("cases.tsv"), tsv.toString(), StandardCharsets.UTF_8);
                System.out.println(cases().size() + " validator cases in " + out);
            }
            case "nesting" -> System.out.println(nesting(Files.readString(Path.of(args[1]), StandardCharsets.UTF_8)));
            default -> throw new IllegalArgumentException("mode: expected | docs | nesting");
        }
    }
}
