package achates.lift;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * Reviewer's generator for M3-T3b: random Java methods over the parameters {@code (int[] a, int[] b, int[][] m, int[][] n, int[][][] z, int i, int j)},
 * with the shapes that the author's GenOwn (docs/notes/ownership-v1) does not write and the review request names: nested loops with labeled
 * {@code continue} and {@code break} to the outer one, {@code do}/{@code while} loops, labeled blocks, {@code switch} with fall-through inside a loop,
 * a {@code return} from inside nested loops (the structurer hoists it), chains of moves (a fresh row into a fresh array into a parameter) inside
 * loops, row reborrows made outside a loop and written inside it or after it, and nests of 33 or more {@code if}s so that the structurer cuts an
 * outline, inside a loop. Same seed, same text. {@code Gen3b <seed> <methods>} prints one program.
 */
final class Gen3b {
    private final Random r;
    private int depth;
    private int loops;
    private final List<String> loopLabels = new ArrayList<>();
    private final List<String> loopVars = new ArrayList<>();
    private int blocks;
    private String ret;

    Gen3b(long seed) {
        r = new Random(seed);
    }

    public static void main(String[] a) {
        System.out.print(new Gen3b(Long.parseLong(a[0])).program("G" + a[0], Integer.parseInt(a[1])));
    }

    String program(String cls, int methods) {
        StringBuilder sb = new StringBuilder("package p;\npublic final class " + cls + " {\n");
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
        List<String> c = new ArrayList<>(List.of("0", "1", "0", "(i & 1)", "(j & 1)", "(x1 & 1)"));
        for (String v : loopVars) {
            c.add(v);
            c.add("(" + v + " & 1)");
        }
        if (p(0.06)) {
            return pick("(a.length & 1)", "(m.length & 1)", "(r1.length & 1)", "(q1.length & 1)");
        }
        return c.get(r.nextInt(c.size()));
    }

    private String len() {
        return pick("2", "3", "2", "(i & 3) + 1", "(x1 & 1) + 2");
    }

    private String cond() {
        int c = r.nextInt(100);
        if (c < 25) return "(i & 1) == 0";
        if (c < 45) return "(j & 1) != 0";
        if (c < 60) return "x1 > 2";
        if (c < 70) return "x2 < 3";
        if (c < 76) return pick("r1", "r2", "a") + " == null";
        if (c < 82) return pick("r1", "q1", "m[0]") + " != null";
        if (c < 90 && !loopVars.isEmpty()) return loopVars.get(r.nextInt(loopVars.size())) + " > " + r.nextInt(3);
        return "a.length > 1";
    }

    private String intExpr(int d) {
        int c = r.nextInt(100);
        if (c < 20) return String.valueOf(r.nextInt(5));
        if (c < 30) return "i";
        if (c < 38) return "j";
        if (c < 48) return "x" + (1 + r.nextInt(2));
        if (c < 60) return pick("a", "b", "r1", "r2", "r3", "m[" + idx() + "]", "q1[" + idx() + "]", "z[" + idx() + "][" + idx() + "]") + "[" + idx() + "]";
        if (c < 68) return pick("a", "r1", "m", "q2", "z[" + idx() + "]") + ".length";
        if (c < 80 && d < 2) return "(" + intExpr(d + 1) + " + " + intExpr(d + 1) + ")";
        if (c < 86 && d < 2) return "(" + intExpr(d + 1) + " * 3)";
        if (!loopVars.isEmpty()) return loopVars.get(r.nextInt(loopVars.size()));
        return "(i & 3)";
    }

    private String ref1() {
        int c = r.nextInt(100);
        if (c < 14) return "a";
        if (c < 24) return "b";
        if (c < 46) return "r" + (1 + r.nextInt(3));
        if (c < 60) return pick("m", "n", "q1", "q2") + "[" + idx() + "]";
        if (c < 66) return "z[" + idx() + "][" + idx() + "]";
        if (c < 94) return "new int[" + len() + "]";
        return "null";
    }

    private String ref2() {
        int c = r.nextInt(100);
        if (c < 22) return "m";
        if (c < 38) return "n";
        if (c < 56) return "q" + (1 + r.nextInt(2));
        if (c < 66) return "z[" + idx() + "]";
        if (c < 96) return "new int[" + len() + "][" + len() + "]";
        return "null";
    }

    private String ref1At() {
        int c = r.nextInt(100);
        if (c < 22) return "a";
        if (c < 32) return "b";
        if (c < 62) return "r" + (1 + r.nextInt(3));
        if (c < 74) return pick("m", "n") + "[" + idx() + "]";
        if (c < 84) return "z[" + idx() + "][" + idx() + "]";
        return "q" + (1 + r.nextInt(2)) + "[" + idx() + "]";
    }

