package achates.emit;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/**
 * Random documents with control flow, valid by construction (the emitter validates them again): {@code if}, {@code switch},
 * {@code block}, {@code loop}, {@code break}, {@code continue}, {@code return} from any depth, calls between methods
 * (a chain, and recursion that counts a depth down), and outlined blocks. They are written from the rules of
 * {@code docs/ir-spec.md} sections 3, 4 and 10 and use none of the emitter's code.
 *
 * <p>Every run of every method ends, on every input:
 * <ul>
 *   <li>a loop has a counter of its own that nothing else assigns, tested at the top and increased before the body, with a
 *       bound of at most four, so a {@code continue} cannot skip it;
 *   <li>a method that is recursive takes a depth as its first parameter, clamps it to 0 to 6, returns at once when it is 0
 *       or less, and passes the depth minus one to the methods it calls that are recursive; the other methods it calls come
 *       earlier in the document and call nothing that is later.
 * </ul>
 * Variables held across a loop, a join or a switch are common, because the statements read and assign a small set of names.
 */
final class RandomFlow {
    private final Rng rng;
    private final boolean wide;

    RandomFlow(long seed) {
        this(seed, false);
    }

    /** With {@code wide}, constants of the whole range of {@code int} and {@code long}, which Lean's kernel may not check. */
    RandomFlow(long seed, boolean wide) {
        this.rng = new Rng(seed);
        this.wide = wide;
    }

    /** A method that others may call, or that is called. */
    record Sig(String id, String cls, String name, List<Ir.Param> params, Ir.Type ret, boolean rec, int tier) {}

    private static final List<String> CLASSES = List.of("p.A", "q.B", "r.C$D", "a", "Java", "end.K");
    private static final List<String> VARS = List.of("a", "b", "c", "x", "y", "z", "i", "j", "k", "n", "s", "t", "p", "q", "u", "v");
    private static final List<String> TRICKY = List.of("Java", "jp1", "q1", "r1", "ret1", "tag1", "end", "fun", "p_", "loop0", "_root_");

    /**
     * A document of {@code n} methods in three tiers: methods that call only earlier ones, methods that recurse (and may
     * call each other, and the first tier), and methods that call anything before them.
     */
    Ir.Document document(int n, boolean tricky) {
        List<Sig> sigs = new ArrayList<>();
        int a = Math.max(1, n / 3);
        int b = a + Math.max(1, n / 3);
        for (int k = 0; k < n; k++) {
            int tier = k < a ? 0 : k < b ? 1 : 2;
            String cls = rng.pick(CLASSES);
            String name = "m" + k;
            List<Ir.Param> params = new ArrayList<>();
            boolean rec = tier == 1;
            if (rec) {
                params.add(new Ir.Param("d", Ir.Type.I, false, false));
            }
            int np = rng.below(3);
            Set<String> used = new HashSet<>(rec ? List.of("d") : List.of());
            for (int i = 0; i < np; i++) {
                String pn = freshName(used, tricky);
                // A method that is called has no boolean parameter (V-CALL-1); the last tier is only entered from outside.
                Ir.Type t = tier == 2 && rng.chance(25) ? Ir.Type.Z : rng.chance(55) ? Ir.Type.I : Ir.Type.J;
                params.add(new Ir.Param(pn, t, false, false));
            }
            Ir.Type ret = rng.chance(20) ? Ir.Type.Z : rng.chance(55) ? Ir.Type.I : Ir.Type.J;
            StringBuilder desc = new StringBuilder("(");
            for (Ir.Param p : params) {
                desc.append(p.type().descriptor());
            }
            desc.append(')').append(ret.descriptor());
            sigs.add(new Sig(cls + "#" + name + desc, cls, name, params, ret, rec, tier));
        }
        List<Ir.Method> methods = new ArrayList<>();
        for (int k = 0; k < n; k++) {
            methods.add(new MethodGen(sigs, k, tricky).method());
        }
        return Samples.document(methods);
    }

    private String freshName(Set<String> used, boolean tricky) {
        while (true) {
            String n = tricky && rng.chance(35) ? rng.pick(TRICKY) : rng.pick(VARS) + (rng.chance(20) ? String.valueOf(rng.below(3)) : "");
            if (used.add(n)) {
                return n;
            }
        }
    }

