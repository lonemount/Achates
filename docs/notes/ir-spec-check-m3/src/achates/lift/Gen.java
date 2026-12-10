package achates.lift;

import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/** SCRATCH, M2-T1a: random Java with control flow for the check of sections 6 and 13. Every program terminates. */
final class Gen {
    private final Random r;
    private int labelCounter;
    private int loopCounter;

    Gen(long seed) {
        r = new Random(seed);
    }

    private static final String HELPERS = """
        static int fact(int n) { if (n <= 1) return 1; return n * fact(n - 1); }
        static int fibb(int n) { return n < 2 ? n : fibb(n - 1) + fibb(n - 2); }
        static boolean ev(int n) { if (n == 0) return true; return od(n - 1); }
        static boolean od(int n) { if (n == 0) return false; return ev(n - 1); }
        static long gcd(long a, long b) { return b == 0 ? a : gcd(b, a % b); }
        static int tw(int a, long b) { return a + (int) b; }
        """;

    String program(int methods) {
        StringBuilder sb = new StringBuilder("package p;\npublic class A {\n").append(HELPERS);
        for (int i = 0; i < methods; i++) {
            sb.append(method(i));
        }
        sb.append("}\n");
        return sb.toString();
    }

    // ---- scope

    private static final class Scope {
        final List<String> ints = new ArrayList<>();
        final List<String> longs = new ArrayList<>();
        final List<String[]> loops = new ArrayList<>(); // {label, kind}
        int switchDepth;
        int calls; // methods < this index may be called
    }

    private String method(int index) {
        Scope sc = new Scope();
        sc.calls = index;
        StringBuilder sig = new StringBuilder();
        int np = 1 + r.nextInt(3);
        List<String> ps = new ArrayList<>();
        boolean retLong = r.nextInt(4) == 0;
        boolean retBool = !retLong && r.nextInt(5) == 0;
        for (int i = 0; i < np; i++) {
            boolean l = i > 0 && r.nextInt(4) == 0;
            String n = "p" + i;
            ps.add((l ? "long " : "int ") + n);
            (l ? sc.longs : sc.ints).add(n);
        }
        String ret = retLong ? "long" : retBool ? "boolean" : "int";
        StringBuilder b = new StringBuilder();
        b.append("    static ").append(ret).append(" m").append(index).append("(").append(String.join(", ", ps)).append(") {\n");
        int locals = 1 + r.nextInt(3);
        for (int i = 0; i < locals; i++) {
            b.append("        int v").append(i).append(" = ").append(intExpr(sc, 1)).append(";\n");
            sc.ints.add("v" + i);
        }
        if (r.nextInt(2) == 0) {
            b.append("        long w0 = ").append(longExpr(sc, 1)).append(";\n");
            sc.longs.add("w0");
        }
        int n = 1 + r.nextInt(4);
        for (int i = 0; i < n; i++) {
            b.append(stmt(sc, 3, 2));
        }
        b.append("        return ").append(retLong ? longExpr(sc, 2) : retBool ? cond(sc, 2) : intExpr(sc, 2)).append(";\n    }\n");
        return b.toString();
    }

    private String ind(int d) {
        return "        " + "    ".repeat(Math.max(0, 3 - d));
    }

