package achates.emit;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/**
 * Random methods of the M1 subset, valid by construction (the emitter validates them again): parameters of type
 * {@code int}, {@code long} and {@code boolean}, locals assigned and reassigned, every operation of section 3.2.1,
 * divisions each guarded by a {@code check.divisor} that comes earlier (adjacent, or moved earlier when nothing in
 * between assigns what the divisor reads), a {@code return} of the method's type. Names are drawn from a pool that
 * holds the words of Lean, the globals the generated text uses, and the four forbidden words.
 */
final class RandomIr {
    private final Rng rng;

    RandomIr(long seed) {
        this.rng = new Rng(seed);
    }

    static final List<String> PLAIN = List.of("a", "b", "c", "d", "x", "y", "z", "n", "m", "k", "i", "j", "s", "t", "u", "v", "w", "p", "q", "r");

    static final List<String> TRICKY = List.of(
            "end", "fun", "def", "let", "in", "at", "match", "with", "from", "by", "open", "type", "Type", "Prop", "this",
            "Java", "JInt", "JLong", "Bool", "JResult", "JExn", "Unit", "Bridge", "_", "_x", "__", "q1", "q2", "r1", "t1", "l0",
            "_hyg", "_hyg_", "_root_", "_root__",
            "sorry", "axiom", "unsafe", "Unsafe", "implemented_by", "SORRY", "axiom_1", "args", "line", "registry", "main");

    private record Var(String name, Ir.Type type) {}

    private final class Gen {
        final Set<String> names = new HashSet<>();
        final List<Ir.Param> params = new ArrayList<>();
        final List<Var> readable = new ArrayList<>(); // parameters of type I or J, and locals assigned so far
        final Map<String, Ir.Type> locals = new LinkedHashMap<>();
        final List<Ir.Stmt> out = new ArrayList<>();
        final Map<String, Integer> firstAssign = new LinkedHashMap<>(); // local -> index in out
        List<Ir.Expr> needs = new ArrayList<>();
        int prefix = 0; // the copy statements of the boolean parameters stay first (V-BOOL-1 (c))
        final boolean tricky;

        Gen(boolean tricky) {
            this.tricky = tricky;
        }

        String freshName() {
            while (true) {
                String n = tricky && rng.chance(45) ? rng.pick(TRICKY) : rng.pick(PLAIN) + (rng.chance(30) ? String.valueOf(rng.below(3)) : "");
                if (names.add(n)) {
                    return n;
                }
            }
        }

        Optional<Integer> line() {
            return rng.chance(60) ? Optional.of(1 + rng.below(200)) : Optional.empty();
        }

        // ---- expressions ----

        Ir.Expr leaf(Ir.Type t) {
            List<Var> vars = new ArrayList<>();
            for (Var v : readable) {
                if (v.type() == t) {
                    vars.add(v);
                }
            }
            if (!vars.isEmpty() && rng.chance(70)) {
                return new Ir.Load(new Ir.LocalPlace(rng.pick(vars).name()));
            }
            return constant(t);
        }

        Ir.Expr constant(Ir.Type t) {
            if (t == Ir.Type.I) {
                int[] edge = {0, 1, -1, 2, -2, 31, 32, 33, 63, 64, Integer.MIN_VALUE, Integer.MAX_VALUE, Integer.MIN_VALUE + 1, 255, 65535, -256};
                int v = rng.chance(60) ? edge[rng.below(edge.length)] : (int) rng.nextLong();
                return new Ir.Const(Ir.Type.I, Integer.toString(v));
            }
            long[] edge = {0L, 1L, -1L, 2L, -2L, 63L, 64L, 4294967296L, -4294967296L, Long.MIN_VALUE, Long.MAX_VALUE, Long.MIN_VALUE + 1, 4294967295L};
            long v = rng.chance(60) ? edge[rng.below(edge.length)] : rng.nextLong();
            return new Ir.Const(Ir.Type.J, Long.toString(v));
        }

