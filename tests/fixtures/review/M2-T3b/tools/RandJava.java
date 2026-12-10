import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * Random structured Java programs for the M2-T3b review: one class {@code rj.R<k>} with a few static methods on ints and
 * longs, each taking a depth {@code d} that every call decrements (so every recursion ends) and giving every loop a
 * counter that its head decrements (so every loop ends): nested loops with labels, {@code break} and {@code continue}
 * of any enclosing label, {@code if}/{@code else}, {@code switch} with fall-through and a default anywhere, returns at
 * any depth, calls (any method of the class, itself included), divisions and remainders by expressions that may be
 * zero, long arithmetic and conversions. The source is compiled by javac, lifted and structured by Relift2, so the
 * documents are what a real compiler and a reading of the spec give; the JVM judges the outcome.
 */
final class RandJava {
    final Random r;
    final int methods;
    final StringBuilder out = new StringBuilder();
    int label;
    List<String> labels = new ArrayList<>();   // the enclosing loops' labels, innermost last
    List<Boolean> loops = new ArrayList<>();   // whether each enclosing label is a loop (else a labeled block)
    java.util.Set<String> broken = new java.util.HashSet<>();   // the labels some break names: javac's reachability
    String[] ints = {"x", "y", "s", "a", "b"};
    String[] longs = {"z", "w"};
    int budget;
    boolean deepDone;

    RandJava(Random r, int methods) {
        this.r = r;
        this.methods = methods;
    }

    /** The descriptors of the methods, in order: m0 ... each (III)I or (IIJ)J and so on. */
    final List<String> descs = new ArrayList<>();

    String generate(String cls) {
        out.append("package rj;\n\npublic class ").append(cls).append(" {\n");
        for (int i = 0; i < methods; i++) {
            boolean longRet = r.nextInt(5) == 0;
            descs.add(longRet ? "(III)J" : "(III)I");
        }
        for (int i = 0; i < methods; i++) {
            method(i, descs.get(i).endsWith("J"));
        }
        out.append("}\n");
        return out.toString();
    }

    void method(int i, boolean longRet) {
        label = 0;
        labels.clear();
        loops.clear();
        broken.clear();
        deepDone = false;
        budget = 8 + r.nextInt(18);
        out.append("    static ").append(longRet ? "long" : "int").append(" m").append(i).append("(int d, int a, int b) {\n");
        out.append("        int x = a + 1; int y = b - 1; int s = 0; long z = (long) a * b; long w = 3L;\n");
        out.append("        if (d <= 0) return ").append(longRet ? "z + x" : "x - y").append(";\n");
        block(2, longRet, true);
        out.append("    }\n\n");
    }

    void indent(int n) {
        out.append("    ".repeat(n));
    }

    /** A block of statements; when {@code mustEnd}, it ends with a return. */
    boolean block(int depth, boolean longRet, boolean mustEnd) {
        int n = 1 + r.nextInt(4);
        for (int k = 0; k < n; k++) {
            if (budget-- <= 0) break;
            if (stmt(depth, longRet)) {
                return true; // a jump ends the block
            }
        }
        if (mustEnd) {
            indent(depth);
            out.append("return ").append(longRet ? lexpr(2) : iexpr(2)).append(";\n");
            return true;
        }
        return false;
    }

