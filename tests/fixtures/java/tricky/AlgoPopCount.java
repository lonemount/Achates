// achates-fixture
// source: tricky-source
// feature: AlgoPopCount
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:algo-popcount@int, tricky:algo-popcount@long

package tricky;

// Population count three ways: by testing the low bit, by clearing the lowest set bit (Kernighan), and by the parallel
// bit tricks (masks, shifts and a multiply); on int and on long. Each ends in at most 64 turns. The tricks use hex constants
// with the sign bit set (0xF0F0F0F0 is negative) and `>>>`.
public final class AlgoPopCount {
    static int popLoop(int x) {
        int c = 0;
        while (x != 0) {
            c += x & 1;
            x >>>= 1;
        }
        return c;
    }
    static int popKernighan(int x) {
        int c = 0;
        while (x != 0) {
            x &= x - 1;
            c++;
        }
        return c;
    }
    static int popTricks(int x) {
        x = x - ((x >>> 1) & 0x55555555);
        x = (x & 0x33333333) + ((x >>> 2) & 0x33333333);
        x = (x + (x >>> 4)) & 0x0F0F0F0F;
        return (x * 0x01010101) >>> 24;
    }
    static int popLong(long x) {
        int c = 0;
        while (x != 0) {
            c += (int) (x & 1L);
            x >>>= 1;
        }
        return c;
    }
    static int popLongTricks(long x) {
        x = x - ((x >>> 1) & 0x5555555555555555L);
        x = (x & 0x3333333333333333L) + ((x >>> 2) & 0x3333333333333333L);
        x = (x + (x >>> 4)) & 0x0F0F0F0F0F0F0F0FL;
        return (int) ((x * 0x0101010101010101L) >>> 56);
    }
    static boolean sameCount(int a, int b) { return popKernighan(a) == popTricks(b); }
}