    /** A statement that can complete normally unless it is a jump; returns the text. */
    private String stmt(Scope sc, int depth, int ind) {
        String pad = "        " + "  ".repeat(ind - 2);
        int kind = depth <= 0 ? r.nextInt(2) : r.nextInt(14);
        switch (kind) {
            case 0, 1 -> {
                String v = pickInt(sc);
                return pad + v + " = " + intExpr(sc, 2) + ";\n";
            }
            case 2 -> {
                String v = pickInt(sc);
                String op = new String[] {"+=", "-=", "*=", "^=", "|=", "&=", "<<=", ">>=", ">>>="}[r.nextInt(9)];
                return pad + v + " " + op + " " + intExpr(sc, 1) + ";\n";
            }
            case 3 -> {
                if (sc.longs.isEmpty()) {
                    return pad + pickInt(sc) + "++;\n";
                }
                String v = sc.longs.get(r.nextInt(sc.longs.size()));
                if (v.startsWith("p") && false) {
                    return "";
                }
                return pad + v + " = " + longExpr(sc, 2) + ";\n";
            }
            case 4, 5 -> {
                String s = pad + "if (" + cond(sc, 2) + ") {\n" + block(sc, depth - 1, ind + 1) + pad + "}";
                if (r.nextInt(3) > 0) {
                    s += " else " + (r.nextInt(3) == 0 ? "if (" + cond(sc, 1) + ") {\n" + block(sc, depth - 1, ind + 1) + pad + "} else " : "") + "{\n" + block(sc, depth - 1, ind + 1) + pad + "}";
                }
                return s + "\n";
            }
            case 6 -> {
                return loop(sc, depth, ind, pad);
            }
            case 7 -> {
                return switchStmt(sc, depth, ind, pad);
            }
            case 8 -> {
                // a jump that can only execute in a branch
                String j = jump(sc);
                if (j == null) {
                    return pad + pickInt(sc) + " += 1;\n";
                }
                return pad + "if (" + cond(sc, 1) + ") " + j + "\n";
            }
            case 9 -> {
                String v = pickInt(sc);
                return pad + v + " = " + callInt(sc) + ";\n";
            }
            case 10 -> {
                String v = pickInt(sc);
                return pad + v + " = switch (" + intExpr(sc, 1) + ") { case " + (r.nextInt(5) - 2) + " -> " + intExpr(sc, 1) + "; case " + (r.nextInt(5) + 3) + ", " + (r.nextInt(5) + 10) + " -> "
                        + intExpr(sc, 1) + "; default -> " + intExpr(sc, 1) + "; };\n";
            }
            case 11 -> {
                String v = pickInt(sc);
                return pad + v + " = " + cond(sc, 2) + " ? " + intExpr(sc, 1) + " : " + intExpr(sc, 1) + ";\n";
            }
            case 12 -> {
                // boolean value from a condition, then used
                String v = pickInt(sc);
                return pad + "{ boolean bb = " + cond(sc, 2) + "; if (bb) " + v + " += 3; else " + v + " -= 5; }\n";
            }
            default -> {
                return pad + "ev(" + pickInt(sc) + " & 7);\n";
            }
        }
    }

    private boolean endedWithJump;

    private String block(Scope sc, int depth, int ind) {
        StringBuilder sb = new StringBuilder();
        int n = 1 + r.nextInt(3);
        for (int i = 0; i < n; i++) {
            sb.append(stmt(sc, depth, ind));
        }
        endedWithJump = false;
        if (r.nextInt(8) == 0) {
            String j = jump(sc);
            if (j != null) {
                sb.append("        ").append("  ".repeat(ind - 2)).append(j).append("\n");
                endedWithJump = true;
            }
        }
        return sb.toString();
    }

    private String jump(Scope sc) {
        List<String> opts = new ArrayList<>();
        if (!sc.loops.isEmpty()) {
            String[] l = sc.loops.get(r.nextInt(sc.loops.size()));
            opts.add("break " + l[0] + ";");
            opts.add("continue " + l[0] + ";");
            String[] last = sc.loops.get(sc.loops.size() - 1);
            opts.add("break;");
            opts.add("continue;");
        }
        if (sc.switchDepth > 0 && sc.loops.isEmpty()) {
            opts.add("break;");
        }
        opts.add("return " + (r.nextBoolean() ? "0" : "1") + "_RET_;");
        String j = opts.get(r.nextInt(opts.size()));
        return j;
    }

