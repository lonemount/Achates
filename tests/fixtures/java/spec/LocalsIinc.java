// achates-fixture
// source: jvm-spec
// feature: LocalsIinc
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// iinc with deltas 1, -1, 127, -128 (the ends of the byte range), and a repeated `i += k`; on a parameter and on a local; as a
// statement and inside an expression (post- and pre-increment, which differ in the value they give).
public final class LocalsIinc {
    static int inc1(int x) { x++; return x; }
    static int dec1(int x) { x--; return x; }
    static int inc127(int x) { x += 127; return x; }
    static int decM128(int x) { x -= 128; return x; }
    static int addM128(int x) { x += -128; return x; }
    static int sub127(int x) { x -= 127; return x; }
    static int repeated(int x) { x += 5; x += 5; x += 5; x += 5; return x; }
    static int upAndDown(int x) { x += 100; x -= 100; x++; x--; return x; }
    static int onLocal(int x) {
        int y = x;
        y += 3;
        y -= 4;
        y++;
        return y * 2 + x;
    }
    static int postValue(int x) { return x++; }
    static int preValue(int x) { return ++x; }
    static int postThenRead(int x) { int a = x++; return a * 1000 + x; }
    static int preThenRead(int x) { int a = ++x; return a * 1000 + x; }
    static int postPre(int x) {
        int a = x++;
        int b = ++x;
        return a * 100 + b;
    }
    static int twoCounters(int x, int y) {
        x += 1;
        y -= 1;
        x += y;
        y += x;
        return x ^ y;
    }
    static long incWithLong(long a, int i) {
        i++;
        a += i;
        i += 2;
        return a + i;
    }
}