    /** A label while the method is being written: its id is a placeholder until the whole method is known. */
    private static final class Lab {
        final int sym;
        final boolean loop;
        Set<String> breakDa; // the variables assigned at every break so far; null while there is none
        boolean broken;

        Lab(int sym, boolean loop) {
            this.sym = sym;
            this.loop = loop;
        }
    }

    private final class MethodGen {
        final List<Sig> sigs;
        final Sig self;
        final int index;
        final boolean tricky;
        final Map<String, Ir.Type> vars = new LinkedHashMap<>(); // parameters of type I and J and every local so far
        final Set<String> used = new HashSet<>();
        Set<String> da = new LinkedHashSet<>(); // assigned on every path to here; null: no path reaches here
        final List<Lab> labels = new ArrayList<>();
        final List<Ir.Outline> outlines = new ArrayList<>();
        int sym = 1_000_000;
        List<Ir.Expr> needs = new ArrayList<>();
        final Set<Integer> brokenSyms = new HashSet<>();
        final Map<Integer, List<Ir.Code>> outlineBodies = new HashMap<>();

        MethodGen(List<Sig> sigs, int index, boolean tricky) {
            this.sigs = sigs;
            this.index = index;
            this.self = sigs.get(index);
            this.tricky = tricky;
        }

        Optional<Integer> line() {
            return rng.chance(50) ? Optional.of(1 + rng.below(300)) : Optional.empty();
        }

        // ---- expressions ----

        List<String> readable(Ir.Type t) {
            List<String> out = new ArrayList<>();
            for (String v : da) {
                if (vars.get(v) == t) {
                    out.add(v);
                }
            }
            return out;
        }

        Ir.Expr leaf(Ir.Type t) {
            List<String> r = readable(t);
            if (!r.isEmpty() && rng.chance(75)) {
                return new Ir.Load(new Ir.LocalPlace(rng.pick(r)));
            }
            return constant(t);
        }

        /**
         * A constant of the kind that code has: small and not negative. Lean's kernel, when it checks that a recursive
         * function is monotone, reduces an addition of a variable and a large or negative constant one step for each unit
         * of the constant, and the check of a function that divides by such a sum takes minutes or runs out of memory
         * (docs/notes/emitter-m2.md, "What Lean's proof of monotonicity does"); {@code RandomFlowRunTest} measures that on
         * documents with the full range, and the other tests keep to constants that build.
         */
        Ir.Expr constant(Ir.Type t) {
            if (wide) {
                if (t == Ir.Type.I) {
                    int[] edge = {0, 1, -1, 2, 3, 5, 7, 10, 31, 32, 100, Integer.MIN_VALUE, Integer.MAX_VALUE, -2, 64};
                    return new Ir.Const(Ir.Type.I, Integer.toString(rng.chance(80) ? edge[rng.below(edge.length)] : (int) rng.nextLong()));
                }
                long[] edge = {0L, 1L, -1L, 2L, 7L, 4294967296L, Long.MIN_VALUE, Long.MAX_VALUE, 100L};
                return new Ir.Const(Ir.Type.J, Long.toString(rng.chance(80) ? edge[rng.below(edge.length)] : rng.nextLong()));
            }
            if (t == Ir.Type.I) {
                int[] small = {0, 1, 2, 3, 5, 7, 10, 31, 32, 64, 100, 255, 1000};
                return new Ir.Const(Ir.Type.I, Integer.toString(small[rng.below(small.length)]));
            }
            long[] small = {0L, 1L, 2L, 7L, 63L, 100L, 255L};
            return new Ir.Const(Ir.Type.J, Long.toString(small[rng.below(small.length)]));
        }

