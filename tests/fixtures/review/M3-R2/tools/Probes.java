package review;

import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

/**
 * Hand-written probes of frontend/ir, each a text (or a record tree) and the verdict docs/ir-spec.md gives it, read by
 * the reviewer from the text alone. A probe says VALID (no error; the reader builds records; the writer gives bytes that
 * read back to the same records and the same bytes), a rule id (that rule is among the errors), ONLY <rule> (exactly one
 * error, that rule) or REFUSED (any error). Review.java runs them against IrValidator, IrReader and IrWriter.
 */
public final class Probes {
    private Probes() {}

    public enum Kind { VALID, RULE, ONLY, REFUSED }

    public record Probe(String name, byte[] bytes, Kind kind, String rule, String where) {}

    static final List<Probe> ALL = new ArrayList<>();

    static void valid(String name, String text) {
        ALL.add(new Probe(name, utf8(text), Kind.VALID, null, null));
    }

    static void rule(String name, String rule, String text) {
        ALL.add(new Probe(name, utf8(text), Kind.RULE, rule, null));
    }

    static void only(String name, String rule, String text) {
        ALL.add(new Probe(name, utf8(text), Kind.ONLY, rule, null));
    }

    static void refused(String name, String text) {
        ALL.add(new Probe(name, utf8(text), Kind.REFUSED, null, null));
    }

    static void bytesRule(String name, String rule, byte[] bytes) {
        ALL.add(new Probe(name, bytes, Kind.ONLY, rule, null));
    }

    static byte[] utf8(String s) {
        return s.getBytes(StandardCharsets.UTF_8);
    }

    // ---- a small vocabulary (compact JSON; the reader accepts any layout) ----

    static String load(String n) {
        return "{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"" + n + "\"}}";
    }

    static String local(String n) {
        return "{\"k\":\"local\",\"name\":\"" + n + "\"}";
    }

    static String elem(String a, String idx) {
        return "{\"k\":\"elem\",\"array\":" + local(a) + ",\"index\":" + idx + "}";
    }

    static String loadElem(String a, String idx) {
        return "{\"k\":\"load\",\"place\":" + elem(a, idx) + "}";
    }

    static String cst(String t, String v) {
        return "{\"k\":\"const\",\"type\":\"" + t + "\",\"value\":\"" + v + "\"}";
    }

    static String bin(String op, String l, String r) {
        return "{\"k\":\"binop\",\"op\":\"" + op + "\",\"left\":" + l + ",\"right\":" + r + "}";
    }

    static String un(String op, String a) {
        return "{\"k\":\"unop\",\"op\":\"" + op + "\",\"arg\":" + a + "}";
    }

    static String conv(String op, String a) {
        return "{\"k\":\"conv\",\"op\":\"" + op + "\",\"arg\":" + a + "}";
    }

    static String cmp(String op, String l, String r) {
        return "{\"k\":\"cmp\",\"op\":\"" + op + "\",\"left\":" + l + ",\"right\":" + r + "}";
    }

    static String nullcmp(String op, String a) {
        return "{\"k\":\"nullcmp\",\"op\":\"" + op + "\",\"arg\":" + a + "}";
    }

    static String alen(String a) {
        return "{\"k\":\"alen\",\"array\":" + local(a) + "}";
    }

    static String assign(String l, String v) {
        return "{\"k\":\"assign\",\"local\":\"" + l + "\",\"value\":" + v + "}";
    }

    static String store(String a, String idx, String v) {
        return "{\"k\":\"store\",\"place\":" + elem(a, idx) + ",\"value\":" + v + "}";
    }

    static String chkDiv(String d) {
        return "{\"k\":\"check.divisor\",\"divisor\":" + d + "}";
    }

    static String chkNN(String a) {
        return "{\"k\":\"check.nonnull\",\"place\":" + local(a) + "}";
    }

    static String chkIdx(String a, String idx) {
        return "{\"k\":\"check.index\",\"array\":" + local(a) + ",\"index\":" + idx + "}";
    }

    static String chkNew(String n) {
        return "{\"k\":\"check.newsize\",\"length\":" + n + "}";
    }

    static String ret(String v) {
        return "{\"k\":\"return\",\"value\":" + v + "}";
    }

    static final String RET_VOID = "{\"k\":\"return\"}";

    static String call(String target, String... args) {
        return "{\"k\":\"call\",\"target\":\"" + target + "\",\"args\":[" + String.join(",", args) + "]}";
    }

    static String iff(String c, String then, String els) {
        return "{\"k\":\"if\",\"cond\":" + c + ",\"then\":[" + then + "],\"else\":[" + els + "]}";
    }

    static String loop(int id, String body) {
        return "{\"k\":\"loop\",\"id\":" + id + ",\"body\":[" + body + "]}";
    }

    static String block(int id, String body) {
        return "{\"k\":\"block\",\"id\":" + id + ",\"body\":[" + body + "]}";
    }

    static String brk(int t) {
        return "{\"k\":\"break\",\"target\":" + t + "}";
    }

    static String cont(int t) {
        return "{\"k\":\"continue\",\"target\":" + t + "}";
    }

    static String outlined(int n) {
        return "{\"k\":\"outlined\",\"outline\":" + n + "}";
    }

    static String outline(int id, String body) {
        return "{\"id\":" + id + ",\"body\":[" + body + "]}";
    }

    static String sw(String sel, String cases, String dflt) {
        return "{\"k\":\"switch\",\"selector\":" + sel + ",\"cases\":[" + cases + "],\"default\":[" + dflt + "]}";
    }

    static String kase(String keys, String body) {
        return "{\"keys\":[" + keys + "],\"body\":[" + body + "]}";
    }

    static String param(String n, String t) {
        return "{\"name\":\"" + n + "\",\"type\":\"" + t + "\",\"nullable\":false,\"unsigned\":false}";
    }

    static String local(String n, String t) {
        return "{\"name\":\"" + n + "\",\"type\":\"" + t + "\"}";
    }

    /** A lifted method; {@code outlines} null for none. */
    static String lifted(String id, String params, String ret, String locals, String body, String outlines) {
        return "{\"id\":\"" + id + "\",\"compiler\":\"javac\",\"params\":[" + params + "],\"ret\":{\"type\":\"" + ret + "\",\"nullable\":false,\"unsigned\":false},\"locals\":[" + locals + "],\"body\":[" + body + "]"
                + (outlines == null ? "" : ",\"outlines\":[" + outlines + "]") + "}";
    }

    static String refusedM(String id, String reasons) {
        return "{\"id\":\"" + id + "\",\"compiler\":\"javac\",\"refused\":[" + reasons + "]}";
    }

