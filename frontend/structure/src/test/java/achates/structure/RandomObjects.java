package achates.structure;

import java.util.Random;

/**
 * Random Java methods over objects that {@code javac} and {@code ecj} accept and that end on every argument: two final classes with fields of
 * every type of the IR ({@code P}: {@code int}, {@code long}, {@code boolean}, {@code byte}, {@code char}, {@code short}, an {@code int} array and a
 * {@code P}; {@code Q}: an {@code int}, a {@code P} and an array) and four constructors, reads and writes of fields (compound assignments,
 * increments, casts to the narrow types), tests for {@code null}, local variables of the class types that are assigned a parameter, a field, a
 * {@code new} or {@code null} (a ternary picks one, which puts an object on the stack at a join), a walk along {@code next} that a counter
 * bounds, {@code if}, {@code for} with a constant bound, {@code while}, {@code switch}, and {@code throw} of a modeled exception. Every method
 * has the parameters {@code (int a, int b, P p, P q, Q r, int[] w)}, and the arguments are made by {@link ObjectsJvm.Gen} (an object with random
 * fields, an alias of another, {@code null} now and then), so most methods throw on some input: the exception, and the order of the effects before
 * it, are what the comparison with the JVM is for.
 *
 * <p>Nothing here calls a method (a constructor is the only call), and no two references are compared with {@code ==}: the lifter lifts every
 * method this generator writes, and a method that it refuses is a failure of the test.
 */
final class RandomObjects {
    private final Random rnd;
    private final StringBuilder sb = new StringBuilder();
    private int indent = 2;
    private int budget = 26;
    private int counters;

    private RandomObjects(Random rnd) {
        this.rnd = rnd;
    }

    /** A class {@code p.<name>} with {@code methods} random methods {@code m0}, {@code m1}, … returning {@code int}. */
    static String source(String name, long seed, int methods) {
        StringBuilder out = new StringBuilder("package p;\npublic class " + name + " {\n"
                + "    static final class P {\n"
                + "        int x; int y; long z; boolean f; byte b; char c; short s; int[] w; P next;\n"
                + "        P() { }\n"
                + "        P(int x) { this.x = x; }\n"
                + "        P(int x, int y) { this(x); this.y = y; }\n"
                + "        P(int x, P next) { this.x = x; this.next = next; }\n"
                + "    }\n"
                + "    static final class Q {\n"
                + "        int a; P p; int[] w;\n"
                + "        Q(int a, P p) { this.a = a; this.p = p; }\n"
                + "        Q(int a) { this(a, null); }\n"
                + "    }\n"
                + "    static final class E extends RuntimeException { E() { super(); } E(String m) { super(m); } }\n");
        for (int i = 0; i < methods; i++) {
            out.append(new RandomObjects(new Random(seed * 1000 + i)).method("m" + i));
        }
        return out.append("}\n").toString();
    }

