package achates.structure;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * Random Java methods that {@code javac} accepts and that end on every argument: structured statements (assignments, {@code if},
 * {@code while}, {@code for}, {@code do}, {@code switch} with fall-through, labeled loops and blocks, {@code break}, {@code continue},
 * {@code return}) over {@code int} variables, with ternaries, short circuits, divisions and a {@code long} comparison in the
 * expressions. A loop is bounded by its own counter (at most 5 iterations), so a nest of three runs a few hundred steps. The generator
 * tracks whether a statement can complete normally, so that no unreachable statement is written.
 */
final class RandomJava {
    /** A statement that a {@code break} or {@code continue} can name; {@code broke} and {@code continued} say that one reachable did. */
    private static final class Scope {
        final String kind; // "loop", "switch" or "block"
        final String label; // null for a switch
        boolean broke;
        boolean continued;

        Scope(String kind, String label) {
            this.kind = kind;
            this.label = label;
        }
    }

    private final Random rnd;
    private final StringBuilder sb = new StringBuilder();
    private int counters;
    private int labels;
    private final List<Scope> scopes = new ArrayList<>(); // the loops, switches and labeled blocks around the statement, innermost last
    private final int maxDepth;
    private final int maxIterations;
    private int budget;
    private int indent = 2;
    /** With calls (M2-T1e): the methods {@code m0} to {@code m<callable - 1>} and the helpers may be called; none draws a number otherwise. */
    private final boolean calls;
    private final int callable;

    private RandomJava(Random rnd, int maxDepth) {
        this(rnd, maxDepth, false, 0);
    }

    private RandomJava(Random rnd, int maxDepth, boolean calls, int callable) {
        this.calls = calls;
        this.callable = callable;
        this.rnd = rnd;
        this.maxDepth = maxDepth;
        // a nest of loops runs the product of their bounds: deep nests run each loop once, and every method is small
        this.maxIterations = maxDepth > 6 ? 1 : 5;
        this.budget = maxDepth > 6 ? 90 : 40;
    }

    /** A class {@code p.<name>} with {@code methods} random methods {@code m0}, {@code m1}, … of {@code (int, int)} returning {@code int}. */
    static String source(String name, long seed, int methods, int maxDepth) {
        StringBuilder out = new StringBuilder("package p;\npublic class " + name + " {\n");
        for (int i = 0; i < methods; i++) {
            out.append(new RandomJava(new Random(seed * 1000 + i), maxDepth).method("m" + i));
        }
        return out.append("}\n").toString();
    }

    /**
     * {@link #source} with calls: helpers {@code g}, {@code dz} (divides by {@code q & 3}: throws), {@code pz} (a {@code boolean}) and
     * {@code lw} (a {@code long}); {@code m0} to {@code m2} call the helpers only, and every later method also calls {@code m0} to
     * {@code m2}, so a chain of calls is two deep and a loop that calls costs the product of the bounds at most twice.
     */
    static String sourceWithCalls(String name, long seed, int methods, int maxDepth) {
        StringBuilder out = new StringBuilder("package p;\npublic class " + name + " {\n"
                + "    static int g(int p, int q) { return p * 3 + q; }\n"
                + "    static int dz(int p, int q) { return p / (q & 3); }\n"
                + "    static boolean pz(int p) { return p > 0; }\n"
                + "    static long lw(long v) { return v * 5; }\n");
        for (int i = 0; i < methods; i++) {
            out.append(new RandomJava(new Random(seed * 1000 + i), maxDepth, true, i < 3 ? 0 : 3).method("m" + i));
        }
        return out.append("}\n").toString();
    }

    /** A call as an expression of type {@code int}: a helper, or one of the first three methods. */
    private String callExpr(int depth) {
        int k = rnd.nextInt(callable > 0 ? 6 : 4);
        return switch (k) {
            case 0 -> "g(" + expr(depth - 1) + ", " + expr(depth - 1) + ")";
            case 1 -> "dz(" + expr(depth - 1) + ", " + expr(depth - 1) + ")";
            case 2 -> "(pz(" + expr(depth - 1) + ") ? " + expr(depth - 1) + " : " + expr(depth - 1) + ")";
            case 3 -> "(int) lw(" + expr(depth - 1) + ")";
            default -> "m" + rnd.nextInt(callable) + "(" + expr(depth - 1) + ", " + expr(depth - 1) + ")";
        };
    }