        Ir.Expr expr(Ir.Type t, int depth) {
            if (depth == 0 || rng.chance(30)) {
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
                if (k < 24) {
                    return new Ir.Binop(Ir.BinOp.lcmp, expr(Ir.Type.J, depth - 1), expr(Ir.Type.J, depth - 1));
                }
                Ir.BinOp op = rng.pick(List.of(Ir.BinOp.iadd, Ir.BinOp.isub, Ir.BinOp.imul, Ir.BinOp.idiv, Ir.BinOp.irem,
                        Ir.BinOp.iand, Ir.BinOp.ior, Ir.BinOp.ixor, Ir.BinOp.ishl, Ir.BinOp.ishr, Ir.BinOp.iushr));
                return binary(op, Ir.Type.I, depth);
            }
            if (k < 8) {
                return new Ir.Unop(Ir.UnOp.lneg, expr(Ir.Type.J, depth - 1));
            }
            if (k < 16) {
                return new Ir.Conv(Ir.ConvOp.i2l, expr(Ir.Type.I, depth - 1));
            }
            Ir.BinOp op = rng.pick(List.of(Ir.BinOp.ladd, Ir.BinOp.lsub, Ir.BinOp.lmul, Ir.BinOp.ldiv, Ir.BinOp.lrem, Ir.BinOp.land,
                    Ir.BinOp.lor, Ir.BinOp.lxor, Ir.BinOp.lshl, Ir.BinOp.lshr, Ir.BinOp.lushr));
            return binary(op, Ir.Type.J, depth);
        }

        Ir.Expr binary(Ir.BinOp op, Ir.Type t, int depth) {
            Ir.Expr l = expr(op.left(), depth - 1);
            Ir.Expr r = expr(op.right(), depth - 1);
            if (op.needsDivisorCheck()) {
                needs.add(r); // after the checks that the operands need
            }
            return new Ir.Binop(op, l, r);
        }

        Ir.Cond cond() {
            Ir.CmpOp op = rng.pick(List.of(Ir.CmpOp.values()));
            if (rng.chance(25) && !readable(Ir.Type.J).isEmpty()) {
                return new Ir.Cmp(op, new Ir.Binop(Ir.BinOp.lcmp, expr(Ir.Type.J, 1), expr(Ir.Type.J, 1)), new Ir.Const(Ir.Type.I, "0"));
            }
            return new Ir.Cmp(op, expr(Ir.Type.I, 2), rng.chance(30) ? constant(Ir.Type.I) : expr(Ir.Type.I, 1));
        }

        /** The checks that the divisions in the expressions made since the last call need, as statements to put before one. */
        void checks(List<Ir.Code> out, Optional<Integer> line) {
            for (Ir.Expr r : needs) {
                out.add(new Ir.CheckDivisor(r, line));
            }
            needs = new ArrayList<>();
        }

        // ---- statements ----

        boolean completes(List<Ir.Code> arr) {
            return arr.isEmpty() || completes(arr.get(arr.size() - 1));
        }

        boolean completes(Ir.Code s) {
            return switch (s) {
                case Ir.Break b -> false;
                case Ir.Continue c -> false;
                case Ir.Return r -> false;
                case Ir.If i -> completes(i.then()) || completes(i.els());
                case Ir.Switch sw -> {
                    boolean any = completes(sw.dflt());
                    for (Ir.Case k : sw.cases()) {
                        any = any || completes(k.body());
                    }
                    yield any;
                }
                case Ir.Loop l -> brokenSyms.contains(l.id());
                case Ir.Block b -> completes(b.body()) || brokenSyms.contains(b.id());
                case Ir.Outlined o -> completes(outlineBodies.get(o.outline()));
                default -> true;
            };
        }

        static Set<String> meet(Set<String> a, Set<String> b) {
            if (a == null) {
                return b == null ? null : new LinkedHashSet<>(b);
            }
            if (b == null) {
                return new LinkedHashSet<>(a);
            }
            Set<String> r = new LinkedHashSet<>(a);
            r.retainAll(b);
            return r;
        }

        String freshVar() {
            while (true) {
                String n = tricky && rng.chance(30) ? rng.pick(TRICKY) : rng.pick(VARS) + (rng.chance(25) ? String.valueOf(rng.below(4)) : "");
                if (used.add(n)) {
                    return n;
                }
            }
        }

        /** An array of statements at nesting {@code depth}; it ends at a jump or runs out of length. */
        List<Ir.Code> array(int depth, int len) {
            List<Ir.Code> out = new ArrayList<>();
            for (int i = 0; i < len && da != null; i++) {
                boolean last = i == len - 1;
                statement(out, depth, last);
            }
            // An array that is cut out becomes one outline: a statement `outlined` stands for it (3.5).
            if (!out.isEmpty() && rng.chance(7) && depth > 0) {
                int id = outlines.size();
                outlines.add(null); // reserve the id: the body may hold outlines of its own
                outlineBodies.put(id, out);
                outlines.set(id, new Ir.Outline(id, out));
                List<Ir.Code> one = new ArrayList<>();
                one.add(new Ir.Outlined(id));
                return one;
            }
            return out;
        }

