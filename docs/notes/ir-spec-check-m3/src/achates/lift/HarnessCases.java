package achates.lift;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * SCRATCH, M3-T1a: hand-written IR documents (the builders below write the canonical JSON of the spec) and the Java classes whose
 * methods mean the same, run against the JVM with Harness. Also the builders that InterpCases uses. {@code HarnessCases [limit]}.
 */
final class HarnessCases {
    // ------------------------------------------------------------------ builders: JSON text of the spec's nodes

    static String q(String s) {
        return "\"" + s + "\"";
    }

    static String L(String n) {
        return "{\"k\":\"local\",\"name\":" + q(n) + "}";
    }

    static String ld(String n) {
        return "{\"k\":\"load\",\"place\":" + L(n) + "}";
    }

    static String ci(long v) {
        return "{\"k\":\"const\",\"type\":\"I\",\"value\":" + q("" + v) + "}";
    }

    static String cj(long v) {
        return "{\"k\":\"const\",\"type\":\"J\",\"value\":" + q("" + v) + "}";
    }

    static String cnull(String type) {
        return "{\"k\":\"const\",\"type\":" + q(type) + ",\"value\":\"null\"}";
    }

    static String bin(String op, String l, String r) {
        return "{\"k\":\"binop\",\"op\":" + q(op) + ",\"left\":" + l + ",\"right\":" + r + "}";
    }

    static String un(String op, String a) {
        return "{\"k\":\"unop\",\"op\":" + q(op) + ",\"arg\":" + a + "}";
    }

    static String conv(String op, String a) {
        return "{\"k\":\"conv\",\"op\":" + q(op) + ",\"arg\":" + a + "}";
    }

    static String elemP(String a, String idx) {
        return "{\"k\":\"elem\",\"array\":" + L(a) + ",\"index\":" + idx + "}";
    }

    static String elemLd(String a, String idx) {
        return "{\"k\":\"load\",\"place\":" + elemP(a, idx) + "}";
    }

    static String alen(String a) {
        return "{\"k\":\"alen\",\"array\":" + L(a) + "}";
    }

    static String newarr(String type, String len) {
        return "{\"k\":\"newarray\",\"type\":" + q(type) + ",\"length\":" + len + "}";
    }

    static String multi(String type, String... lens) {
        return "{\"k\":\"multianewarray\",\"type\":" + q(type) + ",\"lengths\":[" + String.join(",", lens) + "]}";
    }

    static String call(String target, String... args) {
        return "{\"k\":\"call\",\"target\":" + q(target) + ",\"args\":[" + String.join(",", args) + "]}";
    }

    static String cmp(String op, String l, String r) {
        return "{\"k\":\"cmp\",\"op\":" + q(op) + ",\"left\":" + l + ",\"right\":" + r + "}";
    }

    static String nullc(String op, String arg) {
        return "{\"k\":\"nullcmp\",\"op\":" + q(op) + ",\"arg\":" + arg + "}";
    }

    // statements

    static String asg(String local, String value) {
        return "{\"k\":\"assign\",\"local\":" + q(local) + ",\"value\":" + value + "}";
    }

    static String store(String a, String idx, String value) {
        return "{\"k\":\"store\",\"place\":" + elemP(a, idx) + ",\"value\":" + value + "}";
    }

    static String nn(String a) {
        return "{\"k\":\"check.nonnull\",\"place\":" + L(a) + "}";
    }

    static String ck(String a, String idx) {
        return "{\"k\":\"check.index\",\"array\":" + L(a) + ",\"index\":" + idx + "}";
    }

    static String ns(String len) {
        return "{\"k\":\"check.newsize\",\"length\":" + len + "}";
    }

    static String dv(String d) {
        return "{\"k\":\"check.divisor\",\"divisor\":" + d + "}";
    }

    static String ret(String v) {
        return "{\"k\":\"return\",\"value\":" + v + "}";
    }

    static String retv() {
        return "{\"k\":\"return\"}";
    }

    static String arr(String... xs) {
        return "[" + String.join(",", xs) + "]";
    }

    static String iff(String cond, String thenArr, String elseArr) {
        return "{\"k\":\"if\",\"cond\":" + cond + ",\"then\":" + thenArr + ",\"else\":" + elseArr + "}";
    }

    static String loop(int id, String... body) {
        return "{\"k\":\"loop\",\"id\":" + id + ",\"body\":" + arr(body) + "}";
    }

    static String block(int id, String... body) {
        return "{\"k\":\"block\",\"id\":" + id + ",\"body\":" + arr(body) + "}";
    }

    static String brk(int t) {
        return "{\"k\":\"break\",\"target\":" + t + "}";
    }

    static String cont(int t) {
        return "{\"k\":\"continue\",\"target\":" + t + "}";
    }

    static String outl(int n) {
        return "{\"k\":\"outlined\",\"outline\":" + n + "}";
    }

    static String cas(String keys, String body) {
        return "{\"keys\":" + keys + ",\"body\":" + body + "}";
    }

    static String sw(String selector, String cases, String dflt) {
        return "{\"k\":\"switch\",\"selector\":" + selector + ",\"cases\":" + cases + ",\"default\":" + dflt + "}";
    }

    /** The three statements of an array read (section 5, rule 8): check.nonnull, check.index, assign of the heap read. */
    static String rd(String t, String a, String idx) {
        return nn(a) + "," + ck(a, idx) + "," + asg(t, elemLd(a, idx));
    }

    /** The three statements of an array write. */
    static String wr(String a, String idx, String value) {
        return nn(a) + "," + ck(a, idx) + "," + store(a, idx, value);
    }

