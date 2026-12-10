// achates-fixture
// source: ownership-rule
// feature: MutualBoundLocalsRoPast
// compilers: javac, ecj
// milestone: M12
// covers: rule:fixpoint-block
// method: run(II)I
// verdict: REJECT
// reason: FIXPOINT_BLOCK
// evidence: none

package ownership;

// One method: a loop over 60 locals that the loop reads and never changes, with 19 branches.
public final class MutualBoundLocalsRoPast {
    static int run(int n, int a) {
        int x0 = a + 0;
        int x1 = a + 1;
        int x2 = a + 2;
        int x3 = a + 3;
        int x4 = a + 4;
        int x5 = a + 5;
        int x6 = a + 6;
        int x7 = a + 7;
        int x8 = a + 8;
        int x9 = a + 9;
        int x10 = a + 10;
        int x11 = a + 11;
        int x12 = a + 12;
        int x13 = a + 13;
        int x14 = a + 14;
        int x15 = a + 15;
        int x16 = a + 16;
        int x17 = a + 17;
        int x18 = a + 18;
        int x19 = a + 19;
        int x20 = a + 20;
        int x21 = a + 21;
        int x22 = a + 22;
        int x23 = a + 23;
        int x24 = a + 24;
        int x25 = a + 25;
        int x26 = a + 26;
        int x27 = a + 27;
        int x28 = a + 28;
        int x29 = a + 29;
        int x30 = a + 30;
        int x31 = a + 31;
        int x32 = a + 32;
        int x33 = a + 33;
        int x34 = a + 34;
        int x35 = a + 35;
        int x36 = a + 36;
        int x37 = a + 37;
        int x38 = a + 38;
        int x39 = a + 39;
        int x40 = a + 40;
        int x41 = a + 41;
        int x42 = a + 42;
        int x43 = a + 43;
        int x44 = a + 44;
        int x45 = a + 45;
        int x46 = a + 46;
        int x47 = a + 47;
        int x48 = a + 48;
        int x49 = a + 49;
        int x50 = a + 50;
        int x51 = a + 51;
        int x52 = a + 52;
        int x53 = a + 53;
        int x54 = a + 54;
        int x55 = a + 55;
        int x56 = a + 56;
        int x57 = a + 57;
        int x58 = a + 58;
        int x59 = a + 59;
        int i = 0;
        int s = 0;
        while (i < n) {
            s = s + x0 + x1 + x2 + x3 + x4 + x5 + x6 + x7 + x8 + x9 + x10 + x11 + x12 + x13 + x14 + x15 + x16 + x17 + x18 + x19 + x20 + x21 + x22 + x23 + x24 + x25 + x26 + x27 + x28 + x29 + x30 + x31 + x32 + x33 + x34 + x35 + x36 + x37 + x38 + x39 + x40 + x41 + x42 + x43 + x44 + x45 + x46 + x47 + x48 + x49 + x50 + x51 + x52 + x53 + x54 + x55 + x56 + x57 + x58 + x59;
            if (s > 0) s = s + 2; else s = s - 1;
            if (s > 1) s = s + 3; else s = s - 2;
            if (s > 2) s = s + 4; else s = s - 3;
            if (s > 3) s = s + 5; else s = s - 4;
            if (s > 4) s = s + 6; else s = s - 5;
            if (s > 5) s = s + 7; else s = s - 6;
            if (s > 6) s = s + 8; else s = s - 7;
            if (s > 7) s = s + 9; else s = s - 8;
            if (s > 8) s = s + 10; else s = s - 9;
            if (s > 9) s = s + 11; else s = s - 10;
            if (s > 10) s = s + 12; else s = s - 11;
            if (s > 11) s = s + 13; else s = s - 12;
            if (s > 12) s = s + 14; else s = s - 13;
            if (s > 13) s = s + 15; else s = s - 14;
            if (s > 14) s = s + 16; else s = s - 15;
            if (s > 15) s = s + 17; else s = s - 16;
            if (s > 16) s = s + 18; else s = s - 17;
            if (s > 17) s = s + 19; else s = s - 18;
            if (s > 18) s = s + 20; else s = s - 19;
            i++;
        }
        return s;
    }
}
