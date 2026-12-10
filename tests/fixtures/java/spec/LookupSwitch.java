// achates-fixture
// source: jvm-spec
// feature: LookupSwitch
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: sparse
// method: viaShift
// bound: x in -2..34
// method: unsortedScaled
// bound: x in -8..14
// method: twoKeys
// method: viaBreak
// bound: x in -4..6
// method: negKeysScaled
// bound: x in -6..6

package spec;

// A switch over keys too far apart for a table is a `lookupswitch` (JVMS 6.5): the key/target pairs are sorted by key, whatever
// the source order is, and a value that matches none goes to `default`. `sparse` has keys 1, 100, 10000 and 1000000: the edge
// values reach 1 and the default. `viaShift` switches on `1 << x`, so a bounded `x` reaches every key and the shift count wraps
// at 32 (x = 32 is key 1 again, x = 31 is MIN, so a key that is a negative number is met). `unsortedScaled` writes its keys out of
// order and switches on `x * 100`. `twoKeys` is the smallest sparse switch. `viaBreak` ends the arms with `break` and uses the
// result after the switch. `negKeysScaled` has negative keys.
public final class LookupSwitch {
    static int sparse(int x) {
        switch (x) {
            case 1: return 10;
            case 100: return 20;
            case 10000: return 30;
            case 1000000: return 40;
            default: return -1;
        }
    }
    static int viaShift(int x) {
        switch (1 << x) {
            case 1: return 1;
            case 16: return 2;
            case 256: return 3;
            case 65536: return 4;
            case 1 << 30: return 5;
            case Integer.MIN_VALUE: return 6;
            default: return 0;
        }
    }
    static int unsortedScaled(int x) {
        switch (x * 100) {
            case 900: return 1;
            case 500: return 2;
            case 7000: return 3;
            case -400: return 4;
            case 200: return 5;
            default: return 0;
        }
    }
    static int twoKeys(int x) {
        switch (x) {
            case 0: return 5;
            case 1000: return 6;
            default: return 7;
        }
    }
    static int viaBreak(int x) {
        int r = 1;
        switch (x * 1000) {
            case 0: r = 10; break;
            case 3000: r = 20; break;
            case -2000: r = 30; break;
            case 5000: r = 40; break;
            default: r = -r;
        }
        return r * 3;
    }
    static int negKeysScaled(int x) {
        switch (x << 16) {
            case -196608: return 1;
            case -65536: return 2;
            case 0: return 3;
            case 131072: return 4;
            default: return 0;
        }
    }
}
