import achates.own.FixpointCheck;
import java.math.BigInteger;

/**
 * C2-T1w review: the comparison J / J_MAX + N / N_MAX + Q / Q_MAX + P / P_MAX + A / A_MAX <= 1, exact in integers
 * (decision "C2-T1za", item 1), asked of FixpointCheck.within and of FixpointCheck.Block at each of the five ends, one
 * past it, on the lines between, and past the long type. The expected answers are computed here with the constants
 * of the decision. A = the sum of a_f max(a_f, w_f): a function whose result is wider than its parameters counts
 * a_f w_f.
 */
public final class Within {
    static final BigInteger JM = BigInteger.valueOf(16_384), NM = BigInteger.valueOf(16_384),
            QM = BigInteger.valueOf(8_388_608), PM = BigInteger.valueOf(1_048_576), AM = BigInteger.valueOf(131_072);
    static int fails = 0, count = 0;

    static boolean mine(BigInteger j, BigInteger n, BigInteger q, BigInteger p, BigInteger a) {
        // times 2^23: 512 J + 512 N + Q + 8 P + 64 A <= 2^23
        BigInteger left = j.multiply(BigInteger.valueOf(512)).add(n.multiply(BigInteger.valueOf(512))).add(q)
                .add(p.multiply(BigInteger.valueOf(8))).add(a.multiply(BigInteger.valueOf(64)));
        return left.compareTo(QM) <= 0;
    }

    static void ask(String j, String n, String q, String p, String a) {
        BigInteger x = new BigInteger(j), b = new BigInteger(n), c = new BigInteger(q), d = new BigInteger(p), e = new BigInteger(a);
        boolean want = mine(x, b, c, d, e), got = FixpointCheck.within(x, b, c, d, e);
        count++;
        if (want != got) {
            fails++;
            System.out.println("FAIL within(" + j + ", " + n + ", " + q + ", " + p + ", " + a + ") is " + got + ", the decision's form gives " + want);
        }
    }

