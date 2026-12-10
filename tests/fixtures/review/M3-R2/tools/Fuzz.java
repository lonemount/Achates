package review;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrException;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.ir.JsonTree;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Random;

/**
 * Differential fuzzing of the reader and the writer from the seeds (valid documents): for every text, Json2 and the
 * product's JsonTree accept or refuse together, with the same rule and (when both accept) the same tree; for every
 * accepted text, the product's validator gives the same verdict on the bytes and on the tree; for every valid text, the
 * reader builds records, the writer's bytes are Canon2's bytes, they read back to equal records and write to the same
 * bytes again, and a document rewritten with any member order, any white space and any escapes still reads to the same
 * records and the same canonical bytes.
 *
 * Mutations: (a) a rewrite of the whole text with shuffled member order, random white space of RFC 8259 and random escapes
 * (every ASCII character may be written as \\u00xx, '/' as \\/); (b) random byte edits (flip, insert, delete, duplicate a
 * span) of the canonical text; (c) random edits of the tree (a member dropped, renamed or duplicated through an escape, a
 * number changed to the edges of its ranges or to a fraction, a string changed, an array element dropped or moved).
 */
public final class Fuzz {
    private Fuzz() {}

    public record Outcome(int texts, int accepted, int valid, List<String> failures) {}

    public static Outcome run(List<byte[]> seeds, long seedValue, int roundsPerSeed) {
        Random rnd = new Random(seedValue);
        List<String> failures = new ArrayList<>();
        int texts = 0;
        int accepted = 0;
        int valid = 0;
        for (byte[] seed : seeds) {
            Json2.Node tree;
            try {
                tree = Json2.parse(seed);
            } catch (Json2.Refused e) {
                failures.add("a seed is not JSON to Json2: " + e.getMessage());
                continue;
            }
            for (int r = 0; r < roundsPerSeed; r++) {
                byte[] text;
                int which = rnd.nextInt(3);
                if (which == 0) {
                    text = rewrite(tree, rnd);
                } else if (which == 1) {
                    text = byteEdit(seed, rnd);
                } else {
                    text = treeEdit(tree, rnd);
                }
                texts++;
                String f = compare(text, failures.size() < 20);
                if (f != null) {
                    failures.add(f);
                    if (failures.size() >= 20) {
                        return new Outcome(texts, accepted, valid, failures);
                    }
                } else {
                    try {
                        Json2.parse(text);
                        accepted++;
                        if (IrValidator.validate(text).isEmpty()) {
                            valid++;
                        }
                    } catch (Json2.Refused e) {
                        // refused by both
                    }
                }
            }
        }
        return new Outcome(texts, accepted, valid, failures);
    }

    /** The disagreement on {@code text}, or null. */
    static String compare(byte[] text, boolean detail) {
        Json2.Node mine = null;
        String myRule = null;
        try {
            mine = Json2.parse(text);
        } catch (Json2.Refused e) {
            myRule = e.rule;
        }
        JsonTree.Node theirs = null;
        String theirRule = null;
        try {
            theirs = JsonTree.parse(text);
        } catch (JsonTree.SyntaxException e) {
            theirRule = e.rule();
        }
        if ((mine == null) != (theirs == null)) {
            return "reader disagreement: Json2 " + (mine == null ? "refuses (" + myRule + ")" : "accepts") + ", JsonTree " + (theirs == null ? "refuses (" + theirRule + ")" : "accepts") + " the text " + show(text);
        }
        if (mine == null) {
            if (!myRule.equals(theirRule)) {
                return "rule disagreement: Json2 " + myRule + ", JsonTree " + theirRule + " on " + show(text);
            }
            return null;
        }
        if (!same(mine, theirs)) {
            return "tree disagreement on " + show(text);
        }
        List<IrError> onBytes = IrValidator.validate(text);
        List<IrError> onTree = IrValidator.validate(theirs);
        if (!onBytes.toString().equals(onTree.toString())) {
            return "the validator differs on the bytes and on the tree: " + onBytes + " / " + onTree + " on " + show(text);
        }
        if (!onBytes.isEmpty()) {
            try {
                IrReader.read(text);
                return "the validator refuses and the reader accepts " + show(text);
            } catch (IrException e) {
                return null;
            }
        }
        Ir.Document doc;
        try {
            doc = IrReader.read(text);
        } catch (IrException e) {
            return "the validator accepts and the reader refuses: " + e.getMessage() + " on " + show(text);
        } catch (RuntimeException e) {
            return "the reader fails on a valid document: " + e + " on " + show(text);
        }
        byte[] out = IrWriter.write(doc);
        byte[] canon;
        try {
            canon = Canon2.write(mine);
        } catch (RuntimeException e) {
            return "Canon2 cannot write a valid document: " + e + " on " + show(text);
        }
        if (!Arrays.equals(out, canon)) {
            return "the writer's bytes are not section 9's: " + firstDiff(out, canon) + " on " + show(text);
        }
        List<IrError> again = IrValidator.validate(out);
        if (!again.isEmpty()) {
            return "the writer's bytes of a valid document are invalid: " + again + " on " + show(text);
        }
        Ir.Document back;
        try {
            back = IrReader.read(out);
        } catch (IrException e) {
            return "the writer's bytes do not read back: " + e.getMessage();
        }
        if (!doc.equals(back)) {
            return "the records read back from the writer's bytes differ on " + show(text);
        }
        if (!Arrays.equals(out, IrWriter.write(back))) {
            return "the writer is not idempotent on " + show(text);
        }
        return null;
    }

