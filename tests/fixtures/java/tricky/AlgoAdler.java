// achates-fixture
// source: tricky-source
// feature: AlgoAdler
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:checksum-loop, pitfall:signed-bytes, pitfall:rem-sign@int

package tricky;

// Adler-32 over a `byte[]` (RFC 1950): `a` is 1 plus the sum of the bytes and `b` the sum of the successive `a`, both modulo
// 65521, the result `(b << 16) | a`. Each byte is read as unsigned with `& 0xff`. `adler32Signed` leaves the mask out, so a byte
// above 127 is negative, `a` can go below zero, and `%` keeps the dividend's sign: the result is another number, which the
// model must match bit for bit. `adler32Range` runs over `d[off .. off + len)` and throws ArrayIndexOutOfBoundsException for a
// range outside the array. `fletcher16` is the same loop modulo 255 with two 8-bit sums, `adlerLong` keeps the sums in
// `long`, and `adlerStep` is one byte of the loop with the state passed in and out as one `int`.
public final class AlgoAdler {
    static int adler32(byte[] d) {
        int a = 1;
        int b = 0;
        for (int i = 0; i < d.length; i++) {
            a = (a + (d[i] & 0xff)) % 65521;
            b = (b + a) % 65521;
        }
        return (b << 16) | a;
    }
    static int adler32Signed(byte[] d) {
        int a = 1;
        int b = 0;
        for (int i = 0; i < d.length; i++) {
            a = (a + d[i]) % 65521;
            b = (b + a) % 65521;
        }
        return (b << 16) | a;
    }
    static int adler32Range(byte[] d, int off, int len) {
        int a = 1;
        int b = 0;
        for (int i = off; i < off + len; i++) {
            a = (a + (d[i] & 0xff)) % 65521;
            b = (b + a) % 65521;
        }
        return (b << 16) | a;
    }
    static int fletcher16(byte[] d) {
        int s1 = 0;
        int s2 = 0;
        for (byte x : d) {
            s1 = (s1 + (x & 0xff)) % 255;
            s2 = (s2 + s1) % 255;
        }
        return (s2 << 8) | s1;
    }
    static long adlerLong(byte[] d) {
        long a = 1;
        long b = 0;
        for (int i = 0; i < d.length; i++) {
            a = (a + (d[i] & 0xffL)) % 65521L;
            b = (b + a) % 65521L;
        }
        return (b << 16) | a;
    }
    static int adlerStep(int state, byte x) {
        int a = state & 0xffff;
        int b = state >>> 16;
        a = (a + (x & 0xff)) % 65521;
        b = (b + a) % 65521;
        return (b << 16) | a;
    }
}