    private String ref2At() {
        int c = r.nextInt(100);
        if (c < 30) return "m";
        if (c < 42) return "n";
        if (c < 58) return "z[" + idx() + "]";
        return "q" + (1 + r.nextInt(2));
    }

    private String stmts(int n, String ind) {
        StringBuilder sb = new StringBuilder();
        for (int k = 0; k < n; k++) {
            sb.append(stmt(ind));
        }
        return sb.toString();
    }

    private String rk() {
        return "r" + (1 + r.nextInt(3));
    }

    private String qk() {
        return "q" + (1 + r.nextInt(2));
    }

    /** a jump to an enclosing loop or block, labeled when there is an outer one */
    private String jump(String ind) {
        if (loopLabels.isEmpty()) {
            return "";
        }
        String kind = pick("break", "continue", "continue", "break");
        String target = loopLabels.get(r.nextInt(loopLabels.size()));
        boolean inner = target.equals(loopLabels.get(loopLabels.size() - 1));
        if (target.startsWith("B")) {
            kind = "break";
            inner = false;
        }
        return ind + "if (" + cond() + ") { " + kind + (inner && p(0.5) ? "" : " " + target) + "; }\n";
    }

    /** the shapes of this review */
    private String pattern(String ind) {
        String x = rk();
        String y = rk();
        String q = qk();
        switch (r.nextInt(16)) {
            case 0: // a chain of moves: a fresh row into a fresh array into a parameter's tree, then writes through every local of the chain
                return ind + q + " = new int[" + len() + "][" + len() + "];\n" + ind + x + " = new int[" + len() + "];\n" + ind + q + "[" + idx() + "] = " + x + ";\n"
                        + ind + "z[" + idx() + "] = " + q + ";\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + q + "[" + idx() + "][" + idx() + "] = " + intExpr(1) + ";\n";
            case 1: // the chain with z explicitly, and a row of the fresh array read before the moves and written after them
                return ind + q + " = new int[" + len() + "][" + len() + "];\n" + ind + y + " = " + q + "[" + idx() + "];\n" + ind + x + " = new int[" + len() + "];\n" + ind + q + "[" + idx() + "] = " + x + ";\n"
                        + ind + "z[" + idx() + "] = " + q + ";\n" + ind + y + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + x + "[0] = " + intExpr(1) + ";\n";
            case 2: // a reborrow before a loop, a move in the loop into a slot that may be the reborrow's, a write after the loop
                return ind + x + " = " + ref2At() + "[" + idx() + "];\n" + loopHead(ind) + ind + "  " + ref2At() + "[" + idx() + "] = new int[" + len() + "];\n" + ind + "  " + x + "[" + idx() + "] = " + intExpr(1) + ";\n" + loopTail(ind)
                        + ind + x + "[0] = " + intExpr(1) + ";\n";
            case 3: // a reborrow made in a loop with the loop variable, used in the next pass before it is remade
                return loopHead(ind) + ind + "  " + x + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + "  " + x + " = " + ref2At() + "[" + idx() + "];\n" + loopTail(ind);
            case 4: // a fresh array in a loop, moved into a slot indexed by the loop variable, written after the loop and in the next pass
                return loopHead(ind) + ind + "  " + x + " = new int[" + len() + "];\n" + ind + "  " + ref2At() + "[" + idx() + "] = " + x + ";\n" + ind + "  " + y + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + "  " + y + " = " + x + ";\n" + loopTail(ind)
                        + ind + x + "[0] = " + intExpr(1) + ";\n";
            case 5: // a switch with fall-through inside the loop, binding and writing
                return loopHead(ind) + ind + "  switch (" + pick("i & 3", "x1 & 3", "x2 & 3") + ") {\n" + ind + "    case 0:\n" + stmts(1, ind + "      ") + ind + "    case 1:\n" + stmts(1, ind + "      ")
                        + ind + "      break;\n" + ind + "    case 2:\n" + stmts(1, ind + "      ") + ind + "      " + (loopLabels.isEmpty() ? "break" : pick("break", "continue")) + ";\n" + ind + "    default:\n" + stmts(1, ind + "      ") + ind + "  }\n" + loopTail(ind);
            case 6: // a labeled block: a reborrow made before it, remade in it, broken out of, written after
                blocks++;
                String b = "B" + blocks;
                loopLabels.add(b);
                String s = ind + x + " = " + ref2At() + "[" + idx() + "];\n" + ind + b + ": {\n" + stmts(1 + r.nextInt(2), ind + "  ") + ind + "  if (" + cond() + ") { " + x + " = " + ref1() + "; break " + b + "; }\n"
                        + stmts(1, ind + "  ") + ind + "}\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n";
                loopLabels.remove(b);
                return s;
            case 7: // a return from inside the loop(s)
                return loopHead(ind) + stmts(1, ind + "  ") + ind + "  if (" + cond() + ") { return" + earlyRet() + "; }\n" + loopTail(ind);
            case 8: // the index of a reborrow changed in the loop, in a continue arm
                return loopHead(ind) + ind + "  " + x + " = " + ref2At() + "[" + pick("(i & 1)", "(j & 1)", "(x1 & 1)") + "];\n" + ind + "  if (" + cond() + ") { " + pick("i", "j", "x1") + " = " + pick("i + 1", "j ^ 1", "x1 + 1") + "; continue; }\n"
                        + ind + "  " + x + "[" + idx() + "] = " + intExpr(1) + ";\n" + loopTail(ind);
            case 9: // do-while with a move and a write through the moved local in the next pass
                return ind + "do {\n" + ind + "  " + x + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + "  " + x + " = new int[" + len() + "];\n" + ind + "  " + ref2At() + "[" + idx() + "] = " + x + ";\n" + ind + "  x2 = x2 + 1;\n" + ind + "} while (x2 < " + (2 + r.nextInt(2)) + ");\n";
            case 10: // the deep nest: 33 or more ifs, so that the structurer cuts an outline; a move or a reborrow inside
                return deepNest(ind, x, q);
            case 11: // null tests with the dead arm analysed
                return ind + x + " = " + pick("a", "m[" + idx() + "]", "new int[2]") + ";\n" + ind + "if (" + x + " == null) {\n" + stmts(1, ind + "  ") + ind + "} else {\n" + ind + "  " + x + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + "}\n";
            case 12: // a two-dimensional fresh array moved into z, a row of it written through a reborrow taken after the move
                return ind + q + " = new int[" + len() + "][" + len() + "];\n" + ind + "z[" + idx() + "] = " + q + ";\n" + ind + x + " = " + q + "[" + idx() + "];\n" + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n";
            case 13: // the length of a parameter in an index, and the parameter reassigned in a loop
                return ind + x + " = " + pick("m", "n") + "[(" + pick("a", "b") + ".length & 1)];\n" + loopHead(ind) + ind + "  " + x + "[" + idx() + "] = " + intExpr(1) + ";\n" + ind + "  if (" + cond() + ") { " + pick("a", "b") + " = " + pick("b", "a", "r1") + "; }\n" + loopTail(ind);
            case 14: // a copy of a parameter's local to a fresh array, then writes through it and the other local
                return ind + pick("a", "b") + " = new int[" + len() + "];\n" + ind + pick("a", "b") + "[" + idx() + "] = " + intExpr(1) + ";\n";
            default: // a reborrow of a row of z, and a store into z at the level above or below
                return ind + x + " = z[" + idx() + "][" + idx() + "];\n" + ind + pick("z[" + idx() + "] = new int[2][2]", "z[" + idx() + "][" + idx() + "] = new int[2]", "z[" + idx() + "][" + idx() + "][" + idx() + "] = 5") + ";\n"
                        + ind + x + "[" + idx() + "] = " + intExpr(1) + ";\n";
        }
    }

