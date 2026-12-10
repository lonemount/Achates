package achates.lift;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * SCRATCH, M3-T3a: random Java methods over int, int[] and int[][] parameters and locals, written to meet the cases of docs/ownership.md:
 * reborrows, row reads, row stores, fresh allocations, joins, loops, assignments to index variables, null. Every method has the same
 * parameters: (int[] a, int[] b, int[][] m, int[][] n, int[][][] z, int i, int j).
 */
final class GenOwn {
    /** statements in a method: MIN to MIN + RANGE - 1 (GEN_MIN, GEN_RANGE) */
    static final int MIN = System.getenv("GEN_MIN") == null ? 3 : Integer.parseInt(System.getenv("GEN_MIN"));
    static final int RANGE = System.getenv("GEN_RANGE") == null ? 6 : Integer.parseInt(System.getenv("GEN_RANGE"));
    private final Random r;
    private int depth = 0;
    private int loopVars = 0;
    private final List<String> loopVarsInScope = new ArrayList<>();
    private int r1s = 3;
    private int q2s = 2;
    private int xs = 2;
    private final double wNull;
    private final double wCond;

    GenOwn(long seed) {
        r = new Random(seed);
        wNull = r.nextBoolean() ? 0.03 : 0.12;
        wCond = r.nextBoolean() ? 0.05 : 0.15;
    }

    String program(int methods) {
        StringBuilder sb = new StringBuilder("package p;\npublic final class A {\n");
        for (int k = 0; k < methods; k++) {
            sb.append(method(k));
        }
        return sb.append("}\n").toString();
    }

    private boolean p(double x) {
        return r.nextDouble() < x;
    }

    private String pick(String... xs) {
        return xs[r.nextInt(xs.length)];
    }

    private String idx() {
        List<String> c = new ArrayList<>(List.of("0", "1", "(i & 1)", "(j & 1)"));
        c.addAll(loopVarsInScope);
        c.addAll(loopVarsInScope);
        if (p(0.08)) {
            return pick("(a.length & 1)", "(r1.length & 1)", "(m.length - 1 & 1)", "(b.length & 1)");
        }
        return c.get(r.nextInt(c.size()));
    }

    private String len() {
        return pick("2", "3", "(i & 3) + 1", "(j & 1) + 2", "(i & 3)", "3");
    }

    private String ref1() {
        return ref1(0);
    }

    /** an expression of type int[] */
    private String ref1(int d) {
        int c = r.nextInt(100);
        if (c < 14) return "a";
        if (c < 24) return "b";
        if (c < 44) return "r" + (1 + r.nextInt(r1s));
        if (c < 56) return pick("m", "n") + "[" + idx() + "]";
        if (c < 62) return "q" + (1 + r.nextInt(q2s)) + "[" + idx() + "]";
        if (c < 66) return "z[" + idx() + "][" + idx() + "]";
        if (c < 90) return "new int[" + len() + "]";
        if (c < 90 + (int) (wNull * 100) / 2) return "null";
        if (d < 1) return "(" + cond() + " ? " + ref1(d + 1) + " : " + ref1(d + 1) + ")";
        return "a";
    }

    private String ref2() {
        return ref2(0);
    }

    /** an expression of type int[][] */
    private String ref2(int d) {
        int c = r.nextInt(100);
        if (c < 20) return "m";
        if (c < 36) return "n";
        if (c < 54) return "q" + (1 + r.nextInt(q2s));
        if (c < 62) return "z[" + idx() + "]";
        if (c < 90) return "new int[" + len() + "][" + len() + "]";
        if (c < 92 && wNull > 0.05) return "null";
        if (d < 1) return "(" + cond() + " ? " + ref2(d + 1) + " : " + ref2(d + 1) + ")";
        return "m";
    }

    private String cond() {
        int c = r.nextInt(100);
        if (c < 30) return "(i & 1) == 0";
        if (c < 55) return "(j & 1) != 0";
        if (c < 75) return "x1 > 3";
        if (c < 75 + (int) (wCond * 100)) return ref1(1) + " == null";
        return "a.length > 2";
    }