    private String loop(Scope sc, int depth, int ind, String pad) {
        String label = "L" + (labelCounter++);
        String id = "i" + (loopCounter++);
        int k = 2 + r.nextInt(4);
        sc.loops.add(new String[] {label, "for"});
        String body;
        String s;
        switch (r.nextInt(4)) {
            case 0 -> {
                body = block(sc, depth - 1, ind + 1);
                s = pad + label + ": for (int " + id + " = 0; " + id + " < " + k + "; " + id + "++) {\n" + body + pad + "}\n";
            }
            case 1 -> {
                body = block(sc, depth - 1, ind + 1);
                s = pad + "int f" + id + " = " + k + ";\n" + pad + label + ": while (f" + id + "-- > 0 && " + cond(sc, 1) + ") {\n" + body + pad + "}\n";
            }
            case 2 -> {
                body = block(sc, depth - 1, ind + 1);
                s = pad + "int f" + id + " = " + k + ";\n" + pad + label + ": do {\n" + body + pad + "} while (--f" + id + " > 0 && " + cond(sc, 1) + ");\n";
            }
            default -> {
                body = block(sc, depth - 1, ind + 1);
                s = pad + label + ": for (int " + id + " = 0; ; " + id + "++) {\n" + pad + "  if (" + id + " >= " + k + ") break;\n" + body + pad + "}\n";
            }
        }
        sc.loops.remove(sc.loops.size() - 1);
        return "{\n" + s + pad + "}\n";
    }

    private String switchStmt(Scope sc, int depth, int ind, String pad) {
        StringBuilder sb = new StringBuilder();
        boolean sparse = r.nextBoolean();
        int cases = 2 + r.nextInt(4);
        List<Integer> keys = new ArrayList<>();
        int base = r.nextInt(7) - 3;
        for (int i = 0; i < cases; i++) {
            keys.add(sparse ? base + i * (1 + r.nextInt(300)) * (r.nextBoolean() ? 1 : -1) : base + i);
        }
        List<Integer> uniq = new ArrayList<>(new java.util.LinkedHashSet<>(keys));
        sc.switchDepth++;
        sb.append(pad).append("switch (").append(intExpr(sc, 1)).append(") {\n");
        boolean defaultDone = false;
        int total = uniq.size();
        int defaultAt = r.nextInt(total + 1);
        for (int i = 0; i <= total; i++) {
            if (i == defaultAt) {
                sb.append(pad).append("  default:\n").append(block(sc, depth - 1, ind + 2));
                if (!endedWithJump && r.nextBoolean()) {
                    sb.append(pad).append("    break;\n");
                }
            }
            if (i < total) {
                int labels = 1 + (r.nextInt(4) == 0 ? 1 : 0);
                sb.append(pad).append("  case ").append(uniq.get(i)).append(":\n");
                if (labels == 2 && i + 1 < total && false) {
                    continue;
                }
                sb.append(block(sc, depth - 1, ind + 2));
                int e = r.nextInt(4);
                if (endedWithJump) {
                    e = 3;
                }
                if (e == 0 || e == 1) {
                    sb.append(pad).append("    break;\n");
                } else if (e == 2) {
                    sb.append(pad).append("    return ").append(r.nextInt(5)).append("_RET_;\n");
                }
            }
        }
        sb.append(pad).append("}\n");
        sc.switchDepth--;
        return sb.toString();
    }

    // ---- expressions

    private String pickInt(Scope sc) {
        List<String> assignable = new ArrayList<>();
        for (String s : sc.ints) {
            assignable.add(s);
        }
        return assignable.get(r.nextInt(assignable.size()));
    }

    private String callInt(Scope sc) {
        switch (r.nextInt(6)) {
            case 0 -> {
                return "fact(" + intExpr(sc, 1) + " & 7)";
            }
            case 1 -> {
                return "fibb(" + intExpr(sc, 1) + " & 7)";
            }
            case 2 -> {
                return "(ev(" + intExpr(sc, 1) + " & 15) ? 1 : 2)";
            }
            case 3 -> {
                return "(int) gcd(" + longExpr(sc, 1) + ", " + longExpr(sc, 1) + ")";
            }
            case 4 -> {
                return "tw(" + intExpr(sc, 1) + ", " + longExpr(sc, 1) + ")";
            }
            default -> {
                return "fact(" + intExpr(sc, 1) + " & 3)";
            }
        }
    }