    private String deepNest(String ind, String x, String q) {
        int n = 33 + r.nextInt(4);
        StringBuilder sb = new StringBuilder();
        sb.append(ind).append(x).append(" = ").append(ref2At()).append("[").append(idx()).append("];\n");
        String in = ind;
        for (int k = 0; k < n; k++) {
            sb.append(in).append("if (").append(k % 7 == 3 ? cond() : "x1 >= " + (k % 3)).append(") {\n");
            in += " ";
        }
        sb.append(in).append(pick(ref2At() + "[" + idx() + "] = new int[" + len() + "];", x + " = " + ref2At() + "[" + idx() + "];", pick("i", "x1") + " = " + pick("i + 1", "x1 + 1") + ";", q + " = new int[2][2]; z[" + idx() + "] = " + q + ";")).append("\n");
        sb.append(in).append(x).append("[").append(idx()).append("] = ").append(intExpr(1)).append(";\n");
        for (int k = n - 1; k >= 0; k--) {
            in = in.substring(1);
            sb.append(in).append("}\n");
        }
        sb.append(ind).append(x).append("[0] = ").append(intExpr(1)).append(";\n");
        return sb.toString();
    }

    private String loopHead(String ind) {
        loops++;
        String v = "u" + loops;
        String lbl = "L" + loops;
        loopVars.add(v);
        loopLabels.add(lbl);
        return ind + lbl + ": for (int " + v + " = 0; " + v + " < " + (1 + r.nextInt(3)) + "; " + v + "++) {\n";
    }