    /** A call as a statement, its result dropped: {@code pop} or {@code pop2}. */
    private String callStatement() {
        int k = rnd.nextInt(callable > 0 ? 5 : 3);
        return switch (k) {
            case 0 -> "g(" + expr(1) + ", " + expr(1) + ");";
            case 1 -> "dz(" + expr(1) + ", " + expr(1) + ");";
            case 2 -> "lw(" + expr(1) + ");";
            default -> "m" + rnd.nextInt(callable) + "(" + expr(1) + ", " + expr(1) + ");";
        };
    }

    private String method(String name) {
        line("static int " + name + "(int a, int b) {");
        indent++;
        line("int x = a, y = b, z = a ^ b, acc = 0;");
        boolean completes = sequence(0, 2 + rnd.nextInt(4));
        if (completes) {
            line("return acc + x + y + z;");
        }
        indent--;
        line("}");
        return sb.toString();
    }

    private void line(String s) {
        sb.append("    ".repeat(Math.max(0, indent - 1))).append(s).append('\n');
    }

    // ---- expressions

    private String variable() {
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
        int[] interesting = {0, 1, -1, 2, 3, 5, 7, 10, 100, 255, 1000, 65536, Integer.MAX_VALUE, Integer.MIN_VALUE};
        return rnd.nextInt(3) == 0 ? Integer.toString(interesting[rnd.nextInt(interesting.length)]) : Integer.toString(rnd.nextInt(20) - 5);
    }

    private String expr(int depth) {
        if (depth <= 0 || rnd.nextInt(4) == 0) {
            return rnd.nextInt(3) == 0 ? "(" + constant() + ")" : variable();
        }
        if (calls && rnd.nextInt(6) == 0) {
            return callExpr(depth);
        }
        return switch (rnd.nextInt(10)) {
            case 0 -> "(" + expr(depth - 1) + " + " + expr(depth - 1) + ")";
            case 1 -> "(" + expr(depth - 1) + " - " + expr(depth - 1) + ")";
            case 2 -> "(" + expr(depth - 1) + " * " + expr(depth - 1) + ")";
            case 3 -> "(" + expr(depth - 1) + " & " + expr(depth - 1) + ")";
            case 4 -> "(" + expr(depth - 1) + " ^ " + expr(depth - 1) + ")";
            case 5 -> "(" + expr(depth - 1) + " >> (" + expr(depth - 1) + " & 7))";
            case 6 -> "(" + cond(depth - 1) + " ? " + expr(depth - 1) + " : " + expr(depth - 1) + ")";
            case 7 -> "(" + expr(depth - 1) + " / ((" + expr(depth - 1) + " & 7) | 1))";
            case 8 -> "(-" + expr(depth - 1) + ")";
            default -> "(" + expr(depth - 1) + " | " + expr(depth - 1) + ")";
        };
    }

    private String cond(int depth) {
        String[] ops = {"<", "<=", ">", ">=", "==", "!="};
        if (depth <= 0 || rnd.nextInt(3) == 0) {
            if (rnd.nextInt(12) == 0) {
                return "((long) " + variable() + " * " + variable() + " " + ops[rnd.nextInt(6)] + " (long) " + variable() + " << " + (1 + rnd.nextInt(20)) + ")";
            }
            return "(" + expr(1) + " " + ops[rnd.nextInt(6)] + " " + expr(1) + ")";
        }
        if (calls && rnd.nextInt(8) == 0) {
            return "pz(" + expr(depth - 1) + ")";
        }
        return switch (rnd.nextInt(4)) {
            case 0 -> "(" + cond(depth - 1) + " && " + cond(depth - 1) + ")";
            case 1 -> "(" + cond(depth - 1) + " || " + cond(depth - 1) + ")";
            case 2 -> "(!" + cond(depth - 1) + ")";
            default -> "(" + expr(2) + " " + ops[rnd.nextInt(6)] + " " + expr(2) + ")";
        };
    }

    // ---- statements; each returns whether it can complete normally (JLS 14.22)

    private boolean sequence(int depth, int n) {
        for (int i = 0; i < n; i++) {
            if (!statement(depth)) {
                return false;
            }
        }
        return true;
    }

