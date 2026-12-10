package review;

import java.math.BigInteger;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * A second reader of the text of an IR document, written from docs/ir-spec.md alone (section 9's one limit and rule V-SYN-1
 * of section 10, with RFC 8259 and RFC 3629): it shares no code with frontend/ir and does not use Jackson. The review
 * compares it with the product's JsonTree on every text it reads: both accept, with the same tree, or both refuse with
 * the same rule (V-SYN-1 for the bytes and the grammar, V-SYN-4 for a nest deeper than 256).
 *
 * What it refuses, from the text: a byte-order mark; bytes that are not UTF-8 (RFC 3629: no overlong form, no encoded
 * surrogate, nothing above U+10FFFF, no truncated sequence); anything but one value followed by white space (space, tab,
 * LF, CR, RFC 8259 section 2); a member name twice in one object (compared after unescaping); a number that is not a JSON
 * integer: a fraction, an exponent, a leading zero, a plus sign, or -0; a raw control character U+0000-U+001F in a
 * string; an escape other than the eight of RFC 8259 and \\uXXXX; an unpaired surrogate (escaped: a raw one cannot
 * survive the UTF-8 rule); the literals true, false and null only; and, before anything of it is read, an object or array
 * at level 257 (the document being level 1): V-SYN-4.
 */
public final class Json2 {
    private Json2() {}

    /** A value. */
    public sealed interface Node permits Obj, Arr, Str, Int, Bool, Null {}
    public record Obj(LinkedHashMap<String, Node> members) implements Node {}
    public record Arr(List<Node> items) implements Node {}
    public record Str(String value) implements Node {}
    public record Int(BigInteger value) implements Node {}
    public record Bool(boolean value) implements Node {}
    public record Null() implements Node {}

    public static final int MAX_NESTING = 256;

    /** The text is refused; {@code rule} is V-SYN-1 or V-SYN-4. */
    public static final class Refused extends Exception {
        private static final long serialVersionUID = 1L;
        public final String rule;

        Refused(String rule, String message) {
            super(message);
            this.rule = rule;
        }
    }

    // ---- the bytes: RFC 3629 ----

    /** The code points of a UTF-8 text without a byte-order mark, or a refusal. */
    static int[] decode(byte[] b) throws Refused {
        if (b.length >= 3 && (b[0] & 0xff) == 0xEF && (b[1] & 0xff) == 0xBB && (b[2] & 0xff) == 0xBF) {
            throw new Refused("V-SYN-1", "byte-order mark");
        }
        int[] out = new int[b.length];
        int n = 0;
        int i = 0;
        while (i < b.length) {
            int c = b[i] & 0xff;
            int cp;
            int need;
            int min;
            if (c < 0x80) {
                cp = c;
                need = 0;
                min = 0;
            } else if (c >= 0xC2 && c <= 0xDF) {
                cp = c & 0x1F;
                need = 1;
                min = 0x80;
            } else if (c >= 0xE0 && c <= 0xEF) {
                cp = c & 0x0F;
                need = 2;
                min = 0x800;
            } else if (c >= 0xF0 && c <= 0xF4) {
                cp = c & 0x07;
                need = 3;
                min = 0x10000;
            } else {
                throw new Refused("V-SYN-1", "not UTF-8: byte 0x" + Integer.toHexString(c) + " at " + i);
            }
            i++;
            for (int k = 0; k < need; k++) {
                if (i >= b.length) {
                    throw new Refused("V-SYN-1", "not UTF-8: truncated sequence at the end");
                }
                int d = b[i] & 0xff;
                if ((d & 0xC0) != 0x80) {
                    throw new Refused("V-SYN-1", "not UTF-8: bad continuation byte 0x" + Integer.toHexString(d) + " at " + i);
                }
                cp = (cp << 6) | (d & 0x3F);
                i++;
            }
            if (cp < min) {
                throw new Refused("V-SYN-1", "not UTF-8: overlong form of U+" + Integer.toHexString(cp));
            }
            if (cp >= 0xD800 && cp <= 0xDFFF) {
                throw new Refused("V-SYN-1", "not UTF-8: an encoded surrogate U+" + Integer.toHexString(cp));
            }
            if (cp > 0x10FFFF) {
                throw new Refused("V-SYN-1", "not UTF-8: above U+10FFFF");
            }
            out[n++] = cp;
        }
        int[] r = new int[n];
        System.arraycopy(out, 0, r, 0, n);
        return r;
    }

    // ---- the grammar: RFC 8259 ----

    private static final class P {
        final int[] cp;
        int pos;

        P(int[] cp) {
            this.cp = cp;
        }

        boolean more() {
            return pos < cp.length;
        }

        int peek() {
            return more() ? cp[pos] : -1;
        }

        void ws() {
            while (more() && (cp[pos] == 0x20 || cp[pos] == 0x09 || cp[pos] == 0x0A || cp[pos] == 0x0D)) {
                pos++;
            }
        }

        Refused bad(String what) {
            return new Refused("V-SYN-1", what + " at code point " + pos);
        }
    }

    public static Node parse(byte[] bytes) throws Refused {
        P p = new P(decode(bytes));
        p.ws();
        if (!p.more()) {
            throw p.bad("empty text");
        }
        Node n = value(p, 0);
        p.ws();
        if (p.more()) {
            throw p.bad("text after the value");
        }
        return n;
    }

