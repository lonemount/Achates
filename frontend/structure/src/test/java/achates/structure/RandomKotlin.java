package achates.structure;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * Random Kotlin functions that {@code kotlinc} accepts and that end on every argument (the counterpart of {@link RandomJava}, M2-T2b):
 * structured statements over {@code Int} variables with a {@code Boolean} flag: assignments, {@code if} and {@code if} as an
 * expression, {@code while}, {@code for} over {@code until}, {@code downTo} and {@code ..}, {@code do}/{@code while}, {@code when}
 * on an {@code Int} with constants (a switch), ranges and shared arms (a chain of tests), {@code repeat}, labeled and plain
 * {@code break} and {@code continue} (also inside {@code when}), {@code return}, and {@code return@repeat}. Expressions have short
 * circuits, divisions and a {@code Long} comparison. A loop is bounded by its own counter (at most 5 iterations).
 *
 * <p>The generator tracks whether a statement can complete normally, so that no code follows a jump. About half of the functions are
 * written in the <em>natural</em> layout ({@link #natural}), the other half in a compact one: the compact layout keeps off the
 * layouts in which {@code kotlinc} writes a {@code nop} ({@code docs/notes/structure.md} has the list that these tests found): no
 * {@code while (true)}, no {@code when} without a subject, a {@code break}, {@code continue} or {@code return@repeat} only as the first
 * statement of an {@code if} or {@code else} block or of a {@code when} arm, an inline lambda on one line, no condition or subject that
 * is a constant (kotlinc drops the dead branch and leaves a {@code nop}), no assignment of a variable to itself. The natural layout
 * writes exactly those: a {@code while (true)} and a {@code when} with no subject, each with its brace alone on its line, a jump after
 * other statements and at the end of a loop body, an inline lambda over several lines and one inline call inside another, a
 * {@code do} loop that ends in {@code while (false)}, a condition that is a constant, a variable assigned to itself. docs/ir-spec.md L21 translates the {@code nop} that kotlinc writes for them as no
 * statement, so those functions are lifted and compared with the JVM like any other. A function is {@code (Int, Int): Int}, so
 * {@link Jvm} can call it.
 */
final class RandomKotlin {
    /** A statement that a {@code break} or {@code continue} can name. */
    private static final class Scope {
        final String label;
        boolean broke;
        boolean continued;

        Scope(String label) {
            this.label = label;
        }
    }

    private final Random rnd;
    private final StringBuilder sb = new StringBuilder();
    private int counters;
    private int labels;
    private final List<Scope> scopes = new ArrayList<>();
    private final List<String> loopVars = new ArrayList<>(); // the variables of the `for`s around the statement: readable, never assigned
    private final int maxDepth;
    /** The natural layout (see the class comment): the lines of the source that kotlinc gives a {@code nop}. */
    private final boolean natural;
    private final int maxIterations;
    private int budget;
    private int indent = 1;
    /** With calls: the helpers {@code g}, {@code dz}, {@code pz} and {@code lw}, and {@code m0} to {@code m<callable - 1>}. */
    private final boolean calls;
    private final int callable;

    private RandomKotlin(Random rnd, int maxDepth, boolean calls, int callable, boolean natural) {
        this.rnd = rnd;
        this.maxDepth = maxDepth;
        this.natural = natural;
        this.calls = calls;
        this.callable = callable;
        this.maxIterations = maxDepth > 6 ? 1 : 5;
        this.budget = maxDepth > 6 ? 90 : 40;
    }

    /** Whether function {@code i} of the class of {@code seed} is written in the natural layout: a draw apart from the function's own, so that the compact functions keep theirs. */
    private static boolean natural(long seed, int i) {
        return new Random(seed * 1000 + i + 0x4e4f50L).nextBoolean();
    }

    /** A file {@code <name>.kt} of {@code methods} functions {@code m0}, {@code m1}, … of {@code (Int, Int)} returning {@code Int}. */
    static String source(String name, long seed, int methods, int maxDepth) {
        StringBuilder out = new StringBuilder("package p\n\n");
        for (int i = 0; i < methods; i++) {
            out.append(new RandomKotlin(new Random(seed * 1000 + i), maxDepth, false, 0, natural(seed, i)).function("m" + i));
        }
        return out.toString();
    }

    /** {@link #source} with calls: the helpers {@code g}, {@code dz} (divides by {@code q and 3}: throws), {@code pz} and {@code lw}. */
    static String sourceWithCalls(String name, long seed, int methods, int maxDepth) {
        StringBuilder out = new StringBuilder("package p\n\n"
                + "fun g(p: Int, q: Int): Int = p * 3 + q\n"
                + "fun dz(p: Int, q: Int): Int = p / (q and 3)\n"
                + "fun pz(p: Int): Boolean = p > 0\n"
                + "fun lw(v: Long): Long = v * 5L\n\n");
        for (int i = 0; i < methods; i++) {
            out.append(new RandomKotlin(new Random(seed * 1000 + i), maxDepth, true, i < 3 ? 0 : 3, natural(seed, i)).function("m" + i));
        }
        return out.toString();
    }

    private String function(String name) {
        line("fun " + name + "(a: Int, b: Int): Int {");
        indent++;
        line("var x = a");
        line("var y = b");
        line("var z = a xor b");
        // a variable that nothing assigns is a constant to kotlinc, which folds the tests on it and leaves nops: start from the arguments
        line("var acc = a and b");
        line("var f = a > b");
        sequence(0, 2 + rnd.nextInt(4));
        line("return acc + x + y + z");
        indent--;
        line("}");
        sb.append('\n');
        return sb.toString();
    }

    private void line(String s) {
        sb.append("    ".repeat(Math.max(0, indent - 1))).append(s).append('\n');
    }

    // ---- expressions

    private String variable() {
        if (!loopVars.isEmpty() && rnd.nextInt(5) == 0) {
            return loopVars.get(rnd.nextInt(loopVars.size()));
        }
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
        String[] interesting = {"0", "1", "(-1)", "2", "3", "5", "7", "10", "100", "255", "1000", "65536", "Int.MAX_VALUE", "Int.MIN_VALUE"};
        return rnd.nextInt(3) == 0 ? interesting[rnd.nextInt(interesting.length)] : "(" + (rnd.nextInt(20) - 5) + ")";
    }

    private String callExpr(int depth) {
        int k = rnd.nextInt(callable > 0 ? 6 : 4);
        return switch (k) {
            case 0 -> "g(" + expr(depth - 1) + ", " + expr(depth - 1) + ")";
            case 1 -> "dz(" + expr(depth - 1) + ", " + expr(depth - 1) + ")";
            case 2 -> "(if (pz(" + expr(depth - 1) + ")) " + expr(depth - 1) + " else " + expr(depth - 1) + ")";
            case 3 -> "lw(" + expr(depth - 1) + ".toLong()).toInt()";
            default -> "m" + rnd.nextInt(callable) + "(" + expr(depth - 1) + ", " + expr(depth - 1) + ")";
        };
    }

    private String callStatement() {
        int k = rnd.nextInt(callable > 0 ? 5 : 3);
        return switch (k) {
            case 0 -> "g(" + expr(1) + ", " + expr(1) + ")";
            case 1 -> "dz(" + expr(1) + ", " + expr(1) + ")";
            case 2 -> "lw(" + expr(1) + ".toLong())";
            default -> "m" + rnd.nextInt(callable) + "(" + expr(1) + ", " + expr(1) + ")";
        };
    }

    private String expr(int depth) {
        if (depth <= 0 || rnd.nextInt(4) == 0) {
            return rnd.nextInt(3) == 0 ? constant() : variable();
        }
        if (calls && rnd.nextInt(6) == 0) {
            return callExpr(depth);
        }
        return switch (rnd.nextInt(10)) {
            case 0 -> "(" + expr(depth - 1) + " + " + expr(depth - 1) + ")";
            case 1 -> "(" + expr(depth - 1) + " - " + expr(depth - 1) + ")";
            case 2 -> "(" + expr(depth - 1) + " * " + expr(depth - 1) + ")";
            case 3 -> "(" + expr(depth - 1) + " and " + expr(depth - 1) + ")";
            case 4 -> "(" + expr(depth - 1) + " xor " + expr(depth - 1) + ")";
            case 5 -> "(" + expr(depth - 1) + " shr (" + expr(depth - 1) + " and 7))";
            case 6 -> "(if " + cond(depth - 1) + " " + expr(depth - 1) + " else " + expr(depth - 1) + ")";
            case 7 -> "(" + expr(depth - 1) + " / ((" + expr(depth - 1) + " and 7) or 1))";
            case 8 -> "(-" + expr(depth - 1) + ")";
            default -> "(" + expr(depth - 1) + " or " + expr(depth - 1) + ")";
        };
    }

    /** A condition, parenthesized (so that {@code if} takes it as it is). */
    private String cond(int depth) {
        String[] ops = {"<", "<=", ">", ">=", "==", "!="};
        if (depth <= 0 || rnd.nextInt(3) == 0) {
            if (rnd.nextInt(12) == 0) {
                return compare("(" + variable() + ".toLong() * " + variable() + ")", ops[rnd.nextInt(6)], "(" + variable() + ".toLong() shl " + (1 + rnd.nextInt(20)) + ")");
            }
            if (rnd.nextInt(10) == 0) {
                return "(f)";
            }
            return compare(variable(), ops[rnd.nextInt(6)], expr(1));
        }
        if (calls && rnd.nextInt(8) == 0) {
            return "(pz(" + expr(depth - 1) + "))";
        }
        return switch (rnd.nextInt(4)) {
            case 0 -> "(" + cond(depth - 1) + " && " + cond(depth - 1) + ")";
            case 1 -> "(" + cond(depth - 1) + " || " + cond(depth - 1) + ")";
            case 2 -> "(!" + cond(depth - 1) + ")";
            default -> compare(variable(), ops[rnd.nextInt(6)], expr(2));
        };
    }

    /**
     * {@code (left op right)}, with {@code <} and {@code <=} written the other way round ({@code right > left}): Kotlin reads a
     * {@code <} before a parenthesized operand that holds a {@code >} as the start of type arguments and fails to parse.
     */
    private static String compare(String left, String op, String right) {
        return switch (op) {
            case "<" -> "(" + right + " > " + left + ")";
            case "<=" -> "(" + right + " >= " + left + ")";
            default -> "(" + left + " " + op + " " + right + ")";
        };
    }

    // ---- statements; each returns whether it can complete normally

    private boolean sequence(int depth, int n) {
        return sequence(depth, n, false);
    }

    /**
     * {@code n} statements. With {@code jumpFirst}, the first may be a jump: that is the one place where kotlinc writes no
     * {@code nop} for {@code break}, {@code continue} and {@code return@repeat}. In the natural layout any of them may be.
     */
    private boolean sequence(int depth, int n, boolean jumpFirst) {
        for (int i = 0; i < n; i++) {
            if ((i == 0 || natural) && jumpFirst && rnd.nextInt(natural ? 5 : 4) == 0 && jump()) {
                return false;
            }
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
        int kinds = depth >= maxDepth || --budget <= 0 ? 6 : 17;
        if (natural && kinds > 6 && rnd.nextInt(6) == 0) {
            switch (rnd.nextInt(5)) {
                case 0 -> {
                    return whileTrue(depth);
                }
                case 1 -> {
                    return whenNoSubject(depth);
                }
                case 2 -> {
                    return doWhileFalse(depth);
                }
                case 3 -> {
                    return ifConstant(depth);
                }
                default -> {
                    line(pick("x", "y", "z") + " = " + pick("x", "y", "z")); // a variable assigned to a variable, maybe itself
                    return true;
                }
            }
        }
        switch (rnd.nextInt(kinds)) {
            case 0 -> {
                String target = pick("x", "y", "z");
                line(target + " = " + other(target, 3));
                return true;
            }
            case 1 -> {
                line("acc += " + expr(2));
                return true;
            }
            case 2 -> {
                line(pick("x", "y", "z") + " += if " + cond(2) + " " + expr(1) + " else " + expr(1));
                return true;
            }
            case 3 -> {
                line(pick("x", "y", "z") + "++");
                return true;
            }
            case 4 -> {
                String value;
                do {
                    value = cond(2);
                } while (value.equals("(f)")); // `f = (f)` is no statement: kotlinc drops it and leaves a nop
                line("f = " + value);
                return true;
            }
            case 5 -> {
                if (rnd.nextInt(8) == 0) {
                    line("return " + expr(2));
                    return false;
                }
                line("acc = acc xor " + expr(2));
                return true;
            }
            case 6, 7, 8 -> {
                return ifStatement(depth);
            }
            case 9 -> {
                return whileLoop(depth);
            }
            case 10 -> {
                return forLoop(depth);
            }
            case 11 -> {
                return doLoop(depth);
            }
            case 12, 13 -> {
                return whenStatement(depth);
            }
            case 14 -> {
                return repeatStatement();
            }
            default -> {
                line(pick("x", "y", "z") + " = " + other(pick("x", "y", "z"), 2));
                return true;
            }
        }
    }

    /** An expression that is not just {@code target}: kotlinc drops {@code x = x}, which leaves a {@code nop} (docs/ir-spec.md section 7). */
    private String other(String target, int depth) {
        String e;
        do {
            e = expr(depth);
        } while (e.equals(target));
        return e;
    }

    private String pick(String... names) {
        return names[rnd.nextInt(names.length)];
    }

    /** The loops around the statement, innermost first. A {@code repeat} body holds no statement that jumps, so no lambda is in between. */
    private List<Scope> loopsAround() {
        List<Scope> out = new ArrayList<>();
        for (int i = scopes.size() - 1; i >= 0; i--) {
            out.add(scopes.get(i));
        }
        return out;
    }

    /** Writes {@code break}, {@code continue}, a labeled one, and returns true when something encloses it; else writes nothing. */
    private boolean jump() {
        List<Scope> around = loopsAround();
        if (around.isEmpty()) {
            return false;
        }
        Scope target = around.get(0);
        String text;
        switch (rnd.nextInt(4)) {
            case 0 -> {
                text = "break";
                target.broke = true;
            }
            case 1 -> {
                text = "continue";
                target.continued = true;
            }
            case 2 -> {
                target = around.get(rnd.nextInt(around.size()));
                text = "break@" + target.label;
                target.broke = true;
            }
            default -> {
                target = around.get(rnd.nextInt(around.size()));
                text = "continue@" + target.label;
                target.continued = true;
            }
        }
        line(text);
        return true;
    }

    private boolean ifStatement(int depth) {
        line("if " + cond(2) + " {");
        indent++;
        boolean thenCompletes = sequence(depth + 1, 1 + rnd.nextInt(3), true);
        indent--;
        boolean elseCompletes = true;
        if (rnd.nextInt(3) != 0) {
            line("} else {");
            indent++;
            elseCompletes = sequence(depth + 1, 1 + rnd.nextInt(3), true);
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
        line("var " + c + " = 0");
        line(label + "@ while (" + c + "++ < " + (1 + rnd.nextInt(maxIterations)) + " && " + cond(2) + ") {");
        loopBody(depth, new Scope(label));
        line("}");
        return true;
    }

    private boolean forLoop(int depth) {
        String i = "i" + counters++;
        String label = newLabel();
        int k = 1 + rnd.nextInt(maxIterations);
        String range = switch (rnd.nextInt(5)) {
            case 0 -> "0 until " + k;
            case 1 -> k + " downTo 0";
            case 2 -> "0.." + k;
            case 3 -> "0 until (" + variable() + " and " + k + ")";
            default -> "(" + variable() + " and " + k + ") downTo 1";
        };
        line(label + "@ for (" + i + " in " + range + ") {");
        loopVars.add(i);
        loopBody(depth, new Scope(label));
        loopVars.remove(loopVars.size() - 1);
        line("}");
        return true;
    }

    private boolean doLoop(int depth) {
        String c = "c" + counters++;
        String label = newLabel();
        line("var " + c + " = 0");
        line(label + "@ do {");
        Scope scope = new Scope(label);
        boolean bodyCompletes = loopBody(depth, scope);
        line("} while (" + c + "++ < " + (1 + rnd.nextInt(maxIterations)) + " && " + cond(2) + ")");
        // the condition runs when the body ends normally or a `continue` of this loop is reached; a `break` of it leaves the statement
        return bodyCompletes || scope.continued || scope.broke;
    }

    private boolean loopBody(int depth, Scope scope) {
        scopes.add(scope);
        indent++;
        boolean completes = sequence(depth + 1, 1 + rnd.nextInt(4), natural);
        indent--;
        scopes.remove(scopes.size() - 1);
        return completes;
    }

    /**
     * {@code repeat(k) { it -> ...; ... }} on one line (kotlinc writes a {@code nop} for the closing line of a longer lambda): an
     * inline function whose body is copied in. No {@code break} or {@code continue} leaves it, and none nests (the body is simple statements).
     */
    private boolean repeatStatement() {
        if (natural) {
            return naturalRepeat();
        }
        int k = 1 + rnd.nextInt(maxIterations);
        String it = "it" + counters++;
        loopVars.add(it);
        StringBuilder body = new StringBuilder();
        int n = 1 + rnd.nextInt(3);
        for (int i = 0; i < n; i++) {
            String target = pick("x", "y", "z");
            switch (rnd.nextInt(6)) {
                case 0 -> body.append(target).append(" = ").append(other(target, 2));
                case 1 -> body.append("acc += ").append(expr(2));
                case 2 -> body.append(target).append("++");
                case 3 -> body.append("if ").append(cond(1)).append(" return@repeat");
                case 4 -> body.append("if ").append(cond(1)).append(" return ").append(expr(1));
                default -> body.append(target).append(" += if ").append(cond(1)).append(' ').append(expr(1)).append(" else ").append(expr(1));
            }
            body.append("; ");
        }
        // the last statement of an inline lambda is its value: an `if` that jumps and has no `else` there makes kotlinc build a Unit and
        // box an Int (getstatic, Integer.valueOf: references, which the lifter refuses), so the body ends with an assignment
        body.append("acc += ").append(expr(1));
        loopVars.remove(loopVars.size() - 1);
        line("repeat(" + k + ") { " + it + " -> " + body + " }");
        return true;
    }

    /**
     * {@code when} on an {@code Int}: constants (a {@code tableswitch} or {@code lookupswitch}), or constants, shared arms and ranges
     * (a chain of tests), with or without {@code else}. It has no fall-through, and a {@code break} in it leaves the loop around it.
     */
    private boolean whenStatement(int depth) {
        boolean sparse = rnd.nextInt(3) == 0;
        boolean ranges = rnd.nextInt(3) == 0;
        List<String> labelsOfArms = new ArrayList<>();
        String subject;
        if (sparse) {
            String[] pool = {"-70000", "-5", "0", "3", "17", "100", "1000", "70000", "Int.MAX_VALUE", "Int.MIN_VALUE", "-2147483647"};
            subject = rnd.nextBoolean() ? "x" : "(z xor y)"; // never a constant: kotlinc folds `when (0)` and leaves nops
            List<String> keys = pickDistinct(pool, 2 + rnd.nextInt(4));
            for (String key : keys) {
                labelsOfArms.add(key);
            }
        } else {
            subject = "(" + variable() + " and 7)"; // a variable on the left, so the subject is no constant
            List<String> keys = pickDistinct(new String[] {"0", "1", "2", "3", "4", "5", "6", "7"}, 2 + rnd.nextInt(5));
            int i = 0;
            while (i < keys.size()) {
                if (ranges && rnd.nextInt(3) == 0 && i + 1 < keys.size()) {
                    // a range arm over two keys that no other arm has: `in a..b`
                    int lo = Math.min(Integer.parseInt(keys.get(i)), Integer.parseInt(keys.get(i + 1)));
                    int hi = Math.max(Integer.parseInt(keys.get(i)), Integer.parseInt(keys.get(i + 1)));
                    // the range would also cover keys that other arms name: those arms never run, which is fine (`when` takes the first)
                    labelsOfArms.add("in " + lo + ".." + hi);
                    i += 2;
                } else if (rnd.nextInt(4) == 0 && i + 1 < keys.size()) {
                    labelsOfArms.add(keys.get(i) + ", " + keys.get(i + 1));
                    i += 2;
                } else {
                    labelsOfArms.add(keys.get(i));
                    i++;
                }
            }
        }
        boolean hasElse = rnd.nextInt(10) < 6;
        line("when (" + subject + ") {");
        boolean any = !hasElse;
        for (String arm : labelsOfArms) {
            indent++;
            line(arm + " -> {");
            indent++;
            any |= sequence(depth + 1, 1 + rnd.nextInt(2), true);
            indent--;
            line("}");
            indent--;
        }
        if (hasElse) {
            indent++;
            line("else -> {");
            indent++;
            any |= sequence(depth + 1, 1 + rnd.nextInt(2), true);
            indent--;
            line("}");
            indent--;
        }
        line("}");
        return any;
    }

    /** One statement of an inline lambda's body, as {@link #repeatStatement} writes them. */
    private String lambdaStatement() {
        String target = pick("x", "y", "z");
        return switch (rnd.nextInt(6)) {
            case 0 -> target + " = " + other(target, 2);
            case 1 -> "acc += " + expr(2);
            case 2 -> target + "++";
            case 3 -> "if " + cond(1) + " return@repeat";
            case 4 -> "if " + cond(1) + " return " + expr(1);
            default -> target + " += if " + cond(1) + " " + expr(1) + " else " + expr(1);
        };
    }

    /**
     * {@code repeat} in the natural layout: the lambda over several lines (kotlinc writes a {@code nop} for the closing brace), and with
     * some chance one inline call inside another. The last statement is an assignment, as in {@link #repeatStatement}.
     */
    private boolean naturalRepeat() {
        int k = 1 + rnd.nextInt(maxIterations);
        String it = "it" + counters++;
        loopVars.add(it);
        line("repeat(" + k + ") { " + it + " ->");
        indent++;
        int n = 1 + rnd.nextInt(3);
        for (int i = 0; i < n; i++) {
            line(lambdaStatement());
        }
        if (rnd.nextInt(3) == 0) {
            String inner = "it" + counters++;
            loopVars.add(inner);
            line("repeat(" + (1 + rnd.nextInt(maxIterations)) + ") { " + inner + " -> acc += " + expr(1) + " }");
            loopVars.remove(loopVars.size() - 1);
        }
        line("acc += " + expr(1));
        indent--;
        line("}");
        loopVars.remove(loopVars.size() - 1);
        return true;
    }

    /** {@code while (true)} with its brace alone on the line, left by a {@code break} when its counter or its condition says so; the body follows. */
    private boolean whileTrue(int depth) {
        String c = "c" + counters++;
        String label = newLabel();
        line("var " + c + " = 0");
        line(label + "@ while (true) {");
        indent++;
        line("if (!(" + c + "++ < " + (1 + rnd.nextInt(maxIterations)) + " && " + cond(2) + ")) {");
        indent++;
        line("break");
        indent--;
        line("}");
        indent--;
        loopBody(depth, new Scope(label));
        line("}");
        return true;
    }

    /** A {@code when} with no subject, its brace alone on the line: a condition for each arm, the arms and the {@code else} (if any) as in {@link #whenStatement}. */
    private boolean whenNoSubject(int depth) {
        boolean hasElse = rnd.nextInt(10) < 6;
        boolean any = !hasElse;
        line("when {");
        indent++;
        int arms = 1 + rnd.nextInt(3);
        for (int i = 0; i < arms; i++) {
            line(cond(2) + " -> {");
            indent++;
            any |= sequence(depth + 1, 1 + rnd.nextInt(2), true);
            indent--;
            line("}");
        }
        if (hasElse) {
            line("else -> {");
            indent++;
            any |= sequence(depth + 1, 1 + rnd.nextInt(2), true);
            indent--;
            line("}");
        }
        indent--;
        line("}");
        return any;
    }

    /** A {@code do} loop whose last line is {@code while (false)}: the body runs once; a {@code break} or {@code continue} leaves it. */
    private boolean doWhileFalse(int depth) {
        String label = newLabel();
        line(label + "@ do {");
        Scope scope = new Scope(label);
        boolean bodyCompletes = loopBody(depth, scope);
        line("} while (false)");
        return bodyCompletes || scope.continued || scope.broke;
    }

    /** {@code if (<a constant that is false>) {...}}, with or without an {@code else}: kotlinc drops the branch that cannot run. */
    private boolean ifConstant(int depth) {
        String[] never = {"5 < 3", "1 == 2", "false", "(2 and 1) != 0", "Int.MAX_VALUE < 0"};
        line("if (" + never[rnd.nextInt(never.length)] + ") {");
        indent++;
        sequence(depth + 1, 1 + rnd.nextInt(2), true);
        indent--;
        boolean elseCompletes = true;
        if (rnd.nextBoolean()) {
            line("} else {");
            indent++;
            elseCompletes = sequence(depth + 1, 1 + rnd.nextInt(2), true);
            indent--;
        }
        line("}");
        return elseCompletes;
    }

    private List<String> pickDistinct(String[] pool, int n) {
        List<String> all = new ArrayList<>(List.of(pool));
        java.util.Collections.shuffle(all, rnd);
        return new ArrayList<>(all.subList(0, Math.min(n, all.size())));
    }
}