    private String intExpr(int d) {
        int c = r.nextInt(100);
        if (c < 20) return String.valueOf(r.nextInt(5));
        if (c < 30) return "i";
        if (c < 38) return "j";
        if (c < 48) return "x" + (1 + r.nextInt(xs));
        if (c < 62) return "(" + pick("a", "b", "r" + (1 + r.nextInt(r1s)), "m[" + idx() + "]", "z[" + idx() + "][" + idx() + "]") + ")[" + idx() + "]";
        if (c < 70) return "m[" + idx() + "][" + idx() + "]";
        if (c < 80 && d < 2) return "(" + intExpr(d + 1) + " + " + intExpr(d + 1) + ")";
        if (c < 86 && d < 2) return "(" + intExpr(d + 1) + " * 3)";
        return "(i & 3)";
    }

    private String stmts(int n, String ind) {
        StringBuilder sb = new StringBuilder();
        for (int k = 0; k < n; k++) {
            sb.append(stmt(ind));
        }
        return sb.toString();
    }

    private String rk() {
        return "r" + (1 + r.nextInt(r1s));
    }

    /** two to four statements in a row that make the risky shapes of docs/ownership.md section 4 likely */
    private String pattern(String ind) {
        String x = rk();
        String y = rk();
        String q = ref2At();
        switch (r.nextInt(19)) {
            case 0: // a row reborrow, a store into a slot that may be the same, a write through the reborrow
                return ind + x + " = " + q + "[" + idx() + "];\n" + ind + ref2At() + "[" + idx() + "] = new int[" + len() + "];\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n";
            case 1: // an index assigned between the reborrow and its use
                return ind + x + " = " + q + "[" + pick("(i & 1)", "(j & 1)", "i & 1") + "];\n" + ind + pick("i", "j") + " = " + pick("i + 1", "j + 1", "i ^ 1") + ";\n" + ind + x + "[0] = " + intExpr(1) + ";\n";
            case 2: // move then write through the local, and read it back
                return ind + x + " = new int[" + len() + "];\n" + ind + q + "[" + idx() + "] = " + x + ";\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + "x1 = " + x + "[" + idx() + "];\n";
            case 3: // a fresh array in a loop and a copy of the previous one
                return ind + "for (int u = 0; u < 2; u++) {\n" + ind + "  " + y + " = " + x + ";\n" + ind + "  " + x + " = new int[" + len() + "];\n" + ind + "  " + y + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + "}\n";
            case 4: // two reborrows of rows that may be one row
                return ind + x + " = " + q + "[" + idx() + "];\n" + ind + y + " = " + q + "[" + idx() + "];\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + "x1 = " + y + "[" + idx() + "];\n";
            case 5: // a fresh two-dimensional array, a row of it, a store of a fresh row into the array, a write through the row
                return ind + "q1 = new int[" + len() + "][" + len() + "];\n" + ind + x + " = q1[" + idx() + "];\n" + ind + "q1[" + idx() + "] = new int[" + len() + "];\n" + ind + x + "[0] = " + intExpr(1) + ";\n";
            case 6: // a move, then a move of the same local
                return ind + x + " = new int[" + len() + "];\n" + ind + q + "[" + idx() + "] = " + x + ";\n" + ind + ref2At() + "[" + idx() + "] = " + x + ";\n";
            case 12: // a deep reborrow, a store into the row above it, a write through the reborrow
                return ind + x + " = z[" + idx() + "][" + idx() + "];\n" + ind + "z[" + idx() + "] = new int[" + len() + "][" + len() + "];\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n";
            case 13: // a fresh two-dimensional array moved into z, then written through the local and through a row of it
                return ind + "q1 = new int[" + len() + "][" + len() + "];\n" + ind + "z[" + idx() + "] = q1;\n" + ind + "q1[" + idx() + "][" + idx() + "] = " + intExpr(1) + ";\n" + ind + x + " = q1[" + idx() + "];\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n";
            case 17: // a switch whose arms bind and write
                depth++;
                String sw = ind + "switch (" + pick("i & 3", "j & 3", "x1 & 3") + ") {\n" + ind + "  case 0:\n" + stmts(1 + r.nextInt(2), ind + "    ") + ind + "    break;\n" + ind + "  case 1:\n" + stmts(1 + r.nextInt(2), ind + "    ") + ind + (p(0.5) ? "    break;\n" : "") + ind + "  default:\n" + stmts(1, ind + "    ") + ind + "}\n";
                depth--;
                return sw;
            case 18: // a reborrow made before a switch and written after it
                depth++;
                String sw2 = ind + x + " = " + q + "[" + idx() + "];\n" + ind + "switch (" + pick("i & 1", "j & 1") + ") {\n" + ind + "  case 0:\n" + stmts(1, ind + "    ") + ind + "    break;\n" + ind + "  default:\n" + stmts(1, ind + "    ") + ind + "}\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n";
                depth--;
                return sw2;
            case 14: // an index that reads the length of a local, then the local is assigned
                return ind + x + " = " + ref1() + ";\n" + ind + y + " = " + q + "[(" + x + ".length & 1)];\n" + ind + x + " = new int[" + len() + "];\n" + ind + y + "[" + idx() + "] = " + intExpr(1) + ";\n";
            case 15: // a chain: an index that reads the length of a row local
                return ind + x + " = " + q + "[" + idx() + "];\n" + ind + y + " = " + ref2At() + "[(" + x + ".length & 1)];\n" + ind + x + " = " + pick("a", "new int[2]", "b") + ";\n" + ind + y + "[" + idx() + "] = " + intExpr(1) + ";\n";
            case 16: // a move whose slot index reads the length of the moved array
                return ind + x + " = new int[" + len() + "];\n" + ind + q + "[(" + x + ".length & 1)] = " + x + ";\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n";
            case 9: // a null stored into a slot, or held in a local that is stored
                return ind + x + " = " + pick("null", "a") + ";\n" + ind + q + "[" + idx() + "] = " + pick(x, "null") + ";\n";
            case 10: // a fresh array made in a loop, its previous value copied, the last one escapes after the loop
                return ind + "for (int u = 0; u < 2; u++) {\n" + ind + "  " + y + " = " + x + ";\n" + ind + "  " + x + " = new int[" + len() + "];\n" + ind + "  " + y + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + "}\n" + ind + q + "[" + idx() + "] = " + x + ";\n";
            case 11: // maybe-null and tested
                return ind + x + " = null;\n" + ind + "if (" + cond() + ") { " + x + " = " + pick("a", "new int[3]") + "; }\n" + ind + "if (" + x + " != null) { " + x + "[" + idx() + "] = " + intExpr(1) + "; }\n";
            case 7: // a move then a return or a copy of the local into another
                return ind + x + " = new int[" + len() + "];\n" + ind + y + " = " + x + ";\n" + ind + q + "[" + idx() + "] = " + x + ";\n" + ind + y + "[" + idx() + "] = " + intExpr(1) + ";\n";
            default: // the null cases
                return ind + x + " = " + pick("null", "a", "new int[2]") + ";\n" + ind + "if (" + cond() + ") { " + x + " = " + pick("a", "m[0]", "new int[3]") + "; }\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n";
        }
    }

