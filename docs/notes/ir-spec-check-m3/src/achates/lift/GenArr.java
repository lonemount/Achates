package achates.lift;

import java.util.ArrayList;
import java.util.List;
import java.util.Random;

/**
 * SCRATCH, M3-T1a: random Java over primitive arrays, narrow types and null, for the check of docs/ir-spec.md sections 6
 * (L22 to L29) and 4. Every program terminates (loops are bounded by array lengths, which are small, or by a counter). A
 * method throws NullPointerException, ArrayIndexOutOfBoundsException, NegativeArraySizeException or ArithmeticException on
 * some inputs by design.
 */
final class GenArr {
    private final Random r;
    private int fresh;

    GenArr(long seed) {
        r = new Random(seed);
    }

    private static final String[] SCALARS = {"int", "long", "byte", "short", "char", "boolean"};
    private static final String[] ARRAYS = {"int[]", "long[]", "byte[]", "short[]", "char[]", "boolean[]", "int[][]", "long[][]"};
    private static final String[] EDGES = {"0", "1", "-1", "2", "3", "7", "127", "128", "255", "256", "32767", "32768", "65535", "65536",
        "100000", "2147483647", "(-2147483647 - 1)", "-128", "-129", "-32768"};

    private static final class V {
        final String name;
        final String type;
        final boolean ro; // a loop counter: never assigned by the generated code, so every loop ends

        V(String name, String type, boolean ro) {
            this.name = name;
            this.type = type;
            this.ro = ro;
        }
    }

    private static final class Scope {
        final List<V> vars = new ArrayList<>();
        int depthLoops;

        Scope copy() {
            Scope s = new Scope();
            s.vars.addAll(vars);
            s.depthLoops = depthLoops;
            return s;
        }
    }

    String program(int methods) {
        StringBuilder sb = new StringBuilder("package p;\npublic class A {\n");
        for (int i = 0; i < methods; i++) {
            sb.append(method(i));
        }
        return sb.append("}\n").toString();
    }

    // ---- types

    private static boolean isArray(String t) {
        return t.endsWith("[]");
    }

    private static String elem(String t) {
        return t.substring(0, t.length() - 2);
    }

    private static boolean intLike(String t) {
        return t.equals("int") || t.equals("byte") || t.equals("short") || t.equals("char");
    }

    private String pick(String... xs) {
        return xs[r.nextInt(xs.length)];
    }

    private String name(String base) {
        return base + (fresh++);
    }

    // ---- methods

    private String method(int index) {
        Scope sc = new Scope();
        int np = 1 + r.nextInt(3);
        List<String> ps = new ArrayList<>();
        boolean hasArray = false;
        for (int i = 0; i < np; i++) {
            String t = r.nextInt(3) > 0 ? ARRAYS[r.nextInt(ARRAYS.length)] : SCALARS[r.nextInt(SCALARS.length)];
            hasArray |= isArray(t);
            String n = "p" + i;
            ps.add(t + " " + n);
            sc.vars.add(new V(n, t, false));
        }
        if (!hasArray) {
            String t = ARRAYS[r.nextInt(ARRAYS.length)];
            ps.add(t + " pa");
            sc.vars.add(new V("pa", t, false));
        }
        String[] rets = {"int", "long", "byte", "short", "char", "boolean", "void", "int[]", "long[]", "int[][]", "void", "int"};
        String ret = rets[r.nextInt(rets.length)];
        StringBuilder b = new StringBuilder();
        b.append("    static ").append(ret).append(" m").append(index).append("(").append(String.join(", ", ps)).append(") {\n");
        int n = 1 + r.nextInt(5);
        for (int i = 0; i < n; i++) {
            b.append(stmt(sc, 3, 2));
        }
        if (!ret.equals("void")) {
            b.append("        return ").append(value(sc, ret)).append(";\n");
        }
        b.append("    }\n");
        return b.toString();
    }