    private boolean statement(int depth) {
        if (calls && rnd.nextInt(12) == 0) {
            line(callStatement());
            return true;
        }
        int kinds = depth >= maxDepth || --budget <= 0 ? 5 : 15;
        switch (rnd.nextInt(kinds)) {
            case 0 -> {
                line(pick("x", "y", "z") + " = " + expr(3) + ";");
                return true;
            }
            case 1 -> {
                line("acc += " + expr(2) + ";");
                return true;
            }
            case 2 -> {
                line(pick("x", "y", "z") + " += " + cond(2) + " ? " + expr(1) + " : " + expr(1) + ";");
                return true;
            }
            case 3 -> {
                line(pick("x", "y", "z") + "++;");
                return true;
            }
            case 4 -> {
                if (rnd.nextInt(8) == 0) {
                    line("return " + expr(2) + ";");
                    return false;
                }
                line("acc ^= " + expr(2) + ";");
                return true;
            }
            case 5, 6, 7 -> {
                return ifStatement(depth);
            }
            case 8 -> {
                return whileLoop(depth);
            }
            case 9 -> {
                return forLoop(depth);
            }
            case 10 -> {
                return doLoop(depth);
            }
            case 11 -> {
                return switchStatement(depth);
            }
            case 12 -> {
                return labeledBlock(depth);
            }
            default -> {
                return jump();
            }
        }
    }

    private String pick(String... names) {
        return names[rnd.nextInt(names.length)];
    }

    private Scope innermost(String... kinds) {
        for (int i = scopes.size() - 1; i >= 0; i--) {
            for (String k : kinds) {
                if (scopes.get(i).kind.equals(k)) {
                    return scopes.get(i);
                }
            }
        }
        return null;
    }

    /** {@code break}, {@code continue} or a labeled one, when something encloses it; else an assignment. */
    private boolean jump() {
        if (scopes.isEmpty()) {
            line("z = " + expr(2) + ";");
            return true;
        }
        Scope target;
        String text;
        switch (rnd.nextInt(4)) {
            case 0 -> {
                target = innermost("loop", "switch");
                text = "break;";
                if (target != null) {
                    target.broke = true;
                }
            }
            case 1 -> {
                target = innermost("loop");
                text = "continue;";
                if (target != null) {
                    target.continued = true;
                }
            }
            case 2 -> {
                target = scopes.get(rnd.nextInt(scopes.size()));
                text = target.label == null ? null : "break " + target.label + ";";
                target.broke = true;
            }
            default -> {
                target = innermost("loop");
                if (target != null) {
                    List<Scope> loopsAround = new ArrayList<>();
                    for (Scope sc : scopes) {
                        if (sc.kind.equals("loop")) {
                            loopsAround.add(sc);
                        }
                    }
                    target = loopsAround.get(rnd.nextInt(loopsAround.size()));
                    target.continued = true;
                    text = "continue " + target.label + ";";
                } else {
                    text = null;
                }
            }
        }
        if (target == null || text == null) {
            line("z = " + expr(2) + ";");
            return true;
        }
        line(text);
        return false;
    }

    private boolean ifStatement(int depth) {
        line("if (" + cond(2) + ") {");
        indent++;
        boolean thenCompletes = sequence(depth + 1, 1 + rnd.nextInt(3));
        indent--;
        boolean elseCompletes = true;
        if (rnd.nextInt(3) != 0) {
            line("} else {");
            indent++;
            elseCompletes = sequence(depth + 1, 1 + rnd.nextInt(3));
            indent--;
        }
        line("}");
        return thenCompletes || elseCompletes;
    }

    private String newLabel() {
        return "L" + labels++;
    }

    private boolean whileLoop(int depth) {
        String c = "c" + counters++;
        String label = newLabel();
        line("int " + c + " = 0;");
        line(label + ": while (" + c + "++ < " + (1 + rnd.nextInt(maxIterations)) + " && " + cond(2) + ") {");
        loopBody(depth, label);
        line("}");
        return true;
    }

    private boolean forLoop(int depth) {
        String i = "i" + counters++;
        String label = newLabel();
        line(label + ": for (int " + i + " = 0; " + i + " < " + (1 + rnd.nextInt(maxIterations)) + "; " + i + (rnd.nextInt(3) == 0 ? " += 2" : "++") + ") {");
        loopBody(depth, label);
        line("}");
        return true;
    }