    private static final String[] IOPS = {"+", "-", "*", "/", "%", "&", "|", "^", "<<", ">>", ">>>"};
    private static final String[] CMPS = {"<", "<=", ">", ">=", "==", "!="};

    private String atomInt(Scope sc) {
        int k = r.nextInt(10);
        if (k < 6) {
            return sc.ints.get(r.nextInt(sc.ints.size()));
        }
        if (k < 8) {
            int lit = new int[] {0, 1, -1, 2, 3, 7, 31, 32, 100, 255, 65536, Integer.MAX_VALUE, Integer.MIN_VALUE}[r.nextInt(13)];
            return lit == Integer.MIN_VALUE ? "(-2147483647 - 1)" : lit < 0 ? "(" + lit + ")" : Integer.toString(lit);
        }
        if (k == 8 && !sc.longs.isEmpty()) {
            return "(int) " + sc.longs.get(r.nextInt(sc.longs.size()));
        }
        return sc.ints.get(r.nextInt(sc.ints.size()));
    }

    String intExpr(Scope sc, int depth) {
        if (depth <= 0 || r.nextInt(3) == 0) {
            return atomInt(sc);
        }
        int k = r.nextInt(12);
        if (k < 8) {
            return "(" + intExpr(sc, depth - 1) + " " + IOPS[r.nextInt(IOPS.length)] + " " + intExpr(sc, depth - 1) + ")";
        }
        if (k == 8) {
            return "(-" + intExpr(sc, depth - 1) + ")";
        }
        if (k == 9) {
            return "(" + cond(sc, depth - 1) + " ? " + intExpr(sc, depth - 1) + " : " + intExpr(sc, depth - 1) + ")";
        }
        if (k == 10) {
            return callInt(sc);
        }
        return "(" + intExpr(sc, depth - 1) + " + 1)";
    }

    String longExpr(Scope sc, int depth) {
        if (depth <= 0 || r.nextInt(3) == 0) {
            if (!sc.longs.isEmpty() && r.nextBoolean()) {
                return sc.longs.get(r.nextInt(sc.longs.size()));
            }
            return r.nextBoolean() ? "(long) " + atomInt(sc) : "(" + Long.toString(new long[] {0, 1, -1, 4294967296L, Long.MAX_VALUE}[r.nextInt(5)]) + "L)";
        }
        String[] ops = {"+", "-", "*", "/", "%", "&", "|", "^"};
        int k = r.nextInt(5);
        if (k < 3) {
            return "(" + longExpr(sc, depth - 1) + " " + ops[r.nextInt(ops.length)] + " " + longExpr(sc, depth - 1) + ")";
        }
        if (k == 3) {
            return "(" + longExpr(sc, depth - 1) + " << " + intExpr(sc, depth - 1) + ")";
        }
        return "(" + cond(sc, depth - 1) + " ? " + longExpr(sc, depth - 1) + " : " + longExpr(sc, depth - 1) + ")";
    }

    String cond(Scope sc, int depth) {
        int k = depth <= 0 ? 0 : r.nextInt(8);
        switch (k) {
            case 0, 1, 2 -> {
                return "(" + intExpr(sc, Math.max(0, depth - 1)) + " " + CMPS[r.nextInt(6)] + " " + intExpr(sc, Math.max(0, depth - 1)) + ")";
            }
            case 3 -> {
                return "(" + longExpr(sc, Math.max(0, depth - 1)) + " " + CMPS[r.nextInt(6)] + " " + longExpr(sc, Math.max(0, depth - 1)) + ")";
            }
            case 4 -> {
                return "(" + cond(sc, depth - 1) + " && " + cond(sc, depth - 1) + ")";
            }
            case 5 -> {
                return "(" + cond(sc, depth - 1) + " || " + cond(sc, depth - 1) + ")";
            }
            case 6 -> {
                return "!" + cond(sc, depth - 1);
            }
            default -> {
                return "(" + intExpr(sc, 1) + " " + CMPS[r.nextInt(6)] + " 0)";
            }
        }
    }