    /** A lifted method. params and locals: "name:type,name:type"; sig: the descriptor, e.g. "([BI)I". */
    static String m(String cls, String name, String sig, String params, String locals, String... body) {
        return mo(cls, name, sig, params, locals, null, body);
    }

    static String mo(String cls, String name, String sig, String params, String locals, String outlines, String... body) {
        StringBuilder sb = new StringBuilder("{\"id\":" + q(cls + "#" + name + sig) + ",\"compiler\":\"assembler\",\"params\":[");
        boolean first = true;
        for (String p : params.isEmpty() ? new String[0] : params.split(",")) {
            sb.append(first ? "" : ",").append("{\"name\":").append(q(p.substring(0, p.indexOf(':')))).append(",\"type\":").append(q(p.substring(p.indexOf(':') + 1)))
                .append(",\"nullable\":false,\"unsigned\":false}");
            first = false;
        }
        sb.append("],\"ret\":{\"type\":").append(q(sig.substring(sig.indexOf(')') + 1))).append(",\"nullable\":false,\"unsigned\":false},\"locals\":[");
        first = true;
        for (String p : locals.isEmpty() ? new String[0] : locals.split(",")) {
            sb.append(first ? "" : ",").append("{\"name\":").append(q(p.substring(0, p.indexOf(':')))).append(",\"type\":").append(q(p.substring(p.indexOf(':') + 1))).append("}");
            first = false;
        }
        sb.append("],\"body\":[").append(String.join(",", body)).append("]");
        if (outlines != null) {
            sb.append(",\"outlines\":").append(outlines);
        }
        return sb.append("}").toString();
    }

    static Map<String, Object> doc(String... methods) {
        return Json.m(Json.parse("{\"schema\":\"achates-ir/0.1\",\"methods\":[" + String.join(",", methods) + "]}"));
    }

    static List<String> liftedIds(Map<String, Object> doc) {
        List<String> ids = new ArrayList<>();
        for (Object o : Json.l(doc.get("methods"))) {
            if (!Json.m(o).containsKey("refused")) {
                ids.add((String) Json.m(o).get("id"));
            }
        }
        return ids;
    }

    // ------------------------------------------------------------------ the test frame

    static int failures;

    static void expect(boolean ok, String msg) {
        if (!ok) {
            failures++;
            System.out.println("FAIL: " + msg);
        }
    }

    /** Every lifted method of the document, one compare each; none may mismatch (or all must, when {@code mustMismatch}). */
    static void all(String title, Path classes, List<String> classNames, Map<String, Object> doc, int limit, boolean mustMismatch) throws Exception {
        for (String id : new TreeSet<>(liftedIds(doc))) {
            Harness.Result r = Harness.compare(classes, classNames, doc, Set.of(id), 1, limit);
            System.out.println(String.format("%-8s %-28s %s", title, id.substring(id.indexOf('#') + 1), r.summary()));
            if (mustMismatch) {
                expect(r.mismatches > 0, id + ": the harness did not see the planted error");
            } else {
                expect(r.mismatches == 0, id + ": " + r.problems);
            }
            expect(r.runs - r.skipped > 0, id + ": no run was compared");
        }
    }

    static void one(Path classes, List<String> classNames, Map<String, Object> doc, String id, int limit, java.util.function.Consumer<Harness.Result> extra) throws Exception {
        Harness.Result r = Harness.compare(classes, classNames, doc, Set.of(id), 1, limit);
        expect(r.mismatches == 0, id + ": " + r.problems);
        extra.accept(r);
    }

    // ------------------------------------------------------------------ the cases

    static final String HA = """
        public class HA {
            static byte nbyte(byte b) { return (byte) (b + 1); }
            static byte pbyte(byte b) { return b; }
            static short nshort(short s, short t) { return (short) (s * t); }
            static short pshort(short s) { return s; }
            static char nchar(char c, int d) { return (char) (c + d); }
            static char pchar(char c) { return c; }
            static boolean xorb(boolean a, boolean b) { return a ^ b; }
            static boolean lt(int x, int y) { return x < y; }
            static byte castb(int x) { return (byte) x; }
            static short casts(int x) { return (short) x; }
            static char castc(int x) { return (char) x; }
            static int widen(byte b, short s, char c, boolean z) { return b + s + c + (z ? 1000 : 0); }
            static long widenj(byte b, short s, char c, long j) { return b * 3L + s + c + j; }
            static int mix(byte b, int x) { b += x; return b; }
            static int mixc(char c, int x) { c += x; return c; }
            static int mixs(short s, int x) { s -= x; return s; }
        }
        """;