        void assign(List<Ir.Code> out) {
            boolean fresh = vars.isEmpty() || rng.chance(45);
            String target;
            Ir.Type t;
            if (fresh) {
                t = rng.chance(60) ? Ir.Type.I : Ir.Type.J;
                target = freshVar();
            } else {
                List<String> names = new ArrayList<>(vars.keySet());
                names.removeIf(v -> v.equals("d") && self.rec || v.startsWith("cnt"));
                if (names.isEmpty()) {
                    return;
                }
                target = rng.pick(names);
                t = vars.get(target);
            }
            Ir.Expr e = expr(t, 1 + rng.below(3));
            Optional<Integer> line = line();
            checks(out, line);
            out.add(new Ir.Assign(target, e, line));
            vars.put(target, t);
            da.add(target);
        }

        void statement(List<Ir.Code> out, int depth, boolean last) {
            int k = rng.below(100);
            if (k < 36) {
                assign(out);
            } else if (k < 52 && depth < 4) {
                ifStatement(out, depth);
            } else if (k < 58 && depth < 4) {
                switchStatement(out, depth);
            } else if (k < 66 && depth < 4) {
                block(out, depth);
            } else if (k < 74 && depth < 3 && !inLoopDeep()) {
                loop(out, depth);
            } else if (k < 84) {
                call(out);
            } else if (k < 90 && !labels.isEmpty()) {
                jump(out);
            } else if (k < 94 && last) {
                returnStatement(out);
            } else {
                assign(out);
            }
        }

        boolean inLoopDeep() {
            int n = 0;
            for (Lab l : labels) {
                if (l.loop) {
                    n++;
                }
            }
            return n >= 2;
        }

        void returnStatement(List<Ir.Code> out) {
            Optional<Integer> line = line();
            Ir.Expr v = self.ret() == Ir.Type.Z ? new Ir.Conv(Ir.ConvOp.toBool, expr(Ir.Type.I, 2)) : expr(self.ret(), 2);
            checks(out, line);
            out.add(new Ir.Return(v, line));
            da = null;
        }

        void jump(List<Ir.Code> out) {
            Lab l = rng.pick(labels);
            boolean cont = l.loop && rng.chance(40);
            if (cont) {
                out.add(new Ir.Continue(l.sym));
            } else {
                out.add(new Ir.Break(l.sym));
                l.broken = true;
                brokenSyms.add(l.sym);
                l.breakDa = meet(l.breakDa, da);
            }
            da = null;
        }

        void ifStatement(List<Ir.Code> out, int depth) {
            Optional<Integer> line = line();
            Ir.Cond c = cond();
            checks(out, line);
            Set<String> before = new LinkedHashSet<>(da);
            List<Ir.Code> t = array(depth + 1, 1 + rng.below(3));
            Set<String> afterThen = da;
            da = new LinkedHashSet<>(before);
            List<Ir.Code> e = rng.chance(30) ? new ArrayList<>() : array(depth + 1, 1 + rng.below(3));
            da = meet(afterThen, da);
            out.add(new Ir.If(c, t, e, line));
            if (!completes(out.get(out.size() - 1))) {
                da = null;
            }
        }