    /** The source with the placeholder returns made valid for the method's return type. */
    static String fixReturns(String src) {
        // "return 0_RET_;" is a placeholder: the return type of the enclosing method decides
        StringBuilder out = new StringBuilder();
        String[] lines = src.split("\n", -1);
        String ret = "int";
        for (String l : lines) {
            if (l.startsWith("    static ")) {
                ret = l.contains("static boolean") ? "boolean" : l.contains("static long") ? "long" : "int";
            }
            if (l.contains("_RET_;")) {
                String v = ret.equals("boolean") ? (l.contains("return 0") ? "false" : "true") : (ret.equals("long") ? l.replaceAll(".*return (\\d+)_RET_;.*", "$1L") : l.replaceAll(".*return (\\d+)_RET_;.*", "$1"));
                l = l.replaceAll("return \\d+_RET_;", "return " + v + ";");
            }
            out.append(l).append('\n');
        }
        return out.toString();
    }

    public static void main(String[] args) throws Exception {
        long seed0 = Long.parseLong(args[0]);
        int count = Integer.parseInt(args[1]);
        int methods = args.length > 2 ? Integer.parseInt(args[2]) : 8;
        int fails = 0;
        int skipped = 0;
        long totalRuns = 0;
        long totalMethods = 0;
        int refusedCount = 0;
        int maxNest = 0;
        int outlinedDocs = 0;
        for (int i = 0; i < count; i++) {
            long seed = seed0 + i;
            String src = fixReturns(new Gen(seed).program(methods));
            Path dir;
            try {
                dir = Proto.compile("p.A", src);
            } catch (java.io.IOException e) {
                if (e.getMessage().contains("unreachable") || e.getMessage().contains("might not") || e.getMessage().contains("missing return")
                        || e.getMessage().contains("bad operand") || e.getMessage().contains("incompatible")) {
                    skipped++;
                    continue; // the generator is not careful about Java's reachability rules
                }
                System.out.println("seed " + seed + ": " + e.getMessage().lines().limit(3).collect(java.util.stream.Collectors.joining(" | ")));
                fails++;
                continue;
            }
            try {
                Proto.Run run = Proto.pipeline(dir, List.of("p.A"), "javac", null);
                List<String> errs = Proto.check(run.doc, false);
                for (Object m : Json.l(run.doc.get("methods"))) {
                    if (Json.m(m).containsKey("refused")) {
                        refusedCount++;
                        System.out.println("seed " + seed + " refused " + Json.m(m).get("id") + " " + Json.m(m).get("refused"));
                    }
                    if (Json.m(m).containsKey("outlines")) {
                        outlinedDocs++;
                    }
                }
                Proto.Compare c = Proto.compare(dir, List.of("p.A"), run.doc, run.lifted, seed, 150);
                totalRuns += c.runs;
                totalMethods += run.lifted.size();
                maxNest = Math.max(maxNest, Json.nesting(run.doc));
                if (!errs.isEmpty() || c.mismatches > 0) {
                    fails++;
                    System.out.println("seed " + seed + ": invalid=" + errs.size() + " mismatches=" + c.mismatches);
                    errs.stream().limit(5).forEach(x -> System.out.println("   " + x));
                    c.problems.forEach(x -> System.out.println("   " + x));
                    java.nio.file.Files.writeString(Path.of("/tmp/m2spec/fail-" + seed + ".java"), src);
                }
            } catch (Throwable t) {
                fails++;
                System.out.println("seed " + seed + ": " + t);
                java.nio.file.Files.writeString(Path.of("/tmp/m2spec/fail-" + seed + ".java"), src);
                if (args.length > 3) {
                    t.printStackTrace(System.out);
                }
            }
        }
        System.out.println("programs " + count + " methods lifted " + totalMethods + " runs " + totalRuns + " refused " + refusedCount + " docs with outlines " + outlinedDocs + " maxNesting " + maxNest + " failures " + fails + " not compiled " + skipped);
    }
}
