// achates-fixture
// source: jvm-spec
// feature: BoolLogic
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// boolean &, | and ^ (non-short-circuit: iand, ior, ixor on 0 and 1), compound forms, and negation as `b ^ true`. There is no
// branch: && and || and ! compile to branches and belong to M2.
public final class BoolLogic {
    static boolean and(boolean a, boolean b) { return a & b; }
    static boolean or(boolean a, boolean b) { return a | b; }
    static boolean xor(boolean a, boolean b) { return a ^ b; }
    static boolean not(boolean a) { return a ^ true; }
    static boolean nand(boolean a, boolean b) { return (a & b) ^ true; }
    static boolean nor(boolean a, boolean b) { return (a | b) ^ true; }
    static boolean xnor(boolean a, boolean b) { return (a ^ b) ^ true; }
    static boolean andTrue(boolean a) { return a & true; }
    static boolean orFalse(boolean a) { return a | false; }
    static boolean andFalse(boolean a) { return a & false; }
    static boolean orTrue(boolean a) { return a | true; }
    static boolean three(boolean a, boolean b, boolean c) { return (a | b) & (c ^ true); }
    static boolean compound(boolean a, boolean b, boolean c) {
        boolean r = a;
        r &= b;
        r |= c;
        r ^= a;
        return r;
    }
    static boolean majority(boolean a, boolean b, boolean c) { return (a & b) | (a & c) | (b & c); }
}