        void switchStatement(List<Ir.Code> out, int depth) {
            Optional<Integer> line = line();
            Ir.Expr sel = rng.chance(60) ? new Ir.Binop(Ir.BinOp.iand, expr(Ir.Type.I, 1), new Ir.Const(Ir.Type.I, Integer.toString(rng.below(8))))
                    : expr(Ir.Type.I, 2);
            checks(out, line);
            int[] pool = {0, 1, 2, 3, 4, 5, 6, 7, -1, -2, 10, 100, Integer.MIN_VALUE, Integer.MAX_VALUE, -100000, 65536};
            Set<Integer> taken = new java.util.TreeSet<>();
            int ncases = rng.below(4);
            List<List<Integer>> keySets = new ArrayList<>();
            for (int c = 0; c < ncases; c++) {
                List<Integer> keys = new ArrayList<>();
                int nk = 1 + rng.below(3);
                for (int j = 0; j < nk; j++) {
                    int key = rng.pick(java.util.stream.IntStream.of(pool).boxed().toList());
                    if (taken.add(key)) {
                        keys.add(key);
                    }
                }
                if (!keys.isEmpty()) {
                    java.util.Collections.sort(keys);
                    keySets.add(keys);
                }
            }
            keySets.sort((x, y) -> Integer.compare(x.get(0), y.get(0)));
            Set<String> before = new LinkedHashSet<>(da);
            Set<String> after = null;
            boolean anyReached = false;
            List<Ir.Case> cases = new ArrayList<>();
            for (List<Integer> keys : keySets) {
                da = new LinkedHashSet<>(before);
                List<Ir.Code> body = array(depth + 1, 1 + rng.below(3));
                cases.add(new Ir.Case(keys, body));
                after = anyReached ? meet(after, da) : da;
                anyReached = true;
            }
            da = new LinkedHashSet<>(before);
            List<Ir.Code> dflt = array(depth + 1, rng.below(3));
            after = anyReached ? meet(after, da) : da;
            da = after;
            Ir.Switch sw = new Ir.Switch(sel, cases, dflt, line);
            out.add(sw);
            if (!completes(sw)) {
                da = null;
            }
        }

        void block(List<Ir.Code> out, int depth) {
            Lab lab = new Lab(sym++, false);
            labels.add(lab);
            Set<String> before = new LinkedHashSet<>(da);
            List<Ir.Code> body = array(depth + 1, 1 + rng.below(4));
            labels.remove(labels.size() - 1);
            Set<String> end = da;
            Ir.Block b = new Ir.Block(lab.sym, body);
            out.add(b);
            da = meet(lab.breakDa, end);
            if (!completes(b)) {
                da = null;
            } else if (da == null) {
                da = before;
            }
        }

        void loop(List<Ir.Code> out, int depth) {
            // cnt := 0; loop { if cnt >= K { break }; cnt := cnt + 1; ... }
            String cnt = "cnt" + (used.size() + labels.size() + out.size());
            while (!used.add(cnt)) {
                cnt += "_";
            }
            vars.put(cnt, Ir.Type.I);
            out.add(new Ir.Assign(cnt, new Ir.Const(Ir.Type.I, "0"), line()));
            da.add(cnt);
            Lab lab = new Lab(sym++, true);
            labels.add(lab);
            List<Ir.Code> body = new ArrayList<>();
            int bound = rng.below(5);
            Ir.Cmp guard = new Ir.Cmp(Ir.CmpOp.icmpge, new Ir.Load(new Ir.LocalPlace(cnt)), new Ir.Const(Ir.Type.I, Integer.toString(bound)));
            body.add(new Ir.If(guard, List.of(new Ir.Break(lab.sym)), List.of(), Optional.empty()));
            lab.broken = true;
            brokenSyms.add(lab.sym);
            lab.breakDa = new LinkedHashSet<>(da);
            body.add(new Ir.Assign(cnt, new Ir.Binop(Ir.BinOp.iadd, new Ir.Load(new Ir.LocalPlace(cnt)), new Ir.Const(Ir.Type.I, "1")), Optional.empty()));
            Set<String> entry = new LinkedHashSet<>(da);
            body.addAll(array(depth + 1, 1 + rng.below(4)));
            labels.remove(labels.size() - 1);
            out.add(new Ir.Loop(lab.sym, body));
            da = lab.breakDa;
            if (da == null) {
                da = entry;
            }
        }

