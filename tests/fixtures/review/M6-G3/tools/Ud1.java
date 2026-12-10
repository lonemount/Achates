package achates.lift;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Random;
import org.objectweb.asm.ClassReader;

/**
 * UD1 by construction (docs/ir-spec.md 2.6 CF1; docs/notes/m6-g3.md, UD1): the product's reader on one CONSTANT_Utf8 entry E of
 * every shape, against two things that are not the product:
 * <ul>
 * <li>the pinned ASM itself (ClassReader.readClass on a CONSTANT_Class that names E), re-encoded by JVMS 4.4.7: CF1's definition.
 *     The product must stop with CF1 exactly when that re-encoding is not E's bytes, and read the class otherwise;</li>
 * <li>the reader before UD1 (ClassFilesPre, main's ClassFiles.java at 4cf7bbbab): for an entry whose characters all lie inside it
 *     the product's outcome and message are the old reader's, byte for byte; for an entry cut inside a character the old reader
 *     said `a structure is cut short ...` and the product says CF1 with the comparison's own message, and nothing else moves.</li>
 * </ul>
 * The class around E is written by hand (DataOutputStream), never by ASM. E is every byte string of length 0 to 2 under three
 * tails, a structured sweep of length 3, and random strings of length 3 to 9 over the bytes that matter to the width rule.
 * Usage: java achates.lift.Ud1 [--first] [--quick | --full3] (--full3: every three-byte entry alone, 16.7 million). The reader under test is whatever `achates.lift.ClassFiles` the class path
 * loads first: a planted copy first on the class path is the plant (run.sh).
 */
public final class Ud1 {
    private Ud1() {}

    private static final String ID = "p.U";
    private static final int ENTRY = 5; // the index of E in the pool below
    private static final String CF1 = ID + ": the class file cannot be read: CF1: CONSTANT_Utf8 #" + ENTRY + " is not standard modified UTF-8";
    private static final String CUT = ID + ": the class file cannot be read: a structure is cut short or its lengths are inconsistent";

    enum Kind { OK, CF1, CUT, OTHER, INTERNAL, ERROR }
    record Read(Kind kind, String message) {}

    /**
     * pool: 1 utf8 p/U, 2 class 1, 3 utf8 java/lang/Object, 4 class 3, 5 utf8 E, 6 utf8 tail, 7 class 5; no member, no attribute. The tail
     * (a standard entry) is the bytes that ASM's decoding of a cut E runs into, after the tail's own tag and length.
     */
    static byte[] klass(byte[] e, byte[] tail, int major) {
        try {
            ByteArrayOutputStream bytes = new ByteArrayOutputStream();
            DataOutputStream out = new DataOutputStream(bytes);
            out.writeInt(0xcafebabe);
            out.writeShort(0);
            out.writeShort(major);
            out.writeShort(8);
            utf(out, "p/U".getBytes(StandardCharsets.US_ASCII));
            out.writeByte(7); out.writeShort(1);
            utf(out, "java/lang/Object".getBytes(StandardCharsets.US_ASCII));
            out.writeByte(7); out.writeShort(3);
            utf(out, e);
            utf(out, tail);
            out.writeByte(7); out.writeShort(ENTRY);
            out.writeShort(0x0021); out.writeShort(2); out.writeShort(4);
            out.writeShort(0); out.writeShort(0); out.writeShort(0); out.writeShort(0);
            out.flush();
            return bytes.toByteArray();
        } catch (IOException impossible) {
            throw new AssertionError(impossible);
        }
    }

    private static void utf(DataOutputStream out, byte[] b) throws IOException {
        out.writeByte(1); out.writeShort(b.length); out.write(b);
    }

    static Read classify(Throwable t) {
        if (t instanceof LiftFailure f) {
            String m = f.getMessage();
            if (f.internal()) return new Read(Kind.INTERNAL, m);
            if (m.equals(CF1)) return new Read(Kind.CF1, m);
            if (m.equals(CUT)) return new Read(Kind.CUT, m);
            return new Read(Kind.OTHER, m);
        }
        return new Read(Kind.ERROR, t.toString());
    }

