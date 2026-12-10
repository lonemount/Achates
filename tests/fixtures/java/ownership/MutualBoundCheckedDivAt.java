// achates-fixture
// source: ownership-rule
// feature: MutualBoundCheckedDivAt
// compilers: javac, ecj
// milestone: M12
// covers: rule:fixpoint-block
// method: a(III[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, d in -9..9, len(a) in 8..12, elem(a) in -9..9
// method: entry(III[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..40, x in -50..50, d in -9..9, len(a) in 8..12, elem(a) in -9..9

package ownership;

// Two methods that call each other; `a` holds 64 divisions and 70 array reads. `entry` is outside.
public final class MutualBoundCheckedDivAt {
    static int a(int n, int x, int d, int[] a) {
        if (n <= 0) return x;
        int dd = (d | 1);
        x = x / dd + 1;
        x = x + a[(x & 7)] + 1;
        x = x / dd + 2;
        x = x + a[(x & 7)] + 2;
        x = x / dd + 3;
        x = x + a[(x & 7)] + 3;
        x = x / dd + 4;
        x = x + a[(x & 7)] + 4;
        x = x / dd + 5;
        x = x + a[(x & 7)] + 5;
        x = x / dd + 6;
        x = x + a[(x & 7)] + 6;
        x = x / dd + 7;
        x = x + a[(x & 7)] + 7;
        x = x / dd + 8;
        x = x + a[(x & 7)] + 8;
        x = x / dd + 9;
        x = x + a[(x & 7)] + 9;
        x = x / dd + 10;
        x = x + a[(x & 7)] + 10;
        x = x / dd + 11;
        x = x + a[(x & 7)] + 11;
        x = x / dd + 12;
        x = x + a[(x & 7)] + 12;
        x = x / dd + 13;
        x = x + a[(x & 7)] + 13;
        x = x / dd + 14;
        x = x + a[(x & 7)] + 14;
        x = x / dd + 15;
        x = x + a[(x & 7)] + 15;
        x = x / dd + 16;
        x = x + a[(x & 7)] + 16;
        x = x / dd + 17;
        x = x + a[(x & 7)] + 17;
        x = x / dd + 18;
        x = x + a[(x & 7)] + 18;
        x = x / dd + 19;
        x = x + a[(x & 7)] + 19;
        x = x / dd + 20;
        x = x + a[(x & 7)] + 20;
        x = x / dd + 21;
        x = x + a[(x & 7)] + 21;
        x = x / dd + 22;
        x = x + a[(x & 7)] + 22;
        x = x / dd + 23;
        x = x + a[(x & 7)] + 23;
        x = x / dd + 24;
        x = x + a[(x & 7)] + 24;
        x = x / dd + 25;
        x = x + a[(x & 7)] + 25;
        x = x / dd + 26;
        x = x + a[(x & 7)] + 26;
        x = x / dd + 27;
        x = x + a[(x & 7)] + 27;
        x = x / dd + 28;
        x = x + a[(x & 7)] + 28;
        x = x / dd + 29;
        x = x + a[(x & 7)] + 29;
        x = x / dd + 30;
        x = x + a[(x & 7)] + 30;
        x = x / dd + 31;
        x = x + a[(x & 7)] + 31;
        x = x / dd + 32;
        x = x + a[(x & 7)] + 32;
        x = x / dd + 33;
        x = x + a[(x & 7)] + 33;
        x = x / dd + 34;
        x = x + a[(x & 7)] + 34;
        x = x / dd + 35;
        x = x + a[(x & 7)] + 35;
        x = x / dd + 36;
        x = x + a[(x & 7)] + 36;
        x = x / dd + 37;
        x = x + a[(x & 7)] + 37;
        x = x / dd + 38;
        x = x + a[(x & 7)] + 38;
        x = x / dd + 39;
        x = x + a[(x & 7)] + 39;
        x = x / dd + 40;
        x = x + a[(x & 7)] + 40;
        x = x / dd + 41;
        x = x + a[(x & 7)] + 41;
        x = x / dd + 42;
        x = x + a[(x & 7)] + 42;
        x = x / dd + 43;
        x = x + a[(x & 7)] + 43;
        x = x / dd + 44;
        x = x + a[(x & 7)] + 44;
        x = x / dd + 45;
        x = x + a[(x & 7)] + 45;
        x = x / dd + 46;
        x = x + a[(x & 7)] + 46;
        x = x / dd + 47;
        x = x + a[(x & 7)] + 47;
        x = x / dd + 48;
        x = x + a[(x & 7)] + 48;
        x = x / dd + 49;
        x = x + a[(x & 7)] + 49;
        x = x / dd + 50;
        x = x + a[(x & 7)] + 50;
        x = x / dd + 1;
        x = x + a[(x & 7)] + 1;
        x = x / dd + 2;
        x = x + a[(x & 7)] + 2;
        x = x / dd + 3;
        x = x + a[(x & 7)] + 3;
        x = x / dd + 4;
        x = x + a[(x & 7)] + 4;
        x = x / dd + 5;
        x = x + a[(x & 7)] + 5;
        x = x / dd + 6;
        x = x + a[(x & 7)] + 6;
        x = x / dd + 7;
        x = x + a[(x & 7)] + 7;
        x = x / dd + 8;
        x = x + a[(x & 7)] + 8;
        x = x / dd + 9;
        x = x + a[(x & 7)] + 9;
        x = x / dd + 10;
        x = x + a[(x & 7)] + 10;
        x = x / dd + 11;
        x = x + a[(x & 7)] + 11;
        x = x / dd + 12;
        x = x + a[(x & 7)] + 12;
        x = x / dd + 13;
        x = x + a[(x & 7)] + 13;
        x = x / dd + 14;
        x = x + a[(x & 7)] + 14;
        x = x + a[(x & 7)] + 15;
        x = x + a[(x & 7)] + 16;
        x = x + a[(x & 7)] + 17;
        x = x + a[(x & 7)] + 18;
        x = x + a[(x & 7)] + 19;
        x = x + a[(x & 7)] + 20;
        return b(n - 1, x, d, a);
    }
    static int b(int n, int x, int d, int[] a) {
        if (n <= 0) return x;
        return a(n - 1, x + 1, d, a);
    }
    static int entry(int n, int x, int d, int[] a) {
        return a(n, x, d, a);
    }
}
