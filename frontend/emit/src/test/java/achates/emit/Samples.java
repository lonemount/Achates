package achates.emit;

import achates.ir.Ir;
import achates.value.Value;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;

/** Hand-written methods for the tests (names the emitter has to handle), and the input rows for a signature. */
final class Samples {
    private Samples() {}

    static Ir.Expr load(String n) {
        return new Ir.Load(new Ir.LocalPlace(n));
    }

    static Ir.Expr ci(int v) {
        return new Ir.Const(Ir.Type.I, Integer.toString(v));
    }

    static Ir.Expr cj(long v) {
        return new Ir.Const(Ir.Type.J, Long.toString(v));
    }

    static Ir.Expr bin(Ir.BinOp op, Ir.Expr l, Ir.Expr r) {
        return new Ir.Binop(op, l, r);
    }

    static Ir.Param param(String n, Ir.Type t) {
        return new Ir.Param(n, t, false, false);
    }

    static Ir.Stmt ret(Ir.Expr v) {
        return new Ir.Return(v, Optional.empty());
    }

    static Ir.Stmt set(String n, Ir.Expr v) {
        return new Ir.Assign(n, v, Optional.empty());
    }

    static Ir.Stmt check(Ir.Expr d) {
        return new Ir.CheckDivisor(d, Optional.empty());
    }

    static Ir.Lifted lifted(String id, List<Ir.Param> ps, Ir.Type ret, List<Ir.Local> locals, Ir.Stmt... body) {
        return new Ir.Lifted(id, Ir.Compiler.javac, ps, new Ir.Ret(ret, false, false), locals, List.of(body));
    }

