// achates-fixture
// source: tricky-source
// feature: AlgoCrcStep
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:checksum-loop, pitfall:signed-bytes, pitfall:shift-mask@int, pitfall:shift-mask@long, tricky:narrow-compound

package tricky;

// Table-free CRCs over a `byte[]`: eight shift-and-xor steps per byte. `crc32` is the reflected CRC-32 (polynomial 0xEDB88320,
// start and final value inverted) with the conditional xor written as a mask, `0xEDB88320 & -(crc & 1)`; `crc32Branch` writes it
// as an `if`; `crc32Signed` forgets the `& 0xff` and xors the sign-extended byte (a byte above 127 changes the high bits, so the
// result differs from the real CRC and the model must match the JVM's). `crc32Step` is one byte with the state passed in.
// `crc16` is CRC-16/CCITT-FALSE on `int` with explicit masks, `crc8` keeps its state in a `byte` (the compound `crc ^= x` and the
// cast hide the i2b) and `crc64` is the reflected CRC-64/XZ in `long` (`>>>` of a long, `lneg`, a 64-bit constant).
public final class AlgoCrcStep {
    static int crc32(byte[] d) {
        int crc = ~0;
        for (int i = 0; i < d.length; i++) {
            crc ^= d[i] & 0xff;
            for (int k = 0; k < 8; k++) { crc = (crc >>> 1) ^ (0xEDB88320 & -(crc & 1)); }
        }
        return ~crc;
    }
    static int crc32Branch(byte[] d) {
        int crc = -1;
        for (int i = 0; i < d.length; i++) {
            crc ^= d[i] & 0xff;
            for (int k = 0; k < 8; k++) {
                if ((crc & 1) != 0) { crc = (crc >>> 1) ^ 0xEDB88320; } else { crc >>>= 1; }
            }
        }
        return ~crc;
    }
    static int crc32Signed(byte[] d) {
        int crc = ~0;
        for (int i = 0; i < d.length; i++) {
            crc ^= d[i];
            for (int k = 0; k < 8; k++) { crc = (crc >>> 1) ^ (0xEDB88320 & -(crc & 1)); }
        }
        return ~crc;
    }
    static int crc32Step(int crc, byte x) {
        crc ^= x & 0xff;
        for (int k = 0; k < 8; k++) { crc = (crc >>> 1) ^ (0xEDB88320 & -(crc & 1)); }
        return crc;
    }
    static int crc16(byte[] d) {
        int crc = 0xFFFF;
        for (int i = 0; i < d.length; i++) {
            crc ^= (d[i] & 0xff) << 8;
            for (int k = 0; k < 8; k++) {
                if ((crc & 0x8000) != 0) { crc = ((crc << 1) ^ 0x1021) & 0xFFFF; } else { crc = (crc << 1) & 0xFFFF; }
            }
        }
        return crc;
    }
    static byte crc8(byte[] d) {
        byte crc = 0;
        for (int i = 0; i < d.length; i++) {
            crc ^= d[i];
            for (int k = 0; k < 8; k++) {
                if ((crc & 0x80) != 0) { crc = (byte) ((crc << 1) ^ 0x07); } else { crc = (byte) (crc << 1); }
            }
        }
        return crc;
    }
    static long crc64(byte[] d) {
        long crc = ~0L;
        for (int i = 0; i < d.length; i++) {
            crc ^= d[i] & 0xffL;
            for (int k = 0; k < 8; k++) { crc = (crc >>> 1) ^ (0xC96C5795D7870F42L & -(crc & 1L)); }
        }
        return ~crc;
    }
}
