// achates-fixture
// source: ownership-rule
// feature: MutualBoundTvLoopResultsPast
// compilers: javac, ecj
// milestone: M12
// covers: rule:fixpoint-block
// method: run(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, a in -50..50
// method: entry(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, a in -50..50

package ownership;

// One method: a loop that sets 48 locals each round and leaves by `break`; its functions hand back 49 components, one past the validation's limit on a function's result (ACCEPT by the checker, no theorem). `entry` is outside the block.
public final class MutualBoundTvLoopResultsPast {
    static int run(int n, int a) {
        int o0;
        int o1;
        int o2;
        int o3;
        int o4;
        int o5;
        int o6;
        int o7;
        int o8;
        int o9;
        int o10;
        int o11;
        int o12;
        int o13;
        int o14;
        int o15;
        int o16;
        int o17;
        int o18;
        int o19;
        int o20;
        int o21;
        int o22;
        int o23;
        int o24;
        int o25;
        int o26;
        int o27;
        int o28;
        int o29;
        int o30;
        int o31;
        int o32;
        int o33;
        int o34;
        int o35;
        int o36;
        int o37;
        int o38;
        int o39;
        int o40;
        int o41;
        int o42;
        int o43;
        int o44;
        int o45;
        int o46;
        int o47;
        int s = a;
        int i = 0;
        while (true) {
            if (((i ^ s) & 1) == 0) {
                s = s + 1;
            } else {
                s = s ^ 5;
            }
            o0 = s + 0;
            o1 = s + 1;
            o2 = s + 2;
            o3 = s + 3;
            o4 = s + 4;
            o5 = s + 5;
            o6 = s + 6;
            o7 = s + 7;
            o8 = s + 8;
            o9 = s + 9;
            o10 = s + 10;
            o11 = s + 11;
            o12 = s + 12;
            o13 = s + 13;
            o14 = s + 14;
            o15 = s + 15;
            o16 = s + 16;
            o17 = s + 17;
            o18 = s + 18;
            o19 = s + 19;
            o20 = s + 20;
            o21 = s + 21;
            o22 = s + 22;
            o23 = s + 23;
            o24 = s + 24;
            o25 = s + 25;
            o26 = s + 26;
            o27 = s + 27;
            o28 = s + 28;
            o29 = s + 29;
            o30 = s + 30;
            o31 = s + 31;
            o32 = s + 32;
            o33 = s + 33;
            o34 = s + 34;
            o35 = s + 35;
            o36 = s + 36;
            o37 = s + 37;
            o38 = s + 38;
            o39 = s + 39;
            o40 = s + 40;
            o41 = s + 41;
            o42 = s + 42;
            o43 = s + 43;
            o44 = s + 44;
            o45 = s + 45;
            o46 = s + 46;
            o47 = s + 47;
            if (i >= n) break;
            i++;
        }
        return s + o0 + o1 + o2 + o3 + o4 + o5 + o6 + o7 + o8 + o9 + o10 + o11 + o12 + o13 + o14 + o15 + o16 + o17 + o18 + o19 + o20 + o21 + o22 + o23 + o24 + o25 + o26 + o27 + o28 + o29 + o30 + o31 + o32 + o33 + o34 + o35 + o36 + o37 + o38 + o39 + o40 + o41 + o42 + o43 + o44 + o45 + o46 + o47;
    }
    static int entry(int n, int a) {
        return run(n, a);
    }
}