    static String doc(String... methods) {
        return "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + String.join(",", methods) + "]}";
    }

    /** p.A#f(II)I with params a, b. */
    static String f(String locals, String body) {
        return lifted("p.A#f(II)I", param("a", "I") + "," + param("b", "I"), "I", locals, body, null);
    }

    static String fOut(String locals, String body, String outlines) {
        return lifted("p.A#f(II)I", param("a", "I") + "," + param("b", "I"), "I", locals, body, outlines);
    }

    /** p.A#g([II)I with params a:[I, i:I. */
    static String g(String locals, String body) {
        return lifted("p.A#g([II)I", param("a", "[I") + "," + param("i", "I"), "I", locals, body, null);
    }

    static final String A = load("a");
    static final String B = load("b");
    static final String I = load("i");
    static final String ZERO = cst("I", "0");
    static final String ONE = cst("I", "1");
    static final String RET_A = ret(A);
    static final String RET_0 = ret(ZERO);

    static String nested(int n, String open, String close, String inner) {
        return open.repeat(n) + inner + close.repeat(n);
    }

    static {
        bytes();
        grammar();
        ids();
        rules();
        depth();
        findings();
        round2();
        m6();
    }

    // ---- V-SYN-1: the bytes (section 9's text rule, section 10) ----

    static void bytes() {
        String ok = doc(f("", RET_A));
        valid("a compact one-line document", ok);
        valid("white space of RFC 8259 around and inside: space, tab, CR, LF", " \t\r\n{ \"schema\" :\t\"achates-ir/0.1\" ,\r\n\"methods\" : [ " + f("", RET_A) + " ] }\r\n\t ");
        valid("members in another order and the body statement's members reversed", "{\"methods\":[{\"body\":[{\"value\":" + A + ",\"k\":\"return\"}],\"locals\":[],\"ret\":{\"unsigned\":false,\"nullable\":false,\"type\":\"I\"},\"params\":[" + param("a", "I") + "," + param("b", "I") + "],\"compiler\":\"javac\",\"id\":\"p.A#f(II)I\"}],\"schema\":\"achates-ir/0.1\"}");
        byte[] bom = new byte[ok.length() + 3];
        bom[0] = (byte) 0xEF;
        bom[1] = (byte) 0xBB;
        bom[2] = (byte) 0xBF;
        System.arraycopy(utf8(ok), 0, bom, 3, ok.length());
        bytesRule("a byte-order mark before the text", "V-SYN-1", bom);
        bytesRule("UTF-16LE text", "V-SYN-1", ok.getBytes(StandardCharsets.UTF_16LE));
        bytesRule("UTF-16BE text with its mark", "V-SYN-1", ok.getBytes(StandardCharsets.UTF_16));
        bytesRule("an empty text", "V-SYN-1", new byte[0]);
        bytesRule("white space only", "V-SYN-1", utf8(" \n\t"));
        bytesRule("a NUL byte after the document", "V-SYN-1", cat(utf8(ok), new byte[] {0}));
        bytesRule("a second document after the first", "V-SYN-1", utf8(ok + " " + ok));
        bytesRule("a form feed between tokens is not JSON white space", "V-SYN-1", utf8("{\f\"schema\":\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "]}"));
        bytesRule("a no-break space between tokens", "V-SYN-1", utf8("{\u00a0\"schema\":\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "]}"));
        bytesRule("U+FEFF between tokens (not at the start)", "V-SYN-1", utf8("{\ufeff\"schema\":\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "]}"));
        // UTF-8 that is not RFC 3629, inside a detail string of a refused method
        String pre = "{\"schema\":\"achates-ir/0.1\",\"methods\":[{\"id\":\"p.A#f()V\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"UNSUPPORTED_TYPE\",\"detail\":\"L";
        String post = ";\"}]}]}";
        bytesRule("an overlong two-byte NUL (C0 80)", "V-SYN-1", cat(utf8(pre), new byte[] {(byte) 0xC0, (byte) 0x80}, utf8(post)));
        bytesRule("an overlong three-byte form of U+002F (E0 80 AF)", "V-SYN-1", cat(utf8(pre), new byte[] {(byte) 0xE0, (byte) 0x80, (byte) 0xAF}, utf8(post)));
        bytesRule("a UTF-8 encoded surrogate pair (CESU-8, ED A0 B5 ED B0 80)", "V-SYN-1", cat(utf8(pre), new byte[] {(byte) 0xED, (byte) 0xA0, (byte) 0xB5, (byte) 0xED, (byte) 0xB0, (byte) 0x80}, utf8(post)));
        bytesRule("a UTF-8 encoded lone surrogate (ED A0 80)", "V-SYN-1", cat(utf8(pre), new byte[] {(byte) 0xED, (byte) 0xA0, (byte) 0x80}, utf8(post)));
        bytesRule("a code point above U+10FFFF (F4 90 80 80)", "V-SYN-1", cat(utf8(pre), new byte[] {(byte) 0xF4, (byte) 0x90, (byte) 0x80, (byte) 0x80}, utf8(post)));
        bytesRule("a five-byte sequence (F8 88 80 80 80)", "V-SYN-1", cat(utf8(pre), new byte[] {(byte) 0xF8, (byte) 0x88, (byte) 0x80, (byte) 0x80, (byte) 0x80}, utf8(post)));
        bytesRule("a truncated sequence (E2 82 then the quote)", "V-SYN-1", cat(utf8(pre), new byte[] {(byte) 0xE2, (byte) 0x82}, utf8(post)));
        bytesRule("a continuation byte alone (80)", "V-SYN-1", cat(utf8(pre), new byte[] {(byte) 0x80}, utf8(post)));
        bytesRule("a lead byte C1 (overlong lead)", "V-SYN-1", cat(utf8(pre), new byte[] {(byte) 0xC1, (byte) 0xBF}, utf8(post)));
        valid("a four-byte character and a three-byte one in a detail", pre + "\uD835\uDC65\uFF21" + post);
        valid("U+FFFE and U+FFFF (noncharacters, but scalar values) in a detail", pre + "\uFFFE\uFFFF" + post);
        valid("U+00A0 and U+2028 in a detail (not control characters)", pre + "\u00A0\u2028" + post);
        bytesRule("a raw tab inside a string", "V-SYN-1", utf8(pre + "\t" + post));
        bytesRule("a raw U+001F inside a string", "V-SYN-1", utf8(pre + "\u001f" + post));
        bytesRule("a raw NUL inside a string", "V-SYN-1", utf8(pre + "\u0000" + post));
        rule("a raw U+007F inside a string is JSON, and a control character in a detail", "V-RSN-1", pre + "\u007f" + post);
        bytesRule("an escaped lone low surrogate \\udc00", "V-SYN-1", utf8(pre + "\\udc00" + post));
        bytesRule("an escaped lone high surrogate \\ud835 followed by a letter", "V-SYN-1", utf8(pre + "\\ud835x" + post));
        bytesRule("an escaped high surrogate followed by an escaped non-surrogate", "V-SYN-1", utf8(pre + "\\ud835\\u0041" + post));
        bytesRule("two escaped high surrogates", "V-SYN-1", utf8(pre + "\\ud835\\ud835" + post));
        valid("an escaped surrogate pair \\ud835\\udc65", pre + "\\ud835\\udc65" + post);
        valid("the escape \\/ and upper-case hex in \\u escapes", pre + "a\\/b\\u00C9" + post);
        bytesRule("the escape \\x", "V-SYN-1", utf8(pre + "\\x" + post));
        bytesRule("the escape \\U0041 (upper-case U)", "V-SYN-1", utf8(pre + "\\U0041" + post));
        bytesRule("a \\u escape with three hex digits", "V-SYN-1", utf8(pre + "\\u041" + post));
        bytesRule("a \\u escape with a non-ASCII digit", "V-SYN-1", utf8(pre + "\\u004\uFF11" + post));
        bytesRule("a single-quoted string", "V-SYN-1", utf8("{'schema':\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "]}"));
        bytesRule("a comment", "V-SYN-1", utf8("{/*x*/\"schema\":\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "]}"));
        bytesRule("a trailing comma in an array", "V-SYN-1", utf8("{\"schema\":\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + ",]}"));
        bytesRule("a trailing comma in an object", "V-SYN-1", utf8("{\"schema\":\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "],}"));
        bytesRule("a missing value [1,,2]", "V-SYN-1", utf8(doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":1,,\"line\":2}"))));
        bytesRule("an unquoted member name", "V-SYN-1", utf8("{schema:\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "]}"));
        bytesRule("the member schema twice (equal spelling)", "V-SYN-1", utf8("{\"schema\":\"achates-ir/0.1\",\"schema\":\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "]}"));
        bytesRule("the member schema twice, the first of another schema (no last-wins)", "V-SYN-1", utf8("{\"schema\":\"achates-ir/0.2\",\"schema\":\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "]}"));
        bytesRule("a member twice through an escape (\"id\" and \"i\\u0064\")", "V-SYN-1", utf8(doc("{\"id\":\"p.A#f(II)I\",\"i\\u0064\":\"p.A#f(II)I\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"MONITOR\"}]}")));
        bytesRule("a member twice deep inside an expression", "V-SYN-1", utf8(doc(f("", ret("{\"k\":\"load\",\"k\":\"load\",\"place\":" + local("a") + "}")))));
        bytesRule("the literal True", "V-SYN-1", utf8(doc("{\"id\":\"p.A#f(II)I\",\"compiler\":\"javac\",\"params\":[{\"name\":\"a\",\"type\":\"I\",\"nullable\":False,\"unsigned\":false}," + param("b", "I") + "],\"ret\":{\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\"locals\":[],\"body\":[" + RET_A + "]}")));
        bytesRule("the literal NaN", "V-SYN-1", utf8(doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":NaN}"))));
        bytesRule("the literal Infinity", "V-SYN-1", utf8(doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":Infinity}"))));
        // numbers
        for (String n : new String[] {"4.0", "4e0", "4E+0", "04", "-0", "+4", "0x4", "4.", ".4", "-", "--4", "4-", "1_000", "٤"}) {
            bytesRule("the number " + n + " as an at", "V-SYN-1", utf8(doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":" + n + "}"))));
        }
        valid("the number 0 as an at", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":0}")));
        bytesRule("the number 0 as a line (1-65535)", "V-SYN-3", utf8(doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":0,\"line\":0}"))));
        bytesRule("an integer of 25 digits as an at is a JSON integer out of range (V-SYN-3, not V-SYN-1)", "V-SYN-3", utf8(doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":1000000000000000000000000}"))));
        refused("an integer of 2000 digits as an at (a JSON integer out of range; Jackson's number-length limit makes the product say V-SYN-1 where the text says V-SYN-3: a remark, not a finding, since no valid document has such a number)", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":1" + "0".repeat(1999) + "}")));
        bytesRule("a negative at", "V-SYN-3", utf8(doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":-1}"))));
        bytesRule("a JSON number as a const value", "V-SYN-2", utf8(doc(f("", ret("{\"k\":\"const\",\"type\":\"I\",\"value\":0}")))));
        bytesRule("a JSON number as a switch key", "V-SYN-2", utf8(doc(f("", sw(A, "{\"keys\":[1],\"body\":[" + RET_0 + "]}", RET_A)))));
        bytesRule("a JSON string as a label id", "V-SYN-2", utf8(doc(f("", "{\"k\":\"block\",\"id\":\"0\",\"body\":[]}," + RET_A))));
        bytesRule("JSON null as a line", "V-SYN-2", utf8(doc(f("", "{\"k\":\"return\",\"value\":" + A + ",\"line\":null}"))));
        bytesRule("JSON null as the else array", "V-SYN-2", utf8(doc(f("", "{\"k\":\"if\",\"cond\":" + cmp("icmpeq", A, B) + ",\"then\":[" + RET_A + "],\"else\":null}," + RET_0))));
    }

    static byte[] cat(byte[]... parts) {
        int n = 0;
        for (byte[] p : parts) {
            n += p.length;
        }
        byte[] out = new byte[n];
        int at = 0;
        for (byte[] p : parts) {
            System.arraycopy(p, 0, out, at, p.length);
            at += p.length;
        }
        return out;
    }

    // ---- the document, the nesting bound (V-SYN-4 (b)), the root ----

    static void grammar() {
        only("a root array", "V-SYN-2", "[]");
        only("a root string", "V-SYN-2", "\"achates-ir/0.1\"");
        only("a root number", "V-SYN-2", "1");
        only("a root null", "V-SYN-2", "null");
        only("a root true", "V-SYN-2", "true");
        rule("an empty object", "V-SYN-2", "{}");
        only("256 nested arrays are read and judged by the other rules", "V-SYN-2", nested(256, "[", "]", ""));
        only("257 nested arrays: V-SYN-4 alone", "V-SYN-4", nested(257, "[", "]", ""));
        only("257 nested objects: V-SYN-4 alone", "V-SYN-4", nested(256, "{\"a\":", "}", "{}"));
        only("257 levels mixed, with a syntax error after the 257th opening", "V-SYN-4", nested(128, "[{\"a\":", "}]", "[ this is not json"));
        only("a document whose methods array holds a 256-deep nest (the document is level 1, methods level 2, then 254 arrays)", "V-SYN-2", "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + nested(254, "[", "]", "") + "]}");
        only("a document whose methods array holds a 257-deep nest", "V-SYN-4", "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + nested(255, "[", "]", "") + "]}");
        only("the schema of a later version stops at V-DOC-1", "V-DOC-1", "{\"schema\":\"achates-ir/0.2\",\"methods\":[{\"nonsense\":1}]}");
        only("the schema with a trailing space", "V-DOC-1", "{\"schema\":\"achates-ir/0.1 \",\"methods\":[" + f("", RET_A) + "]}");
        only("the schema in another case", "V-DOC-1", "{\"schema\":\"Achates-IR/0.1\",\"methods\":[" + f("", RET_A) + "]}");
        only("an empty methods array", "V-DOC-2", doc());
        rule("the compiler Javac", "V-CMP-1", doc(lifted("p.A#f(II)I", param("a", "I") + "," + param("b", "I"), "I", "", RET_A, null).replace("\"javac\"", "\"Javac\"")));
        rule("a method with refused and body", "V-METH-1", doc("{\"id\":\"p.A#f(II)I\",\"compiler\":\"javac\",\"refused\":[{\"code\":\"MONITOR\"}],\"body\":[]}"));
        rule("a method with neither", "V-SYN-2", doc("{\"id\":\"p.A#f(II)I\",\"compiler\":\"javac\"}"));
        rule("an extra member of the document", "V-SYN-2", "{\"schema\":\"achates-ir/0.1\",\"methods\":[" + f("", RET_A) + "],\"x\":1}");
        rule("an empty member name on a method", "V-SYN-2", doc(f("", RET_A).replace("\"compiler\"", "\"\":1,\"compiler\"")));
        // the order of ids is the order of UTF-8 bytes: U+FF21 (EF BC A1) before U+1D465 (F0 9D 91 A5), although UTF-16 says the opposite
        String mA = lifted("p.A#\uFF21()I", "", "I", "", RET_0, null);
        String mX = lifted("p.A#\uD835\uDC65()I", "", "I", "", RET_0, null);
        valid("two ids ordered by UTF-8 bytes (U+FF21 before U+1D465)", doc(mA, mX));
        only("two ids ordered by UTF-16 units (U+1D465 before U+FF21) are out of order", "V-DOC-2", doc(mX, mA));
        valid("ids ordered by bytes: p.A#f(I)I before p.A#f(II)I before p.A#g()I", doc(lifted("p.A#f(I)I", param("a", "I"), "I", "", RET_A, null), f("", RET_A), lifted("p.A#g()I", "", "I", "", RET_0, null)));
        only("the same id twice", "V-DOC-2", doc(f("", RET_A), f("", RET_A)));
    }

    // ---- ids (2.2, V-ID-1), names (V-NAME-1), types (V-TYP-1) ----

    static void ids() {
        for (String id : new String[] {"p.Outer$Inner#f(II)I", "A#f(II)I", "p.A#\u00e9\u00e8(II)I", "p.A#a!b(II)I", "p.A#a\u0080b(II)I", "p.A#a~b(II)I", "p.A#a=b(II)I", "p.A#a'b(II)I", "p.A#a,b(II)I", "p.A#a{b}(II)I"}) {
            valid("the id " + id, doc(lifted(id, param("a", "I") + "," + param("b", "I"), "I", "", RET_A, null)));
        }
        for (String id : new String[] {"p.A#a b(II)I", "p.A#a\u007fb(II)I", "p.A#a\\u0000b(II)I", "p.A#a\\u0020b(II)I", "p.A#a\\u001fb(II)I", "p.A#a.b(II)I", "p.A#a;b(II)I", "p.A#a[b(II)I", "p.A#a/b(II)I", "p.A#a#b(II)I", "p.A#a(b(II)I", "p.A#a)b(II)I", "p.A#a<b(II)I", "p.A#a>b(II)I", "p.A#a\\\"b(II)I", "p.A#a\\\\b(II)I",
                "p.A#(II)I", "#f(II)I", "p..A#f(II)I", "p.A.#f(II)I", ".A#f(II)I", "p/A#f(II)I", "p.A#f", "p.A#f(II)", "p.A#f(II)II", "p.A#f(IV)I", "p.A#f(II)[V", "p.A#f(L;)I", "p.A#f(Lp..A;)I", "p.A#f(Lp/A)I", "p.A#f(Lp/A;Q)I", "p.A#f(II)Lp/A", "p.A#f<x>(II)I", "p.A#<foo>(II)I", "p.A#f(II)I "}) {
            rule("the id " + id.replace("\\u00", "U+00").replace("\\\"", "\"").replace("\\\\", "\\"), "V-ID-1", doc(lifted(id, param("a", "I") + "," + param("b", "I"), "I", "", RET_A, null)));
        }
        valid("<init> and <clinit> as names, a class and a String[] in a descriptor of a refused method",
                doc(refusedM("p.A#<clinit>()V", "{\"code\":\"MONITOR\"}"), refusedM("p.A#<init>(Lp/B;[Ljava/lang/String;)V", "{\"code\":\"UNSUPPORTED_TYPE\",\"detail\":\"Lp/A;\"}")));
        valid("255 dimensions in a type and the descriptor", doc(lifted("p.A#f(" + "[".repeat(255) + "I)I", param("a", "[".repeat(255) + "I"), "I", "", RET_0, null)));
        rule("256 dimensions", "V-TYP-1", doc(lifted("p.A#f(" + "[".repeat(256) + "I)I", param("a", "[".repeat(256) + "I"), "I", "", RET_0, null)));
        rule("256 dimensions in the id", "V-ID-1", doc(lifted("p.A#f(" + "[".repeat(256) + "I)I", param("a", "[".repeat(256) + "I"), "I", "", RET_0, null)));
        rule("a local of type Z", "V-TYP-1", doc(f(local("z", "Z"), assign("z", ONE) + "," + RET_A)));
        rule("a local of type V", "V-TYP-1", doc(f(local("z", "V"), RET_A)));
        rule("a parameter of type V", "V-TYP-1", doc(lifted("p.A#f(V)I", param("a", "V"), "I", "", RET_0, null)));
        rule("a return of type [V", "V-TYP-1", doc(lifted("p.A#f()[V", "", "[V", "", RET_0, null)));
        rule("a parameter of a class type", "V-TYP-1", doc(lifted("p.A#f(Lp/A;)I", param("a", "Lp/A;"), "I", "", RET_0, null)));
        rule("a parameter of type F", "V-TYP-1", doc(lifted("p.A#f(F)I", param("a", "F"), "I", "", RET_0, null)));
        rule("the type [ alone", "V-TYP-1", doc(f(local("z", "["), RET_A)));
        rule("the type [[ alone", "V-TYP-1", doc(f(local("z", "[["), RET_A)));
        rule("the type [I  with a trailing space", "V-TYP-1", doc(f(local("z", "[I "), RET_A)));
        rule("a param type that disagrees with the descriptor (J for I)", "V-SIG-1", doc(lifted("p.A#f(II)I", param("a", "J") + "," + param("b", "I"), "I", "", RET_0, null)));
        rule("a return type that disagrees with the descriptor ([I for I)", "V-SIG-1", doc(lifted("p.A#f(II)I", param("a", "I") + "," + param("b", "I"), "[I", "", ret(cst("[I", "null")), null)));
        rule("one parameter too few", "V-SIG-1", doc(lifted("p.A#f(II)I", param("a", "I"), "I", "", RET_A, null)));
        rule("one parameter too many", "V-SIG-1", doc(lifted("p.A#f(I)I", param("a", "I") + "," + param("b", "I"), "I", "", RET_A, null)));
        valid("a name of one underscore and names with digits", doc(lifted("p.A#f(II)I", param("_", "I") + "," + param("b9", "I"), "I", local("_1", "I"), assign("_1", load("_")) + "," + ret(load("_1")), null)));
        for (String n : new String[] {"1a", "a-b", "a b", "\u00e9", "a\u0300", "", "a.b", "a$b", "\uFF41"}) {
            rule("the name " + (n.isEmpty() ? "(empty)" : n), "V-NAME-1", doc(lifted("p.A#f(II)I", param(n, "I") + "," + param("b", "I"), "I", "", RET_0, null)));
        }
        rule("a local named as a parameter", "V-NAME-1", doc(f(local("a", "I"), assign("a", B) + "," + RET_A)));
        rule("two locals of one name", "V-NAME-1", doc(f(local("t", "I") + "," + local("t", "J"), assign("t", A) + "," + RET_A)));
        rule("a flag true", "V-FLAG-1", doc(lifted("p.A#f(II)I", param("a", "I") + "," + param("b", "I").replace("\"unsigned\":false", "\"unsigned\":true"), "I", "", RET_A, null)));
    }

    // ---- the rules of 10, 10a, 10b that depend on the path or the text ----

    static void rules() {
        String div = bin("idiv", A, B);
        // V-DIV-1
        valid("a check and its division in one array", doc(f("", chkDiv(B) + "," + ret(div))));
        valid("a check, a store between (no local written), the division", doc(lifted("p.A#h([III)I", param("x", "[I") + "," + param("a", "I") + "," + param("b", "I"), "I", "",
                chkDiv(B) + "," + chkNN("x") + "," + chkIdx("x", ZERO) + "," + store("x", ZERO, A) + "," + ret(div), null)));
        valid("a check, an assignment of an unrelated local between, the division", doc(f(local("c", "I"), chkDiv(B) + "," + assign("c", A) + "," + ret(div))));
        valid("a check whose divisor has its members in another order (the same JSON tree)", doc(f("", "{\"k\":\"check.divisor\",\"divisor\":{\"place\":{\"name\":\"b\",\"k\":\"local\"},\"k\":\"load\"}}," + ret(div))));
        rule("a check in the then arm does not guard the division after the if", "V-DIV-1", doc(f("", iff(cmp("icmpeq", A, B), chkDiv(B), chkDiv(B)) + "," + ret(div))));
        rule("a check before the if does not guard a division inside the arm", "V-DIV-1", doc(f("", chkDiv(B) + "," + iff(cmp("icmpeq", A, B), ret(div), RET_A))));
        rule("a check, an assignment of the divisor local between, the division", "V-DIV-1", doc(f("", chkDiv(B) + "," + assign("b", A) + "," + ret(div))));
        rule("a check, an assignment of the divisor inside an if between, the division", "V-DIV-1", doc(f("", chkDiv(B) + "," + iff(cmp("icmpeq", A, B), assign("b", A), "") + "," + ret(div))));
        rule("a check, an outlined statement whose outline assigns the divisor between, the division", "V-DIV-1", doc(fOut("", chkDiv(B) + "," + outlined(0) + "," + ret(div), outline(0, assign("b", A)))));
        rule("a check before the outlined statement does not guard a division in the outline", "V-DIV-1", doc(fOut("", chkDiv(B) + "," + outlined(0), outline(0, ret(div)))));
        rule("a check of a + b does not guard a division by b + a", "V-DIV-1", doc(f("", chkDiv(bin("iadd", A, B)) + "," + ret(bin("idiv", A, bin("iadd", B, A))))));
        rule("a division inside the divisor of a check needs its own check", "V-DIV-1", doc(f("", chkDiv(div) + "," + ret(bin("idiv", ONE, div)))));
        valid("a division inside the divisor of a check, checked before", doc(f("", chkDiv(B) + "," + chkDiv(div) + "," + ret(bin("idiv", ONE, div)))));
        rule("a division in the index of a store, unchecked", "V-DIV-1", doc(g("", chkNN("a") + "," + chkIdx("a", bin("idiv", I, I)) + "," + store("a", bin("idiv", I, I), ZERO) + "," + RET_0)));
        rule("a division in a call argument, unchecked", "V-DIV-1", doc(f("", call("p.A#f(II)I", div, B) + "," + RET_A)));
        rule("a division in a switch selector, unchecked", "V-DIV-1", doc(f("", sw(div, "", RET_A))));
        rule("a division in a condition, checked only inside the then arm", "V-DIV-1", doc(f("", iff(cmp("icmpeq", div, B), chkDiv(B) + "," + RET_A, RET_0))));
        rule("a long division checked at int width is not the same tree", "V-DIV-1", doc(lifted("p.A#l(JJ)J", param("a", "J") + "," + param("b", "J"), "J", "", chkDiv(conv("l2i", B)) + "," + ret(bin("ldiv", A, B)), null)));
        // V-NN-1, V-IDX-1, V-NEW-1
        String idx = I;
        valid("a store with its two checks", doc(g("", chkNN("a") + "," + chkIdx("a", idx) + "," + store("a", idx, ZERO) + "," + RET_0)));
        rule("a store whose index check is of i + 1 while the store's index is 1 + i", "V-IDX-1", doc(g("", chkNN("a") + "," + chkIdx("a", bin("iadd", I, ONE)) + "," + store("a", bin("iadd", ONE, I), ZERO) + "," + RET_0)));
        rule("the array local reassigned between the checks and the store (null check stale)", "V-NN-1", doc(lifted("p.A#g([I[II)I", param("a", "[I") + "," + param("b", "[I") + "," + param("i", "I"), "I", "", chkNN("a") + "," + chkIdx("a", idx) + "," + assign("a", B) + "," + store("a", idx, ZERO) + "," + RET_0, null)));
        rule("the array local reassigned between the checks and the store (index check stale)", "V-IDX-1", doc(lifted("p.A#g([I[II)I", param("a", "[I") + "," + param("b", "[I") + "," + param("i", "I"), "I", "", chkNN("a") + "," + chkIdx("a", idx) + "," + assign("a", B) + "," + store("a", idx, ZERO) + "," + RET_0, null)));
        rule("the index local reassigned between the index check and the store", "V-IDX-1", doc(g("", chkNN("a") + "," + chkIdx("a", idx) + "," + assign("i", ZERO) + "," + store("a", idx, ZERO) + "," + RET_0)));
        valid("the index local reassigned between the null check and the index check", doc(g("", chkNN("a") + "," + assign("i", ZERO) + "," + chkIdx("a", idx) + "," + store("a", idx, ZERO) + "," + RET_0)));
        rule("alen without a null check", "V-NN-1", doc(g("", ret(alen("a")))));
        rule("alen whose null check is stale (the array reassigned to null)", "V-NN-1", doc(g("", chkNN("a") + "," + assign("a", cst("[I", "null")) + "," + ret(alen("a")))));
        valid("alen in a condition, checked before the if", doc(g("", chkNN("a") + "," + iff(cmp("icmplt", I, alen("a")), RET_0, ret(ONE)))));
        rule("alen in a condition, checked inside the then arm only", "V-NN-1", doc(g("", iff(cmp("icmplt", I, alen("a")), chkNN("a") + "," + RET_0, ret(ONE)))));
        rule("check.index without a null check", "V-NN-1", doc(g("", chkIdx("a", idx) + "," + RET_0)));
        rule("a heap read as a return value is V-HEAP-1 alone", "V-HEAP-1", doc(g("", chkNN("a") + "," + chkIdx("a", idx) + "," + ret(loadElem("a", idx)))));
        rule("a heap read inside a unop is V-HEAP-1", "V-HEAP-1", doc(g(local("t", "I"), chkNN("a") + "," + chkIdx("a", idx) + "," + assign("t", un("ineg", loadElem("a", idx))) + "," + ret(load("t")))));
        rule("a heap read as a store value", "V-HEAP-1", doc(g("", chkNN("a") + "," + chkIdx("a", idx) + "," + store("a", idx, loadElem("a", idx)) + "," + RET_0)));
        rule("a newarray as a call argument", "V-HEAP-1", doc(f("", chkNew(A) + "," + call("p.A#f(II)I", "{\"k\":\"newarray\",\"type\":\"[I\",\"length\":" + A + "}", B) + "," + RET_A)));
        rule("a newarray as the value of a return", "V-HEAP-1", doc(lifted("p.A#n(I)[I", param("n", "I"), "[I", "", chkNew(load("n")) + "," + ret("{\"k\":\"newarray\",\"type\":\"[I\",\"length\":" + load("n") + "}"), null)));
        valid("a heap read as the whole value of an assign", doc(g(local("t", "I"), chkNN("a") + "," + chkIdx("a", idx) + "," + assign("t", loadElem("a", idx)) + "," + ret(load("t")))));
        rule("a newarray of two dimensions", "V-NEW-1", doc(g(local("m", "[[I"), chkNew(I) + "," + assign("m", "{\"k\":\"newarray\",\"type\":\"[[I\",\"length\":" + I + "}") + "," + RET_0)));
        rule("a multianewarray of one dimension with two counts", "V-NEW-1", doc(g(local("m", "[I"), chkNew(I) + "," + chkNew(ONE) + "," + assign("m", "{\"k\":\"multianewarray\",\"type\":\"[I\",\"lengths\":[" + I + "," + ONE + "]}") + "," + RET_0)));
        rule("a multianewarray with one count", "V-NEW-1", doc(g(local("m", "[I"), chkNew(I) + "," + assign("m", "{\"k\":\"multianewarray\",\"type\":\"[I\",\"lengths\":[" + I + "]}") + "," + RET_0)));
        rule("a multianewarray whose second count is unchecked", "V-NEW-1", doc(g(local("m", "[[I"), chkNew(I) + "," + assign("m", "{\"k\":\"multianewarray\",\"type\":\"[[I\",\"lengths\":[" + I + "," + ONE + "]}") + "," + RET_0)));
        valid("a multianewarray with both counts checked, in either order", doc(g(local("m", "[[I"), chkNew(ONE) + "," + chkNew(I) + "," + assign("m", "{\"k\":\"multianewarray\",\"type\":\"[[I\",\"lengths\":[" + I + "," + ONE + "]}") + "," + RET_0)));
        rule("a newarray whose count local changed after its check", "V-NEW-1", doc(g(local("m", "[I"), chkNew(I) + "," + assign("i", ZERO) + "," + assign("m", "{\"k\":\"newarray\",\"type\":\"[I\",\"length\":" + I + "}") + "," + RET_0)));
        // V-STORE-1, V-ELEM-1, V-NULL-1, V-COND-1
        valid("a null of type [I stored into a row of a [[I", doc(lifted("p.A#r([[II)I", param("m", "[[I") + "," + param("i", "I"), "I", "", chkNN("m") + "," + chkIdx("m", I) + "," + store("m", I, cst("[I", "null")) + "," + RET_0, null)));
        rule("a null of type [J stored into a row of a [[I", "V-STORE-1", doc(lifted("p.A#r([[II)I", param("m", "[[I") + "," + param("i", "I"), "I", "", chkNN("m") + "," + chkIdx("m", I) + "," + store("m", I, cst("[J", "null")) + "," + RET_0, null)));
        rule("a long stored into an int array", "V-STORE-1", doc(g("", chkNN("a") + "," + chkIdx("a", idx) + "," + store("a", idx, cst("J", "0")) + "," + RET_0)));
        rule("a store into a local place", "V-STORE-1", doc(g("", "{\"k\":\"store\",\"place\":" + local("i") + ",\"value\":" + ZERO + "}," + RET_0)));
        rule("a nested elem", "V-ELEM-1", doc(lifted("p.A#r([[II)I", param("m", "[[I") + "," + param("i", "I"), "I", local("t", "I"), chkNN("m") + "," + chkIdx("m", I) + "," + assign("t", "{\"k\":\"load\",\"place\":{\"k\":\"elem\",\"array\":" + elem("m", I) + ",\"index\":" + I + "}}") + "," + ret(load("t")), null)));
        rule("an index of type J", "V-ELEM-1", doc(g("", chkNN("a") + "," + chkIdx("a", conv("i2l", I)) + "," + RET_0)));
        rule("check.nonnull of an int local", "V-ELEM-1", doc(g("", chkNN("i") + "," + RET_0)));
        rule("check.nonnull of an undeclared local", "V-USE-1", doc(g("", chkNN("zz") + "," + RET_0)));
        rule("nullcmp with the op ifnull", "V-NULL-1", doc(g("", iff(nullcmp("ifnull", A), RET_0, ret(ONE)))));
        rule("nullcmp of an int", "V-NULL-1", doc(g("", iff(nullcmp("isnull", I), RET_0, ret(ONE)))));
        valid("nullcmp of a const null", doc(g("", iff(nullcmp("notnull", cst("[I", "null")), RET_0, ret(ONE)))));
        rule("cmp of two arrays", "V-COND-1", doc(g("", iff(cmp("icmpeq", A, cst("[I", "null")), RET_0, ret(ONE)))));
        rule("cmp of two longs", "V-COND-1", doc(f("", iff(cmp("icmpeq", conv("i2l", A), conv("i2l", B)), RET_0, RET_A))));
        rule("lcmp of two ints", "V-TYPE-2", doc(f("", ret(bin("lcmp", A, B)))));
        rule("a switch on a long", "V-TYPE-2", doc(f("", sw(conv("i2l", A), "", RET_A))));
        rule("a cmp where an expression stands", "V-KIND-1", doc(f("", ret(cmp("icmpeq", A, B)))));
        rule("a call where an expression stands", "V-KIND-1", doc(f("", ret(bin("iadd", call("p.A#f(II)I", A, B), A)))));
        // M4 (10c): field, new and throw are kinds now; a field place without its class member is V-SYN-2, a new outside an assign V-HEAP-1
        rule("the place field is a kind since M4: one without its class member", "V-SYN-2", doc(f("", ret("{\"k\":\"load\",\"place\":{\"k\":\"field\",\"base\":" + local("a") + ",\"name\":\"x\"}}"))));
        // M5 (2.7, 3.1, 9a; 10c's unknown-place patch is global since M5-T1b): static is a kind since M5, so the document of the probe that pinned it as
        // reserved is now V-SYN-2 (no type member); an unknown place kind keeps V-KIND-1
        rule("the place static is a kind since M5: one without its type member", "V-SYN-2", doc(f("", ret("{\"k\":\"load\",\"place\":{\"k\":\"static\",\"class\":\"p.A\",\"name\":\"x\"}}"))));
        rule("an unknown place kind (global) where static stood", "V-KIND-1", doc(f("", ret("{\"k\":\"load\",\"place\":{\"k\":\"global\",\"class\":\"p.A\",\"name\":\"x\"}}"))));
        rule("the expression new is a kind since M4: one as the value of a return", "V-HEAP-1", doc(f("", ret("{\"k\":\"new\",\"class\":\"p.A\"}"))));
        rule("the statement throw is a kind since M4: one with a value member and no class", "V-SYN-2", doc(f("", "{\"k\":\"throw\",\"value\":" + A + "}")));
        rule("an unknown statement kind", "V-KIND-1", doc(f("", "{\"k\":\"nop\"}," + RET_A)));
        rule("a kind in another case", "V-KIND-1", doc(f("", "{\"k\":\"Return\",\"value\":" + A + "}")));
        // V-ASG-1, V-CONST-1, V-RET-1, V-BOOL-1
        valid("a null of the parameter's type assigned to an array parameter", doc(g("", assign("a", cst("[I", "null")) + "," + RET_0)));
        rule("a null of another array type assigned to an array parameter", "V-ASG-1", doc(g("", assign("a", cst("[J", "null")) + "," + RET_0)));
        rule("a [[I assigned to a [I local", "V-ASG-1", doc(g(local("t", "[I"), assign("t", cst("[[I", "null")) + "," + RET_0)));
        rule("a heap read of a [[I assigned to an [[I local (the read is a row, [I)", "V-ASG-1", doc(lifted("p.A#r([[II)I", param("m", "[[I") + "," + param("i", "I"), "I", local("t", "[[I"), chkNN("m") + "," + chkIdx("m", I) + "," + assign("t", loadElem("m", I)) + "," + RET_0, null)));
        rule("a const of type Z", "V-CONST-1", doc(f("", ret(cst("Z", "1")))));
        rule("a const of type [F with value null", "V-CONST-1", doc(f(local("t", "[I"), assign("t", cst("[F", "null")) + "," + RET_A)));
        rule("a const null of type I", "V-CONST-1", doc(f("", ret(cst("I", "null")))));
        rule("a const of an array type with value 0", "V-CONST-1", doc(f(local("t", "[I"), assign("t", cst("[I", "0")) + "," + RET_A)));
        rule("a const of an array type with value NULL", "V-CONST-1", doc(f(local("t", "[I"), assign("t", cst("[I", "NULL")) + "," + RET_A)));
        for (String[] c : new String[][] {{"I", "2147483647"}, {"I", "-2147483648"}, {"J", "9223372036854775807"}, {"J", "-9223372036854775808"}, {"I", "0"}, {"J", "0"}}) {
            valid("the const " + c[0] + " " + c[1], doc(f("", c[0].equals("I") ? ret(cst("I", c[1])) : ret(conv("l2i", cst("J", c[1]))))));
        }
        for (String[] c : new String[][] {{"I", "2147483648"}, {"I", "-2147483649"}, {"J", "9223372036854775808"}, {"J", "-9223372036854775809"}, {"I", "00"}, {"I", "-0"}, {"I", "+1"}, {"I", "1 "}, {"I", " 1"}, {"I", "0x1"}, {"I", "1e3"}, {"I", "1.0"}, {"I", ""}, {"I", "\uFF11"}, {"I", "1\\n"}}) {
            rule("the const " + c[0] + " " + c[1].replace("\\n", "\\\\n"), "V-CONST-1", doc(f("", c[0].equals("I") ? ret(cst("I", c[1])) : ret(conv("l2i", cst("J", c[1]))))));
        }
        rule("a return without a value in an int method", "V-RET-1", doc(f("", RET_VOID)));
        rule("a return with a value in a void method", "V-RET-1", doc(lifted("p.A#v(I)V", param("a", "I"), "V", "", RET_A, null)));
        valid("a return without a value in a void method", doc(lifted("p.A#v(I)V", param("a", "I"), "V", "", RET_VOID, null)));
        rule("a return of a [J in a [I method", "V-RET-1", doc(lifted("p.A#n()[I", "", "[I", "", ret(cst("[J", "null")), null)));
        valid("a return of a [I in a [I method", doc(lifted("p.A#n()[I", "", "[I", "", ret(cst("[I", "null")), null)));
        String zCopy = assign("t", conv("ofBool", load("p")));
        valid("a boolean parameter copied and returned", doc(lifted("p.A#z(Z)Z", param("p", "Z"), "Z", local("t", "I"), zCopy + "," + ret(conv("toBool", load("t"))), null)));
        rule("a boolean method returning without toBool", "V-RET-1", doc(lifted("p.A#z(Z)Z", param("p", "Z"), "Z", local("t", "I"), zCopy + "," + ret(load("t")), null)));
        rule("a boolean method returning toByte", "V-RET-1", doc(lifted("p.A#z(Z)Z", param("p", "Z"), "Z", local("t", "I"), zCopy + "," + ret(conv("toByte", load("t"))), null)));
        rule("toBool nested under ineg in the return", "V-BOOL-1", doc(lifted("p.A#z(Z)Z", param("p", "Z"), "Z", local("t", "I"), zCopy + "," + ret(un("ineg", conv("toBool", load("t")))), null)));
        rule("toBool in an int method", "V-BOOL-1", doc(f("", ret(conv("toBool", A)))));
        rule("a boolean parameter loaded after its copy", "V-BOOL-1", doc(lifted("p.A#z(Z)Z", param("p", "Z"), "Z", local("t", "I"), zCopy + "," + assign("t", conv("ofBool", load("p"))) + "," + ret(conv("toBool", load("t"))), null)));
        rule("a boolean parameter loaded as an int", "V-BOOL-1", doc(lifted("p.A#z(Z)I", param("p", "Z"), "I", local("t", "I"), zCopy + "," + ret(load("p")), null)));
        rule("a boolean parameter assigned", "V-ASG-1", doc(lifted("p.A#z(Z)I", param("p", "Z"), "I", local("t", "I"), zCopy + "," + assign("p", ONE) + "," + ret(load("t")), null)));
        rule("the copies of two narrow parameters in the wrong order", "V-BOOL-1", doc(lifted("p.A#z(ZB)I", param("p", "Z") + "," + param("q", "B"), "I", local("t", "I") + "," + local("u", "I"), assign("u", conv("ofByte", load("q"))) + "," + zCopy + "," + ret(load("t")), null)));
        rule("a copy with the conversion of another type (ofByte for a Z)", "V-BOOL-1", doc(lifted("p.A#z(Z)I", param("p", "Z"), "I", local("t", "I"), assign("t", conv("ofByte", load("p"))) + "," + ret(load("t")), null)));
        rule("a copy into a long local", "V-BOOL-1", doc(lifted("p.A#z(Z)I", param("p", "Z"), "I", local("t", "J"), assign("t", conv("i2l", conv("ofBool", load("p")))) + "," + RET_0, null)));
        rule("a body that starts with something else than the copy", "V-BOOL-1", doc(lifted("p.A#z(Z)I", param("p", "Z"), "I", local("t", "I"), RET_0 + "," + zCopy, null)));
        valid("a char parameter copied, i2c inside the body, toChar at the return", doc(lifted("p.A#c(C)C", param("p", "C"), "C", local("t", "I"), assign("t", conv("ofChar", load("p"))) + "," + ret(conv("toChar", conv("i2c", bin("iadd", load("t"), ONE)))), null)));
        rule("i2b applied to a long", "V-TYPE-1", doc(f("", ret(conv("i2b", conv("i2l", A))))));
        rule("ofBool applied to an int", "V-TYPE-1", doc(f("", ret(conv("ofBool", A)))));
        rule("an unop op that is a binop", "V-TYPE-1", doc(f("", ret(un("iadd", A)))));
        rule("a binop op that is a conv", "V-TYPE-1", doc(f("", ret(bin("i2l", A, B)))));
        rule("lshl with a long count", "V-TYPE-1", doc(lifted("p.A#l(JJ)J", param("a", "J") + "," + param("b", "J"), "J", "", ret(bin("lshl", A, B)), null)));
        valid("lshl with an int count", doc(lifted("p.A#l(JI)J", param("a", "J") + "," + param("b", "I"), "J", "", ret(bin("lshl", A, B)), null)));
        // V-USE-2, V-BODY-1, V-LBL-1, V-LBL-2, V-LOC-1, V-NEST-1, V-OUT-1
        valid("a local assigned in both arms is assigned after the if", doc(f(local("t", "I"), iff(cmp("icmpeq", A, B), assign("t", A), assign("t", B)) + "," + ret(load("t")))));
        rule("a local assigned in one arm is not assigned after the if", "V-USE-2", doc(f(local("t", "I"), iff(cmp("icmpeq", A, B), assign("t", A), "") + "," + ret(load("t")))));
        valid("a local assigned before every break of a loop is assigned after it", doc(f(local("t", "I"), loop(0, assign("t", A) + "," + iff(cmp("icmpeq", A, B), brk(0), "")) + "," + ret(load("t")))));
        rule("a local assigned after the break of a loop is not assigned after it", "V-USE-2", doc(f(local("t", "I"), loop(0, iff(cmp("icmpeq", A, B), brk(0), "") + "," + assign("t", A)) + "," + ret(load("t")))));
        valid("a local assigned before the break of a block and in the rest of the block", doc(f(local("t", "I"), block(0, iff(cmp("icmpeq", A, B), assign("t", A) + "," + brk(0), "") + "," + assign("t", B)) + "," + ret(load("t")))));
        rule("a local assigned only in the rest of a block that a break leaves", "V-USE-2", doc(f(local("t", "I"), block(0, iff(cmp("icmpeq", A, B), brk(0), "") + "," + assign("t", B)) + "," + ret(load("t")))));
        valid("a local assigned in a loop body is assigned at the loop's continue and on the next iteration's loads after the assignment", doc(f(local("t", "I"), loop(0, assign("t", A) + "," + iff(cmp("icmpeq", load("t"), B), brk(0), cont(0))) + "," + ret(load("t")))));
        rule("a loop's first statement loads a local assigned later in the body", "V-USE-2", doc(f(local("t", "I"), loop(0, iff(cmp("icmpeq", load("t"), B), brk(0), "") + "," + assign("t", A)) + "," + RET_A)));
        rule("the assignment does not count for its own value", "V-USE-2", doc(f(local("t", "I"), assign("t", load("t")) + "," + RET_A)));
        rule("a use in a check.nonnull of a local assigned on one path", "V-USE-2", doc(f(local("t", "[I"), iff(cmp("icmpeq", A, B), assign("t", cst("[I", "null")), "") + "," + chkNN("t") + "," + RET_A)));
        rule("a use as the array of a store, assigned on one path", "V-USE-2", doc(f(local("t", "[I"), iff(cmp("icmpeq", A, B), assign("t", cst("[I", "null")), "") + "," + store("t", ZERO, ZERO) + "," + RET_A)));
        valid("a switch whose every arm assigns", doc(f(local("t", "I"), sw(A, kase("\"1\"", assign("t", A)) + "," + kase("\"2\",\"3\"", assign("t", B)), assign("t", ZERO)) + "," + ret(load("t")))));
        rule("a switch whose default does not assign", "V-USE-2", doc(f(local("t", "I"), sw(A, kase("\"1\"", assign("t", A)), "") + "," + ret(load("t")))));
        rule("a loop without a break followed by a return", "V-BODY-1", doc(f("", loop(0, assign("a", B)) + "," + RET_A)));
        valid("a loop without a break ends the body", doc(f("", loop(0, assign("a", B)))));
        valid("an empty loop ends the body", doc(f("", loop(0, ""))));
        valid("a loop left by a break inside a nested block and if, then a return", doc(f("", loop(0, block(1, iff(cmp("icmpeq", A, B), brk(0), brk(1)))) + "," + RET_A)));
        rule("a loop whose only break names the inner block, then a return", "V-BODY-1", doc(f("", loop(0, block(1, iff(cmp("icmpeq", A, B), brk(1), brk(1)))) + "," + RET_A)));
        rule("a statement after a return inside an arm", "V-BODY-1", doc(f("", iff(cmp("icmpeq", A, B), RET_A + "," + assign("a", B), "") + "," + RET_A)));
        rule("a statement after a continue", "V-BODY-1", doc(f("", loop(0, cont(0) + "," + assign("a", B)))));
        rule("a body that can complete normally (an if with two returns and an empty arm after)", "V-BODY-1", doc(f("", iff(cmp("icmpeq", A, B), RET_A, ""))));
        valid("an if whose two arms return ends the body", doc(f("", iff(cmp("icmpeq", A, B), RET_A, ret(B)))));
        valid("a switch whose arms all return ends the body (no cases)", doc(f("", sw(A, "", RET_A))));
        rule("a switch with an arm that completes, then nothing", "V-BODY-1", doc(f("", sw(A, kase("\"1\"", assign("a", B)), RET_A))));
        valid("a block whose body returns and that a break leaves, then a return", doc(f("", block(0, iff(cmp("icmpeq", A, B), brk(0), "") + "," + RET_A) + "," + ret(B))));
        rule("a block whose body returns and that no break leaves, then a return", "V-BODY-1", doc(f("", block(0, RET_A) + "," + ret(B))));
        rule("a continue of a block", "V-LBL-2", doc(f("", block(0, cont(0)) + "," + RET_A)));
        rule("a break of a label not in scope (a sibling block)", "V-LBL-2", doc(f("", block(0, assign("a", B)) + "," + block(1, brk(0)) + "," + RET_A)));
        rule("a break of a label that is an outline's id, not a loop's", "V-LBL-2", doc(fOut("", loop(0, outlined(0)), outline(0, brk(7)))));
        valid("a break in an outline of the loop that encloses the outlined statement", doc(fOut("", loop(0, outlined(0)) + "," + RET_A, outline(0, iff(cmp("icmpeq", A, B), brk(0), cont(0))))));
        rule("a break in an outline of a loop that does not enclose the outlined statement", "V-LBL-2", doc(fOut("", loop(0, iff(cmp("icmpeq", A, B), brk(0), "")) + "," + outlined(0) + "," + RET_A, outline(0, brk(0)))));
        valid("labels numbered body (pre-order: then before else, cases before default) then outlines", doc(fOut("",
                iff(cmp("icmpeq", A, B), block(0, brk(0)) + "," + block(1, brk(1)), loop(2, brk(2))) + ","
                        + sw(A, kase("\"1\"", block(3, brk(3))) + "," + kase("\"2\"", loop(4, brk(4))), block(5, block(6, brk(5)))) + "," + outlined(0) + "," + RET_A,
                outline(0, block(7, brk(7)) + "," + outlined(1)) + "," + outline(1, loop(8, brk(8))))));
        rule("labels numbered else before then", "V-LBL-1", doc(f("", iff(cmp("icmpeq", A, B), block(1, brk(1)), block(0, brk(0))) + "," + RET_A)));
        rule("labels numbered default before the cases", "V-LBL-1", doc(f("", sw(A, kase("\"1\"", block(1, brk(1))), block(0, brk(0))) + "," + RET_A)));
        rule("labels numbered outlines before body", "V-LBL-1", doc(fOut("", block(1, brk(1)) + "," + outlined(0) + "," + RET_A, outline(0, block(0, brk(0))))));
        rule("a label used twice", "V-LBL-1", doc(f("", block(0, brk(0)) + "," + block(0, brk(0)) + "," + RET_A)));
        rule("a label of 65536", "V-SYN-3", doc(f("", block(65536, brk(65536)) + "," + RET_A)));
        valid("a local first assigned inside a then arm before a later top-level local", doc(f(local("t", "I") + "," + local("u", "I"), iff(cmp("icmpeq", A, B), assign("t", A), "") + "," + assign("u", B) + "," + ret(load("u")))));
        rule("locals declared in the other order", "V-LOC-1", doc(f(local("u", "I") + "," + local("t", "I"), iff(cmp("icmpeq", A, B), assign("t", A), "") + "," + assign("u", B) + "," + ret(load("u")))));
        rule("a local first assigned in an outline declared before one assigned in body", "V-LOC-1", doc(fOut(local("t", "I") + "," + local("u", "I"), assign("u", B) + "," + outlined(0) + "," + ret(load("u")), outline(0, assign("t", A)))));
        valid("a local first assigned in body declared before one assigned in the outline", doc(fOut(local("u", "I") + "," + local("t", "I"), assign("u", B) + "," + outlined(0) + "," + ret(load("u")), outline(0, assign("t", A)))));
        rule("a local never assigned", "V-LOC-1", doc(f(local("t", "I"), RET_A)));
        valid("32 levels of if in body", doc(f("", nested(31, "{\"k\":\"if\",\"cond\":" + cmp("icmpeq", A, B) + ",\"then\":[", "],\"else\":[]}", RET_A) + "," + RET_A)));
        rule("33 levels of if in body", "V-NEST-1", doc(f("", nested(32, "{\"k\":\"if\",\"cond\":" + cmp("icmpeq", A, B) + ",\"then\":[", "],\"else\":[]}", RET_A) + "," + RET_A)));
        valid("32 levels in an outline (the outlined statement at level 32 of body ends that nest)", doc(fOut("", nested(31, "{\"k\":\"if\",\"cond\":" + cmp("icmpeq", A, B) + ",\"then\":[", "],\"else\":[]}", outlined(0)) + "," + RET_A,
                outline(0, nested(31, "{\"k\":\"if\",\"cond\":" + cmp("icmpeq", A, B) + ",\"then\":[", "],\"else\":[]}", RET_A)))));
        rule("33 levels in an outline", "V-NEST-1", doc(fOut("", outlined(0) + "," + RET_A, outline(0, nested(32, "{\"k\":\"if\",\"cond\":" + cmp("icmpeq", A, B) + ",\"then\":[", "],\"else\":[]}", RET_A)))));
        rule("a switch case counts as a level: 32 cases deep then an if", "V-NEST-1", doc(f("", nested(32, "{\"k\":\"switch\",\"selector\":" + A + ",\"cases\":[{\"keys\":[\"1\"],\"body\":[", "]}],\"default\":[]}", RET_A) + "," + RET_A)));
        rule("an outline that no outlined statement runs", "V-OUT-1", doc(fOut("", RET_A, outline(0, RET_A))));
        rule("an outline run by two outlined statements", "V-OUT-1", doc(fOut("", iff(cmp("icmpeq", A, B), outlined(0), outlined(0)), outline(0, RET_A))));
        rule("an outline reached only from an unreached outline", "V-OUT-1", doc(fOut("", RET_A, outline(0, outlined(1)) + "," + outline(1, RET_A))));
        rule("outlines present and empty", "V-OUT-1", doc(fOut("", RET_A, "")));
        rule("an outline with an empty body", "V-OUT-1", doc(fOut("", outlined(0) + "," + RET_A, outline(0, ""))));
        rule("outline ids 1, 0", "V-OUT-1", doc(fOut("", outlined(0) + "," + outlined(1) + "," + RET_A, outline(1, assign("a", B)) + "," + outline(0, assign("b", A)))));
        rule("an outlined statement of an outline that does not exist", "V-OUT-1", doc(fOut("", outlined(1) + "," + RET_A, outline(0, assign("a", B)))));
        valid("an outline whose body cannot complete ends the body", doc(fOut("", outlined(0), outline(0, RET_A))));
        rule("an outline whose body cannot complete, then a statement", "V-BODY-1", doc(fOut("", outlined(0) + "," + RET_A, outline(0, RET_A))));
        // calls (V-CALL-1, V-CALL-2)
        valid("a recursive call and a call of a Z-returning method into an int local", doc(lifted("p.A#f(II)I", param("a", "I") + "," + param("b", "I"), "I", local("t", "I"), assign("t", call("p.A#f(II)I", A, B)) + "," + assign("t", call("p.A#z(I)Z", load("t"))) + "," + call("p.A#f(II)I", A, B) + "," + ret(load("t")), null),
                lifted("p.A#z(I)Z", param("a", "I"), "Z", "", ret(conv("toBool", A)), null)));
        rule("a call of a refused method", "V-CALL-2", doc(f("", call("p.A#g()I") + "," + RET_A), refusedM("p.A#g()I", "{\"code\":\"MONITOR\"}")));
        rule("a call of a method not in the document", "V-CALL-2", doc(f("", call("p.A#nothere(I)I", A) + "," + RET_A)));
        // M4 (V-CALL-1 amended): a callee of any IR type is a callee; these four were V-CALL-1 violations under M3
        valid("a call of a method with a Z parameter (M4: an I argument for a Z parameter)", doc(f("", call("p.A#z(Z)I", A) + "," + RET_A), lifted("p.A#z(Z)I", param("p", "Z"), "I", local("t", "I"), assign("t", conv("ofBool", load("p"))) + "," + ret(load("t")), null)));
        valid("a call of a method with an array parameter (M4)", doc(f("", call("p.A#g([II)I", cst("[I", "null"), A) + "," + RET_A), g("", RET_0)));
        valid("a call of a void method (M4)", doc(f("", call("p.A#v(I)V", A) + "," + RET_A), lifted("p.A#v(I)V", param("a", "I"), "V", "", RET_VOID, null)));
        valid("a call of a byte-returning method (M4)", doc(lifted("p.A#b(I)B", param("a", "I"), "B", "", ret(conv("toByte", A)), null), f("", call("p.A#b(I)B", A) + "," + RET_A)));
        rule("a call with one argument too few", "V-CALL-1", doc(f("", call("p.A#f(II)I", A) + "," + RET_A)));
        rule("a call with a long for an int", "V-CALL-1", doc(f("", call("p.A#f(II)I", conv("i2l", A), B) + "," + RET_A)));
        rule("a call of a Z-returning method assigned to a long local", "V-ASG-1", doc(lifted("p.A#f(II)I", param("a", "I") + "," + param("b", "I"), "I", local("t", "J"), assign("t", call("p.A#z(I)Z", A)) + "," + RET_A, null), lifted("p.A#z(I)Z", param("a", "I"), "Z", "", ret(conv("toBool", A)), null)));
        rule("a call node with a line as the value of an assign", "V-SYN-2", doc(f(local("t", "I"), assign("t", "{\"k\":\"call\",\"target\":\"p.A#f(II)I\",\"args\":[" + A + "," + B + "],\"line\":3}") + "," + RET_A)));
        valid("a call statement with a line", doc(f("", "{\"k\":\"call\",\"target\":\"p.A#f(II)I\",\"args\":[" + A + "," + B + "],\"line\":3}," + RET_A)));
        rule("a loop with a line", "V-SYN-2", doc(f("", "{\"k\":\"loop\",\"id\":0,\"body\":[],\"line\":3}")));
        rule("a break with a line", "V-SYN-2", doc(f("", block(0, "{\"k\":\"break\",\"target\":0,\"line\":3}") + "," + RET_A)));
        rule("an if without else", "V-SYN-2", doc(f("", "{\"k\":\"if\",\"cond\":" + cmp("icmpeq", A, B) + ",\"then\":[" + RET_A + "]}," + RET_A)));
        rule("a param without unsigned", "V-SYN-2", doc(lifted("p.A#f(II)I", "{\"name\":\"a\",\"type\":\"I\",\"nullable\":false}," + param("b", "I"), "I", "", RET_A, null)));
        rule("a line of 65536", "V-SYN-3", doc(f("", "{\"k\":\"return\",\"value\":" + A + ",\"line\":65536}")));
        valid("a line of 65535 and of 1", doc(f("", "{\"k\":\"check.divisor\",\"divisor\":" + B + ",\"line\":1},{\"k\":\"return\",\"value\":" + A + ",\"line\":65535}")));
        // switches (V-SWITCH-1)
        valid("switch keys at the edges of int, ascending, cases ascending", doc(f("", sw(A, kase("\"-2147483648\",\"-1\"", RET_0) + "," + kase("\"0\",\"2147483647\"", ret(ONE)), RET_A))));
        rule("a key of 2147483648", "V-SWITCH-1", doc(f("", sw(A, kase("\"2147483648\"", RET_0), RET_A))));
        rule("a key of -0", "V-SWITCH-1", doc(f("", sw(A, kase("\"-0\"", RET_0), RET_A))));
        rule("a key of 01", "V-SWITCH-1", doc(f("", sw(A, kase("\"01\"", RET_0), RET_A))));
        rule("keys of a case descending", "V-SWITCH-1", doc(f("", sw(A, kase("\"2\",\"1\"", RET_0), RET_A))));
        rule("a key in two cases", "V-SWITCH-1", doc(f("", sw(A, kase("\"1\"", RET_0) + "," + kase("\"1\"", ret(ONE)), RET_A))));
        rule("a key twice in one case", "V-SWITCH-1", doc(f("", sw(A, kase("\"1\",\"1\"", RET_0), RET_A))));
        rule("cases not ascending by first key", "V-SWITCH-1", doc(f("", sw(A, kase("\"2\"", RET_0) + "," + kase("\"1\"", ret(ONE)), RET_A))));
        rule("a case with no keys", "V-SWITCH-1", doc(f("", sw(A, kase("", RET_0), RET_A))));
        // reasons (section 7, V-RSN-1 to V-RSN-4)
        valid("reasons in the order of section 7: no at first, then by at, ties by code then detail, absent detail first",
                doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\"},{\"code\":\"UNSUPPORTED_TYPE\",\"detail\":\"Lp/A;\"},{\"code\":\"UNSUPPORTED_TYPE\",\"detail\":\"Lp/B;\"},"
                        + "{\"code\":\"NULL_ELEMENTS\",\"at\":3},{\"code\":\"UNSUPPORTED_INSN\",\"detail\":\"anewarray\",\"at\":3},{\"code\":\"FLOAT\",\"detail\":\"fadd\",\"at\":4,\"line\":9},{\"code\":\"UNKNOWN_EXTERNAL\",\"detail\":\"java.lang.Math#abs(I)I\",\"at\":7}")));
        rule("reasons at the same offset not ordered by code (UNSUPPORTED_INSN before FLOAT)", "V-RSN-2", doc(refusedM("p.A#f()V", "{\"code\":\"UNSUPPORTED_INSN\",\"detail\":\"ldc\",\"at\":3},{\"code\":\"FLOAT\",\"detail\":\"fadd\",\"at\":3}")));
        rule("a reason with an at before one without", "V-RSN-2", doc(refusedM("p.A#f()V", "{\"code\":\"INVOKEDYNAMIC\",\"at\":3},{\"code\":\"MONITOR\"}")));
        rule("two reasons equal in code, detail and at", "V-RSN-2", doc(refusedM("p.A#f()V", "{\"code\":\"FLOAT\",\"detail\":\"fadd\",\"at\":3},{\"code\":\"FLOAT\",\"detail\":\"fadd\",\"at\":3}")));
        rule("two reasons equal in code, detail and at but for the line", "V-RSN-2", doc(refusedM("p.A#f()V", "{\"code\":\"FLOAT\",\"detail\":\"fadd\",\"at\":3,\"line\":1},{\"code\":\"FLOAT\",\"detail\":\"fadd\",\"at\":3,\"line\":2}")));
        rule("details not in UTF-8 byte order (U+1D465 before U+FF21)", "V-RSN-2", doc(refusedM("p.A#f()V", "{\"code\":\"UNSUPPORTED_TYPE\",\"detail\":\"L\uD835\uDC65;\"},{\"code\":\"UNSUPPORTED_TYPE\",\"detail\":\"L\uFF21;\"}")));
        rule("an empty detail", "V-RSN-1", doc(refusedM("p.A#f()V", "{\"code\":\"FLOAT\",\"detail\":\"\"}")));
        rule("a detail with U+007F", "V-RSN-1", doc(refusedM("p.A#f()V", "{\"code\":\"FLOAT\",\"detail\":\"a\u007fb\"}")));
        rule("a detail with U+0085 (a C1 control)", "V-RSN-1", doc(refusedM("p.A#f()V", "{\"code\":\"FLOAT\",\"detail\":\"a\u0085b\"}")));
        rule("a detail with an escaped tab", "V-RSN-1", doc(refusedM("p.A#f()V", "{\"code\":\"FLOAT\",\"detail\":\"a\\tb\"}")));
        rule("a code in lower case", "V-RSN-1", doc(refusedM("p.A#f()V", "{\"code\":\"float\",\"detail\":\"F\"}")));
        rule("a code that is not one of the thirteen (IDENTITY is one since M4)", "V-RSN-3", doc(refusedM("p.A#f()V", "{\"code\":\"IDENTITYX\",\"at\":3}")));
        valid("IDENTITY with an at is a code since M4", doc(refusedM("p.A#f()V", "{\"code\":\"IDENTITY\",\"at\":3}")));
        rule("MONITOR with a detail", "V-RSN-3", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"detail\":\"x\"}")));
        rule("FLOAT without a detail", "V-RSN-3", doc(refusedM("p.A#f()V", "{\"code\":\"FLOAT\"}")));
        rule("NULL_ELEMENTS without an at", "V-RSN-4", doc(refusedM("p.A#f()V", "{\"code\":\"NULL_ELEMENTS\"}")));
        rule("IRREDUCIBLE_CFG without an at", "V-RSN-4", doc(refusedM("p.A#f()V", "{\"code\":\"IRREDUCIBLE_CFG\"}")));
        rule("UNKNOWN_EXTERNAL whose detail is not a method id", "V-RSN-4", doc(refusedM("p.A#f()V", "{\"code\":\"UNKNOWN_EXTERNAL\",\"detail\":\"abs\",\"at\":1}")));
        valid("UNKNOWN_EXTERNAL whose detail has a class parameter and a String[] (an id of 2.2)", doc(refusedM("p.A#f()V", "{\"code\":\"UNKNOWN_EXTERNAL\",\"detail\":\"java.util.Arrays#hashCode([Ljava/lang/Object;)I\",\"at\":1}")));
        rule("a reason with no code", "V-SYN-2", doc(refusedM("p.A#f()V", "{\"detail\":\"x\",\"at\":1}")));
        rule("a reason with an unknown member", "V-SYN-2", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"offset\":1}")));
        rule("no reason at all", "V-RSN-1", doc(refusedM("p.A#f()V", "")));
    }

    // ---- V-SYN-4 (a), the depth of expressions, member by member (3.4) ----

    static void depth() {
        String n63 = nested(62, "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":", "}", I);   // depth 63
        String n64 = nested(63, "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":", "}", I);   // depth 64
        String n65 = nested(64, "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":", "}", I);   // depth 65
        valid("a return of depth 64", doc(g("", ret(n64))));
        only("a return of depth 65", "V-SYN-4", doc(g("", ret(n65))));
        valid("a store whose index is 64 deep and whose value is 1 deep", doc(g("", chkNN("a") + "," + chkIdx("a", n64) + "," + store("a", n64, ZERO) + "," + RET_0)));
        rule("a store whose index is 65 deep", "V-SYN-4", doc(g("", chkNN("a") + "," + chkIdx("a", n65) + "," + store("a", n65, ZERO) + "," + RET_0)));
        valid("a store whose value is 64 deep", doc(g("", chkNN("a") + "," + chkIdx("a", I) + "," + store("a", I, n64) + "," + RET_0)));
        rule("a store whose value is 65 deep", "V-SYN-4", doc(g("", chkNN("a") + "," + chkIdx("a", I) + "," + store("a", I, n65) + "," + RET_0)));
        valid("a check.index whose index is 64 deep", doc(g("", chkNN("a") + "," + chkIdx("a", n64) + "," + RET_0)));
        rule("a check.index whose index is 65 deep", "V-SYN-4", doc(g("", chkNN("a") + "," + chkIdx("a", n65) + "," + RET_0)));
        valid("a heap read whose index is 63 deep (the read is 64)", doc(g(local("t", "I"), chkNN("a") + "," + chkIdx("a", n63) + "," + assign("t", loadElem("a", n63)) + "," + ret(load("t")))));
        rule("a heap read whose index is 64 deep (the read is 65)", "V-SYN-4", doc(g(local("t", "I"), chkNN("a") + "," + chkIdx("a", n64) + "," + assign("t", loadElem("a", n64)) + "," + ret(load("t")))));
        valid("a newarray whose length is 63 deep", doc(g(local("t", "[I"), chkNew(n63) + "," + assign("t", "{\"k\":\"newarray\",\"type\":\"[I\",\"length\":" + n63 + "}") + "," + RET_0)));
        rule("a newarray whose length is 64 deep", "V-SYN-4", doc(g(local("t", "[I"), chkNew(n64) + "," + assign("t", "{\"k\":\"newarray\",\"type\":\"[I\",\"length\":" + n64 + "}") + "," + RET_0)));
        valid("a multianewarray whose second count is 63 deep", doc(g(local("t", "[[I"), chkNew(I) + "," + chkNew(n63) + "," + assign("t", "{\"k\":\"multianewarray\",\"type\":\"[[I\",\"lengths\":[" + I + "," + n63 + "]}") + "," + RET_0)));
        rule("a multianewarray whose second count is 64 deep", "V-SYN-4", doc(g(local("t", "[[I"), chkNew(I) + "," + chkNew(n64) + "," + assign("t", "{\"k\":\"multianewarray\",\"type\":\"[[I\",\"lengths\":[" + I + "," + n64 + "]}") + "," + RET_0)));
        valid("a check.newsize whose length is 64 deep", doc(g("", chkNew(n64) + "," + RET_0)));
        rule("a check.newsize whose length is 65 deep", "V-SYN-4", doc(g("", chkNew(n65) + "," + RET_0)));
        valid("a call argument 63 deep as the value of an assign", doc(lifted("p.A#h(I)I", param("i", "I"), "I", local("t", "I"), assign("t", call("p.A#h(I)I", n63)) + "," + ret(I), null)));
        rule("a call argument 64 deep as a statement", "V-SYN-4", doc(lifted("p.A#h(I)I", param("i", "I"), "I", "", call("p.A#h(I)I", n64) + "," + ret(I), null)));
        valid("a call argument 63 deep as a statement", doc(lifted("p.A#h(I)I", param("i", "I"), "I", "", call("p.A#h(I)I", n63) + "," + ret(I), null)));
        rule("a call argument 64 deep as the value of an assign", "V-SYN-4", doc(lifted("p.A#h(I)I", param("i", "I"), "I", local("t", "I"), assign("t", call("p.A#h(I)I", n64)) + "," + ret(I), null)));
        valid("a cmp whose sides are 63 deep", doc(g("", iff(cmp("icmpeq", n63, n63), RET_0, ret(ONE)))));
        rule("a cmp whose right side is 64 deep", "V-SYN-4", doc(g("", iff(cmp("icmpeq", I, n64), RET_0, ret(ONE)))));
        valid("a nullcmp whose argument is 63 deep is not possible (an array expression is a leaf); a selector 64 deep", doc(g("", sw(n64, "", RET_0))));
        rule("a selector 65 deep", "V-SYN-4", doc(g("", sw(n65, "", RET_0))));
        valid("a divisor 64 deep", doc(g("", chkDiv(n64) + "," + RET_0)));
        rule("a divisor 65 deep", "V-SYN-4", doc(g("", chkDiv(n65) + "," + RET_0)));
        rule("an expression 65 deep that is also ill-typed is V-SYN-4 (and nothing of it is read further)", "V-SYN-4", doc(g("", ret(nested(64, "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":", "}", cst("J", "0"))))));
        // the deepest valid document nests 197 levels of JSON (3.5); a switch case 31 deep in an outline, a call of a 63-deep argument
        String callDeep = "{\"k\":\"assign\",\"local\":\"t\",\"value\":{\"k\":\"call\",\"target\":\"p.A#h(I)I\",\"args\":[" + nested(62, "{\"k\":\"unop\",\"op\":\"ineg\",\"arg\":", "}", I) + "]}}";
        String levels = nested(31, "{\"k\":\"switch\",\"selector\":" + I + ",\"cases\":[{\"keys\":[\"1\"],\"body\":[", "]}],\"default\":[" + ret(I) + "]}", callDeep + "," + ret(I));
        valid("the deepest valid document (197 levels of JSON text)", doc(lifted("p.A#h(I)I", param("i", "I"), "I", local("t", "I"), outlined(0), outline(0, levels))));
    }

    // ---- the findings of this review (each a probe that the branch fails) ----

    static void findings() {
        // Finding 2: section 7 says of a reason's line that "it is absent when at is absent"; a reason with a line and no at is not a document of the spec.
        refused("FINDING line-without-at: a reason with a line and no at (section 7: line is absent when at is absent)", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"line\":5}")));
    }

    // ---- round 2 (docs/reviews/M3-R2.md): the second pass and writes rewritten with stacks of their own; the reason's line ----

    static void round2() {
        String T = load("t");
        String t = local("t", "I");
        String div = bin("idiv", A, B);
        String chain3 = outline(0, outlined(1)) + "," + outline(1, outlined(2));
        // a break of a block through three outlines: what the block leaves is the state at the break (3.3, V-USE-2 through outlines)
        valid("a break of a block through three outlines, the local assigned before the block's outlined statement",
                doc(fOut(t, block(0, assign("t", A) + "," + outlined(0)) + "," + ret(T), chain3 + "," + outline(2, iff(cmp("icmpeq", A, B), brk(0), ret(B))))));
        valid("a break of a block through three outlines, the local assigned in the deepest outline on the breaking path",
                doc(fOut(t, block(0, outlined(0)) + "," + ret(T), chain3 + "," + outline(2, iff(cmp("icmpeq", A, B), assign("t", A) + "," + brk(0), ret(B))))));
        rule("a break of a block through three outlines, the local assigned on one of two breaking paths", "V-USE-2",
                doc(fOut(t, block(0, outlined(0)) + "," + ret(T), chain3 + "," + outline(2, iff(cmp("icmpeq", A, B), brk(0), assign("t", A) + "," + brk(0))))));
        // a continue of a loop from an outline inside a block inside another outline
        valid("a continue of a loop from an outline inside a block inside another outline",
                doc(fOut("", loop(0, iff(cmp("icmpeq", A, B), brk(0), "") + "," + outlined(0)) + "," + RET_A, outline(0, block(1, outlined(1))) + "," + outline(1, cont(0)))));
        rule("a statement after that continue", "V-BODY-1",
                doc(fOut("", loop(0, iff(cmp("icmpeq", A, B), brk(0), "") + "," + outlined(0)) + "," + RET_A, outline(0, block(1, outlined(1))) + "," + outline(1, cont(0) + "," + assign("a", B)))));
        // completes through a chain of three outlines
        rule("a statement after an outlined statement whose chain of three outlines ends in a return", "V-BODY-1", doc(fOut("", outlined(0) + "," + RET_A, chain3 + "," + outline(2, RET_A))));
        valid("a chain of three outlines that ends in a return ends the body", doc(fOut("", outlined(0), chain3 + "," + outline(2, RET_A))));
        rule("a statement after an outlined statement whose chain of three outlines ends in a break of a loop in the body", "V-BODY-1",
                doc(fOut("", loop(0, outlined(0) + "," + assign("a", B)) + "," + RET_A, chain3 + "," + outline(2, brk(0)))));
        // the meet of the arms through outlines (V-USE-2)
        valid("both arms of an if assign the local through outlines", doc(fOut(t, iff(cmp("icmpeq", A, B), outlined(0), outlined(1)) + "," + ret(T), outline(0, assign("t", A)) + "," + outline(1, assign("t", B)))));
        rule("one arm of an if assigns the local through an outline, the other arm is empty", "V-USE-2", doc(fOut(t, iff(cmp("icmpeq", A, B), outlined(0), "") + "," + ret(T), outline(0, assign("t", A)))));
        valid("every case of a switch assigns the local through an outline and the default returns", doc(fOut(t, sw(A, kase("\"1\"", outlined(0)) + "," + kase("\"2\"", outlined(1)), RET_A) + "," + ret(T), outline(0, assign("t", A)) + "," + outline(1, assign("t", B)))));
        rule("a case with an empty body between two cases that assign through outlines", "V-USE-2", doc(fOut(t, sw(A, kase("\"1\"", outlined(0)) + "," + kase("\"2\"", "") + "," + kase("\"3\"", outlined(1)), RET_A) + "," + ret(T), outline(0, assign("t", A)) + "," + outline(1, assign("t", B)))));
        rule("a case that assigns another local between two cases that assign through outlines", "V-USE-2", doc(fOut(t, sw(A, kase("\"1\"", outlined(0)) + "," + kase("\"2\"", assign("a", B)) + "," + kase("\"3\"", outlined(1)), RET_A) + "," + ret(T), outline(0, assign("t", A)) + "," + outline(1, assign("t", B)))));
        rule("every case assigns through an outline and the default does not", "V-USE-2", doc(fOut(t, sw(A, kase("\"1\"", outlined(0)) + "," + kase("\"2\"", outlined(1)), assign("a", B)) + "," + ret(T), outline(0, assign("t", A)) + "," + outline(1, assign("t", B)))));
        // labels of an outline, left from a deeper outline
        valid("a block in an outline left by a break in a deeper outline", doc(fOut(t, outlined(0) + "," + ret(T), outline(0, block(0, outlined(1)) + "," + assign("t", A)) + "," + outline(1, brk(0)))));
        rule("a break in an outline of a block of another outline that does not enclose it", "V-LBL-2", doc(fOut(t, outlined(0) + "," + ret(T), outline(0, block(0, assign("t", A)) + "," + outlined(1)) + "," + outline(1, brk(0)))));
        // a loop with an empty body never ends (3.3)
        rule("a loop with an empty body, then a return", "V-BODY-1", doc(f("", loop(0, "") + "," + RET_A)));
        valid("a loop with an empty body ends the body", doc(f("", loop(0, ""))));
        // V-OUT-1's reach through a chain
        rule("an outline reached only through a chain from an outline nothing runs", "V-OUT-1", doc(fOut("", RET_A, chain3 + "," + outline(2, RET_A))));
        // the writes of a chain of three outlines between a check and its division (V-DIV-1 follows an outlined statement into its body)
        rule("a check, an outlined statement whose chain of three outlines assigns the divisor at its end, the division", "V-DIV-1", doc(fOut("", chkDiv(B) + "," + outlined(0) + "," + ret(div), chain3 + "," + outline(2, assign("b", A)))));
        rule("a check, a chain of three outlines that assigns the divisor in a switch case at its end, the division", "V-DIV-1", doc(fOut("", chkDiv(B) + "," + outlined(0) + "," + ret(div), chain3 + "," + outline(2, sw(A, kase("\"1\"", assign("b", A)), "")))));
        valid("a check, a chain of three outlines that assigns another local at its end, the division", doc(fOut(t, chkDiv(B) + "," + outlined(0) + "," + ret(div), chain3 + "," + outline(2, assign("t", A)))));
        valid("a check, a chain of three outlines whose end is run twice by two checks' arrays", doc(fOut(t, iff(cmp("icmpeq", A, B), chkDiv(B) + "," + outlined(0) + "," + ret(div), chkDiv(B) + "," + outlined(3) + "," + ret(div)), chain3 + "," + outline(2, assign("t", A)) + "," + outline(3, assign("t", B)))));
        // the reason's line and at (section 7: line is absent when at is absent)
        valid("a reason with an at and no line (the class file has no line for the instruction)", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":3}")));
        valid("a reason with an at and a line", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":3,\"line\":5}")));
        only("a reason with a line and no at breaks V-SYN-2 and nothing else", "V-SYN-2", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"line\":5}")));
        only("the second of three reasons has a line and no at", "V-SYN-2", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\"},{\"code\":\"UNSUPPORTED_INSN\",\"detail\":\"jsr\",\"line\":5},{\"code\":\"MONITOR\",\"at\":3,\"line\":5}")));
        rule("a line of 0 and no at", "V-SYN-2", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"line\":0}")));
        rule("a NULL_ELEMENTS with a line and no at breaks V-RSN-4", "V-RSN-4", doc(refusedM("p.A#f()[I", "{\"code\":\"NULL_ELEMENTS\",\"line\":5}")));
        rule("a NULL_ELEMENTS with a line and no at breaks V-SYN-2 too", "V-SYN-2", doc(refusedM("p.A#f()[I", "{\"code\":\"NULL_ELEMENTS\",\"line\":5}")));
        rule("a reason with a null line and an at", "V-SYN-2", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":3,\"line\":null}")));
        rule("a reason with a null at and a line", "V-SYN-2", doc(refusedM("p.A#f()V", "{\"code\":\"MONITOR\",\"at\":null,\"line\":5}")));
    }
    // ---- M6 (2.3, section 9 rule 4, 10e; the step after M6-T3b's dry run): the marker parameter ----

    /** 10e's example `m6-default`, as the fence of docs/ir-spec.md prints it (a canonical text). */
    static final String M6_DEFAULT = """
            {
              "schema": "achates-ir/0.1",
              "methods": [
                {
                  "id": "p.A#d$default(ILjava/lang/Object;)I",
                  "compiler": "assembler",
                  "params": [
                    {"name":"x","type":"I","nullable":false,"unsigned":false},
                    {"name":"marker","type":"Ljava/lang/Object;","nullable":false,"unsigned":false,"kind":"marker"}
                  ],
                  "ret": {"type":"I","nullable":false,"unsigned":false},
                  "locals": [],
                  "body": [
                    {"k":"return","value":{"k":"load","place":{"k":"local","name":"x"}}}
                  ]
                },
                {
                  "id": "p.A#use(I)I",
                  "compiler": "assembler",
                  "params": [
                    {"name":"x","type":"I","nullable":false,"unsigned":false}
                  ],
                  "ret": {"type":"I","nullable":false,"unsigned":false},
                  "locals": [
                    {"name":"t1","type":"I"}
                  ],
                  "body": [
                    {"k":"assign","local":"t1","value":{"k":"call","target":"p.A#d$default(ILjava/lang/Object;)I","args":[{"k":"load","place":{"k":"local","name":"x"}}]}},
                    {"k":"return","value":{"k":"load","place":{"k":"local","name":"t1"}}}
                  ]
                }
              ]
            }
            """;

    /** The example with one piece of its text replaced: the piece must occur exactly once, so a probe never tests the example unchanged. */
    static String m6(String old, String replacement) {
        int i = M6_DEFAULT.indexOf(old);
        if (i < 0 || M6_DEFAULT.indexOf(old, i + 1) >= 0) {
            throw new IllegalStateException("the piece of m6-default to replace does not occur exactly once: " + old);
        }
        return M6_DEFAULT.replace(old, replacement);
    }

    static void m6() {
        String xParam = "{\"name\":\"x\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\n        {\"name\":\"marker\"";
        String marker = "{\"name\":\"marker\",\"type\":\"Ljava/lang/Object;\",\"nullable\":false,\"unsigned\":false,\"kind\":\"marker\"}";
        String dRet = "{\"k\":\"return\",\"value\":{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"x\"}}}";   // d$default's return (use returns t1)
        String args = "\"args\":[{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"x\"}}]";
        String useLocals = "{\"name\":\"t1\",\"type\":\"I\"}\n";
        // the example: valid, read, written back to section 9's bytes (the writer's `kind` after `unsigned`, as Canon2 has it)
        valid("10e's example m6-default (a marker parameter, a call without its marker argument)", M6_DEFAULT);
        // the reader takes any member order (section 9); the writer puts `kind` last: a text with `kind` first is valid and written as Canon2 writes it
        valid("m6-default with the marker's kind written first", m6(marker, "{\"kind\":\"marker\",\"name\":\"marker\",\"type\":\"Ljava/lang/Object;\",\"nullable\":false,\"unsigned\":false}"));
        // 10e's violation column, each patch applied by hand, with the rule of its row (RULE: that rule among the errors)
        rule("10e V-MARK-1: set /methods/0/params/0/kind \"marker\"", "V-MARK-1",
                m6(xParam, "{\"name\":\"x\",\"type\":\"I\",\"nullable\":false,\"unsigned\":false,\"kind\":\"marker\"},\n        {\"name\":\"marker\""));
        rule("10e V-MARK-1: set /methods/0/id \"p.A#d(ILjava/lang/Object;)I\"", "V-MARK-1",
                m6("\"id\": \"p.A#d$default(ILjava/lang/Object;)I\"", "\"id\": \"p.A#d(ILjava/lang/Object;)I\""));
        rule("10e V-MARK-1: set /methods/0/params/1/nullable true", "V-MARK-1",
                m6(marker, marker.replace("\"nullable\":false", "\"nullable\":true")));
        rule("10e V-MARK-2: set /methods/0/body/0/value/place/name \"marker\"", "V-MARK-2",
                m6(dRet, dRet.replace("\"name\":\"x\"", "\"name\":\"marker\"")));
        rule("10e V-MARK-2: insert /methods/0/body/0 an assign of the marker", "V-MARK-2",
                m6(dRet, "{\"k\":\"assign\",\"local\":\"marker\",\"value\":{\"k\":\"const\",\"type\":\"[I\",\"value\":\"null\"}},\n        " + dRet));
        rule("10e V-CALL-1: insert /methods/1/body/0/value/args/1 a const null", "V-CALL-1",
                m6(args, "\"args\":[{\"k\":\"load\",\"place\":{\"k\":\"local\",\"name\":\"x\"}},{\"k\":\"const\",\"type\":\"[I\",\"value\":\"null\"}]"));
        rule("10e V-CALL-1: delete /methods/1/body/0/value/args/0", "V-CALL-1", m6(args, "\"args\":[]"));
        rule("10e V-TYP-1: delete /methods/0/params/1/kind", "V-TYP-1", m6(marker, marker.replace(",\"kind\":\"marker\"", "")));
        rule("10e V-TYP-1: insert /methods/1/locals/1 a local of type Object", "V-TYP-1",
                m6(useLocals, "{\"name\":\"t1\",\"type\":\"I\"},\n        {\"name\":\"m\",\"type\":\"Ljava/lang/Object;\"}\n"));
        // the member itself (2.3, rule 4's param row: absent, or exactly "marker"); any error
        refused("m6-default with the kind \"Marker\"", m6(marker, marker.replace("\"kind\":\"marker\"", "\"kind\":\"Marker\"")));
        refused("m6-default with the kind true", m6(marker, marker.replace("\"kind\":\"marker\"", "\"kind\":true")));
        refused("m6-default with the kind \"marker\" twice in the marker", m6(marker, marker.replace("}", ",\"kind\":\"marker\"}")));
        refused("m6-default with a kind on the ret", m6("\"ret\": {\"type\":\"I\",\"nullable\":false,\"unsigned\":false},\n      \"locals\": [],",
                "\"ret\": {\"type\":\"I\",\"nullable\":false,\"unsigned\":false,\"kind\":\"marker\"},\n      \"locals\": [],"));
    }
}