    static Map<String, Object> docA() {
        return doc(
            m("HA", "nbyte", "(B)B", "b:B", "t:I", asg("t", conv("ofByte", ld("b"))), ret(conv("toByte", conv("i2b", bin("iadd", ld("t"), ci(1)))))),
            m("HA", "pbyte", "(B)B", "b:B", "t:I", asg("t", conv("ofByte", ld("b"))), ret(conv("toByte", ld("t")))),
            m("HA", "nshort", "(SS)S", "s:S,t:S", "u:I,v:I", asg("u", conv("ofShort", ld("s"))), asg("v", conv("ofShort", ld("t"))),
                ret(conv("toShort", conv("i2s", bin("imul", ld("u"), ld("v")))))),
            m("HA", "pshort", "(S)S", "s:S", "u:I", asg("u", conv("ofShort", ld("s"))), ret(conv("toShort", ld("u")))),
            m("HA", "nchar", "(CI)C", "c:C,d:I", "u:I", asg("u", conv("ofChar", ld("c"))), ret(conv("toChar", conv("i2c", bin("iadd", ld("u"), ld("d")))))),
            m("HA", "pchar", "(C)C", "c:C", "u:I", asg("u", conv("ofChar", ld("c"))), ret(conv("toChar", ld("u")))),
            m("HA", "xorb", "(ZZ)Z", "a:Z,b:Z", "p:I,q:I", asg("p", conv("ofBool", ld("a"))), asg("q", conv("ofBool", ld("b"))),
                ret(conv("toBool", bin("ixor", ld("p"), ld("q"))))),
            m("HA", "lt", "(II)Z", "x:I,y:I", "",
                iff(cmp("icmplt", ld("x"), ld("y")), arr(ret(conv("toBool", ci(1)))), arr(ret(conv("toBool", ci(0)))))),
            m("HA", "castb", "(I)B", "x:I", "", ret(conv("toByte", conv("i2b", ld("x"))))),
            m("HA", "casts", "(I)S", "x:I", "", ret(conv("toShort", conv("i2s", ld("x"))))),
            m("HA", "castc", "(I)C", "x:I", "", ret(conv("toChar", conv("i2c", ld("x"))))),
            m("HA", "widen", "(BSCZ)I", "b:B,s:S,c:C,z:Z", "bi:I,si:I,ci:I,zi:I,k:I",
                asg("bi", conv("ofByte", ld("b"))), asg("si", conv("ofShort", ld("s"))), asg("ci", conv("ofChar", ld("c"))), asg("zi", conv("ofBool", ld("z"))),
                iff(cmp("icmpeq", ld("zi"), ci(0)), arr(asg("k", ci(0))), arr(asg("k", ci(1000)))),
                ret(bin("iadd", bin("iadd", bin("iadd", ld("bi"), ld("si")), ld("ci")), ld("k")))),
            m("HA", "widenj", "(BSCJ)J", "b:B,s:S,c:C,j:J", "bi:I,si:I,ci:I",
                asg("bi", conv("ofByte", ld("b"))), asg("si", conv("ofShort", ld("s"))), asg("ci", conv("ofChar", ld("c"))),
                ret(bin("ladd", bin("ladd", bin("ladd", bin("lmul", conv("i2l", ld("bi")), cj(3)), conv("i2l", ld("si"))), conv("i2l", ld("ci"))), ld("j")))),
            m("HA", "mix", "(BI)I", "b:B,x:I", "t:I", asg("t", conv("ofByte", ld("b"))), asg("t", conv("i2b", bin("iadd", ld("t"), ld("x")))), ret(ld("t"))),
            m("HA", "mixc", "(CI)I", "c:C,x:I", "t:I", asg("t", conv("ofChar", ld("c"))), asg("t", conv("i2c", bin("iadd", ld("t"), ld("x")))), ret(ld("t"))),
            m("HA", "mixs", "(SI)I", "s:S,x:I", "t:I", asg("t", conv("ofShort", ld("s"))), asg("t", conv("i2s", bin("isub", ld("t"), ld("x")))), ret(ld("t"))));
    }

    static final String HB = """
        public class HB {
            static int rb(byte[] a, int i) { return a[i]; }
            static int rs(short[] a, int i) { return a[i]; }
            static int rc(char[] a, int i) { return a[i]; }
            static int ri(int[] a, int i) { return a[i]; }
            static long rj(long[] a, int i) { return a[i]; }
            static boolean rz(boolean[] a, int i) { return a[i]; }
            static void wi(int[] a, int i, int v) { a[i] = v; }
            static void wj(long[] a, int i, long v) { a[i] = v; }
            static void wb(byte[] a, int i, int v) { a[i] = (byte) v; }
            static void ws(short[] a, int i, int v) { a[i] = (short) v; }
            static void wc(char[] a, int i, int v) { a[i] = (char) v; }
            static void wz(boolean[] a, int i, boolean v) { a[i] = v; }
            static int len(int[] a) { return a.length; }
            static int lenz(boolean[] a) { return a.length; }
            static int lenj(long[][] m) { return m.length; }
        }
        """;

    static Map<String, Object> docB() {
        return doc(
            m("HB", "rb", "([BI)I", "a:[B,i:I", "t:I", rd("t", "a", ld("i")), ret(ld("t"))),
            m("HB", "rs", "([SI)I", "a:[S,i:I", "t:I", rd("t", "a", ld("i")), ret(ld("t"))),
            m("HB", "rc", "([CI)I", "a:[C,i:I", "t:I", rd("t", "a", ld("i")), ret(ld("t"))),
            m("HB", "ri", "([II)I", "a:[I,i:I", "t:I", rd("t", "a", ld("i")), ret(ld("t"))),
            m("HB", "rj", "([JI)J", "a:[J,i:I", "t:J", rd("t", "a", ld("i")), ret(ld("t"))),
            m("HB", "rz", "([ZI)Z", "a:[Z,i:I", "t:I", rd("t", "a", ld("i")), ret(conv("toBool", ld("t")))),
            m("HB", "wi", "([III)V", "a:[I,i:I,v:I", "", wr("a", ld("i"), ld("v")), retv()),
            m("HB", "wj", "([JIJ)V", "a:[J,i:I,v:J", "", wr("a", ld("i"), ld("v")), retv()),
            m("HB", "wb", "([BII)V", "a:[B,i:I,v:I", "", wr("a", ld("i"), conv("i2b", ld("v"))), retv()),
            m("HB", "ws", "([SII)V", "a:[S,i:I,v:I", "", wr("a", ld("i"), conv("i2s", ld("v"))), retv()),
            m("HB", "wc", "([CII)V", "a:[C,i:I,v:I", "", wr("a", ld("i"), conv("i2c", ld("v"))), retv()),
            m("HB", "wz", "([ZIZ)V", "a:[Z,i:I,v:Z", "t:I", asg("t", conv("ofBool", ld("v"))), wr("a", ld("i"), ld("t")), retv()),
            m("HB", "len", "([I)I", "a:[I", "", nn("a"), ret(alen("a"))),
            m("HB", "lenz", "([Z)I", "a:[Z", "", nn("a"), ret(alen("a"))),
            m("HB", "lenj", "([[J)I", "m:[[J", "", nn("m"), ret(alen("m"))));
    }

