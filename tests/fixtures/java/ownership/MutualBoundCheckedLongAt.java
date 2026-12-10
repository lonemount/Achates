// achates-fixture
// source: ownership-rule
// feature: MutualBoundCheckedLongAt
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

// Two methods that call each other; `a` holds 6 statements, each an expression of 34 terms; 60 divisions in all and the other terms array reads or plain. `entry` is outside.
public final class MutualBoundCheckedLongAt {
    static int a(int n, int x, int d, int[] a) {
        if (n <= 0) return x;
        int dd = (d | 1);
        x = ((((((x / dd + 1) * (x / dd + 2)) + ((x / dd + 3) * (x / dd + 4))) + (((x / dd + 5) * (x / dd + 6)) + ((x / dd + 7) * (x / dd + 8)))) - ((((x / dd + 9) * (x / dd + 10)) + ((a[(x & 2)] * 11) * (x + 12))) - (((a[(x & 4)] * 13) * (x + 14)) - ((a[(x & 6)] * 15) ^ ((x + 16) + (a[(x & 0)] * 17)))))) * (((((x + 18) + (a[(x & 2)] * 19)) * ((x + 20) + (a[(x & 4)] * 21))) * (((x + 22) + (a[(x & 6)] * 23)) * ((x + 24) + (a[(x & 0)] * 25)))) ^ ((((x + 26) + (a[(x & 2)] * 27)) * ((x + 28) + (a[(x & 4)] * 29))) ^ (((x + 30) + (a[(x & 6)] * 31)) ^ ((x + 32) - ((a[(x & 0)] * 33) * (x + 34)))))));
        x = ((((((x / dd + 2) * (x / dd + 3)) + ((x / dd + 4) * (x / dd + 5))) + (((x / dd + 6) * (x / dd + 7)) + ((x / dd + 8) * (x / dd + 9)))) - ((((x / dd + 10) * (x / dd + 11)) + ((a[(x & 2)] * 12) * (x + 13))) - (((a[(x & 4)] * 14) * (x + 15)) - ((a[(x & 6)] * 16) ^ ((x + 17) + (a[(x & 0)] * 18)))))) * (((((x + 19) + (a[(x & 2)] * 20)) * ((x + 21) + (a[(x & 4)] * 22))) * (((x + 23) + (a[(x & 6)] * 24)) * ((x + 25) + (a[(x & 0)] * 26)))) ^ ((((x + 27) + (a[(x & 2)] * 28)) * ((x + 29) + (a[(x & 4)] * 30))) ^ (((x + 31) + (a[(x & 6)] * 32)) ^ ((x + 33) - ((a[(x & 0)] * 34) * (x + 35)))))));
        x = ((((((x / dd + 3) * (x / dd + 4)) + ((x / dd + 5) * (x / dd + 6))) + (((x / dd + 7) * (x / dd + 8)) + ((x / dd + 9) * (x / dd + 10)))) - ((((x / dd + 11) * (x / dd + 12)) + ((a[(x & 2)] * 13) * (x + 14))) - (((a[(x & 4)] * 15) * (x + 16)) - ((a[(x & 6)] * 17) ^ ((x + 18) + (a[(x & 0)] * 19)))))) * (((((x + 20) + (a[(x & 2)] * 21)) * ((x + 22) + (a[(x & 4)] * 23))) * (((x + 24) + (a[(x & 6)] * 25)) * ((x + 26) + (a[(x & 0)] * 27)))) ^ ((((x + 28) + (a[(x & 2)] * 29)) * ((x + 30) + (a[(x & 4)] * 31))) ^ (((x + 32) + (a[(x & 6)] * 33)) ^ ((x + 34) - ((a[(x & 0)] * 35) * (x + 36)))))));
        x = ((((((x / dd + 4) * (x / dd + 5)) + ((x / dd + 6) * (x / dd + 7))) + (((x / dd + 8) * (x / dd + 9)) + ((x / dd + 10) * (x / dd + 11)))) - ((((x / dd + 12) * (x / dd + 13)) + ((a[(x & 2)] * 14) * (x + 15))) - (((a[(x & 4)] * 16) * (x + 17)) - ((a[(x & 6)] * 18) ^ ((x + 19) + (a[(x & 0)] * 20)))))) * (((((x + 21) + (a[(x & 2)] * 22)) * ((x + 23) + (a[(x & 4)] * 24))) * (((x + 25) + (a[(x & 6)] * 26)) * ((x + 27) + (a[(x & 0)] * 28)))) ^ ((((x + 29) + (a[(x & 2)] * 30)) * ((x + 31) + (a[(x & 4)] * 32))) ^ (((x + 33) + (a[(x & 6)] * 34)) ^ ((x + 35) - ((a[(x & 0)] * 36) * (x + 37)))))));
        x = ((((((x / dd + 5) * (x / dd + 6)) + ((x / dd + 7) * (x / dd + 8))) + (((x / dd + 9) * (x / dd + 10)) + ((x / dd + 11) * (x / dd + 12)))) - ((((x / dd + 13) * (x / dd + 14)) + ((a[(x & 2)] * 15) * (x + 16))) - (((a[(x & 4)] * 17) * (x + 18)) - ((a[(x & 6)] * 19) ^ ((x + 20) + (a[(x & 0)] * 21)))))) * (((((x + 22) + (a[(x & 2)] * 23)) * ((x + 24) + (a[(x & 4)] * 25))) * (((x + 26) + (a[(x & 6)] * 27)) * ((x + 28) + (a[(x & 0)] * 29)))) ^ ((((x + 30) + (a[(x & 2)] * 31)) * ((x + 32) + (a[(x & 4)] * 33))) ^ (((x + 34) + (a[(x & 6)] * 35)) ^ ((x + 36) - ((a[(x & 0)] * 37) * (x + 38)))))));
        x = ((((((x / dd + 6) * (x / dd + 7)) + ((x / dd + 8) * (x / dd + 9))) + (((x / dd + 10) * (x / dd + 11)) + ((x / dd + 12) * (x / dd + 13)))) - ((((x / dd + 14) * (x / dd + 15)) + ((a[(x & 2)] * 16) * (x + 17))) - (((a[(x & 4)] * 18) * (x + 19)) - ((a[(x & 6)] * 20) ^ ((x + 21) + (a[(x & 0)] * 22)))))) * (((((x + 23) + (a[(x & 2)] * 24)) * ((x + 25) + (a[(x & 4)] * 26))) * (((x + 27) + (a[(x & 6)] * 28)) * ((x + 29) + (a[(x & 0)] * 30)))) ^ ((((x + 31) + (a[(x & 2)] * 32)) * ((x + 33) + (a[(x & 4)] * 34))) ^ (((x + 35) + (a[(x & 6)] * 36)) ^ ((x + 37) - ((a[(x & 0)] * 38) * (x + 39)))))));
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