    private boolean doLoop(int depth) {
        String c = "c" + counters++;
        String label = newLabel();
        line("int " + c + " = 0;");
        line(label + ": do {");
        Scope scope = new Scope("loop", label);
        boolean bodyCompletes = loopBody(depth, scope);
        // when nothing reaches the condition (the body ends in a jump or a return, and no `continue` of this loop is reachable) it is
        // dead code, in which ECJ finds that the counter "may not have been initialized" and javac does not (JLS 16.2.10: vacuously
        // assigned): write a condition that mentions no variable, so that both compilers take the program (M2-T2b)
        boolean reached = bodyCompletes || scope.continued;
        String counted = c + "++ < " + (1 + rnd.nextInt(maxIterations)) + " && " + cond(2); // drawn either way: the programs of the other seeds stay as they were
        line("} while (" + (reached ? counted : "false") + ");");
        // JLS 14.22: the body completes or a reachable continue targets the loop (the condition is not constant), or a break leaves it
        return bodyCompletes || scope.continued || scope.broke;
    }

    private void loopBody(int depth, String label) {
        loopBody(depth, new Scope("loop", label));
    }

    private boolean loopBody(int depth, Scope scope) {
        scopes.add(scope);
        indent++;
        boolean completes = sequence(depth + 1, 1 + rnd.nextInt(4));
        indent--;
        scopes.remove(scopes.size() - 1);
        return completes;
    }

    private boolean labeledBlock(int depth) {
        String label = newLabel();
        Scope scope = new Scope("block", label);
        line(label + ": {");
        scopes.add(scope);
        indent++;
        boolean completes = sequence(depth + 1, 1 + rnd.nextInt(2));
        if (completes) {
            line("if (" + cond(2) + ") {");
            indent++;
            line("break " + label + ";");
            indent--;
            line("}");
            scope.broke = true;
            completes = sequence(depth + 1, 1 + rnd.nextInt(2));
        }
        indent--;
        scopes.remove(scopes.size() - 1);
        line("}");
        return completes || scope.broke;
    }

    private boolean switchStatement(int depth) {
        boolean sparse = rnd.nextInt(3) == 0;
        int[] keys;
        if (sparse) {
            int[] pool = {-70000, -5, 0, 3, 17, 100, 1000, 70000, Integer.MAX_VALUE, Integer.MIN_VALUE};
            keys = pickDistinct(pool, 2 + rnd.nextInt(4));
            line("switch (" + (rnd.nextBoolean() ? "x" : "z ^ y") + ") {");
        } else {
            int[] pool = {0, 1, 2, 3, 4, 5, 6, 7};
            keys = pickDistinct(pool, 2 + rnd.nextInt(5));
            line("switch (" + expr(1) + " & 7) {");
        }
        Scope scope = new Scope("switch", null);
        scopes.add(scope);
        boolean hasDefault = rnd.nextInt(10) < 6;
        int arms = keys.length + (hasDefault ? 1 : 0);
        int defaultAt = hasDefault ? rnd.nextInt(arms) : -1;
        int key = 0;
        boolean last = true;
        for (int arm = 0; arm < arms; arm++) {
            indent++;
            line(arm == defaultAt ? "default:" : "case " + keys[key++] + ":");
            indent++;
            boolean completes = rnd.nextInt(8) == 0 || sequence(depth + 1, 1 + rnd.nextInt(2));
            if (completes && rnd.nextInt(10) < 7) {
                line("break;");
                scope.broke = true;
                completes = false;
            }
            last = completes;
            indent -= 2;
        }
        scopes.remove(scopes.size() - 1);
        line("}");
        // JLS 14.22: no default, or the last arm completes, or a break leaves the switch
        return !hasDefault || last || scope.broke;
    }

    private int[] pickDistinct(int[] pool, int n) {
        List<Integer> all = new ArrayList<>();
        for (int v : pool) {
            all.add(v);
        }
        java.util.Collections.shuffle(all, rnd);
        int[] out = new int[Math.min(n, all.size())];
        for (int i = 0; i < out.length; i++) {
            out[i] = all.get(i);
        }
        return out;
    }
}
