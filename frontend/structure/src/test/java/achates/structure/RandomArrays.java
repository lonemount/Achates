package achates.structure;

import java.util.Random;

/**
 * Random Java methods over arrays that {@code javac} and {@code ecj} accept and that end on every argument: {@code int}, {@code long},
 * {@code byte}, {@code char}, {@code short} and {@code boolean} arrays, an array of {@code int} arrays, reads and writes with an index
 * that is usually in range and sometimes not, compound assignments and increments of elements, casts to the narrow types, tests for
 * {@code null}, a local array made by {@code new} with a count that is sometimes negative, rows stored into rows, an array parameter
 * assigned another array or {@code null}, ternaries that pick an array, {@code if}, {@code for} with a constant bound, {@code while} on a
 * counter and {@code switch}. Every method has the parameters {@code (int a, int b, int[] p, long[] q, byte[] r, int[][] g)}, and the
 * arguments are the edge arrays of {@link ArrayChecks} (null, empty, short, aliased), so most methods throw on some input: the exception
 * and the order of the effects before it are what the comparison with the JVM is for.
 */
final class RandomArrays {
    private final Random rnd;
    private final StringBuilder sb = new StringBuilder();
    private int indent = 2;
    private int budget = 28;
    private int counters;

    private RandomArrays(Random rnd) {
        this.rnd = rnd;
    }

    /** A class {@code p.<name>} with {@code methods} random methods {@code m0}, {@code m1}, … returning {@code int}. */
    static String source(String name, long seed, int methods) {
        StringBuilder out = new StringBuilder("package p;\npublic class " + name + " {\n");
        for (int i = 0; i < methods; i++) {
            out.append(new RandomArrays(new Random(seed * 1000 + i)).method("m" + i));
        }
        return out.append("}\n").toString();
    }

    private String method(String name) {
        line("static int " + name + "(int a, int b, int[] p, long[] q, byte[] r, int[][] g) {");
        indent++;
        line("int x = a, y = b, z = a ^ b, acc = 0;");
        line("int[] t = new int[3 + (a & 3)];");
        line("char[] c = new char[4];");
        line("short[] s = new short[3];");
        line("boolean[] f = new boolean[4];");
        sequence(0, 3 + rnd.nextInt(5));
        line("return acc + x + y + z + t[0] + c[1] + s[2] + (f[3] ? 1 : 0);");
        indent--;
        line("}");
        return sb.toString();
    }

    private void line(String s) {
        sb.append("    ".repeat(Math.max(0, indent - 1))).append(s).append('\n');
    }

    // ---- expressions

    private String var() {
        return switch (rnd.nextInt(6)) {
            case 0 -> "x";
            case 1 -> "y";
            case 2 -> "z";
            case 3 -> "acc";
            case 4 -> "a";
            default -> "b";
        };
    }

    private String constant() {
        int[] interesting = {0, 1, -1, 2, 3, 5, 7, 100, 127, 128, 255, 256, 32767, 65535, Integer.MAX_VALUE, Integer.MIN_VALUE};
        return rnd.nextInt(3) == 0 ? "(" + interesting[rnd.nextInt(interesting.length)] + ")" : Integer.toString(rnd.nextInt(10));
    }

    /** An index that is in 0..3 unless the generator chose a raw expression. */
    private String index(int depth) {
        return rnd.nextInt(6) == 0 ? expr(depth - 1) : "(" + expr(depth - 1) + " & 3)";
    }

    /** An array of {@code int}s, by name or picked by a ternary. */
    private String ints(int depth) {
        return switch (rnd.nextInt(depth > 0 ? 6 : 3)) {
            case 0, 1 -> "p";
            case 2 -> "t";
            case 3 -> "(" + cond(depth - 1) + " ? p : t)";
            case 4 -> "g[" + index(depth) + "]";
            default -> "(" + cond(depth - 1) + " ? g[" + index(depth) + "] : t)";
        };
    }

    private String expr(int depth) {
        if (depth <= 0 || rnd.nextInt(4) == 0) {
            return rnd.nextBoolean() ? var() : constant();
        }
        return switch (rnd.nextInt(18)) {
            case 0 -> "(" + expr(depth - 1) + " + " + expr(depth - 1) + ")";
            case 1 -> "(" + expr(depth - 1) + " - " + expr(depth - 1) + ")";
            case 2 -> "(" + expr(depth - 1) + " * " + expr(depth - 1) + ")";
            case 3 -> "(" + expr(depth - 1) + " ^ " + expr(depth - 1) + ")";
            case 4 -> "(" + expr(depth - 1) + " / " + (rnd.nextBoolean() ? expr(depth - 1) : "(" + expr(depth - 1) + " | 1)") + ")";
            case 5 -> ints(depth) + "[" + index(depth) + "]";
            case 6 -> "r[" + index(depth) + "]";
            case 7 -> "(int) q[" + index(depth) + "]";
            case 8 -> "c[" + index(depth) + "]";
            case 9 -> "s[" + index(depth) + "]";
            case 10 -> "(f[" + index(depth) + "] ? 1 : 0)";
            case 11 -> ints(depth) + ".length";
            case 12 -> "(byte) " + expr(depth - 1);
            case 13 -> "(char) " + expr(depth - 1);
            case 14 -> "(short) " + expr(depth - 1);
            case 15 -> "(" + cond(depth - 1) + " ? " + expr(depth - 1) + " : " + expr(depth - 1) + ")";
            case 16 -> "(-" + expr(depth - 1) + ")";
            default -> "g[" + index(depth) + "][" + index(depth) + "]";
        };
    }

