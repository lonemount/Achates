package achates.emit;

import achates.ir.Ir;
import achates.value.Outcome;
import achates.value.Value;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * An interpreter of the IR as {@code docs/ir-spec.md} section 4 defines it, written from that text and not from the
 * emitter: the state maps each parameter and local to a value; a statement completes normally, with a {@code break} or a
 * {@code continue} of a label, with a {@code return}, or by throwing; a loop runs its body again after a normal completion
 * or a {@code continue} of its own id; an {@code outlined} statement runs the body of its outline in the same state; a call
 * runs the callee in a state of its own, and the call throws what the callee throws. A zero divisor at a
 * {@code check.divisor} ends the run with {@code java.lang.ArithmeticException}. Arithmetic is Java's own, which is the
 * JVM's (JVMS §6.5). Values are {@code Integer}, {@code Long} and {@code Boolean}.
 *
 * <p>A run that does not end within {@link #FUEL} statements is {@link Outcome.Div}: the interpreter cannot tell a loop
 * that never ends from one that is long, and the tests build programs whose every run ends well inside the bound, so a
 * {@code Div} from a generated program is a bug of the generator, and from a hand-written one it is what the program is.
 */
final class IrInterp {
    static final long FUEL = 5_000_000L;
    /** The deepest chain of calls the interpreter follows; deeper is {@code Div}, as is running out of stack on the JVM (A8). */
    static final int DEPTH = 3000;

    private final Map<String, Ir.Lifted> methods = new HashMap<>();
    private long fuel = FUEL;

    private IrInterp(Ir.Document doc) {
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l) {
                methods.put(l.id(), l);
            }
        }
    }

    /** Runs a method that calls no other. */
    static Outcome run(Ir.Lifted m, List<Value> args) {
        return run(new Ir.Document(List.of(m)), m.id(), args);
    }

    /** Runs the method {@code id} of {@code doc}, which may call the others. */
    static Outcome run(Ir.Document doc, String id, List<Value> args) {
        IrInterp in = new IrInterp(doc);
        Ir.Lifted m = in.methods.get(id);
        Object[] a = new Object[args.size()];
        for (int i = 0; i < a.length; i++) {
            a[i] = switch (args.get(i)) {
                case Value.Bool b -> (Object) b.value();
                case Value.Int n -> (Object) n.value();
                case Value.Long n -> (Object) n.value();
            };
        }
        try {
            Done d = in.call(m, a, 0);
            if (d.thrown != null) {
                return new Outcome.Threw(d.thrown);
            }
            Object v = d.value;
            Value out = v instanceof Boolean b ? new Value.Bool(b) : v instanceof Integer i ? new Value.Int(i) : new Value.Long((Long) v);
            return new Outcome.Ok(out, List.of());
        } catch (OutOfFuel e) {
            return new Outcome.Div();
        }
    }

    private static final class OutOfFuel extends RuntimeException {
        private static final long serialVersionUID = 1L;

        OutOfFuel() {
            super(null, null, false, false);
        }
    }

    /** How a method ended: with a value, or by throwing. */
    private record Done(Object value, String thrown) {}

    private enum Kind { NORMAL, BREAK, CONTINUE, RETURN, THROWS }

    /** A completion (section 4). */
    private record Completion(Kind kind, int label, Object value, String thrown) {
        static final Completion NORMAL = new Completion(Kind.NORMAL, 0, null, null);
    }

    private Done call(Ir.Lifted m, Object[] args, int depth) {
        if (depth > DEPTH) {
            throw new OutOfFuel();
        }
        Map<String, Object> state = new HashMap<>();
        for (int i = 0; i < m.params().size(); i++) {
            state.put(m.params().get(i).name(), args[i]);
        }
        Map<Integer, Ir.Outline> outlines = new HashMap<>();
        for (Ir.Outline o : m.outlines()) {
            outlines.put(o.id(), o);
        }
        Completion c = run(m.code(), state, outlines, depth);
        return switch (c.kind) {
            case RETURN -> new Done(c.value, null);
            case THROWS -> new Done(null, c.thrown);
            default -> throw new AssertionError(m.id() + " completed with " + c.kind + ": the IR breaks V-BODY-1 or V-LBL-2");
        };
    }

    private Completion run(List<Ir.Code> arr, Map<String, Object> st, Map<Integer, Ir.Outline> outlines, int depth) {
        for (Ir.Code s : arr) {
            Completion c = run(s, st, outlines, depth);
            if (c.kind != Kind.NORMAL) {
                return c;
            }
        }
        return Completion.NORMAL;
    }

    private Completion run(Ir.Code s, Map<String, Object> st, Map<Integer, Ir.Outline> outlines, int depth) {
        if (--fuel < 0) {
            throw new OutOfFuel();
        }
        switch (s) {
            case Ir.Assign a -> st.put(a.local(), eval(a.value(), st));
            case Ir.CheckDivisor c -> {
                Object d = eval(c.divisor(), st);
                boolean zero = d instanceof Integer i ? i == 0 : (Long) d == 0L;
                if (zero) {
                    return new Completion(Kind.THROWS, 0, null, "java.lang.ArithmeticException");
                }
            }
            case Ir.Return r -> {
                return new Completion(Kind.RETURN, 0, eval(r.value(), st), null);
            }
            case Ir.CallStmt c -> {
                Done d = invoke(c.call(), st, depth);
                if (d.thrown != null) {
                    return new Completion(Kind.THROWS, 0, null, d.thrown);
                }
            }
            case Ir.AssignCall c -> {
                Done d = invoke(c.call(), st, depth);
                if (d.thrown != null) {
                    return new Completion(Kind.THROWS, 0, null, d.thrown);
                }
                // The IR reads a boolean result as the int 0 or 1 (section 3.3).
                st.put(c.local(), d.value instanceof Boolean b ? (Object) (b ? 1 : 0) : d.value);
            }
            case Ir.If i -> {
                return run(holds(i.cond(), st) ? i.then() : i.els(), st, outlines, depth);
            }
            case Ir.Switch sw -> {
                int v = (Integer) eval(sw.selector(), st);
                for (Ir.Case k : sw.cases()) {
                    if (k.keys().contains(v)) {
                        return run(k.body(), st, outlines, depth);
                    }
                }
                return run(sw.dflt(), st, outlines, depth);
            }
            case Ir.Loop l -> {
                while (true) {
                    Completion c = run(l.body(), st, outlines, depth);
                    if (c.kind == Kind.BREAK && c.label == l.id()) {
                        return Completion.NORMAL;
                    }
                    if (c.kind != Kind.NORMAL && !(c.kind == Kind.CONTINUE && c.label == l.id())) {
                        return c;
                    }
                    if (--fuel < 0) {
                        throw new OutOfFuel();
                    }
                }
            }
            case Ir.Block b -> {
                Completion c = run(b.body(), st, outlines, depth);
                return c.kind == Kind.BREAK && c.label == b.id() ? Completion.NORMAL : c;
            }
            case Ir.Break b -> {
                return new Completion(Kind.BREAK, b.target(), null, null);
            }
            case Ir.Continue c -> {
                return new Completion(Kind.CONTINUE, c.target(), null, null);
            }
            case Ir.Outlined o -> {
                return run(outlines.get(o.outline()).body(), st, outlines, depth);
            }
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (s));
        }
        return Completion.NORMAL;
    }

    private Done invoke(Ir.Call c, Map<String, Object> st, int depth) {
        Ir.Lifted callee = methods.get(c.target());
        Object[] args = new Object[c.args().size()];
        for (int i = 0; i < args.length; i++) {
            args[i] = eval(c.args().get(i), st);
        }
        return call(callee, args, depth + 1);
    }

    private boolean holds(Ir.Cond c, Map<String, Object> st) {
        Ir.Cmp cmp = (Ir.Cmp) c;
        int l = (Integer) eval(cmp.left(), st);
        int r = (Integer) eval(cmp.right(), st);
        return switch (cmp.op()) {
            case icmpeq -> l == r;
            case icmpne -> l != r;
            case icmplt -> l < r;
            case icmpge -> l >= r;
            case icmpgt -> l > r;
            case icmple -> l <= r;
        };
    }

    private static Object eval(Ir.Expr e, Map<String, Object> st) {
        return switch (e) {
            case Ir.Const c -> c.type() == Ir.Type.I ? (Object) Integer.parseInt(c.value()) : (Object) Long.parseLong(c.value());
            case Ir.Load l -> {
                Object v = st.get(((Ir.LocalPlace) l.place()).name());
                if (v == null) {
                    throw new AssertionError("read of an unassigned local " + l);
                }
                yield v;
            }
            case Ir.Unop u -> {
                Object a = eval(u.arg(), st);
                yield switch (u.op()) {
                    case ineg -> (Object) (-(Integer) a);
                    case lneg -> (Object) (-(Long) a);
                };
            }
            case Ir.Conv c -> {
                Object a = eval(c.arg(), st);
                yield switch (c.op()) {
                    case i2l -> (Object) (long) (Integer) a;
                    case l2i -> (Object) (int) (long) (Long) a;
                    case ofBool -> (Object) ((Boolean) a ? 1 : 0);
                    case toBool -> (Object) (((Integer) a & 1) == 1);
                    default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (c.op()));
                };
            }
            case Ir.Binop b -> {
                Object l = eval(b.left(), st);
                Object r = eval(b.right(), st);
                yield binop(b.op(), l, r);
            }
            default -> throw new IllegalStateException("a construct of M3 reaches a test written for M1 and M2: " + (e));
        };
    }

    private static Object binop(Ir.BinOp op, Object l, Object r) {
        return switch (op) {
            case iadd -> (Object) ((Integer) l + (Integer) r);
            case isub -> (Object) ((Integer) l - (Integer) r);
            case imul -> (Object) ((Integer) l * (Integer) r);
            case idiv -> (Object) ((Integer) l / guard((Integer) r));
            case irem -> (Object) ((Integer) l % guard((Integer) r));
            case iand -> (Object) ((Integer) l & (Integer) r);
            case ior -> (Object) ((Integer) l | (Integer) r);
            case ixor -> (Object) ((Integer) l ^ (Integer) r);
            case ishl -> (Object) ((Integer) l << (Integer) r);
            case ishr -> (Object) ((Integer) l >> (Integer) r);
            case iushr -> (Object) ((Integer) l >>> (Integer) r);
            case ladd -> (Object) ((Long) l + (Long) r);
            case lsub -> (Object) ((Long) l - (Long) r);
            case lmul -> (Object) ((Long) l * (Long) r);
            case ldiv -> (Object) ((Long) l / guard((Long) r));
            case lrem -> (Object) ((Long) l % guard((Long) r));
            case land -> (Object) ((Long) l & (Long) r);
            case lor -> (Object) ((Long) l | (Long) r);
            case lxor -> (Object) ((Long) l ^ (Long) r);
            case lshl -> (Object) ((Long) l << (Integer) r);
            case lshr -> (Object) ((Long) l >> (Integer) r);
            case lushr -> (Object) ((Long) l >>> (Integer) r);
            case lcmp -> (Object) (Long.compare((Long) l, (Long) r));
        };
    }

    /** A division node is partial (section 3.2.1): V-DIV-1 keeps a zero divisor from reaching it. */
    private static int guard(int d) {
        if (d == 0) {
            throw new AssertionError("a division reached a zero divisor: the IR breaks V-DIV-1");
        }
        return d;
    }

    private static long guard(long d) {
        if (d == 0) {
            throw new AssertionError("a division reached a zero divisor: the IR breaks V-DIV-1");
        }
        return d;
    }
}