    /** One statement; returns true when it is a jump (nothing may follow it). */
    boolean stmt(int depth, boolean longRet) {
        int kind = r.nextInt(100);
        if (depth > 7) kind = kind % 40; // deep: simple statements only
        if (depth <= 3 && !deepDone && r.nextInt(12) == 0) {
            // a nest of ifs past the 32 levels of the IR: the structurer outlines it; the jumps inside leave the outline
            deepDone = true;
            int levels = 33 + r.nextInt(6);
            for (int k = 0; k < levels; k++) {
                indent(depth + k);
                out.append("if (").append(ints[r.nextInt(ints.length)]).append(" > ").append(r.nextInt(5) - 2).append(") {\n");
                if (r.nextInt(3) == 0) {
                    indent(depth + k + 1);
                    out.append(ints[r.nextInt(ints.length)]).append(" = ").append(iexpr(1)).append(";\n");
                }
            }
            int n = 1 + r.nextInt(3);
            for (int k = 0; k < n; k++) {
                if (stmt(depth + levels, longRet)) break;
            }
            for (int k = levels - 1; k >= 0; k--) {
                indent(depth + k);
                out.append("}\n");
            }
            return false;
        }
        if (kind < 22) {
            indent(depth);
            if (r.nextInt(4) == 0) out.append(longs[r.nextInt(longs.length)]).append(" = ").append(lexpr(2)).append(";\n");
            else out.append(ints[r.nextInt(ints.length)]).append(" = ").append(iexpr(2)).append(";\n");
            return false;
        }
        if (kind < 30) {
            indent(depth);
            int callee = r.nextInt(methods);
            out.append("s = s + ").append(descs.get(callee).endsWith("J") ? "(int) " : "").append("m").append(callee)
                    .append("(d - 1, ").append(iexpr(1)).append(", ").append(iexpr(1)).append(");\n");
            return false;
        }
        if (kind < 36 && !labels.isEmpty()) {
            int k = r.nextInt(labels.size());
            indent(depth);
            if (loops.get(k) && r.nextBoolean()) out.append("continue ").append(labels.get(k)).append(";\n");
            else { out.append("break ").append(labels.get(k)).append(";\n"); broken.add(labels.get(k)); }
            return true;
        }
        if (kind < 40) {
            indent(depth);
            out.append("return ").append(longRet ? lexpr(2) : iexpr(2)).append(";\n");
            return true;
        }
        if (kind < 62) {
            indent(depth);
            out.append("if (").append(cond()).append(") {\n");
            boolean j1 = block(depth + 1, longRet, false);
            boolean j2 = false;
            indent(depth);
            if (r.nextBoolean()) {
                out.append("} else {\n");
                j2 = block(depth + 1, longRet, false);
                indent(depth);
            } else {
                j1 = false;
            }
            out.append("}\n");
            return j1 && j2;
        }
        if (kind < 78) {
            String l = "L" + label++;
            int cnt = 2 + r.nextInt(4);
            indent(depth);
            out.append("int c").append(l).append(" = ").append(cnt).append(";\n");
            indent(depth);
            out.append(l).append(": while (c").append(l).append("-- > 0").append(r.nextBoolean() ? " && " + cond() : "").append(") {\n");
            labels.add(l);
            loops.add(true);
            block(depth + 1, longRet, false);
            labels.remove(labels.size() - 1);
            loops.remove(loops.size() - 1);
            indent(depth);
            out.append("}\n");
            return false;
        }
        if (kind < 90) {
            indent(depth);
            String l = "B" + label++;
            out.append(l).append(": switch (").append(iexpr(1)).append(" % ").append(2 + r.nextInt(4)).append(") {\n");
            labels.add(l);
            loops.add(false);
            int cases = 1 + r.nextInt(4);
            int dflt = r.nextInt(cases + 1);
            boolean lastJumped = false;
            for (int c = 0; c <= cases; c++) {
                indent(depth + 1);
                if (c == dflt) out.append("default:\n");
                else out.append("case ").append(c - (c > dflt ? 1 : 0) - 2).append(":\n");
                int n = r.nextInt(3);
                boolean jumped = false;
                for (int k = 0; k < n && !jumped; k++) {
                    if (budget-- <= 0) break;
                    jumped = stmt(depth + 2, longRet);
                }
                if (!jumped && r.nextInt(3) != 0) {
                    indent(depth + 2);
                    out.append("break;\n");
                    broken.add(l);
                    jumped = true;
                }
                lastJumped = jumped;
            }
            labels.remove(labels.size() - 1);
            loops.remove(loops.size() - 1);
            indent(depth);
            out.append("}\n");
            return lastJumped && !broken.contains(l);
        }
        indent(depth);
        String l = "K" + label++;
        out.append(l).append(": {\n");
        labels.add(l);
        loops.add(false);
        boolean j = block(depth + 1, longRet, false);
        labels.remove(labels.size() - 1);
        loops.remove(loops.size() - 1);
        indent(depth);
        out.append("}\n");
        return j && !broken.contains(l);
    }

    String cond() {
        String[] ops = {"<", "<=", ">", ">=", "==", "!="};
        if (r.nextInt(4) == 0) return lexpr(1) + " " + ops[r.nextInt(6)] + " " + lexpr(1);
        return iexpr(1) + " " + ops[r.nextInt(6)] + " " + iexpr(1);
    }

    String iexpr(int depth) {
        int k = r.nextInt(depth <= 0 ? 3 : 10);
        switch (k) {
            case 0: return ints[r.nextInt(ints.length)];
            case 1: return Integer.toString(r.nextInt(7) - 2);
            case 2: return r.nextInt(6) == 0 ? (r.nextBoolean() ? "2147483647" : "-2147483648") : Integer.toString(r.nextInt(1000) - 500);
            case 3: return "(int) " + (r.nextBoolean() ? longs[r.nextInt(longs.length)] : "(" + lexpr(depth - 1) + ")");
            default: {
                String[] ops = {"+", "-", "*", "/", "%", "&", "|", "^", "<<", ">>", ">>>"};
                return "(" + iexpr(depth - 1) + " " + ops[r.nextInt(ops.length)] + " " + iexpr(depth - 1) + ")";
            }
        }
    }

    String lexpr(int depth) {
        int k = r.nextInt(depth <= 0 ? 3 : 8);
        switch (k) {
            case 0: return longs[r.nextInt(longs.length)];
            case 1: return r.nextInt(5) - 2 + "L";
            case 2: return "(long) " + ints[r.nextInt(ints.length)];
            case 3: return r.nextInt(6) == 0 ? (r.nextBoolean() ? "9223372036854775807L" : "-9223372036854775808L") : (r.nextInt(100000) - 50000) + "L";
            default: {
                String[] ops = {"+", "-", "*", "/", "%", "&", "|", "^", "<<", ">>", ">>>"};
                String op = ops[r.nextInt(ops.length)];
                String right = op.startsWith("<") || op.startsWith(">") ? iexpr(depth - 1) : lexpr(depth - 1);
                return "(" + lexpr(depth - 1) + " " + op + " " + right + ")";
            }
        }
    }
}