        Ir.Expr expr(Ir.Type t, int depth) {
            if (depth == 0 || rng.chance(25)) {
                return leaf(t);
            }
            int k = rng.below(100);
            if (t == Ir.Type.I) {
                if (k < 8) {
                    return new Ir.Unop(Ir.UnOp.ineg, expr(Ir.Type.I, depth - 1));
                }
                if (k < 16) {
                    return new Ir.Conv(Ir.ConvOp.l2i, expr(Ir.Type.J, depth - 1));
                }
                Ir.BinOp op = rng.pick(List.of(Ir.BinOp.iadd, Ir.BinOp.isub, Ir.BinOp.imul, Ir.BinOp.idiv, Ir.BinOp.irem, Ir.BinOp.iand,
                        Ir.BinOp.ior, Ir.BinOp.ixor, Ir.BinOp.ishl, Ir.BinOp.ishr, Ir.BinOp.iushr));
                return binary(op, Ir.Type.I, Ir.Type.I, depth);
            }
            if (k < 8) {
                return new Ir.Unop(Ir.UnOp.lneg, expr(Ir.Type.J, depth - 1));
            }
            if (k < 16) {
                return new Ir.Conv(Ir.ConvOp.i2l, expr(Ir.Type.I, depth - 1));
            }
            Ir.BinOp op = rng.pick(List.of(Ir.BinOp.ladd, Ir.BinOp.lsub, Ir.BinOp.lmul, Ir.BinOp.ldiv, Ir.BinOp.lrem, Ir.BinOp.land,
                    Ir.BinOp.lor, Ir.BinOp.lxor, Ir.BinOp.lshl, Ir.BinOp.lshr, Ir.BinOp.lushr));
            Ir.Type right = op == Ir.BinOp.lshl || op == Ir.BinOp.lshr || op == Ir.BinOp.lushr ? Ir.Type.I : Ir.Type.J;
            return binary(op, Ir.Type.J, right, depth);
        }

        Ir.Expr binary(Ir.BinOp op, Ir.Type left, Ir.Type right, int depth) {
            Ir.Expr l = expr(left, depth - 1);
            Ir.Expr r = expr(right, depth - 1);
            if (op.needsDivisorCheck()) {
                // Post-order: the checks that the operands need come first, then this one.
                needs.add(r);
            }
            return new Ir.Binop(op, l, r);
        }

        // ---- statements ----

        boolean hasDivision(Ir.Expr e) {
            return switch (e) {
                case Ir.Const c -> false;
                case Ir.Load l -> false;
                case Ir.Unop u -> hasDivision(u.arg());
                case Ir.Conv c -> hasDivision(c.arg());
                case Ir.Binop b -> b.op().needsDivisorCheck() || hasDivision(b.left()) || hasDivision(b.right());
                default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + e);
            };
        }