    /** Names that the emitter has to write with care, and overloads. All valid; none reads an unassigned local. */
    static List<Ir.Lifted> nameStress() {
        List<Ir.Lifted> m = new ArrayList<>();
        m.add(lifted("Java#fun(II)I", List.of(param("end", Ir.Type.I), param("fun", Ir.Type.I)), Ir.Type.I, List.of(),
                ret(bin(Ir.BinOp.iadd, load("end"), load("fun")))));
        m.add(lifted("r.Outer$In#f$1(J)J", List.of(param("JInt", Ir.Type.J)), Ir.Type.J, List.of(),
                ret(new Ir.Unop(Ir.UnOp.lneg, load("JInt")))));
        m.add(lifted("sorry.Unsafe#axiom(I)I", List.of(param("unsafe", Ir.Type.I)), Ir.Type.I,
                List.of(new Ir.Local("implemented_by", Ir.Type.I)),
                set("implemented_by", bin(Ir.BinOp.imul, load("unsafe"), ci(3))),
                ret(bin(Ir.BinOp.iadd, load("implemented_by"), load("unsafe")))));
        m.add(lifted("r.O#f(I)I", List.of(param("a", Ir.Type.I)), Ir.Type.I, List.of(), ret(new Ir.Unop(Ir.UnOp.ineg, load("a")))));
        m.add(lifted("r.O#f(J)J", List.of(param("a", Ir.Type.J)), Ir.Type.J, List.of(), ret(new Ir.Unop(Ir.UnOp.lneg, load("a")))));
        m.add(lifted("r.O#f(IJ)J", List.of(param("a", Ir.Type.I), param("b", Ir.Type.J)), Ir.Type.J, List.of(),
                ret(bin(Ir.BinOp.ladd, new Ir.Conv(Ir.ConvOp.i2l, load("a")), load("b")))));
        // The names of the temporaries of two divisions are taken by the parameters.
        m.add(lifted("r.T#t(IIII)I", List.of(param("q1", Ir.Type.I), param("q2", Ir.Type.I), param("r1", Ir.Type.I), param("x", Ir.Type.I)),
                Ir.Type.I, List.of(), check(load("q2")), check(load("r1")),
                ret(bin(Ir.BinOp.iadd, bin(Ir.BinOp.idiv, load("q1"), load("q2")), bin(Ir.BinOp.irem, load("x"), load("r1"))))));
        m.add(lifted("r.U#u(I)I", List.of(param("_", Ir.Type.I)), Ir.Type.I, List.of(new Ir.Local("__", Ir.Type.I)),
                set("__", bin(Ir.BinOp.iadd, load("_"), ci(1))), ret(load("__"))));
        m.add(lifted("r.K#k()I", List.of(), Ir.Type.I, List.of(), ret(ci(Integer.MIN_VALUE))));
        m.add(lifted("r.B#b(ZIZ)Z", List.of(param("Bool", Ir.Type.Z), param("Unit", Ir.Type.I), param("this", Ir.Type.Z)), Ir.Type.Z,
                List.of(new Ir.Local("Bool_1", Ir.Type.I), new Ir.Local("this_1", Ir.Type.I)),
                set("Bool_1", new Ir.Conv(Ir.ConvOp.ofBool, load("Bool"))), set("this_1", new Ir.Conv(Ir.ConvOp.ofBool, load("this"))),
                ret(new Ir.Conv(Ir.ConvOp.toBool, bin(Ir.BinOp.ixor, bin(Ir.BinOp.iand, load("Bool_1"), load("this_1")), load("Unit"))))));
        m.add(lifted("def.in.at#let(I)I", List.of(param("a", Ir.Type.I)), Ir.Type.I, List.of(), ret(load("a"))));
        m.add(lifted("r.W#end(J)J", List.of(param("a", Ir.Type.J)), Ir.Type.J, List.of(), ret(load("a"))));
        // Divisions inside the divisors: the inner one is checked, and computed, first.
        Ir.Expr bc = bin(Ir.BinOp.idiv, load("b"), load("c"));
        m.add(lifted("r.D#nest(III)I", List.of(param("a", Ir.Type.I), param("b", Ir.Type.I), param("c", Ir.Type.I)), Ir.Type.I, List.of(),
                check(load("c")), check(bc), ret(bin(Ir.BinOp.idiv, load("a"), bc))));
        Ir.Expr ab = bin(Ir.BinOp.lrem, load("a"), load("b"));
        Ir.Expr cd = bin(Ir.BinOp.ldiv, load("c"), load("d"));
        m.add(lifted("r.D#tree(JJJJ)J", List.of(param("a", Ir.Type.J), param("b", Ir.Type.J), param("c", Ir.Type.J), param("d", Ir.Type.J)),
                Ir.Type.J, List.of(), check(load("b")), check(load("d")), check(cd), ret(bin(Ir.BinOp.ldiv, ab, cd))));
        // A division whose result is dropped still throws; the same divisor is checked twice.
        m.add(lifted("r.D#drop(II)I", List.of(param("a", Ir.Type.I), param("b", Ir.Type.I)), Ir.Type.I, List.of(new Ir.Local("t", Ir.Type.I)),
                check(load("b")), set("t", bin(Ir.BinOp.idiv, load("a"), load("b"))), check(load("b")), ret(ci(7))));
        // The divisor is checked at its own width: 2^32 is not zero as a long, and its low 32 bits are.
        m.add(lifted("r.D#wide(JJ)J", List.of(param("a", Ir.Type.J), param("b", Ir.Type.J)), Ir.Type.J, List.of(),
                check(load("b")), ret(bin(Ir.BinOp.ldiv, load("a"), load("b")))));
        // A check that guards no division (the lifter keeps the check of a division whose value is dropped): it throws by itself.
        m.add(lifted("r.D#bare(I)I", List.of(param("a", Ir.Type.I)), Ir.Type.I, List.of(), check(load("a")), ret(ci(7))));
        m.add(lifted("r.D#zero()I", List.of(), Ir.Type.I, List.of(), check(ci(0)), ret(ci(1))));
        m.add(lifted("r.D#five()I", List.of(), Ir.Type.I, List.of(), check(ci(5)), ret(ci(1))));
        m.add(lifted("r.D#lbare(J)J", List.of(param("a", Ir.Type.J)), Ir.Type.J, List.of(), check(load("a")), ret(cj(7))));
        return m;
    }