    private String stmt(String ind) {
        if (p(0.14)) {
            return pattern(ind);
        }
        int c = r.nextInt(100);
        String rk = "r" + (1 + r.nextInt(r1s));
        if (c < 10) return ind + rk + " = new int[" + len() + "];\n";
        if (c < 18) return ind + rk + " = " + ref2At() + "[" + idx() + "];\n";
        if (c < 23) return ind + rk + " = " + pick("a", "b", "r" + (1 + r.nextInt(r1s))) + ";\n";
        if (c < 26) return ind + rk + " = " + ref1() + ";\n";
        if (c < 29) return ind + "q" + (1 + r.nextInt(q2s)) + " = " + ref2() + ";\n";
        if (c < 42) return ind + ref1At() + "[" + idx() + "] = " + intExpr(0) + ";\n";
        if (c < 46) return ind + ref1At() + "[" + idx() + "] += " + intExpr(1) + ";\n";
        if (c < 52) return ind + "x" + (1 + r.nextInt(xs)) + " = " + intExpr(0) + ";\n";
        if (c < 60) return ind + ref2At() + "[" + idx() + "] = " + (p(0.45) ? "new int[" + len() + "]" : p(0.6) ? rk : ref1()) + ";\n";
        if (c < 63) return ind + ref2At() + "[" + idx() + "][" + idx() + "] = " + intExpr(0) + ";\n";
        if (c < 67) return ind + "z[" + idx() + "] = " + pick("new int[" + len() + "][" + len() + "]", "q" + (1 + r.nextInt(q2s)), "m", "new int[2][2]", "q1") + ";\n";
        if (c < 70) return ind + pick("i", "j") + " = " + pick("i + 1", "j + 1", "i ^ j", "i & 3") + ";\n";
        if (c < 82 && depth < 2) {
            depth++;
            String s = ind + "if (" + cond() + ") {\n" + stmts(1 + r.nextInt(3), ind + "  ") + ind + "}";
            if (p(0.6)) {
                s += " else {\n" + stmts(1 + r.nextInt(3), ind + "  ") + ind + "}";
            }
            depth--;
            return s + "\n";
        }
        if (c < 90 && depth < 2) {
            depth++;
            String v = "t" + loopVars++;
            loopVarsInScope.add(v);
            String s = ind + "for (int " + v + " = 0; " + v + " < " + (1 + r.nextInt(3)) + "; " + v + "++) {\n" + stmts(1 + r.nextInt(3), ind + "  ") + ind + "}\n";
            loopVarsInScope.remove(v);
            depth--;
            return s;
        }
        if (c < 93 && depth < 2) {
            return ind + "if (" + cond() + ") { return" + earlyRet() + "; }\n";
        }
        if (c < 95 && !loopVarsInScope.isEmpty()) {
            return ind + "if (" + cond() + ") { " + pick("break", "continue") + "; }\n";
        }
        if (c < 97) {
            return ind + pick("a = " + ref1(), "b = " + ref1(), "m = " + ref2(), "n = " + ref2(), "z[" + idx() + "] = m", "a = new int[2]", "m = new int[2][2]") + ";\n";
        }
        return ind + rk + " = " + pick("a", "b", "m[0]", "new int[2]") + ";\n";
    }

