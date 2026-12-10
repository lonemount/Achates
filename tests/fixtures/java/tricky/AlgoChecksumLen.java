// achates-fixture
// source: tricky-source
// feature: AlgoChecksumLen
// compilers: javac, ecj
// milestone: M8
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-checksum-len, tricky:checksum-loop, pitfall:remainder-sign@int, pitfall:remainder-sign@long, rule:params-borrowed

package tricky;

// Theorem targets for checksums over `int[]` and `long[]` of length 0, 1 and more (M8-F1). `adlerInts` is the Adler-32 loop over
// the low byte of each element (initial state a = 1, b = 0, so the empty array gives 1); `adlerSigned` leaves the mask out, so
// `%` keeps a negative dividend's sign and the sums can go negative; `fletcherLongs` is Fletcher-16 over the low byte of each
// `long`; `crcStep` is one byte of the table-free reflected CRC-32 (polynomial 0xEDB88320: eight shift-and-conditional-xor
// rounds); `crc32` folds `crcStep` over the low bytes of an `int[]` with the usual initial and final inversion, so the empty
// array gives 0; `crcStepLong` and `crc64` are the same with the reflected polynomial 0xC96C5795D7870F42 over a `long[]`;
// `rollHash` rotates left by 5 and xors. A proof states a loop invariant (the state after `k` elements is the state of the
// first `k`) or the value for the empty array and for one element.
public final class AlgoChecksumLen {
    static int adlerInts(int[] a) {
        int s1 = 1;
        int s2 = 0;
        for (int i = 0; i < a.length; i++) {
            s1 = (s1 + (a[i] & 0xff)) % 65521;
            s2 = (s2 + s1) % 65521;
        }
        return (s2 << 16) | s1;
    }
    static int adlerSigned(int[] a) {
        int s1 = 1;
        int s2 = 0;
        for (int i = 0; i < a.length; i++) {
            s1 = (s1 + a[i]) % 65521;
            s2 = (s2 + s1) % 65521;
        }
        return (s2 << 16) | s1;
    }
    static int fletcherLongs(long[] a) {
        int s1 = 0;
        int s2 = 0;
        for (int i = 0; i < a.length; i++) {
            s1 = (s1 + (int) (a[i] & 0xffL)) % 255;
            s2 = (s2 + s1) % 255;
        }
        return (s2 << 8) | s1;
    }
    static int crcStep(int crc, int b) {
        crc ^= b & 0xff;
        for (int k = 0; k < 8; k++) {
            crc = (crc >>> 1) ^ (0xEDB88320 & -(crc & 1));
        }
        return crc;
    }
    static int crc32(int[] a) {
        int crc = ~0;
        for (int i = 0; i < a.length; i++) {
            crc = crcStep(crc, a[i]);
        }
        return ~crc;
    }
    static long crcStepLong(long crc, long b) {
        crc ^= b & 0xffL;
        for (int k = 0; k < 8; k++) {
            crc = (crc >>> 1) ^ (0xC96C5795D7870F42L & -(crc & 1L));
        }
        return crc;
    }
    static long crc64(long[] a) {
        long crc = ~0L;
        for (int i = 0; i < a.length; i++) {
            crc = crcStepLong(crc, a[i]);
        }
        return ~crc;
    }
    static int rollHash(int[] a) {
        int h = 0;
        for (int i = 0; i < a.length; i++) {
            h = ((h << 5) | (h >>> 27)) ^ a[i];
        }
        return h;
    }
}