    private String pad(int ind) {
        return "        " + "  ".repeat(ind - 2);
    }

    private List<V> of(Scope sc, String type) {
        List<V> out = new ArrayList<>();
        for (V v : sc.vars) {
            if (v.type.equals(type)) {
                out.add(v);
            }
        }
        return out;
    }

    private V anyW(Scope sc, java.util.function.Predicate<String> p) {
        List<V> out = new ArrayList<>();
        for (V v : sc.vars) {
            if (!v.ro && p.test(v.type)) {
                out.add(v);
            }
        }
        return out.isEmpty() ? null : out.get(r.nextInt(out.size()));
    }

    private V any(Scope sc, java.util.function.Predicate<String> p) {
        List<V> out = new ArrayList<>();
        for (V v : sc.vars) {
            if (p.test(v.type)) {
                out.add(v);
            }
        }
        return out.isEmpty() ? null : out.get(r.nextInt(out.size()));
    }

    // ---- statements

    private String block(Scope sc, int depth, int ind) {
        Scope inner = sc.copy();
        StringBuilder b = new StringBuilder();
        int n = 1 + r.nextInt(3);
        for (int i = 0; i < n; i++) {
            b.append(stmt(inner, depth, ind));
        }
        return b.toString();
    }

    private String stmt(Scope sc, int depth, int ind) {
        String pd = pad(ind);
        int kind = r.nextInt(depth <= 0 ? 9 : 25);
        switch (kind) {
            case 0, 1 -> {
                V v = anyW(sc, t -> !isArray(t));
                if (v == null) {
                    return pd + ";\n";
                }
                return pd + v.name + " = " + value(sc, v.type) + ";\n";
            }
            case 2, 3 -> {
                V a = any(sc, t -> isArray(t) && !t.endsWith("[][]"));
                if (a == null) {
                    return pd + ";\n";
                }
                return pd + a.name + "[" + idx(sc, a) + "] = " + value(sc, elem(a.type)) + ";\n";
            }
            case 4 -> {
                V a = any(sc, t -> isArray(t) && !t.endsWith("[][]") && !t.equals("boolean[]"));
                if (a == null) {
                    return pd + ";\n";
                }
                String op = pick("+=", "-=", "*=", "^=", "|=", "&=", "<<=", ">>=", ">>>=");
                String rhs = elem(a.type).equals("long") ? value(sc, "long") : value(sc, "int");
                if (r.nextInt(3) == 0) {
                    return pd + a.name + "[" + idx(sc, a) + "]" + pick("++", "--") + ";\n";
                }
                return pd + a.name + "[" + idx(sc, a) + "] " + op + " " + rhs + ";\n";
            }
            case 5 -> {
                V a = any(sc, t -> t.equals("int[][]") || t.equals("long[][]"));
                if (a == null) {
                    return pd + ";\n";
                }
                String rowType = elem(a.type);
                V row = any(sc, t -> t.equals(rowType));
                if (row != null && r.nextInt(2) == 0) {
                    return pd + a.name + "[" + idx(sc, a) + "] = " + row.name + ";\n";
                }
                if (r.nextInt(3) == 0) {
                    return pd + a.name + "[" + idx(sc, a) + "] = " + (r.nextInt(2) == 0 ? "null" : "new " + elem(rowType) + "[" + small() + "]") + ";\n";
                }
                return pd + a.name + "[" + idx(sc, a) + "][" + idxRaw(sc) + "] = " + value(sc, elem(rowType)) + ";\n";
            }
            case 6 -> {
                V a = any(sc, t -> isArray(t) && !t.endsWith("[][]"));
                V b = a == null ? null : any(sc, t -> t.equals(a.type));
                if (a == null || b == null || a.type.equals("boolean[]")) {
                    return pd + ";\n";
                }
                String t = name("tmp");
                String i = idx(sc, a);
                String j = idx(sc, b);
                return pd + "{ " + elem(a.type) + " " + t + " = " + a.name + "[" + i + "]; " + a.name + "[" + i + "] = " + b.name + "[" + j + "]; " + b.name + "[" + j + "] = " + t + "; }\n";
            }
            case 7 -> {
                // a new array local (maybe null), assigned later
                String type = ARRAYS[r.nextInt(ARRAYS.length)];
                String n = name("t");
                String init;
                switch (r.nextInt(4)) {
                    case 0 -> init = "null";
                    case 1 -> {
                        V o = any(sc, t -> t.equals(type));
                        init = o == null ? "null" : o.name;
                    }
                    default -> init = newArray(type, sc);
                }
                sc.vars.add(new V(n, type, false));
                return pd + type + " " + n + " = " + init + ";\n";
            }
            case 8 -> {
                V a = any(sc, t -> isArray(t) && !t.equals("boolean[]") && !t.endsWith("[][]"));
                if (a == null) {
                    return pd + ";\n";
                }
                V s = anyW(sc, t -> intLike(t));
                if (s == null) {
                    return pd + ";\n";
                }
                return pd + s.name + " = (" + s.type + ") (" + s.name + " + " + a.name + "[" + idx(sc, a) + "]);\n";
            }
            case 9, 10 -> {
                V a = any(sc, t -> isArray(t) && !t.endsWith("[][]"));
                if (a == null || sc.depthLoops >= 2) {
                    return pd + ";\n";
                }
                String i = name("i");
                Scope inner = sc.copy();
                inner.depthLoops++;
                inner.vars.add(new V(i, "int", true));
                StringBuilder b = new StringBuilder();
                b.append(pd).append("for (int ").append(i).append(" = 0; ").append(i).append(" < ").append(a.name).append(".length; ").append(i).append("++) {\n");
                int n = 1 + r.nextInt(3);
                for (int k = 0; k < n; k++) {
                    b.append(stmt(inner, depth - 1, ind + 1));
                }
                return b.append(pd).append("}\n").toString();
            }
            case 11 -> {
                V a = any(sc, t -> t.equals("int[]") || t.equals("byte[]") || t.equals("char[]") || t.equals("short[]") || t.equals("long[]"));
                if (a == null || sc.depthLoops >= 2) {
                    return pd + ";\n";
                }
                String x = name("x");
                Scope inner = sc.copy();
                inner.depthLoops++;
                inner.vars.add(new V(x, elem(a.type), false));
                return pd + "for (" + elem(a.type) + " " + x + " : " + a.name + ") {\n" + stmt(inner, depth - 1, ind + 1) + stmt(inner, depth - 1, ind + 1) + pd + "}\n";
            }
            case 12 -> {
                if (sc.depthLoops >= 2) {
                    return pd + ";\n";
                }
                String k = name("k");
                Scope inner = sc.copy();
                inner.depthLoops++;
                inner.vars.add(new V(k, "int", true));
                return pd + "int " + k + " = 0;\n" + pd + "while (" + k + " < 3) {\n" + stmt(inner, depth - 1, ind + 1) + pd + "  " + k + "++;\n" + pd + "}\n";
            }
            case 13, 14 -> {
                String s = pd + "if (" + cond(sc, 2) + ") {\n" + block(sc, depth - 1, ind + 1) + pd + "}";
                if (r.nextInt(2) == 0) {
                    s += " else {\n" + block(sc, depth - 1, ind + 1) + pd + "}";
                }
                return s + "\n";
            }
            case 15 -> {
                // a reference chosen by a condition, then written through
                V a = any(sc, t -> isArray(t) && !t.endsWith("[][]"));
                V b = a == null ? null : any(sc, t -> t.equals(a.type));
                if (a == null || b == null) {
                    return pd + ";\n";
                }
                V t = anyW(sc, ty -> ty.equals(a.type));
                if (t == null) {
                    return pd + ";\n";
                }
                return pd + t.name + " = " + cond(sc, 1) + " ? " + a.name + " : " + b.name + ";\n";
            }
            case 16 -> {
                V a = any(sc, t -> isArray(t) && !t.endsWith("[][]"));
                if (a == null) {
                    return pd + ";\n";
                }
                String body = stmt(sc.copy(), 0, ind + 1);
                return pd + "if (" + a.name + " != null) {\n" + body + pd + "}\n";
            }
            case 17 -> {
                V a = any(sc, t -> isArray(t) && !t.endsWith("[][]") && !t.equals("boolean[]"));
                V i = anyW(sc, t -> t.equals("int"));
                if (a == null || i == null) {
                    return pd + ";\n";
                }
                return pd + a.name + "[" + i.name + "++ & 3] = " + a.name + "[" + i.name + " & 3];\n";
            }
            case 18 -> {
                // x = a[idx]++ / --a[idx]: dup_x2 and dup2_x2 for the value of an increment
                V a = any(sc, t -> t.equals("int[]") || t.equals("long[]") || t.equals("byte[]") || t.equals("short[]") || t.equals("char[]"));
                V x = a == null ? null : anyW(sc, t -> a.type.equals("long[]") ? t.equals("long") : t.equals("int"));
                if (a == null || x == null) {
                    return pd + ";\n";
                }
                String form = pick("%s[%s]++", "%s[%s]--", "++%s[%s]", "--%s[%s]");
                return pd + x.name + " = " + String.format(form, a.name, idx(sc, a)) + ";\n";
            }
            case 19 -> {
                // a[idx] = b[idx2] = value: a chained store
                V a = any(sc, t -> t.equals("int[]") || t.equals("long[]"));
                V b = a == null ? null : any(sc, t -> t.equals(a.type));
                if (a == null || b == null) {
                    return pd + ";\n";
                }
                return pd + a.name + "[" + idx(sc, a) + "] = " + b.name + "[" + idx(sc, b) + "] = " + value(sc, elem(a.type)) + ";\n";
            }
            case 20 -> {
                V m = any(sc, t -> t.equals("int[][]") || t.equals("long[][]"));
                if (m == null) {
                    return pd + ";\n";
                }
                String op = pick("+=", "-=", "^=", "|=");
                String rhs = m.type.equals("long[][]") ? value(sc, "long") : value(sc, "int");
                return pd + m.name + "[" + idx(sc, m) + "][" + idxRaw(sc) + "] " + op + " " + rhs + ";\n";
            }
            case 21 -> {
                // a[idx] = i = value: the index is read before the assignment to i
                V a = any(sc, t -> t.equals("int[]"));
                V i = anyW(sc, t -> t.equals("int"));
                if (a == null || i == null) {
                    return pd + ";\n";
                }
                return pd + a.name + "[" + i.name + "] = " + i.name + " = " + intExpr(sc, 1) + ";\n";
            }
            case 22 -> {
                // a short circuit with a store on its right
                V a = any(sc, t -> t.equals("int[]"));
                if (a == null) {
                    return pd + ";\n";
                }
                return pd + "if (" + cond(sc, 1) + " " + pick("&&", "||") + " (" + a.name + "[" + idx(sc, a) + "] = " + intExpr(sc, 1) + ") > 0) {\n" + block(sc, depth - 1, ind + 1) + pd + "}\n";
            }
            case 23 -> {
                // narrow compound assignments on locals
                V v = anyW(sc, t -> t.equals("byte") || t.equals("short") || t.equals("char"));
                if (v == null) {
                    return pd + ";\n";
                }
                return pd + v.name + " " + pick("+=", "-=", "*=", "<<=", ">>=", ">>>=", "^=") + " " + intExpr(sc, 1) + ";\n";
            }
            default -> {
                V a = any(sc, t -> t.equals("boolean"));
                V z = any(sc, t -> t.equals("boolean[]"));
                if (a != null && z != null) {
                    return pd + z.name + "[" + idx(sc, z) + "] = !" + a.name + ";\n";
                }
                return pd + ";\n";
            }
        }
    }

