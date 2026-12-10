// achates-fixture
// source: ownership-rule
// feature: MutualBoundThroughAt
// compilers: javac, ecj
// milestone: M12
// covers: rule:fixpoint-block
// method: f0(II[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, len(a) in 8..12, elem(a) in -9..9
// method: mid(II[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, len(a) in 8..12, elem(a) in -9..9
// method: entry(II[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, len(a) in 8..12, elem(a) in -9..9

package ownership;

// A call cycle of 3 methods, each holding 59 array reads; `mid` calls a member and `entry` calls `mid` (outside the cycle).
public final class MutualBoundThroughAt {
    static int f0(int n, int x, int[] a) {
        if (n <= 0) return x;
        x = x + a[(x & 7)] + 1;
        x = x + a[(x & 7)] + 2;
        x = x + a[(x & 7)] + 3;
        x = x + a[(x & 7)] + 4;
        x = x + a[(x & 7)] + 5;
        x = x + a[(x & 7)] + 6;
        x = x + a[(x & 7)] + 7;
        x = x + a[(x & 7)] + 8;
        x = x + a[(x & 7)] + 9;
        x = x + a[(x & 7)] + 10;
        x = x + a[(x & 7)] + 11;
        x = x + a[(x & 7)] + 12;
        x = x + a[(x & 7)] + 13;
        x = x + a[(x & 7)] + 14;
        x = x + a[(x & 7)] + 15;
        x = x + a[(x & 7)] + 16;
        x = x + a[(x & 7)] + 17;
        x = x + a[(x & 7)] + 18;
        x = x + a[(x & 7)] + 19;
        x = x + a[(x & 7)] + 20;
        x = x + a[(x & 7)] + 21;
        x = x + a[(x & 7)] + 22;
        x = x + a[(x & 7)] + 23;
        x = x + a[(x & 7)] + 24;
        x = x + a[(x & 7)] + 25;
        x = x + a[(x & 7)] + 26;
        x = x + a[(x & 7)] + 27;
        x = x + a[(x & 7)] + 28;
        x = x + a[(x & 7)] + 29;
        x = x + a[(x & 7)] + 30;
        x = x + a[(x & 7)] + 31;
        x = x + a[(x & 7)] + 32;
        x = x + a[(x & 7)] + 33;
        x = x + a[(x & 7)] + 34;
        x = x + a[(x & 7)] + 35;
        x = x + a[(x & 7)] + 36;
        x = x + a[(x & 7)] + 37;
        x = x + a[(x & 7)] + 38;
        x = x + a[(x & 7)] + 39;
        x = x + a[(x & 7)] + 40;
        x = x + a[(x & 7)] + 41;
        x = x + a[(x & 7)] + 42;
        x = x + a[(x & 7)] + 43;
        x = x + a[(x & 7)] + 44;
        x = x + a[(x & 7)] + 45;
        x = x + a[(x & 7)] + 46;
        x = x + a[(x & 7)] + 47;
        x = x + a[(x & 7)] + 48;
        x = x + a[(x & 7)] + 49;
        x = x + a[(x & 7)] + 50;
        x = x + a[(x & 7)] + 1;
        x = x + a[(x & 7)] + 2;
        x = x + a[(x & 7)] + 3;
        x = x + a[(x & 7)] + 4;
        x = x + a[(x & 7)] + 5;
        x = x + a[(x & 7)] + 6;
        x = x + a[(x & 7)] + 7;
        x = x + a[(x & 7)] + 8;
        x = x + a[(x & 7)] + 9;
        return f1(n - 1, x, a);
    }
    static int f1(int n, int x, int[] a) {
        if (n <= 0) return x;
        x = x + a[(x & 7)] + 2;
        x = x + a[(x & 7)] + 3;
        x = x + a[(x & 7)] + 4;
        x = x + a[(x & 7)] + 5;
        x = x + a[(x & 7)] + 6;
        x = x + a[(x & 7)] + 7;
        x = x + a[(x & 7)] + 8;
        x = x + a[(x & 7)] + 9;
        x = x + a[(x & 7)] + 10;
        x = x + a[(x & 7)] + 11;
        x = x + a[(x & 7)] + 12;
        x = x + a[(x & 7)] + 13;
        x = x + a[(x & 7)] + 14;
        x = x + a[(x & 7)] + 15;
        x = x + a[(x & 7)] + 16;
        x = x + a[(x & 7)] + 17;
        x = x + a[(x & 7)] + 18;
        x = x + a[(x & 7)] + 19;
        x = x + a[(x & 7)] + 20;
        x = x + a[(x & 7)] + 21;
        x = x + a[(x & 7)] + 22;
        x = x + a[(x & 7)] + 23;
        x = x + a[(x & 7)] + 24;
        x = x + a[(x & 7)] + 25;
        x = x + a[(x & 7)] + 26;
        x = x + a[(x & 7)] + 27;
        x = x + a[(x & 7)] + 28;
        x = x + a[(x & 7)] + 29;
        x = x + a[(x & 7)] + 30;
        x = x + a[(x & 7)] + 31;
        x = x + a[(x & 7)] + 32;
        x = x + a[(x & 7)] + 33;
        x = x + a[(x & 7)] + 34;
        x = x + a[(x & 7)] + 35;
        x = x + a[(x & 7)] + 36;
        x = x + a[(x & 7)] + 37;
        x = x + a[(x & 7)] + 38;
        x = x + a[(x & 7)] + 39;
        x = x + a[(x & 7)] + 40;
        x = x + a[(x & 7)] + 41;
        x = x + a[(x & 7)] + 42;
        x = x + a[(x & 7)] + 43;
        x = x + a[(x & 7)] + 44;
        x = x + a[(x & 7)] + 45;
        x = x + a[(x & 7)] + 46;
        x = x + a[(x & 7)] + 47;
        x = x + a[(x & 7)] + 48;
        x = x + a[(x & 7)] + 49;
        x = x + a[(x & 7)] + 50;
        x = x + a[(x & 7)] + 1;
        x = x + a[(x & 7)] + 2;
        x = x + a[(x & 7)] + 3;
        x = x + a[(x & 7)] + 4;
        x = x + a[(x & 7)] + 5;
        x = x + a[(x & 7)] + 6;
        x = x + a[(x & 7)] + 7;
        x = x + a[(x & 7)] + 8;
        x = x + a[(x & 7)] + 9;
        x = x + a[(x & 7)] + 10;
        return f2(n - 1, x, a);
    }
    static int f2(int n, int x, int[] a) {
        if (n <= 0) return x;
        x = x + a[(x & 7)] + 3;
        x = x + a[(x & 7)] + 4;
        x = x + a[(x & 7)] + 5;
        x = x + a[(x & 7)] + 6;
        x = x + a[(x & 7)] + 7;
        x = x + a[(x & 7)] + 8;
        x = x + a[(x & 7)] + 9;
        x = x + a[(x & 7)] + 10;
        x = x + a[(x & 7)] + 11;
        x = x + a[(x & 7)] + 12;
        x = x + a[(x & 7)] + 13;
        x = x + a[(x & 7)] + 14;
        x = x + a[(x & 7)] + 15;
        x = x + a[(x & 7)] + 16;
        x = x + a[(x & 7)] + 17;
        x = x + a[(x & 7)] + 18;
        x = x + a[(x & 7)] + 19;
        x = x + a[(x & 7)] + 20;
        x = x + a[(x & 7)] + 21;
        x = x + a[(x & 7)] + 22;
        x = x + a[(x & 7)] + 23;
        x = x + a[(x & 7)] + 24;
        x = x + a[(x & 7)] + 25;
        x = x + a[(x & 7)] + 26;
        x = x + a[(x & 7)] + 27;
        x = x + a[(x & 7)] + 28;
        x = x + a[(x & 7)] + 29;
        x = x + a[(x & 7)] + 30;
        x = x + a[(x & 7)] + 31;
        x = x + a[(x & 7)] + 32;
        x = x + a[(x & 7)] + 33;
        x = x + a[(x & 7)] + 34;
        x = x + a[(x & 7)] + 35;
        x = x + a[(x & 7)] + 36;
        x = x + a[(x & 7)] + 37;
        x = x + a[(x & 7)] + 38;
        x = x + a[(x & 7)] + 39;
        x = x + a[(x & 7)] + 40;
        x = x + a[(x & 7)] + 41;
        x = x + a[(x & 7)] + 42;
        x = x + a[(x & 7)] + 43;
        x = x + a[(x & 7)] + 44;
        x = x + a[(x & 7)] + 45;
        x = x + a[(x & 7)] + 46;
        x = x + a[(x & 7)] + 47;
        x = x + a[(x & 7)] + 48;
        x = x + a[(x & 7)] + 49;
        x = x + a[(x & 7)] + 50;
        x = x + a[(x & 7)] + 1;
        x = x + a[(x & 7)] + 2;
        x = x + a[(x & 7)] + 3;
        x = x + a[(x & 7)] + 4;
        x = x + a[(x & 7)] + 5;
        x = x + a[(x & 7)] + 6;
        x = x + a[(x & 7)] + 7;
        x = x + a[(x & 7)] + 8;
        x = x + a[(x & 7)] + 9;
        x = x + a[(x & 7)] + 10;
        x = x + a[(x & 7)] + 11;
        return f0(n - 1, x, a);
    }
    static int mid(int n, int x, int[] a) {
        return f0(n, x, a) + 1;
    }
    static int entry(int n, int x, int[] a) {
        return mid(n, x, a) * 2;
    }
}
