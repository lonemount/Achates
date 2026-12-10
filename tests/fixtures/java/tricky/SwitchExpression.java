// achates-fixture
// source: tricky-source
// feature: SwitchExpression
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-expression
// method: arrows
// bound: x in -1..5
// method: oldStyleYield
// bound: x in -1..4
// method: asLong
// bound: x in -1..4
// method: nestedExpression
// bound: a in -1..3, b in -1..3
// method: operandOfSum
// bound: x in -1..4

package tricky;

// Java 21 `switch` expressions: arrow cases (one value, several keys, a block with `yield`), colon cases with `yield`, a
// `long` result, one switch inside another, and a switch that is the right operand of `+`, so that a value (3) is on the
// operand stack when the switch starts. The compilers write an ordinary `tableswitch` or `lookupswitch`; none of them needs
// `invokedynamic` for an `int` selector.
public final class SwitchExpression {
    static int arrows(int x) {
        return switch (x) {
            case 0 -> 100;
            case 1, 2 -> 200;
            case 3 -> {
                int t = x * 7;
                yield t + 1;
            }
            default -> -1;
        };
    }
    static int oldStyleYield(int x) {
        int y = switch (x) {
            case 1:
                yield 5;
            case 2:
                yield 6;
            default:
                yield 7;
        };
        return y * 2;
    }
    static long asLong(int x) {
        return switch (x) {
            case 1 -> 10L;
            case 2 -> 1L << 40;
            case 3 -> {
                long v = x;
                yield v * v * 1000003L;
            }
            default -> -1L;
        };
    }
    static int nestedExpression(int a, int b) {
        return switch (a) {
            case 0 -> switch (b) {
                case 0 -> 1;
                case 1 -> 2;
                default -> 3;
            };
            case 1 -> b;
            default -> a + b;
        };
    }
    static int operandOfSum(int x) {
        return 3 + switch (x) {
            case 1 -> 10;
            case 2 -> 20;
            default -> 0;
        } * 2;
    }
}