    public static void main(String[] args) {
        if (FixpointCheck.J_MAX != 16_384 || FixpointCheck.N_MAX != 16_384 || FixpointCheck.Q_MAX != 8_388_608 || FixpointCheck.P_MAX != 1_048_576
                || FixpointCheck.A_MAX != 131_072) {
            fails++;
            System.out.println("FAIL the five constants are not decision C2-T1za's");
        }
        if (!AM.multiply(BigInteger.valueOf(64)).equals(QM) || !JM.multiply(BigInteger.valueOf(512)).equals(QM)
                || !NM.multiply(BigInteger.valueOf(512)).equals(QM) || !PM.multiply(BigInteger.valueOf(8)).equals(QM)) {
            fails++;
            System.out.println("FAIL the weights of my comparison are not the constants' quotients");
        }
        String[][] rows = {
            {"0", "0", "0", "0"},
            {"16384", "0", "0", "0"}, {"16385", "0", "0", "0"}, {"0", "16384", "0", "0"}, {"0", "16385", "0", "0"},
            {"0", "0", "8388608", "0"}, {"0", "0", "8388609", "0"}, {"0", "0", "0", "1048576"}, {"0", "0", "0", "1048577"},
            {"8192", "8192", "0", "0"}, {"8192", "8192", "1", "0"}, {"8192", "8192", "0", "1"}, {"8193", "8192", "0", "0"},
            {"8192", "8191", "512", "0"}, {"8192", "8191", "513", "0"}, {"8192", "8191", "504", "1"}, {"8192", "8191", "505", "1"},
            {"4096", "4096", "2097152", "262144"}, {"4096", "4096", "2097153", "262144"}, {"4096", "4096", "2097152", "262145"},
            {"4097", "4096", "2097152", "262144"}, {"4096", "4097", "2097152", "262144"},
            {"16383", "0", "511", "0"}, {"16383", "0", "512", "0"}, {"16383", "0", "513", "0"}, {"16383", "0", "0", "64"}, {"16383", "0", "0", "65"},
            {"0", "16383", "0", "64"}, {"0", "16383", "1", "64"}, {"0", "0", "8388600", "1"}, {"0", "0", "8388601", "1"},
            {"1180591620717411303424", "0", "0", "0"}, {"0", "0", "0", "1180591620717411303424"}, {"9223372036854775807", "0", "0", "0"},
            {"0", "0", "85070591730234615847396907784232501249", "0"},
        };
        for (String[] r : rows) ask(r[0], r[1], r[2], r[3], "0");     // the four earlier measures, A at 0
        String[][] five = {
            // A's end and one past it
            {"0", "0", "0", "0", "131072"}, {"0", "0", "0", "0", "131073"}, {"0", "0", "0", "0", "131071"},
            // A's lines with J, N, Q and P, each at the bound and one past it on either side
            {"8192", "0", "0", "0", "65536"}, {"8192", "0", "0", "0", "65537"}, {"8193", "0", "0", "0", "65536"},
            {"0", "8192", "0", "0", "65536"}, {"0", "8192", "0", "0", "65537"}, {"0", "8193", "0", "0", "65536"},
            {"0", "0", "4194304", "0", "65536"}, {"0", "0", "4194305", "0", "65536"}, {"0", "0", "4194304", "0", "65537"},
            {"0", "0", "0", "524288", "65536"}, {"0", "0", "0", "524289", "65536"}, {"0", "0", "0", "524288", "65537"},
            {"16383", "0", "0", "0", "8"}, {"16383", "0", "0", "0", "9"}, {"0", "16383", "0", "0", "8"}, {"0", "16383", "0", "0", "9"},
            {"0", "0", "63", "0", "131071"}, {"0", "0", "64", "0", "131071"}, {"0", "0", "65", "0", "131071"},
            {"0", "0", "0", "7", "131071"}, {"0", "0", "0", "8", "131071"}, {"0", "0", "0", "9", "131071"},
            // all five at once: a quarter, a quarter, a quarter, an eighth and an eighth
            {"4096", "4096", "2097152", "131072", "16384"}, {"4097", "4096", "2097152", "131072", "16384"},
            {"4096", "4097", "2097152", "131072", "16384"}, {"4096", "4096", "2097153", "131072", "16384"},
            {"4096", "4096", "2097152", "131073", "16384"}, {"4096", "4096", "2097152", "131072", "16385"},
            {"4096", "4096", "2097152", "131072", "16383"},
            // past the long type
            {"0", "0", "0", "0", "1180591620717411303424"}, {"0", "0", "0", "0", "9223372036854775807"},
            {"0", "0", "0", "0", "18446744073709551616"},
        };
        for (String[] r : five) ask(r[0], r[1], r[2], r[3], r[4]);
        // a negative count is above the bound
        BigInteger z = BigInteger.ZERO, neg = BigInteger.ONE.negate();
        if (FixpointCheck.within(neg, z, z, z, z) || FixpointCheck.within(z, neg, z, z, z) || FixpointCheck.within(z, z, neg, z, z)
                || FixpointCheck.within(z, z, z, neg, z) || FixpointCheck.within(z, z, z, z, neg)) {
            fails++;
            System.out.println("FAIL a negative count is within the bound");
        }
        count++;
        // a block's sums: two functions of 2^31 steps each give Q = 2^63, past the long type
        var big = new FixpointCheck.Function("m", "f", 1L << 31, 0, 1L << 31, 0, 0, 1);
        var block = new FixpointCheck.Block(java.util.List.of(big, big));
        if (!block.q().equals(BigInteger.TWO.pow(63)) || block.within()) {
            fails++;
            System.out.println("FAIL a block whose Q is 2^63 is counted " + block.q() + ", within " + block.within());
        }
        count++;
        // two functions of 2^32 parameters each give A = 2^65, past the long type
        var wide = new FixpointCheck.Function("m", "f", 1, 0, 1, 0, 1L << 32, 1);
        var wides = new FixpointCheck.Block(java.util.List.of(wide, wide));
        if (!wides.a().equals(BigInteger.TWO.pow(65)) || wides.within()) {
            fails++;
            System.out.println("FAIL a block whose A is 2^65 is counted " + wides.a() + ", within " + wides.within());
        }
        count++;
        // P, J and A by their definitions: P = sum of b_f N_f, J = n R, A = sum of a_f max(a_f, w_f).
        // f's result is narrower than its parameters (5, 1), g's wider (3, 7), h's as wide (4, 4), k has no parameter (0, 1).
        var f = new FixpointCheck.Function("m", "f", 10, 4, 100, 3, 5, 1);
        var g = new FixpointCheck.Function("m", "g", 20, 20, 50, 2, 3, 7);
        var two = new FixpointCheck.Block(java.util.List.of(f, g));
        if (!two.p().equals(BigInteger.valueOf(4 * 100 + 20 * 50)) || !two.j().equals(BigInteger.valueOf(2 * 5))
                || !two.q().equals(BigInteger.valueOf(500)) || !two.nodes().equals(BigInteger.valueOf(150))
                || !two.a().equals(BigInteger.valueOf(5 * 5 + 3 * 7))) {
            fails++;
            System.out.println("FAIL a block's J, N, Q, P or A is not the sum the decision defines (A " + two.a() + ", by the decision 46)");
        }
        count++;
        var h = new FixpointCheck.Function("m", "h", 1, 1, 1, 1, 4, 4);
        var k = new FixpointCheck.Function("m", "k", 1, 1, 1, 1, 0, 1);
        var four = new FixpointCheck.Block(java.util.List.of(f, g, h, k));
        if (!four.a().equals(BigInteger.valueOf(5 * 5 + 3 * 7 + 4 * 4 + 0))) {
            fails++;
            System.out.println("FAIL A of (5, 1), (3, 7), (4, 4) and (0, 1) is " + four.a() + ", by the decision 62");
        }
        count++;
        // the wider result at A's end: 2 functions of 256 parameters and a result of 256 components sit at the end
        // (with nothing else counted); one component more is past it, and so is one parameter more.
        var atEnd = new FixpointCheck.Function("m", "e", 0, 0, 0, 0, 256, 256);
        var wider = new FixpointCheck.Function("m", "e", 0, 0, 0, 0, 256, 257);
        var more = new FixpointCheck.Function("m", "e", 0, 0, 0, 0, 257, 1);
        if (!new FixpointCheck.Block(java.util.List.of(atEnd, atEnd)).within() || new FixpointCheck.Block(java.util.List.of(atEnd, wider)).within()
                || new FixpointCheck.Block(java.util.List.of(atEnd, more)).within()) {
            fails++;
            System.out.println("FAIL A's end by a block's functions: (256, 256) twice is within, and one component or one parameter more is above");
        }
        count++;
        System.out.println("within: " + count + " case(s), " + fails + " failure(s)");
        System.exit(fails == 0 ? 0 : 1);
    }
}