    private String small() {
        return switch (r.nextInt(6)) {
            case 0 -> "0";
            case 1 -> "1";
            case 2 -> "2";
            case 3 -> "3";
            case 4 -> "4";
            default -> "-1";
        };
    }

    private String newArray(String type, Scope sc) {
        if (type.endsWith("[][]")) {
            String leaf = elem(elem(type));
            return "new " + leaf + "[" + small() + "][" + small() + "]";
        }
        return "new " + elem(type) + "[" + (r.nextInt(3) == 0 ? "(" + intExpr(sc, 1) + " & 7) - 1" : small()) + "]";
    }

    // ---- expressions

    private String idxRaw(Scope sc) {
        V i = any(sc, t -> t.equals("int"));
        return switch (r.nextInt(7)) {
            case 0 -> "0";
            case 1 -> "1";
            case 2 -> "-1";
            case 3 -> i == null ? "2" : i.name;
            case 4 -> i == null ? "3" : "(" + i.name + " & 3)";
            case 5 -> i == null ? "1" : i.name + " + 1";
            default -> "(" + intExpr(sc, 1) + " & 3)";
        };
    }

    private String idx(Scope sc, V a) {
        if (r.nextInt(6) == 0) {
            return a.name + ".length - 1";
        }
        return idxRaw(sc);
    }