    private String ret;

    private String earlyRet() {
        switch (ret) {
            case "void":
                return "";
            case "int":
                return " x1";
            case "int[]":
                return " " + ref1();
            default:
                return " " + ref2();
        }
    }

    private String ref1At() {
        int c = r.nextInt(100);
        if (c < 25) return "a";
        if (c < 35) return "b";
        if (c < 65) return "r" + (1 + r.nextInt(r1s));
        if (c < 75) return pick("m", "n") + "[" + idx() + "]";
        if (c < 85) return "z[" + idx() + "][" + idx() + "]";
        return "q" + (1 + r.nextInt(q2s)) + "[" + idx() + "]";
    }

    private String ref2At() {
        int c = r.nextInt(100);
        if (c < 30) return "m";
        if (c < 42) return "n";
        if (c < 56) return "z[" + idx() + "]";
        return "q" + (1 + r.nextInt(q2s));
    }

    private String method(int k) {
        depth = 0;
        loopVars = 0;
        loopVarsInScope.clear();
        ret = pick("void", "void", "int", "int[]", "int[]", "int[][]");
        StringBuilder sb = new StringBuilder();
        sb.append("  static ").append(ret).append(" m").append(k).append("(int[] a, int[] b, int[][] m, int[][] n, int[][][] z, int i, int j) {\n");
        sb.append("    int x1 = ").append(r.nextInt(3)).append(";\n    int x2 = 1;\n");
        for (int q = 1; q <= r1s; q++) {
            String init = pick("a", "b", "m[0]", "new int[2]", "a", "b", p(wNull) ? "null" : "n[1]");
            sb.append("    int[] r").append(q).append(" = ").append(init).append(";\n");
        }
        for (int q = 1; q <= q2s; q++) {
            sb.append("    int[][] q").append(q).append(" = ").append(pick("m", "n", "new int[2][2]", "m")).append(";\n");
        }
        sb.append(stmts(MIN + r.nextInt(RANGE), "    "));
        switch (ret) {
            case "void":
                break;
            case "int":
                sb.append("    return x1 + ").append(intExpr(1)).append(";\n");
                break;
            case "int[]":
                sb.append("    return ").append(p(0.05) ? "null" : p(0.6) ? pick("new int[" + len() + "]", "r1", "r2", "r3") : ref1()).append(";\n");
                break;
            default:
                sb.append("    return ").append(p(0.6) ? pick("new int[" + len() + "][" + len() + "]", "q1", "q2") : ref2()).append(";\n");
        }
        return sb.append("  }\n").toString();
    }
}