        void reads(Ir.Expr e, Set<String> into) {
            switch (e) {
                case Ir.Const c -> { }
                case Ir.Load l -> into.add(((Ir.LocalPlace) l.place()).name());
                case Ir.Unop u -> reads(u.arg(), into);
                case Ir.Conv c -> reads(c.arg(), into);
                case Ir.Binop b -> {
                    reads(b.left(), into);
                    reads(b.right(), into);
                }
                default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + e);
            }
        }

        boolean assigns(Ir.Stmt s, Set<String> vars) {
            return s instanceof Ir.Assign a && vars.contains(a.local());
        }

        /** Adds the checks that {@link #needs} asks for, then {@code s}. */
        void add(Ir.Stmt s) {
            List<Ir.Expr> mine = needs;
            needs = new ArrayList<>();
            for (Ir.Expr r : mine) {
                int at = out.size();
                if (!hasDivision(r) && rng.chance(50)) {
                    Set<String> vars = new HashSet<>();
                    reads(r, vars);
                    int lo = prefix;
                    for (String v : vars) {
                        Integer f = firstAssign.get(v);
                        if (f != null) {
                            lo = Math.max(lo, f + 1);
                        }
                    }
                    int j = out.size();
                    while (j > lo && !assigns(out.get(j - 1), vars)) {
                        j--;
                    }
                    at = j + rng.below(out.size() - j + 1);
                }
                out.add(at, new Ir.CheckDivisor(r, line()));
                for (Map.Entry<String, Integer> e : firstAssign.entrySet()) {
                    if (e.getValue() >= at) {
                        e.setValue(e.getValue() + 1);
                    }
                }
            }
            if (s instanceof Ir.Assign a && !firstAssign.containsKey(a.local()) && locals.containsKey(a.local())) {
                firstAssign.put(a.local(), out.size());
            }
            out.add(s);
        }
    }

    /** One random method with the id {@code id}; the descriptor in the id is computed from the signature. */
    Ir.Lifted method(String classPart, String namePart, boolean tricky) {
        Gen g = new Gen(tricky);
        int np = rng.below(5);
        for (int i = 0; i < np; i++) {
            Ir.Type t = rng.chance(25) ? Ir.Type.Z : rng.chance(50) ? Ir.Type.I : Ir.Type.J;
            String n = g.freshName();
            g.params.add(new Ir.Param(n, t, false, false));
            if (t != Ir.Type.Z) {
                g.readable.add(new Var(n, t));
            }
        }
        // The copies of the boolean parameters (V-BOOL-1 (c)).
        for (Ir.Param p : g.params) {
            if (p.type() == Ir.Type.Z) {
                String c = g.freshName();
                g.locals.put(c, Ir.Type.I);
                g.add(new Ir.Assign(c, new Ir.Conv(Ir.ConvOp.ofBool, new Ir.Load(new Ir.LocalPlace(p.name()))), Optional.empty()));
                g.readable.add(new Var(c, Ir.Type.I));
            }
        }
        g.prefix = g.out.size();
        int ns = rng.below(9);
        for (int i = 0; i < ns; i++) {
            List<Var> assignable = new ArrayList<>(g.readable);
            boolean fresh = assignable.isEmpty() || rng.chance(40);
            String target;
            Ir.Type t;
            if (fresh) {
                t = rng.chance(50) ? Ir.Type.I : Ir.Type.J;
                target = g.freshName();
            } else {
                Var v = rng.pick(assignable);
                target = v.name();
                t = v.type();
            }
            Ir.Expr e = g.expr(t, 1 + rng.below(4));
            if (fresh) {
                g.locals.put(target, t);
            }
            g.add(new Ir.Assign(target, e, g.line()));
            if (fresh) {
                g.readable.add(new Var(target, t));
            }
        }
        Ir.Type ret = rng.chance(25) ? Ir.Type.Z : rng.chance(50) ? Ir.Type.I : Ir.Type.J;
        Ir.Expr value = ret == Ir.Type.Z ? new Ir.Conv(Ir.ConvOp.toBool, g.expr(Ir.Type.I, 1 + rng.below(3))) : g.expr(ret, 1 + rng.below(4));
        g.add(new Ir.Return(value, g.line()));

        StringBuilder desc = new StringBuilder("(");
        for (Ir.Param p : g.params) {
            desc.append(p.type().descriptor());
        }
        desc.append(')').append(ret.descriptor());
        // locals in order of first assignment (V-LOC-1)
        List<Ir.Local> locals = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        for (Ir.Stmt s : g.out) {
            if (s instanceof Ir.Assign a && g.locals.containsKey(a.local()) && seen.add(a.local())) {
                locals.add(new Ir.Local(a.local(), g.locals.get(a.local())));
            }
        }
        return new Ir.Lifted(classPart + "#" + namePart + desc, Ir.Compiler.javac, g.params, new Ir.Ret(ret, false, false), locals, g.out);
    }
}
