// achates-fixture
// source: jvm-spec
// feature: ArithNested
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Expression trees that mix the operations, so that stack elimination and the order of evaluation show. A zero divisor is
// allowed in the methods named *Div. The *Order methods change a local inside the expression (iinc, dup): the left operand is
// evaluated first.
public final class ArithNested {
    static int tree(int a, int b, int c, int d) {
        return (a + b) * (c - d) - (a * c) + -(b - d) * (a + c * d);
    }

    static long treeL(long a, long b, long c, long d) {
        return (a + b) * (c - d) - (a * c) + -(b - d) * (a + c * d);
    }

    static int treeDiv(int a, int b, int c, int d) {
        return (a + b) / (c - d) + (a * b) % (c + d | 1) - a / (b | 1);
    }

    static long treeDivL(long a, long b, long c, long d) {
        return (a + b) / (c - d) + (a * b) % (c + d | 1L) - a / (b | 1L);
    }

    static int deep(int a, int b) {
        return ((((a + 1) * 2 - b) * 3 + a) * 4 - ((b - 5) * (a + 6))) + (((a ^ b) - (a & b)) + ((a | b) * 2));
    }

    static long mixedWidth(int a, long b, int c) {
        return a * (long) c + b * a - (b + c) * (long) (a - c);
    }

    static int orderPost(int x) { return x++ * 10 + x++; }
    static int orderPre(int x) { return ++x * 10 + ++x; }
    static int orderMixed(int x) { return x + x++ + x; }
    static int orderAssign(int x) { return (x = x + 1) * 2 + x; }
    static long orderAssignL(long x) { return (x = x * 3) - x; }
}
