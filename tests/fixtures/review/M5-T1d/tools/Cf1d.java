import java.io.ByteArrayOutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * M5-T1d review: a class file written byte by byte from JVMS 21 section 4, not by ASM's writer, so that a {@code <clinit>} can carry what
 * no compiler writes and HotSpot still loads (a LineNumberTable entry inside an instruction, JVMS 4.7.12) or refuses (two Code
 * attributes, a LineNumberTable entry at code_length), and the code array is exactly the bytes given (a {@code wide}, an {@code ldc_w},
 * the pool tag of an operand).
 */
final class Cf1d {
    record Attr(int name, byte[] payload) {}
    record Member(int access, int name, int desc, List<Attr> attrs) {}

    private final ByteArrayOutputStream pool = new ByteArrayOutputStream();
    private int count = 1;
    private final Map<String, Integer> shared = new HashMap<>();
    final List<Member> fields = new ArrayList<>();
    final List<Member> methods = new ArrayList<>();

    private int entry(String key, byte[] body) {
        Integer have = shared.get(key);
        if (have != null) return have;
        pool.writeBytes(body);
        int i = count;
        count += body[0] == 5 || body[0] == 6 ? 2 : 1;
        shared.put(key, i);
        return i;
    }

    int utf(String s) {
        byte[] b = modified(s);
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        o.write(1); u2(o, b.length); o.writeBytes(b);
        return entry("U" + s, o.toByteArray());
    }
    int cls(String internal) { return entry("C" + internal, tagged(7, utf(internal))); }
    int nat(String name, String desc) { return entry("N" + name + "\0" + desc, tagged(12, utf(name), utf(desc))); }
    int fieldref(String owner, String name, String desc) { return entry("F" + owner + "\0" + name + "\0" + desc, tagged(9, cls(owner), nat(name, desc))); }
    int methodref(String owner, String name, String desc) { return entry("M" + owner + "\0" + name + "\0" + desc, tagged(10, cls(owner), nat(name, desc))); }
    int integer(int v) { ByteArrayOutputStream o = new ByteArrayOutputStream(); o.write(3); u4(o, v); return entry("I" + v, o.toByteArray()); }
    int floating(float v) { ByteArrayOutputStream o = new ByteArrayOutputStream(); o.write(4); u4(o, Float.floatToRawIntBits(v)); return entry("f" + v, o.toByteArray()); }
    int lng(long v) { ByteArrayOutputStream o = new ByteArrayOutputStream(); o.write(5); u4(o, (int) (v >>> 32)); u4(o, (int) v); return entry("J" + v, o.toByteArray()); }
    int string(String s) { return entry("S" + s, tagged(8, utf(s))); }

    private static byte[] tagged(int tag, int... u2s) {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        o.write(tag);
        for (int v : u2s) u2(o, v);
        return o.toByteArray();
    }

    Attr attr(String name, byte[] payload) { return new Attr(utf(name), payload); }

    /** A Code attribute: max_stack, max_locals, the code array as given, an empty exception table unless {@code handlers}, then {@code inner}. */
    Attr code(int maxStack, int maxLocals, byte[] code, int[][] handlers, List<Attr> inner) {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        u2(o, maxStack); u2(o, maxLocals); u4(o, code.length); o.writeBytes(code);
        u2(o, handlers.length);
        for (int[] h : handlers) { u2(o, h[0]); u2(o, h[1]); u2(o, h[2]); u2(o, h[3]); }
        attributes(o, inner);
        return attr("Code", o.toByteArray());
    }

    /** A LineNumberTable of {start_pc, line} pairs, as given. */
    Attr lines(int... pcLine) {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        u2(o, pcLine.length / 2);
        for (int v : pcLine) u2(o, v);
        return attr("LineNumberTable", o.toByteArray());
    }

    /** A LocalVariableTable with one entry. */
    Attr locals(int start, int length, String name, String desc, int index) {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        u2(o, 1); u2(o, start); u2(o, length); u2(o, utf(name)); u2(o, utf(desc)); u2(o, index);
        return attr("LocalVariableTable", o.toByteArray());
    }

    Attr constantValue(int index) { ByteArrayOutputStream o = new ByteArrayOutputStream(); u2(o, index); return attr("ConstantValue", o.toByteArray()); }

    void field(int access, String name, String desc, Attr... attrs) { fields.add(new Member(access, utf(name), utf(desc), List.of(attrs))); }
    void method(int access, String name, String desc, Attr... attrs) { methods.add(new Member(access, utf(name), utf(desc), List.of(attrs))); }

    byte[] build(int major, int access, String thisName, String superName, String... interfaces) {
        int self = cls(thisName), sup = cls(superName);
        int[] itfs = new int[interfaces.length];
        for (int i = 0; i < itfs.length; i++) itfs[i] = cls(interfaces[i]);
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        u4(o, 0xCAFEBABE); u2(o, 0); u2(o, major);
        u2(o, count); o.writeBytes(pool.toByteArray());
        u2(o, access); u2(o, self); u2(o, sup);
        u2(o, itfs.length);
        for (int i : itfs) u2(o, i);
        for (List<Member> ms : List.of(fields, methods)) {
            u2(o, ms.size());
            for (Member m : ms) { u2(o, m.access()); u2(o, m.name()); u2(o, m.desc()); attributes(o, m.attrs()); }
        }
        u2(o, 0);
        return o.toByteArray();
    }

    static void attributes(ByteArrayOutputStream o, List<Attr> attrs) {
        u2(o, attrs.size());
        for (Attr a : attrs) { u2(o, a.name()); u4(o, a.payload().length); o.writeBytes(a.payload()); }
    }

    static byte[] modified(String s) {
        ByteArrayOutputStream o = new ByteArrayOutputStream();
        for (char c : s.toCharArray()) {
            if (c >= 1 && c <= 0x7f) o.write(c);
            else if (c <= 0x7ff) { o.write(0xc0 | (c >> 6)); o.write(0x80 | (c & 0x3f)); }
            else { o.write(0xe0 | (c >> 12)); o.write(0x80 | ((c >> 6) & 0x3f)); o.write(0x80 | (c & 0x3f)); }
        }
        return o.toByteArray();
    }

    static void u2(ByteArrayOutputStream o, int v) { o.write(v >> 8); o.write(v); }
    static void u4(ByteArrayOutputStream o, int v) { o.write(v >>> 24); o.write(v >> 16); o.write(v >> 8); o.write(v); }

    /** Bytes of a code array: ints 0..255 each, and {@code u2(x)}/{@code s2(x)} pairs written by the caller. */
    static byte[] bytes(int... b) { byte[] r = new byte[b.length]; for (int i = 0; i < b.length; i++) r[i] = (byte) b[i]; return r; }
    static int hi(int v) { return (v >> 8) & 0xff; }
    static int lo(int v) { return v & 0xff; }
    static byte[] ascii(String s) { return s.getBytes(StandardCharsets.US_ASCII); }
}
