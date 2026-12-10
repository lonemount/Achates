import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import java.util.zip.Adler32;
import java.util.zip.CRC32;

/**
 * Reviewer tool for M8-T3b (a driver, not a fixture): the inputs on which the Lean side evaluates the reviewer's four
 * specifications (lean/ReviewM8T3b/Statements.lean, pinned there to the prover's theorems), and the value the JDK gives
 * each, checked first against the JVM's own run of the fixture's method.
 *
 *   java -cp <classes of tests/fixtures/java/tricky/{AlgoPopCount,AlgoCrcStep,AlgoAdler}.java and this> Oracle <vectors> <expected>
 *
 * Oracles, none of them the method under proof: popcount, Integer.bitCount; the CRC step, the table-driven step
 * (s >>> 8) ^ T[(s ^ x) & 0xff] with T read off java.util.zip.CRC32 (T[n] = ~crc32([n ^ 0xff]) ^ 0x00ffffff); CRC-32 of an
 * array, java.util.zip.CRC32; Adler-32, java.util.zip.Adler32. The JVM's popTricks, crc32Step, crc32 and adler32 must give
 * the same value on every input, and crc32(null) and adler32(null) must throw NullPointerException (the two `pre` on an
 * array exclude exactly null). Exit 0 when all agree, 1 on a disagreement (printed).
 * Vectors, one a line: "pop <int>", "step <int> <byte>", "crc <hex bytes>", "adler <hex bytes>"; expected: the value as
 * 8 lowercase hex digits (the int read unsigned), one a line, in the same order.
 */
public final class Oracle {
    private static final List<String> VEC = new ArrayList<>();
    private static final List<String> EXP = new ArrayList<>();
    private static int bad = 0;
    private static final int[] T = new int[256];
    private static Method popTricks, crc32Step, crc32, adler32;

    private static Method method(String cls, String name, Class<?>... ps) throws Exception {
        Method m = Class.forName(cls).getDeclaredMethod(name, ps);
        m.setAccessible(true);
        return m;
    }

    private static int call(Method m, Object... args) throws Exception {
        return (Integer) m.invoke(null, args);
    }

    private static String hex(byte[] d) {
        StringBuilder b = new StringBuilder(d.length * 2);
        for (byte x : d) b.append(String.format("%02x", x & 0xff));
        return b.toString();
    }

    private static void agree(String what, int lib, int jvm) {
        if (lib != jvm) {
            System.out.printf("DISAGREE %s: JDK %08x, JVM %08x%n", what, lib, jvm);
            bad++;
        }
    }

    private static void pop(int x) throws Exception {
        int lib = Integer.bitCount(x);
        agree("popTricks(" + x + ")", lib, call(popTricks, x));
        VEC.add("pop " + x);
        EXP.add(String.format("%08x", lib));
    }

    private static void step(int s, byte x) throws Exception {
        int lib = (s >>> 8) ^ T[(s ^ x) & 0xff];
        agree("crc32Step(" + s + ", " + x + ")", lib, call(crc32Step, s, x));
        VEC.add("step " + s + " " + x);
        EXP.add(String.format("%08x", lib));
    }

    private static void crc(byte[] d) throws Exception {
        CRC32 c = new CRC32();
        c.update(d);
        int lib = (int) c.getValue();
        agree("crc32(" + d.length + " bytes)", lib, call(crc32, (Object) d));
        VEC.add("crc " + hex(d));
        EXP.add(String.format("%08x", lib));
    }

    private static void adler(byte[] d) throws Exception {
        Adler32 c = new Adler32();
        c.update(d);
        int lib = (int) c.getValue();
        agree("adler32(" + d.length + " bytes)", lib, call(adler32, (Object) d));
        VEC.add("adler " + hex(d));
        EXP.add(String.format("%08x", lib));
    }