    private String value(Scope sc, String type) {
        switch (type) {
            case "int":
                return intExpr(sc, 2);
            case "long":
                return longExpr(sc, 2);
            case "boolean":
                return cond(sc, 2);
            case "byte", "short", "char":
                return "(" + type + ") (" + intExpr(sc, 2) + ")";
            default:
                break;
        }
        // an array value
        List<V> vs = of(sc, type);
        int c = r.nextInt(6);
        if (c == 0) {
            return "null";
        }
        if (c <= 2 || vs.isEmpty()) {
            return newArray(type, sc);
        }
        return vs.get(r.nextInt(vs.size())).name;
    }

    private String lit() {
        return EDGES[r.nextInt(EDGES.length)];
    }

    private String intExpr(Scope sc, int depth) {
        int kind = r.nextInt(depth <= 0 ? 4 : 14);
        switch (kind) {
            case 0, 1 -> {
                return lit();
            }
            case 2 -> {
                V v = any(sc, this::intOrNarrow);
                return v == null ? lit() : v.name;
            }
            case 3 -> {
                V a = any(sc, t -> isArray(t) && !t.endsWith("[][]") && !t.equals("boolean[]") && !t.equals("long[]"));
                if (a == null) {
                    return lit();
                }
                return a.name + "[" + idx(sc, a) + "]";
            }
            case 4 -> {
                V a = any(sc, t -> isArray(t));
                if (a == null) {
                    return lit();
                }
                if (a.type.endsWith("[][]")) {
                    return a.name + "[" + idx(sc, a) + "].length";
                }
                return a.name + ".length";
            }
            case 5, 6, 7 -> {
                String op = pick("+", "-", "*", "&", "|", "^", "<<", ">>", ">>>", "/", "%");
                return "(" + intExpr(sc, depth - 1) + " " + op + " " + intExpr(sc, depth - 1) + ")";
            }
            case 8 -> {
                return "(int) (" + longExpr(sc, depth - 1) + ")";
            }
            case 9 -> {
                String t = pick("byte", "short", "char");
                return "(" + t + ") (" + intExpr(sc, depth - 1) + ")";
            }
            case 10 -> {
                return "(" + cond(sc, depth - 1) + " ? " + intExpr(sc, depth - 1) + " : " + intExpr(sc, depth - 1) + ")";
            }
            case 11 -> {
                V a = any(sc, t -> t.equals("int[][]"));
                if (a == null) {
                    return lit();
                }
                return a.name + "[" + idx(sc, a) + "][" + idxRaw(sc) + "]";
            }
            case 12 -> {
                // an array reference assigned inside an expression: the entries that read the local must be stored first (L3)
                V a = anyW(sc, t -> isArray(t));
                V b = a == null ? null : any(sc, t -> t.equals(a.type));
                if (a == null || b == null) {
                    return lit();
                }
                if (r.nextInt(2) == 0) {
                    return "(" + a.name + ".length + (" + a.name + " = " + b.name + ").length)";
                }
                if (!a.type.equals("int[]")) {
                    return "(" + a.name + ".length * (" + a.name + " = " + b.name + ").length)";
                }
                return "(" + a.name + "[" + idxRaw(sc) + "] + (" + a.name + " = " + b.name + ")[" + idxRaw(sc) + "])";
            }
            default -> {
                return "(- (" + intExpr(sc, depth - 1) + "))";
            }
        }
    }

