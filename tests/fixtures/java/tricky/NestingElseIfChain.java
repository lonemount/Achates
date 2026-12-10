// achates-fixture
// source: tricky-source
// feature: NestingElseIfChain
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:nesting-over-bound

package tricky;

// A chain of 40 `else if` arms whose arms do not leave the method: each arm adds to a local and the code after the chain
// runs for all of them. In the IR every `else` holds the next `if`, so the chain is a nest of 40 statement levels, past the
// limit of 32 in docs/ir-spec.md 3.5; the structurer cuts it into outlines. The three methods differ in the tests (`<` on a
// parameter, `==` on a parameter, tests on two parameters) and in what follows the chain.
public final class NestingElseIfChain {
    static int thresholds(int x) {
        int r = 0;
        int c = 0;
        if (x < -100) {
            r += x * 1;
            c++;
        } else if (x < -93) {
            r += x * 2;
            c++;
        } else if (x < -86) {
            r += x * 3;
            c++;
        } else if (x < -79) {
            r += x * 4;
            c++;
        } else if (x < -72) {
            r += x * 5;
            c++;
        } else if (x < -65) {
            r += x * 6;
            c++;
        } else if (x < -58) {
            r += x * 7;
            c++;
        } else if (x < -51) {
            r += x * 8;
            c++;
        } else if (x < -44) {
            r += x * 9;
            c++;
        } else if (x < -37) {
            r += x * 10;
            c++;
        } else if (x < -30) {
            r += x * 11;
            c++;
        } else if (x < -23) {
            r += x * 12;
            c++;
        } else if (x < -16) {
            r += x * 13;
            c++;
        } else if (x < -9) {
            r += x * 14;
            c++;
        } else if (x < -2) {
            r += x * 15;
            c++;
        } else if (x < 5) {
            r += x * 16;
            c++;
        } else if (x < 12) {
            r += x * 17;
            c++;
        } else if (x < 19) {
            r += x * 18;
            c++;
        } else if (x < 26) {
            r += x * 19;
            c++;
        } else if (x < 33) {
            r += x * 20;
            c++;
        } else if (x < 40) {
            r += x * 21;
            c++;
        } else if (x < 47) {
            r += x * 22;
            c++;
        } else if (x < 54) {
            r += x * 23;
            c++;
        } else if (x < 61) {
            r += x * 24;
            c++;
        } else if (x < 68) {
            r += x * 25;
            c++;
        } else if (x < 75) {
            r += x * 26;
            c++;
        } else if (x < 82) {
            r += x * 27;
            c++;
        } else if (x < 89) {
            r += x * 28;
            c++;
        } else if (x < 96) {
            r += x * 29;
            c++;
        } else if (x < 103) {
            r += x * 30;
            c++;
        } else if (x < 110) {
            r += x * 31;
            c++;
        } else if (x < 117) {
            r += x * 32;
            c++;
        } else if (x < 124) {
            r += x * 33;
            c++;
        } else if (x < 131) {
            r += x * 34;
            c++;
        } else if (x < 138) {
            r += x * 35;
            c++;
        } else if (x < 145) {
            r += x * 36;
            c++;
        } else if (x < 152) {
            r += x * 37;
            c++;
        } else if (x < 159) {
            r += x * 38;
            c++;
        } else if (x < 166) {
            r += x * 39;
            c++;
        } else if (x < 173) {
            r += x * 40;
            c++;
        } else {
            r -= 1;
        }
        return r * 100 + c;
    }
    static int equalities(int x, int y) {
        int r = y;
        int c = 0;
        if (x == -20) {
            r += x * 1;
            c++;
        } else if (x == -17) {
            r += x * 2;
            c++;
        } else if (x == -14) {
            r += x * 3;
            c++;
        } else if (x == -11) {
            r += x * 4;
            c++;
        } else if (x == -8) {
            r += x * 5;
            c++;
        } else if (x == -5) {
            r += x * 6;
            c++;
        } else if (x == -2) {
            r += x * 7;
            c++;
        } else if (x == 1) {
            r += x * 8;
            c++;
        } else if (x == 4) {
            r += x * 9;
            c++;
        } else if (x == 7) {
            r += x * 10;
            c++;
        } else if (x == 10) {
            r += x * 11;
            c++;
        } else if (x == 13) {
            r += x * 12;
            c++;
        } else if (x == 16) {
            r += x * 13;
            c++;
        } else if (x == 19) {
            r += x * 14;
            c++;
        } else if (x == 22) {
            r += x * 15;
            c++;
        } else if (x == 25) {
            r += x * 16;
            c++;
        } else if (x == 28) {
            r += x * 17;
            c++;
        } else if (x == 31) {
            r += x * 18;
            c++;
        } else if (x == 34) {
            r += x * 19;
            c++;
        } else if (x == 37) {
            r += x * 20;
            c++;
        } else if (x == 40) {
            r += x * 21;
            c++;
        } else if (x == 43) {
            r += x * 22;
            c++;
        } else if (x == 46) {
            r += x * 23;
            c++;
        } else if (x == 49) {
            r += x * 24;
            c++;
        } else if (x == 52) {
            r += x * 25;
            c++;
        } else if (x == 55) {
            r += x * 26;
            c++;
        } else if (x == 58) {
            r += x * 27;
            c++;
        } else if (x == 61) {
            r += x * 28;
            c++;
        } else if (x == 64) {
            r += x * 29;
            c++;
        } else if (x == 67) {
            r += x * 30;
            c++;
        } else if (x == 70) {
            r += x * 31;
            c++;
        } else if (x == 73) {
            r += x * 32;
            c++;
        } else if (x == 76) {
            r += x * 33;
            c++;
        } else if (x == 79) {
            r += x * 34;
            c++;
        } else if (x == 82) {
            r += x * 35;
            c++;
        } else if (x == 85) {
            r += x * 36;
            c++;
        } else if (x == 88) {
            r += x * 37;
            c++;
        } else if (x == 91) {
            r += x * 38;
            c++;
        } else if (x == 94) {
            r += x * 39;
            c++;
        } else if (x == 97) {
            r += x * 40;
            c++;
        } else {
            r ^= x;
        }
        r += c;
        return r;
    }
    static long mixedTests(int x, long y) {
        long r = 0;
        if (x < -20) {
            r += x * 1L + y;
        } else if (y > 1000L) {
            r += x * 2L + y;
        } else if (x + y == 2) {
            r += x * 3L + y;
        } else if (x < -17) {
            r += x * 4L + y;
        } else if (y > 4000L) {
            r += x * 5L + y;
        } else if (x + y == 5) {
            r += x * 6L + y;
        } else if (x < -14) {
            r += x * 7L + y;
        } else if (y > 7000L) {
            r += x * 8L + y;
        } else if (x + y == 8) {
            r += x * 9L + y;
        } else if (x < -11) {
            r += x * 10L + y;
        } else if (y > 10000L) {
            r += x * 11L + y;
        } else if (x + y == 11) {
            r += x * 12L + y;
        } else if (x < -8) {
            r += x * 13L + y;
        } else if (y > 13000L) {
            r += x * 14L + y;
        } else if (x + y == 14) {
            r += x * 15L + y;
        } else if (x < -5) {
            r += x * 16L + y;
        } else if (y > 16000L) {
            r += x * 17L + y;
        } else if (x + y == 17) {
            r += x * 18L + y;
        } else if (x < -2) {
            r += x * 19L + y;
        } else if (y > 19000L) {
            r += x * 20L + y;
        } else if (x + y == 20) {
            r += x * 21L + y;
        } else if (x < 1) {
            r += x * 22L + y;
        } else if (y > 22000L) {
            r += x * 23L + y;
        } else if (x + y == 23) {
            r += x * 24L + y;
        } else if (x < 4) {
            r += x * 25L + y;
        } else if (y > 25000L) {
            r += x * 26L + y;
        } else if (x + y == 26) {
            r += x * 27L + y;
        } else if (x < 7) {
            r += x * 28L + y;
        } else if (y > 28000L) {
            r += x * 29L + y;
        } else if (x + y == 29) {
            r += x * 30L + y;
        } else if (x < 10) {
            r += x * 31L + y;
        } else if (y > 31000L) {
            r += x * 32L + y;
        } else if (x + y == 32) {
            r += x * 33L + y;
        } else if (x < 13) {
            r += x * 34L + y;
        } else if (y > 34000L) {
            r += x * 35L + y;
        } else if (x + y == 35) {
            r += x * 36L + y;
        } else if (x < 16) {
            r += x * 37L + y;
        } else if (y > 37000L) {
            r += x * 38L + y;
        } else if (x + y == 38) {
            r += x * 39L + y;
        } else if (x < 19) {
            r += x * 40L + y;
        } else {
            r = y - x;
        }
        return r + 1;
    }
}