    private static void throwsNpe(Method m) throws Exception {
        try {
            int r = call(m, (Object) null);
            System.out.printf("DISAGREE %s(null) returned %08x, want NullPointerException%n", m.getName(), r);
            bad++;
        } catch (InvocationTargetException e) {
            if (!(e.getCause() instanceof NullPointerException)) {
                System.out.printf("DISAGREE %s(null) threw %s, want NullPointerException%n", m.getName(), e.getCause());
                bad++;
            }
        }
    }

    private static byte[] filled(int n, int b) {
        byte[] d = new byte[n];
        java.util.Arrays.fill(d, (byte) b);
        return d;
    }

    private static byte[] random(Random r, int n) {
        byte[] d = new byte[n];
        r.nextBytes(d);
        return d;
    }

    public static void main(String[] args) throws Exception {
        popTricks = method("tricky.AlgoPopCount", "popTricks", int.class);
        crc32Step = method("tricky.AlgoCrcStep", "crc32Step", int.class, byte.class);
        crc32 = method("tricky.AlgoCrcStep", "crc32", byte[].class);
        adler32 = method("tricky.AlgoAdler", "adler32", byte[].class);
        for (int n = 0; n < 256; n++) {
            CRC32 c = new CRC32();
            c.update(n ^ 0xff);
            T[n] = ~(int) c.getValue() ^ 0x00ffffff;
        }
        if (T[1] != 0x77073096 || T[128] != 0xedb88320 || T[255] != 0x2d02ef8d) {
            System.out.println("DISAGREE the table read off java.util.zip.CRC32 is not the published one");
            bad++;
        }
        Random r = new Random(20261026L);

        int[] ints = {0, 1, -1, 2, Integer.MIN_VALUE, Integer.MAX_VALUE, 0x55555555, 0xAAAAAAAA, 0x33333333, 0xCCCCCCCC,
            0x0F0F0F0F, 0xF0F0F0F0, 0x01010101, 0x80808080, 0x00FF00FF, 0xFF00FF00, 0x7F7F7F7F, 0xFFFF0000, 0x0000FFFF,
            0x12345678, 0xEDB88320, 0x80000001, 0xFFFFFFFE};
        for (int x : ints) pop(x);
        for (int k = 0; k < 32; k++) { pop(1 << k); pop(~(1 << k)); pop((1 << k) - 1); }
        for (int k = 0; k < 400; k++) pop(r.nextInt());

        byte[] bytes = {0, 1, 2, 0x55, 0x7f, (byte) 0x80, (byte) 0x81, (byte) 0xaa, (byte) 0xfe, (byte) 0xff};
        for (int s : ints) for (byte x : bytes) step(s, x);
        for (int k = 0; k < 256; k++) { step(0, (byte) k); step(-1, (byte) k); step(1 << (k & 31), (byte) k); }
        for (int k = 0; k < 400; k++) step(r.nextInt(), (byte) r.nextInt());

        byte[] check9 = "123456789".getBytes(StandardCharsets.US_ASCII);
        byte[] wiki = "Wikipedia".getBytes(StandardCharsets.US_ASCII);
        List<byte[]> arrays = new ArrayList<>();
        arrays.add(new byte[0]);
        arrays.add(check9);
        arrays.add(wiki);
        for (int k = 0; k < 256; k++) arrays.add(new byte[] {(byte) k});
        for (int k = 0; k < 64; k++) arrays.add(random(r, r.nextInt(300)));
        // Adler's sums wrap modulo 65521 (zlib defers the reduction for up to 5552 bytes of 0xff); the method reduces each step.
        for (int n : new int[] {5551, 5552, 5553, 65521, 65537}) { arrays.add(filled(n, 0xff)); arrays.add(filled(n, 0x80)); }
        arrays.add(random(r, 70000));
        for (byte[] d : arrays) { crc(d); adler(d); }

        throwsNpe(crc32);
        throwsNpe(adler32);

        Files.write(Path.of(args[0]), VEC, StandardCharsets.US_ASCII);
        Files.write(Path.of(args[1]), EXP, StandardCharsets.US_ASCII);
        System.out.printf("Oracle: %d inputs, %d disagreements%n", VEC.size(), bad);
        System.exit(bad == 0 ? 0 : 1);
    }
}