    /** Methods that Java source cannot say: the store of an int into a byte, short, char or boolean array with no narrowing before it, ireturn of an int in a narrow method. */
    static Path asmClass() throws IOException {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "HAsm", null, "java/lang/Object", null);
        String[][] stores = {{"wbr", "[B", "BASTORE"}, {"wsr", "[S", "SASTORE"}, {"wcr", "[C", "CASTORE"}, {"wzr", "[Z", "BASTORE"}, {"wir", "[I", "IASTORE"}};
        for (String[] s : stores) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, s[0], "(" + s[1] + "II)V", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitVarInsn(Opcodes.ILOAD, 2);
            mv.visitInsn(s[2].equals("BASTORE") ? Opcodes.BASTORE : s[2].equals("SASTORE") ? Opcodes.SASTORE : s[2].equals("CASTORE") ? Opcodes.CASTORE : Opcodes.IASTORE);
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }
        String[][] loads = {{"rbi", "[B", "BALOAD"}, {"rzi", "[Z", "BALOAD"}, {"rsi", "[S", "SALOAD"}, {"rci", "[C", "CALOAD"}};
        for (String[] s : loads) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, s[0], "(" + s[1] + "I)I", null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ALOAD, 0);
            mv.visitVarInsn(Opcodes.ILOAD, 1);
            mv.visitInsn(s[2].equals("BALOAD") ? Opcodes.BALOAD : s[2].equals("SALOAD") ? Opcodes.SALOAD : Opcodes.CALOAD);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }
        // ireturn narrows the int to the return type of the method (JVMS 6.5)
        String[][] rets = {{"tbool", "(I)Z"}, {"tbyte", "(I)B"}, {"tshort", "(I)S"}, {"tchar", "(I)C"}};
        for (String[] s : rets) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, s[0], s[1], null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }
        // a narrow parameter read as an int, with no narrowing on the way in
        String[][] pars = {{"qbool", "(Z)I"}, {"qbyte", "(B)I"}, {"qshort", "(S)I"}, {"qchar", "(C)I"}};
        for (String[] s : pars) {
            MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, s[0], s[1], null, null);
            mv.visitCode();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitInsn(Opcodes.IRETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
        }
        cw.visitEnd();
        Path dir = Files.createTempDirectory("m3harness-asm");
        Files.write(dir.resolve("HAsm.class"), cw.toByteArray());
        return dir;
    }

    static Map<String, Object> docAsm() {
        List<String> ms = new ArrayList<>();
        String[][] stores = {{"wbr", "[B"}, {"wsr", "[S"}, {"wcr", "[C"}, {"wzr", "[Z"}, {"wir", "[I"}};
        for (String[] s : stores) {
            ms.add(m("HAsm", s[0], "(" + s[1] + "II)V", "a:" + s[1] + ",i:I,v:I", "", wr("a", ld("i"), ld("v")), retv()));
        }
        String[][] loads = {{"rbi", "[B"}, {"rzi", "[Z"}, {"rsi", "[S"}, {"rci", "[C"}};
        for (String[] s : loads) {
            ms.add(m("HAsm", s[0], "(" + s[1] + "I)I", "a:" + s[1] + ",i:I", "t:I", rd("t", "a", ld("i")), ret(ld("t"))));
        }
        ms.add(m("HAsm", "tbool", "(I)Z", "x:I", "", ret(conv("toBool", ld("x")))));
        ms.add(m("HAsm", "tbyte", "(I)B", "x:I", "", ret(conv("toByte", ld("x")))));
        ms.add(m("HAsm", "tshort", "(I)S", "x:I", "", ret(conv("toShort", ld("x")))));
        ms.add(m("HAsm", "tchar", "(I)C", "x:I", "", ret(conv("toChar", ld("x")))));
        ms.add(m("HAsm", "qbool", "(Z)I", "z:Z", "t:I", asg("t", conv("ofBool", ld("z"))), ret(ld("t"))));
        ms.add(m("HAsm", "qbyte", "(B)I", "z:B", "t:I", asg("t", conv("ofByte", ld("z"))), ret(ld("t"))));
        ms.add(m("HAsm", "qshort", "(S)I", "z:S", "t:I", asg("t", conv("ofShort", ld("z"))), ret(ld("t"))));
        ms.add(m("HAsm", "qchar", "(C)I", "z:C", "t:I", asg("t", conv("ofChar", ld("z"))), ret(ld("t"))));
        return doc(ms.toArray(new String[0]));
    }

    static String sumSource(String name, String elem, String ret, boolean isBool) {
        String s = ret.equals("long") ? "long s = 0;" : "int s = 0;";
        String body = isBool ? "if (a[i]) s++;" : "s += a[i];";
        return "static " + ret + " " + name + "(" + elem + "[] a) { " + s + " for (int i = 0; i < a.length; i++) { " + body + " } return s; }\n";
    }

    static String sumDoc(String name, String arrType, boolean isLong, boolean isBool) {
        String rt = isLong ? "J" : "I";
        String step = isBool ? iff(cmp("icmpne", ld("t"), ci(0)), arr(asg("s", bin("iadd", ld("s"), ci(1)))), arr())
            : asg("s", isLong ? bin("ladd", ld("s"), ld("t")) : bin("iadd", ld("s"), ld("t")));
        return m("HC", name, "(" + arrType + ")" + rt, "a:" + arrType, "s:" + rt + ",i:I,t:" + rt,
            asg("s", isLong ? cj(0) : ci(0)), asg("i", ci(0)),
            loop(0, nn("a"), iff(cmp("icmpge", ld("i"), alen("a")), arr(brk(0)), arr()), rd("t", "a", ld("i")), step, asg("i", bin("iadd", ld("i"), ci(1)))),
            ret(ld("s")));
    }

    static final String HC = "public class HC {\n"
        + sumSource("sum", "int", "int", false) + sumSource("sumc", "char", "int", false) + sumSource("sumb", "byte", "int", false)
        + sumSource("sums", "short", "int", false) + sumSource("sumz", "boolean", "int", true) + sumSource("sumj", "long", "long", false)
        + """
            static void fill(int[] a, int v) { for (int i = 0; i < a.length; i++) a[i] = v; }
            static void swap(int[] a, int[] b) { int t = a[0]; a[0] = b[0]; b[0] = t; }
            static void cp(int[] a, int[] b) { a[0] = b[0]; }
            static int rowget(int[][] m, int i, int j) { return m[i][j]; }
            static void rowset(int[][] m, int i, int j, int v) { m[i][j] = v; }
            static void rowswap(int[][] m, int i, int j) { int[] t = m[i]; m[i] = m[j]; m[j] = t; }
            static void aliasrow(int[][] m, int[] r) { m[0] = r; r[0] = 42; }
            static void inc2(int[] a, int[] b) { a[0]++; b[0]++; }
            static void rowvec(int[][] m, int[] v) { m[0][0] = 1; v[0] = 2; }
            static int[] ident(int[] a) { return a; }
            static int[][] same(int[][] m) { return m; }
            static int[] rowof(int[][] m, int i) { return m[i]; }
            static int lenrow(int[][] m, int i) { return m[i].length; }
            static void zz(long[][][] c, int i, int j, int k, long v) { c[i][j][k] = v; }
            static int isnull(int[] a) { return a == null ? 1 : 0; }
            static int nnull(int[] a) { return a != null ? 1 : 0; }
            static int nl(int n) { int[] a = null; if (n > 3) a = new int[n]; return a == null ? -1 : a.length; }
            static int[] mk(int n) { return new int[n]; }
            static boolean[] mkz(int n) { return new boolean[n]; }
            static byte[] mkb(int n) { return new byte[n]; }
            static short[] mks(int n) { return new short[n]; }
            static char[] mkc(int n) { return new char[n]; }
            static long[] mkj(int n) { return new long[n]; }
            static int[][] mk2(int n, int m) { return new int[n][m]; }
            static boolean[][] mk2z(int n, int m) { return new boolean[n][m]; }
            static int[][][] mk3(int n, int m, int k) { return new int[n][m][k]; }
            static int distinct(int n, int m) { int[][] a = new int[n][m]; if (n < 2 || m < 1) return -1; a[0][0] = 5; return a[1][0]; }
            static int[] pick(int[] a, int[] b, int k) { return k > 0 ? a : b; }
            static int swapref(int[] a, int[] b) { int[] t = a; a = b; b = t; a[0] = 7; return b[0]; }
            static int twice(int x) { return x * 2; }
            static int callmix(int[] a, int i) { return twice(a[i]); }
            static int firstNeg(int[] a) { int r = -1; for (int i = 0; i < a.length; i++) { if (a[i] < 0) { r = i; break; } } return r; }
            static void outl(int[] a, int v) { a[0] = v; }
            static int swlen(int[] a) { switch (a.length) { case 0: return 10; case 1: return a[0]; case 2: case 3: return 3; default: return a[a.length - 1]; } }
            static void cpyrow(int[][] a, int[][] b) { a[0] = b[0]; }
            static void zero2(int[][] m) { for (int i = 0; i < m.length; i++) { int[] r = m[i]; if (r != null) for (int j = 0; j < r.length; j++) r[j] = 0; } }
            static int two(int[] a, int[] b) { return a.length + b.length * 10; }
        }
        """;

    static Map<String, Object> docC() {
        List<String> ms = new ArrayList<>();
        ms.add(sumDoc("sum", "[I", false, false));
        ms.add(sumDoc("sumc", "[C", false, false));
        ms.add(sumDoc("sumb", "[B", false, false));
        ms.add(sumDoc("sums", "[S", false, false));
        ms.add(sumDoc("sumz", "[Z", false, true));
        ms.add(sumDoc("sumj", "[J", true, false));
        ms.add(m("HC", "fill", "([II)V", "a:[I,v:I", "i:I", asg("i", ci(0)),
            loop(0, nn("a"), iff(cmp("icmpge", ld("i"), alen("a")), arr(brk(0)), arr()), wr("a", ld("i"), ld("v")), asg("i", bin("iadd", ld("i"), ci(1)))), retv()));
        ms.add(m("HC", "swap", "([I[I)V", "a:[I,b:[I", "t:I,u:I", rd("t", "a", ci(0)), rd("u", "b", ci(0)), wr("a", ci(0), ld("u")), wr("b", ci(0), ld("t")), retv()));
        ms.add(m("HC", "cp", "([I[I)V", "a:[I,b:[I", "t:I", rd("t", "b", ci(0)), wr("a", ci(0), ld("t")), retv()));
        ms.add(m("HC", "rowget", "([[III)I", "m:[[I,i:I,j:I", "r:[I,t:I", rd("r", "m", ld("i")), rd("t", "r", ld("j")), ret(ld("t"))));
        ms.add(m("HC", "rowset", "([[IIII)V", "m:[[I,i:I,j:I,v:I", "r:[I", rd("r", "m", ld("i")), wr("r", ld("j"), ld("v")), retv()));
        ms.add(m("HC", "rowswap", "([[III)V", "m:[[I,i:I,j:I", "t:[I,u:[I", rd("t", "m", ld("i")), rd("u", "m", ld("j")), wr("m", ld("i"), ld("u")), wr("m", ld("j"), ld("t")), retv()));
        ms.add(m("HC", "aliasrow", "([[I[I)V", "m:[[I,r:[I", "", wr("m", ci(0), ld("r")), wr("r", ci(0), ci(42)), retv()));
        ms.add(m("HC", "inc2", "([I[I)V", "a:[I,b:[I", "t:I", rd("t", "a", ci(0)), wr("a", ci(0), bin("iadd", ld("t"), ci(1))),
            rd("t", "b", ci(0)), wr("b", ci(0), bin("iadd", ld("t"), ci(1))), retv()));
        ms.add(m("HC", "rowvec", "([[I[I)V", "m:[[I,v:[I", "r:[I", rd("r", "m", ci(0)), wr("r", ci(0), ci(1)), wr("v", ci(0), ci(2)), retv()));
        ms.add(m("HC", "ident", "([I)[I", "a:[I", "", ret(ld("a"))));
        ms.add(m("HC", "same", "([[I)[[I", "m:[[I", "", ret(ld("m"))));
        ms.add(m("HC", "rowof", "([[II)[I", "m:[[I,i:I", "r:[I", rd("r", "m", ld("i")), ret(ld("r"))));
        ms.add(m("HC", "lenrow", "([[II)I", "m:[[I,i:I", "r:[I", rd("r", "m", ld("i")), nn("r"), ret(alen("r"))));
        ms.add(m("HC", "zz", "([[[JIIIJ)V", "c:[[[J,i:I,j:I,k:I,v:J", "r:[[J,q:[J", rd("r", "c", ld("i")), rd("q", "r", ld("j")), wr("q", ld("k"), ld("v")), retv()));
        ms.add(m("HC", "isnull", "([I)I", "a:[I", "", iff(nullc("isnull", ld("a")), arr(ret(ci(1))), arr(ret(ci(0))))));
        ms.add(m("HC", "nnull", "([I)I", "a:[I", "", iff(nullc("notnull", ld("a")), arr(ret(ci(1))), arr(ret(ci(0))))));
        ms.add(m("HC", "nl", "(I)I", "n:I", "a:[I", asg("a", cnull("[I")),
            iff(cmp("icmpgt", ld("n"), ci(3)), arr(ns(ld("n")), asg("a", newarr("[I", ld("n")))), arr()),
            iff(nullc("isnull", ld("a")), arr(ret(ci(-1))), arr(nn("a"), ret(alen("a"))))));
        for (String[] t : new String[][] {{"mk", "[I"}, {"mkz", "[Z"}, {"mkb", "[B"}, {"mks", "[S"}, {"mkc", "[C"}, {"mkj", "[J"}}) {
            ms.add(m("HC", t[0], "(I)" + t[1], "n:I", "t:" + t[1], ns(ld("n")), asg("t", newarr(t[1], ld("n"))), ret(ld("t"))));
        }
        ms.add(m("HC", "mk2", "(II)[[I", "n:I,m:I", "t:[[I", ns(ld("n")), ns(ld("m")), asg("t", multi("[[I", ld("n"), ld("m"))), ret(ld("t"))));
        ms.add(m("HC", "mk2z", "(II)[[Z", "n:I,m:I", "t:[[Z", ns(ld("n")), ns(ld("m")), asg("t", multi("[[Z", ld("n"), ld("m"))), ret(ld("t"))));
        ms.add(m("HC", "mk3", "(III)[[[I", "n:I,m:I,k:I", "t:[[[I", ns(ld("n")), ns(ld("m")), ns(ld("k")), asg("t", multi("[[[I", ld("n"), ld("m"), ld("k"))), ret(ld("t"))));
        ms.add(m("HC", "distinct", "(II)I", "n:I,m:I", "a:[[I,r:[I,r2:[I,u:I", ns(ld("n")), ns(ld("m")), asg("a", multi("[[I", ld("n"), ld("m"))),
            iff(cmp("icmplt", ld("n"), ci(2)), arr(ret(ci(-1))), arr()), iff(cmp("icmplt", ld("m"), ci(1)), arr(ret(ci(-1))), arr()),
            rd("r", "a", ci(0)), wr("r", ci(0), ci(5)), rd("r2", "a", ci(1)), rd("u", "r2", ci(0)), ret(ld("u"))));
        ms.add(m("HC", "pick", "([I[II)[I", "a:[I,b:[I,k:I", "", iff(cmp("icmpgt", ld("k"), ci(0)), arr(ret(ld("a"))), arr(ret(ld("b"))))));
        ms.add(m("HC", "swapref", "([I[I)I", "a:[I,b:[I", "t:[I,u:I", asg("t", ld("a")), asg("a", ld("b")), asg("b", ld("t")), wr("a", ci(0), ci(7)), rd("u", "b", ci(0)), ret(ld("u"))));
        ms.add(m("HC", "twice", "(I)I", "x:I", "", ret(bin("imul", ld("x"), ci(2)))));
        ms.add(m("HC", "callmix", "([II)I", "a:[I,i:I", "t:I,u:I", rd("t", "a", ld("i")), asg("u", call("HC#twice(I)I", ld("t"))), ret(ld("u"))));
        ms.add(m("HC", "firstNeg", "([I)I", "a:[I", "r:I,i:I,t:I", asg("r", ci(-1)), asg("i", ci(0)),
            block(0, loop(1, nn("a"), iff(cmp("icmpge", ld("i"), alen("a")), arr(brk(0)), arr()), rd("t", "a", ld("i")),
                iff(cmp("icmplt", ld("t"), ci(0)), arr(asg("r", ld("i")), brk(0)), arr()), asg("i", bin("iadd", ld("i"), ci(1))))),
            ret(ld("r"))));
        ms.add(mo("HC", "outl", "([II)V", "a:[I,v:I", "", arr("{\"id\":0,\"body\":" + arr(ck("a", ci(0)), store("a", ci(0), ld("v")), retv()) + "}"),
            nn("a"), outl(0)));
        ms.add(m("HC", "swlen", "([I)I", "a:[I", "t:I", nn("a"),
            sw(alen("a"), arr(cas(arr(q("0")), arr(ret(ci(10)))), cas(arr(q("1")), arr(rd("t", "a", ci(0)), ret(ld("t")))), cas(arr(q("2"), q("3")), arr(ret(ci(3))))),
                arr(nn("a"), rd("t", "a", bin("isub", alen("a"), ci(1))), ret(ld("t"))))));
        ms.add(m("HC", "cpyrow", "([[I[[I)V", "a:[[I,b:[[I", "r:[I", rd("r", "b", ci(0)), wr("a", ci(0), ld("r")), retv()));
        ms.add(m("HC", "zero2", "([[I)V", "m:[[I", "i:I,j:I,r:[I", asg("i", ci(0)),
            loop(0, nn("m"), iff(cmp("icmpge", ld("i"), alen("m")), arr(brk(0)), arr()), rd("r", "m", ld("i")),
                iff(nullc("isnull", ld("r")), arr(), arr(asg("j", ci(0)),
                    loop(1, nn("r"), iff(cmp("icmpge", ld("j"), alen("r")), arr(brk(1)), arr()), wr("r", ld("j"), ci(0)), asg("j", bin("iadd", ld("j"), ci(1)))))),
                asg("i", bin("iadd", ld("i"), ci(1)))),
            retv()));
        ms.add(m("HC", "two", "([I[I)I", "a:[I,b:[I", "", nn("a"), nn("b"), ret(bin("iadd", alen("a"), bin("imul", alen("b"), ci(10))))));
        return doc(ms.toArray(new String[0]));
    }

    /** Planted errors: the harness must report a mismatch for each. */
    static Map<String, Object> docWrong() {
        List<String> ms = new ArrayList<>();
        // the value stored is one too many
        ms.add(m("HC", "fill", "([II)V", "a:[I,v:I", "i:I", asg("i", ci(0)),
            loop(0, nn("a"), iff(cmp("icmpge", ld("i"), alen("a")), arr(brk(0)), arr()), wr("a", ld("i"), bin("iadd", ld("v"), ci(1))), asg("i", bin("iadd", ld("i"), ci(1)))), retv()));
        // the checks of a before the checks of b: wrong for a == null and b empty (the JVM reads b[0] first)
        ms.add(m("HC", "cp", "([I[I)V", "a:[I,b:[I", "t:I", nn("a"), ck("a", ci(0)), rd("t", "b", ci(0)), store("a", ci(0), ld("t")), retv()));
        // no check.nonnull: undefined for a null array (the model's interpreter asserts)
        ms.add(m("HB", "ri", "([II)I", "a:[I,i:I", "t:I", ck("a", ld("i")), asg("t", elemLd("a", ld("i"))), ret(ld("t"))));
        // one count is not checked
        ms.add(m("HC", "mk2", "(II)[[I", "n:I,m:I", "t:[[I", ns(ld("n")), asg("t", multi("[[I", ld("n"), ld("m"))), ret(ld("t"))));
        // the swap of two references forgets the first assignment
        ms.add(m("HC", "swapref", "([I[I)I", "a:[I,b:[I", "t:[I,u:I", asg("t", ld("a")), asg("b", ld("t")), wr("a", ci(0), ci(7)), rd("u", "b", ci(0)), ret(ld("u"))));
        // the array that is read is the wrong one: row 0 and not row i
        ms.add(m("HC", "rowof", "([[II)[I", "m:[[I,i:I", "r:[I", rd("r", "m", ci(0)), ret(ld("r"))));
        // a char read as signed: sumc sums the sign-extended chars (an i2s on the element)
        ms.add(m("HC", "sumc", "([C)I", "a:[C", "s:I,i:I,t:I", asg("s", ci(0)), asg("i", ci(0)),
            loop(0, nn("a"), iff(cmp("icmpge", ld("i"), alen("a")), arr(brk(0)), arr()), rd("t", "a", ld("i")),
                asg("s", bin("iadd", ld("s"), conv("i2s", ld("t")))), asg("i", bin("iadd", ld("i"), ci(1)))), ret(ld("s"))));
        // aliasing ignored: the second increment reads the stale first value
        ms.add(m("HC", "inc2", "([I[I)V", "a:[I,b:[I", "t:I,u:I", rd("t", "a", ci(0)), rd("u", "b", ci(0)), wr("a", ci(0), bin("iadd", ld("t"), ci(1))),
            wr("b", ci(0), bin("iadd", ld("u"), ci(1))), retv()));
        return doc(ms.toArray(new String[0]));
    }

    static final String HX = """
        public class HX {
            static int soe(int x) { return soe(x + 1) + 1; }
            static int spin(int x) { while (true) { } }
            static void share(int[][] m) { if (m.length > 1) m[1] = m[0]; }
        }
        """;

    /** The right IR of share, and the IR that stores a copy of the row where Java stores the row: the contents agree, the sharing does not. */
    static Map<String, Object> docShare(boolean copy) {
        String st = copy
            ? iff(nullc("isnull", ld("t")), arr(wr("m", ci(1), ld("t"))),
                arr(nn("t"), ns(alen("t")), asg("n", newarr("[I", alen("t"))), asg("i", ci(0)),
                    loop(0, nn("t"), iff(cmp("icmpge", ld("i"), alen("t")), arr(brk(0)), arr()), rd("u", "t", ld("i")), wr("n", ld("i"), ld("u")), asg("i", bin("iadd", ld("i"), ci(1)))),
                    wr("m", ci(1), ld("n"))))
            : wr("m", ci(1), ld("t"));
        return doc(m("HX", "share", "([[I)V", "m:[[I", "t:[I,n:[I,i:I,u:I", nn("m"),
            iff(cmp("icmplt", alen("m"), ci(2)), arr(retv()), arr()), rd("t", "m", ci(0)), st, retv()));
    }

    static Map<String, Object> docStuck() {
        return doc(m("HX", "soe", "(I)I", "x:I", "", ret(ci(0))), m("HX", "spin", "(I)I", "x:I", "", ret(ci(0))));
    }

    public static void main(String[] args) throws Exception {
        int limit = args.length > 0 ? Integer.parseInt(args[0]) : 400;
        Path a = Harness.compile("HA", HA);
        all("scalars", a, List.of("HA"), docA(), limit, false);
        Path b = Harness.compile("HB", HB);
        all("arrays", b, List.of("HB"), docB(), limit, false);
        Path asm = asmClass();
        all("asm", asm, List.of("HAsm"), docAsm(), limit, false);
        Path c = Harness.compile("HC", HC);
        Map<String, Object> dc = docC();
        all("nested", c, List.of("HC"), dc, limit, false);

        // coverage that the cases are meant to have
        one(c, List.of("HC"), dc, "HC#inc2([I[I)V", limit, r -> expect(r.aliasRuns > 0 && r.returned > 0 && r.threw > 0, "inc2: " + r.summary()));
        one(c, List.of("HC"), dc, "HC#cp([I[I)V", limit, r -> expect(r.nullRuns > 0 && r.returned > 0 && r.threw > 0, "cp: " + r.summary()));
        one(c, List.of("HC"), dc, "HC#rowvec([[I[I)V", limit, r -> expect(r.aliasRuns > 0 && r.returned > 0, "rowvec: " + r.summary()));
        one(c, List.of("HC"), dc, "HC#mk2(II)[[I", limit, r -> expect(r.arrayResults > 0 && r.threw > 0, "mk2: " + r.summary()));
        one(c, List.of("HC"), dc, "HC#cpyrow([[I[[I)V", limit, r -> expect(r.aliasRuns > 0 && r.returned > 0, "cpyrow: " + r.summary()));

        // planted errors: every one must be seen
        Map<String, Object> wrong = docWrong();
        for (String id : liftedIds(wrong)) {
            Path cp = id.startsWith("HB") ? b : c;
            Harness.Result r = Harness.compare(cp, List.of(id.substring(0, id.indexOf('#'))), wrong, Set.of(id), 1, limit);
            System.out.println(String.format("%-8s %-28s %s", "planted", id.substring(id.indexOf('#') + 1), r.summary()));
            expect(r.mismatches > 0, id + ": the harness did not see the planted error");
        }
        // aliasing that a copy loses: the contents agree, the sharing of the row does not
        Path x = Harness.compile("HX", HX);
        Harness.Result good = Harness.compare(x, List.of("HX"), docShare(false), Set.of("HX#share([[I)V"), 1, limit);
        System.out.println(String.format("%-8s %-28s %s", "share", "share (reference)", good.summary()));
        expect(good.mismatches == 0 && good.aliasRuns > 0 && good.returned > 0, "share, the reference store: " + good.problems);
        Harness.Result copy = Harness.compare(x, List.of("HX"), docShare(true), Set.of("HX#share([[I)V"), 1, limit);
        System.out.println(String.format("%-8s %-28s %s", "planted", "share (copy), strictAlias", copy.summary()));
        expect(copy.mismatches > 0, "a copy of a row where the JVM shares it must be seen by the alias comparison");
        Harness.strictAlias = false;
        Harness.Result lax = Harness.compare(x, List.of("HX"), docShare(true), Set.of("HX#share([[I)V"), 1, limit);
        System.out.println(String.format("%-8s %-28s %s", "share", "share (copy), contents only", lax.summary()));
        expect(lax.mismatches == 0, "the contents agree: " + lax.problems);
        Harness.strictAlias = true;

        // a JVM method that overflows the stack, and one that does not end, where the model ends
        Harness.Result soe = Harness.compare(x, List.of("HX"), docStuck(), Set.of("HX#soe(I)I"), 1, 20);
        System.out.println(String.format("%-8s %-28s %s", "stuck", "soe", soe.summary()));
        expect(soe.skippedJvm == soe.runs && soe.mismatches == 0, "StackOverflowError on the JVM is skipped: " + soe.summary());
        Harness.jvmTimeoutMs = 300;
        Harness.Result spin = Harness.compare(x, List.of("HX"), docStuck(), Set.of("HX#spin(I)I"), 1, 20);
        System.out.println(String.format("%-8s %-28s %s", "stuck", "spin", spin.summary()));
        expect(spin.mismatches == 2 && spin.problems.size() == 3, "a JVM run that does not end is a mismatch, and the method is dropped after two: " + spin.problems);
        System.out.println(failures == 0 ? "HarnessCases: ok" : "HarnessCases: " + failures + " failures");
        System.exit(failures == 0 ? 0 : 1);
    }
}