    static String firstDiff(byte[] a, byte[] b) {
        int i = 0;
        while (i < a.length && i < b.length && a[i] == b[i]) {
            i++;
        }
        String sa = new String(a, Math.max(0, i - 40), Math.min(a.length, i + 40) - Math.max(0, i - 40), StandardCharsets.UTF_8);
        String sb = new String(b, Math.max(0, i - 40), Math.min(b.length, i + 40) - Math.max(0, i - 40), StandardCharsets.UTF_8);
        return "at byte " + i + ": writer ..." + sa.replace("\n", "\\n") + "... / section 9 ..." + sb.replace("\n", "\\n") + "...";
    }

    static String show(byte[] text) {
        String s = new String(text, StandardCharsets.UTF_8).replace("\n", "\\n");
        return s.length() > 300 ? s.substring(0, 300) + "... (" + text.length + " bytes)" : s;
    }

    /** Structural equality of the two trees (objects: the same members, in any order; integers by value). */
    static boolean same(Json2.Node a, JsonTree.Node b) {
        switch (a) {
            case Json2.Obj o: {
                if (!(b instanceof JsonTree.Obj p) || o.members().size() != p.members().size()) {
                    return false;
                }
                for (var e : o.members().entrySet()) {
                    JsonTree.Node v = p.members().get(e.getKey());
                    if (v == null || !same(e.getValue(), v)) {
                        return false;
                    }
                }
                return true;
            }
            case Json2.Arr x: {
                if (!(b instanceof JsonTree.Arr y) || x.items().size() != y.items().size()) {
                    return false;
                }
                for (int i = 0; i < x.items().size(); i++) {
                    if (!same(x.items().get(i), y.items().get(i))) {
                        return false;
                    }
                }
                return true;
            }
            case Json2.Str s:
                return b instanceof JsonTree.Str t && s.value().equals(t.value());
            case Json2.Int i:
                return b instanceof JsonTree.Int j && i.value().equals(j.value());
            case Json2.Bool c:
                return b instanceof JsonTree.Bool d && c.value() == d.value();
            case Json2.Null n:
                return b instanceof JsonTree.Null;
        }
    }

    // ---- (a) a rewrite with any member order, white space and escapes ----

    static byte[] rewrite(Json2.Node n, Random rnd) {
        StringBuilder sb = new StringBuilder();
        ws(sb, rnd);
        write(sb, n, rnd, 0);
        ws(sb, rnd);
        return sb.toString().getBytes(StandardCharsets.UTF_8);
    }

    static final String[] WS = {"", "", "", " ", "  ", "\n", "\t", "\r\n", " \t\r\n "};

    static void ws(StringBuilder sb, Random rnd) {
        sb.append(WS[rnd.nextInt(WS.length)]);
    }