    static Read product(byte[] bytes) {
        try {
            ClassFiles.parse(ID, bytes);
            return new Read(Kind.OK, "");
        } catch (Throwable t) {
            return classify(t);
        }
    }

    static Read pre(byte[] bytes) {
        try {
            ClassFilesPre.parse(ID, bytes);
            return new Read(Kind.OK, "");
        } catch (Throwable t) {
            return classify(t);
        }
    }

    /** The pinned ASM's own decoding of E: readUTF8 at CONSTANT_Class #7's name_index follows it to #5 and decodes it with ClassReader.readUtf. */
    static String asm(byte[] bytes) {
        ClassReader r = new ClassReader(bytes);
        return r.readUTF8(r.getItem(7), new char[r.getMaxStringLength() + 8]);
    }

    /** JVMS 4.4.7: the standard modified UTF-8 of s. */
    static byte[] encode(String s) {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c >= 1 && c <= 0x7f) out.write(c);
            else if (c <= 0x7ff) { out.write(0xc0 | (c >> 6)); out.write(0x80 | (c & 0x3f)); }
            else { out.write(0xe0 | (c >> 12)); out.write(0x80 | ((c >> 6) & 0x3f)); out.write(0x80 | (c & 0x3f)); }
        }
        return out.toByteArray();
    }

    /** ASM 9.10.1 readUtf's widths (0xxxxxxx one, 110xxxxx two, any other byte three): does a character run past E's end? */
    static boolean cut(byte[] e) {
        int i = 0;
        while (i < e.length) {
            int b = e[i] & 0xff;
            int w = (b & 0x80) == 0 ? 1 : (b & 0xe0) == 0xc0 ? 2 : 3;
            if (i + w > e.length) return true;
            i += w;
        }
        return false;
    }

    /** Standard entries (CF1 holds for them), so the reader's outcome is E's alone; what follows E is `01 <length>` then these. */
    static final byte[][] TAILS = {
        "tail".getBytes(StandardCharsets.US_ASCII), {}, {(byte) 0xc2, (byte) 0x80, (byte) 0xc0, (byte) 0x80}, {(byte) 0xef, (byte) 0xbf, (byte) 0xbf, 0x41}
    };
    static final int[] ALPHABET = {0x00, 0x01, 0x41, 0x7f, 0x80, 0x81, 0xa0, 0xbf, 0xc0, 0xc1, 0xc2, 0xdf, 0xe0, 0xe1, 0xed, 0xef, 0xf0, 0xf4, 0xf8, 0xff};

    static List<byte[]> inputs(boolean quick, boolean full3) {
        List<byte[]> all = new ArrayList<>();
        if (full3) {
            for (int a = 0; a < 256; a++) for (int b = 0; b < 256; b++) for (int c = 0; c < 256; c++) all.add(new byte[] {(byte) a, (byte) b, (byte) c});
            return all;
        }
        all.add(new byte[0]);
        for (int a = 0; a < 256; a++) all.add(new byte[] {(byte) a});
        for (int a = 0; a < 256; a++) for (int b = 0; b < 256; b++) all.add(new byte[] {(byte) a, (byte) b});
        int[] second = quick ? new int[] {0x00, 0x41, 0x80, 0xbf, 0xc2, 0xe2, 0xf0} : ALPHABET;
        for (int a = 0; a < 256; a++) for (int b : second) for (int c : ALPHABET) all.add(new byte[] {(byte) a, (byte) b, (byte) c});
        Random random = new Random(0x6633L);
        int n = quick ? 20_000 : 300_000;
        for (int i = 0; i < n; i++) {
            byte[] e = new byte[3 + random.nextInt(7)];
            for (int j = 0; j < e.length; j++) e[j] = (byte) (random.nextInt(4) == 0 ? random.nextInt(256) : ALPHABET[random.nextInt(ALPHABET.length)]);
            all.add(e);
        }
        return all;
    }

    static String hex(byte[] b) {
        StringBuilder sb = new StringBuilder();
        for (byte x : b) sb.append(String.format("%02x", x & 0xff));
        return sb.length() == 0 ? "(empty)" : sb.toString();
    }

    public static void main(String[] args) throws Exception {
        boolean first = Arrays.asList(args).contains("--first");
        boolean quick = Arrays.asList(args).contains("--quick");
        boolean full3 = Arrays.asList(args).contains("--full3");
        List<byte[]> inputs = inputs(quick, full3);
        long[] byKind = new long[Kind.values().length];
        long cases = 0, cuts = 0, fails = 0, moved = 0;
        long[] byLength = new long[10];
        for (byte[] e : inputs) {
            int tails = e.length <= 2 ? TAILS.length : 1;
            for (int t = 0; t < tails; t++) {
                byte[] tail = TAILS[e.length <= 2 ? t : (e[0] & 3)];
                byte[] bytes = klass(e, tail, 52);
                cases++;
                byLength[e.length]++;
                String decoded = asm(bytes);
                boolean eq = Arrays.equals(encode(decoded), e);
                boolean cut = cut(e);
                Read p = product(bytes);
                Read q = pre(bytes);
                byKind[p.kind().ordinal()]++;
                if (cut) cuts++;
                List<String> problems = new ArrayList<>();
                // 1. CF1 by its definition: the product stops with CF1 iff ASM's decoding re-encoded is not E (and reads the class otherwise).
                Kind want = eq ? Kind.OK : Kind.CF1;
                if (p.kind() != want) problems.add("product " + p.kind() + " (" + p.message() + "), CF1 by ASM's decoding says " + want);
                // 2. UD1's claim: an entry cut inside a character is never its re-encoding.
                if (cut && eq) problems.add("cut inside a character yet ASM's decoding re-encodes to E");
                // 3. The reader before UD1, as the note describes it: CUT where the product says CF1 for a cut entry, else the same.
                Kind wantPre = eq ? Kind.OK : cut ? Kind.CUT : Kind.CF1;
                if (q.kind() != wantPre) problems.add("the reader before UD1 " + q.kind() + " (" + q.message() + "), expected " + wantPre);
                // 4. Nothing else moved: outside the cut entries the message is the old reader's, byte for byte.
                if (!cut && !p.message().equals(q.message())) problems.add("message moved: '" + p.message() + "' was '" + q.message() + "'");
                if (cut && p.kind() == Kind.CF1 && q.kind() == Kind.CUT) moved++;
                if (!problems.isEmpty()) {
                    fails++;
                    System.out.println("FAIL E=" + hex(e) + " tail=" + hex(tail) + " asm=" + hex(encode(decoded)) + " cut=" + cut + ": " + String.join("; ", problems));
                    if (first) break;
                }
            }
            if (first && fails > 0) break;
        }
        System.out.println("sum cases " + cases + " cut " + cuts + " moved " + moved + " ok " + byKind[Kind.OK.ordinal()] + " cf1 " + byKind[Kind.CF1.ordinal()]
                + " other " + (byKind[Kind.CUT.ordinal()] + byKind[Kind.OTHER.ordinal()]) + " internal " + byKind[Kind.INTERNAL.ordinal()]
                + " error " + byKind[Kind.ERROR.ordinal()]);
        StringBuilder lengths = new StringBuilder("sum lengths");
        for (int i = 0; i < byLength.length; i++) if (byLength[i] > 0) lengths.append(' ').append(i).append(':').append(byLength[i]);
        System.out.println(lengths);
        System.out.println(fails == 0 ? "ok   UD1: CF1 iff ASM's decoding re-encoded is not the entry; cut entries moved from the structure failure to CF1 and nothing else moved"
                : "FAIL UD1: " + fails + " case(s)");
        System.exit(fails == 0 ? 0 : 1);
    }
}