    private String method(String name) {
        line("static int " + name + "(int a, int b, P p, P q, Q r, int[] w) {");
        indent++;
        line("int x = a, y = b, z = a ^ b, acc = 0;");
        line("P t = p;");
        line("P u = q;");
        line("Q v = r;");
        sequence(0, 3 + rnd.nextInt(5));
        line("return acc + x + y + z + (t == null ? 1 : 2) + (u == null ? 3 : 4) + (v == null ? 5 : 6);");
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

    /** A reference of type {@code P}: a local, a parameter, a field of one, or one of two picked by a ternary. */
    private String obj(int depth) {
        return switch (rnd.nextInt(depth > 0 ? 9 : 4)) {
            case 0 -> "p";
            case 1 -> "q";
            case 2 -> "t";
            case 3 -> "u";
            case 4 -> "v.p";
            case 5 -> obj(depth - 1) + ".next";
            case 6 -> "(" + cond(depth - 1) + " ? " + obj(depth - 1) + " : " + obj(depth - 1) + ")";
            case 7 -> "(" + cond(depth - 1) + " ? t : (P) null)"; // a cast null: javac 21 fails on the null type of (c ? t : null) used as the target of a compound assignment
            default -> "new P(" + expr(depth - 1) + ")";
        };
    }

    /**
     * A reference of type {@code P} that is the target of an assignment: one that has no ternary with a {@code null} arm, because javac 21 fails with an
     * internal error ({@code Invalid pool entry}) on {@code (c ? t : null).y += e}.
     */
    private String target() {
        for (int tries = 0; tries < 8; tries++) {
            String candidate = obj(1);
            if (!candidate.contains(": null)")) { // (the generator no longer writes one; the check stays for a later arm)
                return candidate;
            }
        }
        return "p";
    }

    /** A reference of type {@code Q} (never {@code new}: the walk would not end for a reader). */
    private String queue(int depth) {
        return rnd.nextInt(3) == 0 ? "(" + cond(depth - 1) + " ? v : r)" : rnd.nextBoolean() ? "v" : "r";
    }

    private String index(int depth) {
        return rnd.nextInt(6) == 0 ? expr(depth - 1) : "(" + expr(depth - 1) + " & 3)";
    }

    private String expr(int depth) {
        if (depth <= 0 || rnd.nextInt(4) == 0) {
            return rnd.nextBoolean() ? var() : constant();
        }
        return switch (rnd.nextInt(20)) {
            case 0 -> "(" + expr(depth - 1) + " + " + expr(depth - 1) + ")";
            case 1 -> "(" + expr(depth - 1) + " - " + expr(depth - 1) + ")";
            case 2 -> "(" + expr(depth - 1) + " * " + expr(depth - 1) + ")";
            case 3 -> "(" + expr(depth - 1) + " ^ " + expr(depth - 1) + ")";
            case 4 -> "(" + expr(depth - 1) + " / " + (rnd.nextBoolean() ? expr(depth - 1) : "(" + expr(depth - 1) + " | 1)") + ")";
            case 5 -> obj(depth) + ".x";
            case 6 -> obj(depth) + ".y";
            case 7 -> "(int) " + obj(depth) + ".z";
            case 8 -> "(" + obj(depth) + ".f ? 1 : 0)";
            case 9 -> obj(depth) + ".b";
            case 10 -> obj(depth) + ".c";
            case 11 -> obj(depth) + ".s";
            case 12 -> obj(depth) + ".w[" + index(depth) + "]";
            case 13 -> obj(depth) + ".w.length";
            case 14 -> queue(depth) + ".a";
            case 15 -> "(byte) " + expr(depth - 1);
            case 16 -> "(char) " + expr(depth - 1);
            case 17 -> "(" + cond(depth - 1) + " ? " + expr(depth - 1) + " : " + expr(depth - 1) + ")";
            case 18 -> "(-" + expr(depth - 1) + ")";
            default -> "w[" + index(depth) + "]";
        };
    }

    private String cond(int depth) {
        return switch (rnd.nextInt(9)) {
            case 0 -> expr(depth) + " < " + expr(depth);
            case 1 -> expr(depth) + " == " + expr(depth);
            case 2 -> "p == null";
            case 3 -> "t != null";
            case 4 -> "u == null";
            case 5 -> "v != null";
            case 6 -> "(" + obj(Math.min(depth, 1)) + " != null && " + expr(Math.min(depth, 1)) + " > 0)";
            case 7 -> obj(depth) + ".f";
            default -> "(" + expr(depth) + " & 1) != 0";
        };
    }

    // ---- statements

    private void sequence(int depth, int count) {
        for (int i = 0; i < count && budget > 0; i++) {
            statement(depth);
        }
    }

    private String field() {
        return switch (rnd.nextInt(8)) {
            case 0 -> "x";
            case 1 -> "y";
            case 2 -> "z";
            case 3 -> "f";
            case 4 -> "b";
            case 5 -> "c";
            case 6 -> "s";
            default -> "w";
        };
    }

    private void statement(int depth) {
        budget--;
        int k = rnd.nextInt(depth >= 3 ? 16 : 24);
        switch (k) {
            case 0, 1 -> line(var2() + " = " + expr(3) + ";");
            case 2 -> line(var2() + " += " + expr(2) + ";");
            case 3 -> line(target() + ".x = " + expr(2) + ";");
            case 4 -> line(target() + ".y += " + expr(2) + ";");
            case 5 -> line(target() + ".z = (long) " + expr(2) + " * " + expr(1) + ";");
            case 6 -> line(target() + ".f = " + cond(1) + ";");
            case 7 -> line(target() + ".b = (byte) " + expr(2) + ";");
            case 8 -> line(target() + ".c = (char) " + expr(2) + ";");
            case 9 -> line(target() + ".s = (short) " + expr(2) + ";");
            case 10 -> line(target() + "." + (rnd.nextBoolean() ? "x++;" : "y--;"));
            case 11 -> line(target() + ".w = new int[" + expr(1) + " & 7];");
            case 12 -> line(target() + ".w[" + index(2) + "] = " + expr(2) + ";");
            case 13 -> line(target() + ".next = " + obj(1) + ";");
            case 14 -> line(queue(1) + (rnd.nextBoolean() ? ".p = " + obj(1) : ".a = " + expr(2)) + ";");
            case 15 -> line(switch (rnd.nextInt(8)) {
                case 0 -> "t = " + obj(2) + ";";
                case 1 -> "u = " + obj(2) + ";";
                case 2 -> "t = new P(" + expr(1) + ", " + expr(1) + ");";
                case 3 -> "u = new P(" + expr(1) + ", " + obj(1) + ");";
                case 4 -> "v = new Q(" + expr(1) + ", " + obj(1) + ");";
                case 5 -> "v = new Q(" + expr(1) + ");";
                case 6 -> "t = null;";
                default -> "v = " + queue(1) + ";";
            });
            case 16, 17 -> {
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
            case 18, 19 -> {
                String i = "i" + (counters++);
                line("for (int " + i + " = 0; " + i + " < " + (1 + rnd.nextInt(4)) + "; " + i + "++) {");
                indent++;
                sequence(depth + 1, 1 + rnd.nextInt(3));
                line("acc += " + i + ";");
                indent--;
                line("}");
            }
            case 20 -> {
                String n = "n" + (counters++);
                String walker = "m" + (counters++);
                line("int " + n + " = 0;");
                line("P " + walker + " = " + obj(1) + ";");
                line("while (" + walker + " != null && " + n + " < " + (1 + rnd.nextInt(4)) + ") {");
                indent++;
                line("acc += " + walker + ".x;");
                sequence(depth + 1, rnd.nextInt(2));
                line(walker + " = " + walker + ".next;");
                line(n + "++;");
                indent--;
                line("}");
            }
            case 21 -> {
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
            case 22 -> line("if (" + cond(1) + ") throw new " + (rnd.nextBoolean() ? "IllegalArgumentException(\"x\")" : rnd.nextBoolean() ? "E()" : "IllegalStateException()") + ";");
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