    static void write(StringBuilder sb, Json2.Node n, Random rnd, int depth) {
        switch (n) {
            case Json2.Obj o -> {
                List<String> keys = new ArrayList<>(o.members().keySet());
                java.util.Collections.shuffle(keys, rnd);
                sb.append('{');
                boolean first = true;
                for (String k : keys) {
                    if (!first) {
                        sb.append(',');
                    }
                    first = false;
                    ws(sb, rnd);
                    str(sb, k, rnd);
                    ws(sb, rnd);
                    sb.append(':');
                    ws(sb, rnd);
                    write(sb, o.members().get(k), rnd, depth + 1);
                    ws(sb, rnd);
                }
                sb.append('}');
            }
            case Json2.Arr a -> {
                sb.append('[');
                for (int i = 0; i < a.items().size(); i++) {
                    if (i > 0) {
                        sb.append(',');
                    }
                    ws(sb, rnd);
                    write(sb, a.items().get(i), rnd, depth + 1);
                    ws(sb, rnd);
                }
                sb.append(']');
            }
            case Json2.Str s -> str(sb, s.value(), rnd);
            case Json2.Int i -> sb.append(i.value());
            case Json2.Bool b -> sb.append(b.value());
            case Json2.Null x -> sb.append("null");
        }
    }