        void call(List<Ir.Code> out) {
            // Which methods this one may call so that every run ends: tier 0 calls earlier tier-0 methods; a recursive
            // method calls tier 0 and recursive methods (with a smaller depth); tier 2 calls anything earlier that takes
            // no boolean (a boolean parameter cannot be passed, V-CALL-1).
            List<Sig> ok = new ArrayList<>();
            for (int k = 0; k < sigs.size(); k++) {
                Sig s = sigs.get(k);
                boolean callable = switch (self.tier()) {
                    case 0 -> s.tier() == 0 && k < index;
                    case 1 -> s.tier() <= 1;
                    default -> k < index;
                };
                boolean noBool = s.params().stream().noneMatch(p -> p.type() == Ir.Type.Z);
                if (callable && noBool) {
                    ok.add(s);
                }
            }
            if (ok.isEmpty() || da == null) {
                assign(out);
                return;
            }
            Sig callee = rng.pick(ok);
            List<Ir.Expr> args = new ArrayList<>();
            for (int i = 0; i < callee.params().size(); i++) {
                Ir.Param p = callee.params().get(i);
                if (callee.rec() && i == 0) {
                    // the depth: one less than ours, from inside a recursive method; small, from outside
                    args.add(self.rec() ? new Ir.Binop(Ir.BinOp.isub, new Ir.Load(new Ir.LocalPlace("d")), new Ir.Const(Ir.Type.I, "1"))
                            : new Ir.Binop(Ir.BinOp.iand, expr(Ir.Type.I, 1), new Ir.Const(Ir.Type.I, "3")));
                } else {
                    args.add(expr(p.type(), 1 + rng.below(2)));
                }
            }
            Ir.Call call = new Ir.Call(callee.id(), args);
            Optional<Integer> line = line();
            checks(out, line);
            if (rng.chance(25)) {
                out.add(new Ir.CallStmt(call, line));
            } else {
                Ir.Type t = callee.ret() == Ir.Type.J ? Ir.Type.J : Ir.Type.I;
                String target;
                List<String> names = new ArrayList<>(vars.keySet());
                names.removeIf(v -> vars.get(v) != t || v.equals("d") && self.rec() || v.startsWith("cnt"));
                if (!names.isEmpty() && rng.chance(40)) {
                    target = rng.pick(names);
                } else {
                    target = freshVar();
                }
                out.add(new Ir.AssignCall(target, call, line));
                vars.put(target, t);
                da.add(target);
            }
        }

        // ---- the method ----

        Ir.Lifted method() {
            List<Ir.Code> body = new ArrayList<>();
            for (Ir.Param p : self.params()) {
                used.add(p.name());
                if (p.type() != Ir.Type.Z) {
                    vars.put(p.name(), p.type());
                    da.add(p.name());
                }
            }
            for (Ir.Param p : self.params()) {
                if (p.type() == Ir.Type.Z) {
                    String c = freshVar();
                    vars.put(c, Ir.Type.I);
                    body.add(new Ir.Assign(c, new Ir.Conv(Ir.ConvOp.ofBool, new Ir.Load(new Ir.LocalPlace(p.name()))), Optional.empty()));
                    da.add(c);
                }
            }
            if (self.rec()) {
                // d := d % 7; if d <= 0 { return <something> }
                body.add(new Ir.CheckDivisor(new Ir.Const(Ir.Type.I, "7"), Optional.empty()));
                body.add(new Ir.Assign("d", new Ir.Binop(Ir.BinOp.irem, new Ir.Load(new Ir.LocalPlace("d")), new Ir.Const(Ir.Type.I, "7")), Optional.empty()));
                Ir.Expr base = self.ret() == Ir.Type.Z ? new Ir.Conv(Ir.ConvOp.toBool, constant(Ir.Type.I)) : constant(self.ret());
                body.add(new Ir.If(new Ir.Cmp(Ir.CmpOp.icmple, new Ir.Load(new Ir.LocalPlace("d")), new Ir.Const(Ir.Type.I, "0")),
                        List.of(new Ir.Return(base, Optional.empty())), List.of(), Optional.empty()));
            }
            body.addAll(array(0, 3 + rng.below(6)));
            if (da != null && completes(body)) {
                returnStatement(body);
            } else if (da != null && !completes(body)) {
                da = null;
            }
            // the ids of the labels in the order of the text (V-LBL-1), then the locals in the order of first assignment (V-LOC-1)
            Map<Integer, Integer> ids = new HashMap<>();
            for (Ir.Code c : body) {
                numberLabels(c, ids);
            }
            List<Ir.Outline> numbered = new ArrayList<>();
            for (Ir.Outline o : outlines) {
                for (Ir.Code c : o.body()) {
                    numberLabels(c, ids);
                }
            }
            List<Ir.Code> newBody = relabel(body, ids);
            for (Ir.Outline o : outlines) {
                numbered.add(new Ir.Outline(o.id(), relabel(o.body(), ids)));
            }
            Map<String, Ir.Type> locals = new LinkedHashMap<>();
            Set<String> params = new HashSet<>();
            for (Ir.Param p : self.params()) {
                params.add(p.name());
            }
            for (Ir.Code c : newBody) {
                collectLocals(c, params, locals, numbered);
            }
            // A local that is only assigned inside an outline is found there, in the order of the outlines.
            for (Ir.Outline o : numbered) {
                for (Ir.Code c : o.body()) {
                    collectLocals(c, params, locals, numbered);
                }
            }
            List<Ir.Local> ls = new ArrayList<>();
            for (Map.Entry<String, Ir.Type> e : locals.entrySet()) {
                ls.add(new Ir.Local(e.getKey(), e.getValue()));
            }
            return new Ir.Lifted(self.id(), Ir.Compiler.javac, self.params(), new Ir.Ret(self.ret(), false, false), ls, newBody, numbered);
        }