    private String cond(int depth) {
        return switch (rnd.nextInt(8)) {
            case 0 -> expr(depth) + " < " + expr(depth);
            case 1 -> expr(depth) + " == " + expr(depth);
            case 2 -> "p == null";
            case 3 -> "g != null";
            case 4 -> "(p != null && p.length > " + index(depth) + ")";
            case 5 -> "r[" + index(depth) + "] > 0";
            case 6 -> "(f[" + index(depth) + "] || " + expr(depth) + " > 0)";
            default -> "(" + expr(depth) + " & 1) != 0";
        };
    }

    // ---- statements

    private void sequence(int depth, int count) {
        for (int i = 0; i < count && budget > 0; i++) {
            statement(depth);
        }
    }

    private void statement(int depth) {
        budget--;
        int k = rnd.nextInt(depth >= 3 ? 14 : 21);
        switch (k) {
            case 0, 1 -> line(var2() + " = " + expr(3) + ";");
            case 2 -> line(var2() + " += " + expr(2) + ";");
            case 3 -> line("p[" + index(2) + "] = " + expr(2) + ";");
            case 4 -> line("r[" + index(2) + "] = (byte) " + expr(2) + ";");
            case 5 -> line("q[" + index(2) + "] = (long) " + expr(2) + " * " + expr(1) + ";");
            case 6 -> line("g[" + index(2) + "][" + index(2) + "] = " + expr(2) + ";");
            case 7 -> line("c[" + index(2) + "] = (char) " + expr(2) + ";");
            case 8 -> line("s[" + index(2) + "] += " + expr(1) + ";");
            case 9 -> line("f[" + index(2) + "] = " + cond(1) + ";");
            case 10 -> line(rnd.nextBoolean() ? "t[" + index(2) + "]++;" : "--p[" + index(2) + "];");
            case 11 -> line(rnd.nextBoolean() ? "r[" + index(2) + "] ^= " + expr(1) + ";" : "p[" + index(2) + "] <<= " + expr(1) + ";");
            case 12 -> line("g[" + index(2) + "] = " + ints(1) + ";");
            case 13 -> line(switch (rnd.nextInt(5)) {
                case 0 -> "p = t;";
                case 1 -> "t = new int[" + expr(1) + " & 7];";
                case 2 -> "t = p;";
                case 3 -> "p = " + (rnd.nextInt(3) == 0 ? "null" : "g[" + index(2) + "]") + ";";
                default -> "acc += " + ints(1) + ".length;";
            });
            case 14, 15 -> {
                line("if (" + cond(2) + ") {");
                indent++;
                sequence(depth + 1, 1 + rnd.nextInt(2));
                indent--;
                if (rnd.nextBoolean()) {
                    line("} else {");
                    indent++;
                    sequence(depth + 1, 1 + rnd.nextInt(2));
                    indent--;
                }
                line("}");
            }
            case 16, 17 -> {
                String i = "i" + (counters++);
                line("for (int " + i + " = 0; " + i + " < " + (1 + rnd.nextInt(4)) + "; " + i + "++) {");
                indent++;
                sequence(depth + 1, 1 + rnd.nextInt(3));
                line("acc += " + i + ";");
                indent--;
                line("}");
            }
            case 18 -> {
                line("switch (" + expr(2) + " & 3) {");
                indent++;
                for (int v = 0; v < 3; v++) {
                    line("case " + v + ":");
                    indent++;
                    sequence(depth + 1, 1);
                    if (rnd.nextBoolean()) {
                        line("break;");
                    }
                    indent--;
                }
                line("default:");
                indent++;
                sequence(depth + 1, 1);
                indent--;
                indent--;
                line("}");
            }
            case 19 -> {
                String w = "w" + (counters++);
                line("int " + w + " = 0;");
                line("while (" + w + " < " + (1 + rnd.nextInt(3)) + " && " + cond(1) + ") {");
                indent++;
                sequence(depth + 1, 1 + rnd.nextInt(2));
                line(w + "++;");
                indent--;
                line("}");
            }
            default -> line("if (" + cond(1) + ") return " + expr(2) + ";");
        }
    }

    private String var2() {
        return switch (rnd.nextInt(4)) {
            case 0 -> "x";
            case 1 -> "y";
            case 2 -> "z";
            default -> "acc";
        };
    }
}
