// achates-fixture
// source: promoted:review-M1-T1a
// feature: Slots
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package review;

// Reviewer fixture (M1-T1a): L1, one IR local per (slot, type). javac gives slot 1 to `y` (int),
// then `z` (long, slots 1-2), then `w` (int): `y` and `w` are one IR local, named by the
// LocalVariableTable entry that starts after the first store (`y`); `z` is another, of type `J`.
// `same` has the two ints only. A lifter that keys locals by LocalVariableTable entry, or by slot
// alone, gives another document.
public class Slots {
    public static long slots(int a) { { int y = a + 1; a = y; } { long z = a; a = (int) z; } { int w = a * 2; a = w; } return a; }
    public static int same(int a) { { int y = a + 1; a = y; } { int w = a * 2; a = w; } return a; }
}