    /** {@code depth}: the objects and arrays that hold this value. */
    private static Node value(P p, int depth) throws Refused {
        int c = p.peek();
        switch (c) {
            case '{': {
                if (depth + 1 > MAX_NESTING) {
                    throw new Refused("V-SYN-4", "an object at level " + (depth + 1));
                }
                p.pos++;
                LinkedHashMap<String, Node> m = new LinkedHashMap<>();
                p.ws();
                if (p.peek() == '}') {
                    p.pos++;
                    return new Obj(m);
                }
                while (true) {
                    p.ws();
                    if (p.peek() != '"') {
                        throw p.bad("a member name must be a string");
                    }
                    String name = string(p);
                    p.ws();
                    if (p.peek() != ':') {
                        throw p.bad("':' expected");
                    }
                    p.pos++;
                    p.ws();
                    Node v = value(p, depth + 1);
                    if (m.containsKey(name)) {
                        throw p.bad("the member \"" + name + "\" twice");
                    }
                    m.put(name, v);
                    p.ws();
                    int d = p.peek();
                    if (d == ',') {
                        p.pos++;
                        continue;
                    }
                    if (d == '}') {
                        p.pos++;
                        return new Obj(m);
                    }
                    throw p.bad("',' or '}' expected");
                }
            }
            case '[': {
                if (depth + 1 > MAX_NESTING) {
                    throw new Refused("V-SYN-4", "an array at level " + (depth + 1));
                }
                p.pos++;
                List<Node> items = new ArrayList<>();
                p.ws();
                if (p.peek() == ']') {
                    p.pos++;
                    return new Arr(items);
                }
                while (true) {
                    p.ws();
                    items.add(value(p, depth + 1));
                    p.ws();
                    int d = p.peek();
                    if (d == ',') {
                        p.pos++;
                        continue;
                    }
                    if (d == ']') {
                        p.pos++;
                        return new Arr(items);
                    }
                    throw p.bad("',' or ']' expected");
                }
            }
            case '"':
                return new Str(string(p));
            case 't':
                literal(p, "true");
                return new Bool(true);
            case 'f':
                literal(p, "false");
                return new Bool(false);
            case 'n':
                literal(p, "null");
                return new Null();
            default:
                if (c == '-' || (c >= '0' && c <= '9')) {
                    return number(p);
                }
                throw p.bad(c < 0 ? "unexpected end" : "unexpected character U+" + Integer.toHexString(c));
        }
    }

    private static void literal(P p, String lit) throws Refused {
        for (int i = 0; i < lit.length(); i++) {
            if (p.peek() != lit.charAt(i)) {
                throw p.bad("not the literal " + lit);
            }
            p.pos++;
        }
    }

    /** A JSON integer: {@code -?(0|[1-9][0-9]*)} with no fraction or exponent, and not {@code -0}. */
    private static Node number(P p) throws Refused {
        int start = p.pos;
        boolean neg = false;
        if (p.peek() == '-') {
            neg = true;
            p.pos++;
        }
        if (p.peek() == '0') {
            p.pos++;
            if (p.peek() >= '0' && p.peek() <= '9') {
                throw p.bad("a leading zero");
            }
            if (neg) {
                throw p.bad("the number -0");
            }
        } else if (p.peek() >= '1' && p.peek() <= '9') {
            while (p.peek() >= '0' && p.peek() <= '9') {
                p.pos++;
            }
        } else {
            throw p.bad("a digit expected");
        }
        int c = p.peek();
        if (c == '.' || c == 'e' || c == 'E') {
            throw p.bad("a number with a fraction or an exponent is not an integer");
        }
        StringBuilder sb = new StringBuilder();
        for (int i = start; i < p.pos; i++) {
            sb.append((char) p.cp[i]);
        }
        return new Int(new BigInteger(sb.toString()));
    }

    private static String string(P p) throws Refused {
        p.pos++; // the opening quote
        StringBuilder sb = new StringBuilder();
        while (true) {
            int c = p.peek();
            if (c < 0) {
                throw p.bad("an unterminated string");
            }
            p.pos++;
            if (c == '"') {
                return sb.toString();
            }
            if (c < 0x20) {
                throw p.bad("a raw control character in a string");
            }
            if (c != '\\') {
                sb.appendCodePoint(c);
                continue;
            }
            int e = p.peek();
            p.pos++;
            switch (e) {
                case '"' -> sb.append('"');
                case '\\' -> sb.append('\\');
                case '/' -> sb.append('/');
                case 'b' -> sb.append('\b');
                case 'f' -> sb.append('\f');
                case 'n' -> sb.append('\n');
                case 'r' -> sb.append('\r');
                case 't' -> sb.append('\t');
                case 'u' -> {
                    int u = hex4(p);
                    if (u >= 0xD800 && u <= 0xDBFF) {
                        // a high surrogate: the low one must follow as \\uXXXX
                        if (p.peek() == '\\' && p.pos + 1 < p.cp.length && p.cp[p.pos + 1] == 'u') {
                            int save = p.pos;
                            p.pos += 2;
                            int l = hex4(p);
                            if (l >= 0xDC00 && l <= 0xDFFF) {
                                sb.appendCodePoint(0x10000 + ((u - 0xD800) << 10) + (l - 0xDC00));
                            } else {
                                p.pos = save;
                                throw p.bad("an unpaired surrogate escape");
                            }
                        } else {
                            throw p.bad("an unpaired surrogate escape");
                        }
                    } else if (u >= 0xDC00 && u <= 0xDFFF) {
                        throw p.bad("an unpaired surrogate escape");
                    } else {
                        sb.append((char) u);
                    }
                }
                default -> throw p.bad("an escape that RFC 8259 does not have");
            }
        }
    }

    private static int hex4(P p) throws Refused {
        int v = 0;
        for (int i = 0; i < 4; i++) {
            int c = p.peek();
            int d = Character.digit(c, 16);
            if (c < 0 || c > 0x7f || d < 0) {
                throw p.bad("four hex digits expected");
            }
            v = v * 16 + d;
            p.pos++;
        }
        return v;
    }
}