    private boolean intOrNarrow(String t) {
        return intLike(t);
    }

    private String longExpr(Scope sc, int depth) {
        int kind = r.nextInt(depth <= 0 ? 3 : 8);
        switch (kind) {
            case 0 -> {
                return r.nextInt(2) == 0 ? "0L" : "-1L";
            }
            case 1 -> {
                V v = any(sc, t -> t.equals("long"));
                return v == null ? "1L" : v.name;
            }
            case 2 -> {
                V a = any(sc, t -> t.equals("long[]"));
                return a == null ? "(long) " + lit() : a.name + "[" + idx(sc, a) + "]";
            }
            case 3 -> {
                return "((long) " + intExpr(sc, depth - 1) + ")";
            }
            case 4, 5 -> {
                String op = pick("+", "-", "*", "&", "|", "^");
                return "(" + longExpr(sc, depth - 1) + " " + op + " " + longExpr(sc, depth - 1) + ")";
            }
            case 6 -> {
                return "(" + longExpr(sc, depth - 1) + " " + pick("<<", ">>", ">>>") + " " + intExpr(sc, depth - 1) + ")";
            }
            default -> {
                V a = any(sc, t -> t.equals("long[][]"));
                if (a == null) {
                    return "7L";
                }
                return a.name + "[" + idx(sc, a) + "][" + idxRaw(sc) + "]";
            }
        }
    }