        void numberLabels(Ir.Code c, Map<Integer, Integer> ids) {
            switch (c) {
                case Ir.Loop l -> {
                    ids.put(l.id(), ids.size());
                    for (Ir.Code s : l.body()) {
                        numberLabels(s, ids);
                    }
                }
                case Ir.Block b -> {
                    ids.put(b.id(), ids.size());
                    for (Ir.Code s : b.body()) {
                        numberLabels(s, ids);
                    }
                }
                case Ir.If i -> {
                    for (Ir.Code s : i.then()) {
                        numberLabels(s, ids);
                    }
                    for (Ir.Code s : i.els()) {
                        numberLabels(s, ids);
                    }
                }
                case Ir.Switch sw -> {
                    for (Ir.Case k : sw.cases()) {
                        for (Ir.Code s : k.body()) {
                            numberLabels(s, ids);
                        }
                    }
                    for (Ir.Code s : sw.dflt()) {
                        numberLabels(s, ids);
                    }
                }
                default -> { }
            }
        }

        List<Ir.Code> relabel(List<Ir.Code> arr, Map<Integer, Integer> ids) {
            List<Ir.Code> out = new ArrayList<>();
            for (Ir.Code c : arr) {
                out.add(switch (c) {
                    case Ir.Loop l -> new Ir.Loop(ids.get(l.id()), relabel(l.body(), ids));
                    case Ir.Block b -> new Ir.Block(ids.get(b.id()), relabel(b.body(), ids));
                    case Ir.Break b -> new Ir.Break(ids.get(b.target()));
                    case Ir.Continue k -> new Ir.Continue(ids.get(k.target()));
                    case Ir.If i -> new Ir.If(i.cond(), relabel(i.then(), ids), relabel(i.els(), ids), i.line());
                    case Ir.Switch sw -> {
                        List<Ir.Case> cs = new ArrayList<>();
                        for (Ir.Case k : sw.cases()) {
                            cs.add(new Ir.Case(k.keys(), relabel(k.body(), ids)));
                        }
                        yield new Ir.Switch(sw.selector(), cs, relabel(sw.dflt(), ids), sw.line());
                    }
                    default -> c;
                });
            }
            return out;
        }

        /** The locals in order of first assignment in the text: a statement, then the arrays it holds, an outline at its statement. */
        void collectLocals(Ir.Code c, Set<String> params, Map<String, Ir.Type> locals, List<Ir.Outline> outlines) {
            switch (c) {
                case Ir.Assign a -> note(a.local(), params, locals);
                case Ir.AssignCall a -> note(a.local(), params, locals);
                case Ir.If i -> {
                    for (Ir.Code s : i.then()) {
                        collectLocals(s, params, locals, outlines);
                    }
                    for (Ir.Code s : i.els()) {
                        collectLocals(s, params, locals, outlines);
                    }
                }
                case Ir.Switch sw -> {
                    for (Ir.Case k : sw.cases()) {
                        for (Ir.Code s : k.body()) {
                            collectLocals(s, params, locals, outlines);
                        }
                    }
                    for (Ir.Code s : sw.dflt()) {
                        collectLocals(s, params, locals, outlines);
                    }
                }
                case Ir.Loop l -> {
                    for (Ir.Code s : l.body()) {
                        collectLocals(s, params, locals, outlines);
                    }
                }
                case Ir.Block b -> {
                    for (Ir.Code s : b.body()) {
                        collectLocals(s, params, locals, outlines);
                    }
                }
                default -> { }
            }
        }

        void note(String name, Set<String> params, Map<String, Ir.Type> locals) {
            if (!params.contains(name) && !locals.containsKey(name)) {
                locals.put(name, vars.get(name));
            }
        }
    }
}