    /**
     * Methods that Lean would mix up if a name were read in the namespace of another function, or a name meant something to
     * Lean's machinery. All valid, all distinct in behavior, so a call that reaches the wrong function gives another answer.
     */
    static List<Ir.Lifted> captureStress() {
        List<Ir.Lifted> m = new ArrayList<>();
        List<Ir.Param> ab = List.of(param("a", Ir.Type.I), param("b", Ir.Type.I));
        List<Ir.Param> abj = List.of(param("a", Ir.Type.J), param("b", Ir.Type.J));
        List<Ir.Param> xy = List.of(param("x", Ir.Type.I), param("y", Ir.Type.I));
        List<Ir.Param> xyj = List.of(param("x", Ir.Type.J), param("y", Ir.Type.J));
        // Inside `def q.A.add.«#call»`, `q.A.add` is `q.q.A.add` when that exists (a name is read in the open namespaces first).
        m.add(lifted("q.A#add(II)I", ab, Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("a"), load("b")))));
        m.add(lifted("q.q.A#add(II)I", ab, Ir.Type.I, List.of(), ret(bin(Ir.BinOp.isub, load("a"), load("b")))));
        // Inside `def a.Java.z`, `Java.idiv` is `a.Java.idiv` when that exists, and its type is what a division step wants.
        m.add(lifted("a.Java#idiv(II)I", ab, Ir.Type.I, List.of(), ret(bin(Ir.BinOp.isub, load("a"), load("b")))));
        m.add(lifted("a.Java#irem(II)I", ab, Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("a"), load("b")))));
        m.add(lifted("a.Java#ldiv(JJ)J", abj, Ir.Type.J, List.of(), ret(bin(Ir.BinOp.lsub, load("a"), load("b")))));
        m.add(lifted("a.Java#lrem(JJ)J", abj, Ir.Type.J, List.of(), ret(bin(Ir.BinOp.ladd, load("a"), load("b")))));
        m.add(lifted("a.Java#iadd(II)I", ab, Ir.Type.I, List.of(), ret(bin(Ir.BinOp.imul, load("a"), load("b")))));
        m.add(lifted("a.Java#z(II)I", xy, Ir.Type.I, List.of(), check(load("y")), ret(bin(Ir.BinOp.idiv, load("x"), load("y")))));
        m.add(lifted("a.Java#zr(II)I", xy, Ir.Type.I, List.of(), check(load("y")), ret(bin(Ir.BinOp.irem, load("x"), load("y")))));
        m.add(lifted("a.Java#zz(JJ)J", xyj, Ir.Type.J, List.of(), check(load("y")), ret(bin(Ir.BinOp.ldiv, load("x"), load("y")))));
        m.add(lifted("a.Java#zzr(JJ)J", xyj, Ir.Type.J, List.of(), check(load("y")), ret(bin(Ir.BinOp.lrem, load("x"), load("y")))));
        m.add(lifted("Java.Java#idiv(II)I", ab, Ir.Type.I, List.of(), ret(bin(Ir.BinOp.isub, load("a"), load("b")))));
        m.add(lifted("Java.Java#z(II)I", xy, Ir.Type.I, List.of(), check(load("y")), ret(bin(Ir.BinOp.idiv, load("x"), load("y")))));
        // `Bridge.respond` inside `def r.Bridge.respond.«#call»` is `r.Bridge.respond`.
        m.add(lifted("r.Bridge#respond(II)I", ab, Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("a"), ci(1000)))));
        // `_root_` and `_hyg` as parameters (a local `_root_` would be read before `_root_.Java.idiv`), as classes and as a package.
        m.add(lifted("h.H#p(II)I", List.of(param("_hyg", Ir.Type.I), param("_root_", Ir.Type.I)), Ir.Type.I, List.of(),
                check(load("_root_")), ret(bin(Ir.BinOp.idiv, load("_hyg"), load("_root_")))));
        m.add(lifted("h.H#q(II)I", List.of(param("_hyg_", Ir.Type.I), param("_hyg", Ir.Type.I)), Ir.Type.I, List.of(),
                ret(bin(Ir.BinOp.isub, load("_hyg_"), load("_hyg")))));
        m.add(lifted("_hyg.B#f(I)I", List.of(param("x", Ir.Type.I)), Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("x"), ci(1)))));
        m.add(lifted("_root_.C#g(I)I", List.of(param("x", Ir.Type.I)), Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("x"), ci(2)))));
        m.add(lifted("C#g(I)I", List.of(param("x", Ir.Type.I)), Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("x"), ci(3)))));
        // Names that only look like the two functions the emitter writes itself (`registry` and `main` in Main.lean): built next to them.
        m.add(lifted("p.main#f(I)I", List.of(param("x", Ir.Type.I)), Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("x"), ci(4)))));
        m.add(lifted("p.registry#registry(I)I", List.of(param("x", Ir.Type.I)), Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("x"), ci(5)))));
        m.add(lifted("Main#f(I)I", List.of(param("x", Ir.Type.I)), Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("x"), ci(6)))));
        m.add(lifted("Registry#main(I)I", List.of(param("x", Ir.Type.I)), Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("x"), ci(7)))));
        m.add(lifted("mainx.registry2#eq_1(I)I", List.of(param("x", Ir.Type.I)), Ir.Type.I, List.of(), ret(bin(Ir.BinOp.iadd, load("x"), ci(8)))));
        return m;
    }

    /** A document of {@code methods}, in the order the validator asks for (ascending id). */
    static Ir.Document document(List<? extends Ir.Method> methods) {
        return new Ir.Document(methods.stream().map(m -> (Ir.Method) m).sorted((x, y) -> UTF8.compare(x.id(), y.id())).toList());
    }

    /** A method whose class and name hold letters beyond ASCII: built, listed, not run (argv is not UTF-8 everywhere). */
    static Ir.Lifted unicode() {
        return lifted("école.Größe#für(I)I", List.of(param("a", Ir.Type.I)), Ir.Type.I, List.of(), ret(load("a")));
    }

    static final Comparator<String> UTF8 = (a, b) -> Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));

    // ---- input rows ----

    static final int[] INT_EDGES = {0, 1, -1, 2, -2, 3, 31, 32, 33, 63, 64, 100, 65535, 0x55555555, 0xAAAAAAAA, Integer.MIN_VALUE,
            Integer.MAX_VALUE, Integer.MIN_VALUE + 1, Integer.MAX_VALUE - 1};
    static final long[] LONG_EDGES = {0, 1, -1, 2, -2, 3, 31, 32, 33, 63, 64, 65, 100, 4294967296L, 4294967295L, -4294967296L,
            0x5555555555555555L, 0xAAAAAAAAAAAAAAAAL, Long.MIN_VALUE, Long.MAX_VALUE, Long.MIN_VALUE + 1, Long.MAX_VALUE - 1};

    private static Value edge(Ir.Type t, int i) {
        return switch (t.descriptor()) {
            case "Z" -> new Value.Bool(i % 2 == 1);
            case "I" -> new Value.Int(INT_EDGES[i % INT_EDGES.length]);
            case "J" -> new Value.Long(LONG_EDGES[i % LONG_EDGES.length]);
            default -> throw new IllegalStateException("a type of M3 (" + t.descriptor() + ") reaches a test written for M1 and M2");
        };
    }

    private static int edgeCount(Ir.Type t) {
        return switch (t.descriptor()) {
            case "Z" -> 2;
            case "I" -> INT_EDGES.length;
            case "J" -> LONG_EDGES.length;
            default -> throw new IllegalStateException("a type of M3 (" + t.descriptor() + ") reaches a test written for M1 and M2");
        };
    }

    /** All combinations of edge values when there are at most {@code cap} of them, else {@code cap} seeded ones. */
    static List<List<Value>> rows(List<Ir.Type> types, int cap, long seed) {
        long total = 1;
        for (Ir.Type t : types) {
            total = Math.min(total * edgeCount(t), 1L << 40);
        }
        List<List<Value>> rows = new ArrayList<>();
        if (total <= cap) {
            for (long k = 0; k < total; k++) {
                long rest = k;
                List<Value> row = new ArrayList<>();
                for (Ir.Type t : types) {
                    row.add(edge(t, (int) (rest % edgeCount(t))));
                    rest /= edgeCount(t);
                }
                rows.add(row);
            }
            return rows;
        }
        Rng rng = new Rng(seed);
        for (int k = 0; k < cap; k++) {
            List<Value> row = new ArrayList<>();
            for (Ir.Type t : types) {
                row.add(k % 7 == 0 ? randomValue(t, rng) : edge(t, rng.below(edgeCount(t))));
            }
            rows.add(row);
        }
        return rows;
    }

    static final int[] SMALL_INTS = {0, 1, -1, 2, 3, 4, 5, 7, 12, 31, 100, -5, 63, 64, 9};
    static final long[] SMALL_LONGS = {0, 1, -1, 2, 3, 7, 27, 97, 100, 4294967296L, -4294967296L, 12345678901L, -9};

    /**
     * Rows for a method that loops or recurses: small values, so that the JVM and the model both finish at once (a loop
     * to {@code n} with {@code n} at {@code Integer.MAX_VALUE} is two billion iterations, four hundred seconds in the model).
     * All combinations when there are at most {@code cap} of them, else {@code cap} seeded ones.
     */
    static List<List<Value>> smallRows(List<Ir.Type> types, int cap, long seed) {
        return smallRows(types, cap, seed, false);
    }

    /** With {@code nonNegative}, only values of 0 and above: a recursion that counts down ends on them. */
    static List<List<Value>> smallRows(List<Ir.Type> types, int cap, long seed, boolean nonNegative) {
        int[] ints = java.util.Arrays.stream(SMALL_INTS).filter(v -> !nonNegative || v >= 0).toArray();
        long[] longs = java.util.Arrays.stream(SMALL_LONGS).filter(v -> !nonNegative || v >= 0).toArray();
        long total = 1;
        for (Ir.Type t : types) {
            total = Math.min(total * switch (t.descriptor()) {
                case "Z" -> 2;
                case "I" -> ints.length;
                case "J" -> longs.length;
                default -> throw new IllegalStateException("a type of M3 (" + t.descriptor() + ") reaches a test written for M1 and M2");
            }, 1L << 40);
        }
        List<List<Value>> rows = new ArrayList<>();
        Rng rng = new Rng(seed);
        for (long k = 0; k < Math.min(total, cap); k++) {
            long rest = total <= cap ? k : -1;
            List<Value> row = new ArrayList<>();
            for (Ir.Type t : types) {
                int n = switch (t.descriptor()) {
                    case "Z" -> 2;
                    case "I" -> ints.length;
                    case "J" -> longs.length;
                    default -> throw new IllegalStateException("a type of M3 (" + t.descriptor() + ") reaches a test written for M1 and M2");
                };
                int i;
                if (rest >= 0) {
                    i = (int) (rest % n);
                    rest /= n;
                } else {
                    i = rng.below(n);
                }
                row.add(switch (t.descriptor()) {
                    case "Z" -> new Value.Bool(i == 1);
                    case "I" -> new Value.Int(ints[i]);
                    case "J" -> new Value.Long(longs[i]);
                    default -> throw new IllegalStateException("a type of M3 (" + t.descriptor() + ") reaches a test written for M1 and M2");
                });
            }
            rows.add(row);
        }
        return rows;
    }

    static Value randomValue(Ir.Type t, Rng rng) {
        return switch (t.descriptor()) {
            case "Z" -> new Value.Bool(rng.chance(50));
            case "I" -> new Value.Int((int) rng.nextLong());
            case "J" -> new Value.Long(rng.nextLong());
            default -> throw new IllegalStateException("a type of M3 (" + t.descriptor() + ") reaches a test written for M1 and M2");
        };
    }
}