    private String cond(Scope sc, int depth) {
        int kind = r.nextInt(depth <= 0 ? 4 : 9);
        switch (kind) {
            case 0 -> {
                V v = any(sc, t -> t.equals("boolean"));
                return v == null ? "true" : v.name;
            }
            case 1 -> {
                return "(" + intExpr(sc, 1) + " " + pick("<", "<=", ">", ">=", "==", "!=") + " " + intExpr(sc, 1) + ")";
            }
            case 2 -> {
                V a = any(sc, t -> isArray(t));
                return a == null ? "false" : "(" + a.name + " " + pick("==", "!=") + " null)";
            }
            case 3 -> {
                V a = any(sc, t -> t.equals("boolean[]"));
                return a == null ? "(" + intExpr(sc, 1) + " > 0)" : a.name + "[" + idx(sc, a) + "]";
            }
            case 4 -> {
                return "(" + longExpr(sc, 1) + " " + pick("<", ">", "==", "!=") + " " + longExpr(sc, 1) + ")";
            }
            case 5 -> {
                return "(!" + cond(sc, depth - 1) + ")";
            }
            case 6, 7 -> {
                return "(" + cond(sc, depth - 1) + " " + pick("&&", "||", "&", "|", "^") + " " + cond(sc, depth - 1) + ")";
            }
            default -> {
                return "(" + intExpr(sc, depth - 1) + " > 0)";
            }
        }
    }
}