    static void str(StringBuilder sb, String s, Random rnd) {
        sb.append('"');
        int mode = rnd.nextInt(4);   // 0: canonical; 1: escape everything ASCII; 2: escape some; 3: \\/ and upper-case hex
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            boolean esc = mode == 1 || (mode == 2 && rnd.nextInt(4) == 0);
            if (c == '"') {
                sb.append("\\\"");
            } else if (c == '\\') {
                sb.append("\\\\");
            } else if (c == '/' && mode == 3) {
                sb.append("\\/");
            } else if (c < 0x20) {
                switch (c) {
                    case '\n' -> sb.append(rnd.nextBoolean() ? "\\n" : "\\u000a");
                    case '\t' -> sb.append(rnd.nextBoolean() ? "\\t" : "\\u0009");
                    case '\r' -> sb.append("\\r");
                    case '\b' -> sb.append("\\b");
                    case '\f' -> sb.append("\\f");
                    default -> sb.append(String.format(mode == 3 ? "\\u%04X" : "\\u%04x", (int) c));
                }
            } else if (esc && c < 0x80) {
                sb.append(String.format(mode == 3 ? "\\u%04X" : "\\u%04x", (int) c));
            } else if (esc && !Character.isSurrogate(c)) {
                sb.append(String.format("\\u%04x", (int) c));
            } else if (esc && Character.isHighSurrogate(c) && i + 1 < s.length()) {
                sb.append(String.format("\\u%04x\\u%04x", (int) c, (int) s.charAt(i + 1)));
                i++;
            } else {
                sb.append(c);
            }
        }
        sb.append('"');
    }

    // ---- (b) byte edits ----

    static final byte[] INTERESTING = "{}[]\",:\\/-0123456789.eE+ \t\n\r\u007f".getBytes(StandardCharsets.ISO_8859_1);

    static byte[] byteEdit(byte[] src, Random rnd) {
        byte[] b = src.clone();
        int edits = 1 + rnd.nextInt(3);
        for (int e = 0; e < edits; e++) {
            int at = rnd.nextInt(Math.max(1, b.length));
            switch (rnd.nextInt(6)) {
                case 0 -> b[at] = (byte) rnd.nextInt(256);
                case 1 -> b[at] = INTERESTING[rnd.nextInt(INTERESTING.length)];
                case 2 -> b = insert(b, at, new byte[] {INTERESTING[rnd.nextInt(INTERESTING.length)]});
                case 3 -> b = delete(b, at, 1 + rnd.nextInt(3));
                case 4 -> {
                    int len = 1 + rnd.nextInt(Math.min(40, b.length - at));
                    b = insert(b, at, Arrays.copyOfRange(b, at, at + len));
                }
                default -> b = insert(b, at, new byte[] {(byte) (0x80 + rnd.nextInt(0x80)), (byte) (0x80 + rnd.nextInt(0x80))});
            }
        }
        return b;
    }

    static byte[] insert(byte[] b, int at, byte[] what) {
        byte[] out = new byte[b.length + what.length];
        System.arraycopy(b, 0, out, 0, at);
        System.arraycopy(what, 0, out, at, what.length);
        System.arraycopy(b, at, out, at + what.length, b.length - at);
        return out;
    }

    static byte[] delete(byte[] b, int at, int n) {
        n = Math.min(n, b.length - at);
        byte[] out = new byte[b.length - n];
        System.arraycopy(b, 0, out, 0, at);
        System.arraycopy(b, at + n, out, at, b.length - at - n);
        return out;
    }

    // ---- (c) tree edits ----

    static byte[] treeEdit(Json2.Node tree, Random rnd) {
        Json2.Node copy = copy(tree);
        List<Json2.Node> nodes = new ArrayList<>();
        collect(copy, nodes);
        int edits = 1 + rnd.nextInt(2);
        for (int e = 0; e < edits; e++) {
            Json2.Node n = nodes.get(rnd.nextInt(nodes.size()));
            edit(n, rnd);
        }
        return rewrite(copy, rnd);
    }

    static void collect(Json2.Node n, List<Json2.Node> out) {
        out.add(n);
        if (n instanceof Json2.Obj o) {
            for (Json2.Node c : o.members().values()) {
                collect(c, out);
            }
        } else if (n instanceof Json2.Arr a) {
            for (Json2.Node c : a.items()) {
                collect(c, out);
            }
        }
    }

    static Json2.Node copy(Json2.Node n) {
        switch (n) {
            case Json2.Obj o -> {
                var m = new java.util.LinkedHashMap<String, Json2.Node>();
                for (var e : o.members().entrySet()) {
                    m.put(e.getKey(), copy(e.getValue()));
                }
                return new Json2.Obj(m);
            }
            case Json2.Arr a -> {
                List<Json2.Node> items = new ArrayList<>();
                for (Json2.Node c : a.items()) {
                    items.add(copy(c));
                }
                return new Json2.Arr(items);
            }
            default -> {
                return n;
            }
        }
    }

    static final String[] STRINGS = {"", "x", "I", "J", "Z", "[I", "[[J", "null", "0", "-0", "01", "2147483648", "-2147483648", "9223372036854775807", "ineg", "lcmp", "toBool", "cmp", "call", "elem", "field", "achates-ir/0.1", "p.A#f(II)I", "a\u0000", "é", "javac", "MONITOR", "FLOAT", "icmpeq", "isnull"};
    static final BigInteger[] INTS = {BigInteger.ZERO, BigInteger.ONE, BigInteger.valueOf(-1), BigInteger.valueOf(65535), BigInteger.valueOf(65536), BigInteger.valueOf(Integer.MAX_VALUE), BigInteger.valueOf(Integer.MIN_VALUE), BigInteger.valueOf(Long.MAX_VALUE), new BigInteger("18446744073709551616")};

    static void edit(Json2.Node n, Random rnd) {
        if (n instanceof Json2.Obj o) {
            List<String> keys = new ArrayList<>(o.members().keySet());
            if (keys.isEmpty()) {
                return;
            }
            String k = keys.get(rnd.nextInt(keys.size()));
            switch (rnd.nextInt(6)) {
                case 0 -> o.members().remove(k);
                case 1 -> o.members().put(k + "x", o.members().get(k));
                case 2 -> o.members().put(k, new Json2.Str(STRINGS[rnd.nextInt(STRINGS.length)]));
                case 3 -> o.members().put(k, new Json2.Int(INTS[rnd.nextInt(INTS.length)]));
                case 4 -> o.members().put(k, rnd.nextBoolean() ? new Json2.Null() : new Json2.Bool(rnd.nextBoolean()));
                default -> {
                    Json2.Node other = o.members().get(keys.get(rnd.nextInt(keys.size())));
                    o.members().put(k, copy(other));
                }
            }
        } else if (n instanceof Json2.Arr a && !a.items().isEmpty()) {
            int i = rnd.nextInt(a.items().size());
            switch (rnd.nextInt(4)) {
                case 0 -> a.items().remove(i);
                case 1 -> a.items().add(copy(a.items().get(i)));
                case 2 -> {
                    Json2.Node x = a.items().remove(i);
                    a.items().add(rnd.nextInt(a.items().size() + 1), x);
                }
                default -> a.items().set(i, new Json2.Str(STRINGS[rnd.nextInt(STRINGS.length)]));
            }
        }
    }

    @SuppressWarnings("unused")
    private static final Map<String, String> UNUSED = Map.of();
}