    private String loopTail(String ind) {
        loopVars.remove(loopVars.size() - 1);
        loopLabels.remove(loopLabels.size() - 1);
        return ind + "}\n";
    }

    private String stmt(String ind) {
        if (p(0.22)) {
            depth++;
            String s = pattern(ind);
            depth--;
            return s;
        }
        int c = r.nextInt(100);
        String rk = rk();
        if (c < 8) return ind + rk + " = new int[" + len() + "];\n";
        if (c < 16) return ind + rk + " = " + ref2At() + "[" + idx() + "];\n";
        if (c < 21) return ind + rk + " = " + pick("a", "b", rk()) + ";\n";
        if (c < 24) return ind + rk + " = " + ref1() + ";\n";
        if (c < 27) return ind + qk() + " = " + ref2() + ";\n";
        if (c < 40) return ind + ref1At() + "[" + idx() + "] = " + intExpr(0) + ";\n";
        if (c < 44) return ind + ref1At() + "[" + idx() + "] += " + intExpr(1) + ";\n";
        if (c < 50) return ind + "x" + (1 + r.nextInt(2)) + " = " + intExpr(0) + ";\n";
        if (c < 58) return ind + ref2At() + "[" + idx() + "] = " + (p(0.5) ? "new int[" + len() + "]" : p(0.6) ? rk : ref1()) + ";\n";
        if (c < 61) return ind + ref2At() + "[" + idx() + "][" + idx() + "] = " + intExpr(0) + ";\n";
        if (c < 65) return ind + "z[" + idx() + "] = " + pick("new int[" + len() + "][" + len() + "]", qk(), "new int[2][2]") + ";\n";
        if (c < 68) return ind + pick("i", "j", "x1") + " = " + pick("i + 1", "j + 1", "i ^ j", "x1 + 1") + ";\n";
        if (c < 78 && depth < 3) {
            depth++;
            String s = ind + "if (" + cond() + ") {\n" + stmts(1 + r.nextInt(3), ind + "  ") + ind + "}";
            if (p(0.6)) {
                s += " else {\n" + stmts(1 + r.nextInt(2), ind + "  ") + ind + "}";
            }
            depth--;
            return s + "\n";
        }
        if (c < 90 && depth < 3) {
            depth++;
            String s = loopHead(ind) + stmts(1 + r.nextInt(3), ind + "  ") + jump(ind + "  ") + stmts(r.nextInt(2), ind + "  ") + loopTail(ind);
            depth--;
            return s;
        }
        if (c < 93 && depth < 3) {
            return ind + "if (" + cond() + ") { return" + earlyRet() + "; }\n";
        }
        if (c < 96) {
            return jump(ind);
        }
        return ind + pick("a = " + ref1(), "m = " + ref2(), "z[" + idx() + "] = m", "a = new int[2]", "n = new int[2][2]") + ";\n";
    }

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

    private String method(int k) {
        depth = 0;
        loops = 0;
        blocks = 0;
        loopVars.clear();
        loopLabels.clear();
        ret = pick("void", "void", "int", "int[]", "int[][]");
        StringBuilder sb = new StringBuilder();
        sb.append("  static ").append(ret).append(" m").append(k).append("(int[] a, int[] b, int[][] m, int[][] n, int[][][] z, int i, int j) {\n");
        sb.append("    int x1 = ").append(r.nextInt(3)).append(";\n    int x2 = 0;\n");
        for (int q = 1; q <= 3; q++) {
            sb.append("    int[] r").append(q).append(" = ").append(pick("a", "b", "m[0]", "new int[2]", "a", "n[1]", p(0.05) ? "null" : "b")).append(";\n");
        }
        for (int q = 1; q <= 2; q++) {
            sb.append("    int[][] q").append(q).append(" = ").append(pick("m", "n", "new int[2][2]", "z[0]")).append(";\n");
        }
        sb.append(stmts(3 + r.nextInt(5), "    "));
        switch (ret) {
            case "void":
                break;
            case "int":
                sb.append("    return x1 + ").append(intExpr(1)).append(";\n");
                break;
            case "int[]":
                sb.append("    return ").append(p(0.6) ? pick("new int[" + len() + "]", "r1", "r2", "r3") : ref1()).append(";\n");
                break;
            default:
                sb.append("    return ").append(p(0.6) ? pick("new int[" + len() + "][" + len() + "]", "q1", "q2") : ref2()).append(";\n");
        }
        return sb.append("  }\n").toString();
    }
}
