package achates.lift;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;

/** L19(d), on the block form: the largest T-local invariant of 3.2.3. */
final class CallRanges {
    private final World world;
    /** The method's meter (J7), whose A counts the nodes this reads: the greatest fixpoint below takes up to a pass per local. */
    private final Meter meter;
    private final Map<String, Ir.Type> types = new HashMap<>();
    private final Map<String, List<Ir.Code>> assignments = new HashMap<>();
    private final Map<Ir.Type, Set<String>> locals = new HashMap<>();

    CallRanges(World world, BlockForm.Lifted body, Meter meter) throws LiftFailure {
        this.world = world;
        this.meter = meter;
        body.params().forEach(p -> types.put(p.name(), p.type()));
        body.locals().forEach(l -> types.put(l.name(), l.type()));
        for (var block : body.blocks()) {
            for (Ir.Code code : block.statements()) {
                if (code instanceof Ir.Assign a) {
                    assignments.computeIfAbsent(a.local(), n -> new ArrayList<>()).add(a);
                } else if (code instanceof Ir.AssignCall a) {
                    assignments.computeIfAbsent(a.local(), n -> new ArrayList<>()).add(a);
                }
            }
        }
        for (Ir.Type t : List.of(Ir.Type.Z, Ir.Type.B, Ir.Type.S, Ir.Type.C)) {
            Set<String> x = new HashSet<>();
            body.locals().stream().filter(l -> l.type() == Ir.Type.I).forEach(l -> x.add(l.name()));
            boolean changed;
            do {
                Set<String> remove = new HashSet<>();
                for (String name : x) {
                    for (Ir.Code a : assignments.getOrDefault(name, List.of())) {
                        boolean valid = a instanceof Ir.Assign v ? inRange(v.value(), t, x)
                                : subset(returnDescriptor(((Ir.AssignCall) a).call()), t);
                        if (!valid) {
                            remove.add(name);
                            break;
                        }
                    }
                }
                changed = x.removeAll(remove);
            } while (changed);
            locals.put(t, Set.copyOf(x));
        }
    }

    private static String returnDescriptor(Ir.Call call) {
        return Type.getReturnType(call.target().substring(call.target().indexOf('('))).getDescriptor();
    }

    /** The translated node of this exact bytecode offset; null when it has no IR node. */
    boolean linked(Calls.Site site, Ir.Call call) throws LiftFailure {
        Type[] parameters = Type.getArgumentTypes(site.desc());
        boolean narrow = java.util.Arrays.stream(parameters).anyMatch(t -> "ZBSC".contains(t.getDescriptor()));
        if (!narrow) {
            return true;
        }
        if (call == null) {
            return false;
        }
        if (!call.target().equals(site.callee())) {
            throw new LiftFailure(site.callee(), "the translated calls disagree with the scanned calls at " + site.at());
        }
        int receiver = site.instance() ? 1 : 0;
        for (int i = 0; i < parameters.length; i++) {
            Ir.Type t = Ir.Type.of(parameters[i].getDescriptor()).orElse(null);
            if (locals.containsKey(t) && !inRange(call.args().get(receiver + i), t, locals.get(t))) {
                return false;
            }
        }
        return true;
    }

    private boolean inRange(Ir.Expr e, Ir.Type t, Set<String> x) throws LiftFailure {
        meter.work(1); // J7: the fixpoint's passes times its assignments is superlinear in N, so each node it reads counts in A
        if (e instanceof Ir.Const c && c.type() == Ir.Type.I) {
            long n = Long.parseLong(c.value());
            return t == Ir.Type.Z ? n >= 0 && n <= 1 : t == Ir.Type.B ? n >= -128 && n <= 127
                    : t == Ir.Type.S ? n >= -32768 && n <= 32767 : n >= 0 && n <= 65535;
        }
        if (e instanceof Ir.Conv c) {
            return switch (c.op()) {
                case ofBool -> true;
                case i2b, ofByte -> t == Ir.Type.B || t == Ir.Type.S;
                case i2s, ofShort -> t == Ir.Type.S;
                case i2c, ofChar -> t == Ir.Type.C;
                default -> false;
            };
        }
        if (e instanceof Ir.Binop b && (b.op() == Ir.BinOp.iand || b.op() == Ir.BinOp.ior || b.op() == Ir.BinOp.ixor)) {
            if (inRange(b.left(), t, x) && inRange(b.right(), t, x)) {
                return true;
            }
            if (b.op() == Ir.BinOp.iand) {
                return mask(b.left(), t, x) || mask(b.right(), t, x);
            }
        }
        if (e instanceof Ir.Load l) {
            if (l.place() instanceof Ir.LocalPlace p) {
                return x.contains(p.name());
            }
            if (l.place() instanceof Ir.ElemPlace p && p.array() instanceof Ir.LocalPlace a) {
                Ir.Type type = types.get(a.name());
                return type instanceof Ir.ArrayType array && subset(array.element().descriptor(), t);
            }
            if (l.place() instanceof Ir.FieldPlace f) {
                World.Known owner = world.known(World.internal(f.className()));
                if (owner != null) {
                    for (var field : owner.node().fields) {
                        if ((field.access & Opcodes.ACC_STATIC) == 0 && field.name.equals(f.name())) {
                            return subset(field.desc, t);
                        }
                    }
                }
            }
        }
        return false;
    }

    private boolean mask(Ir.Expr e, Ir.Type t, Set<String> x) throws LiftFailure {
        return e instanceof Ir.Const c && c.type() == Ir.Type.I && Long.parseLong(c.value()) >= 0 && inRange(e, t, x);
    }

    private static boolean subset(String source, Ir.Type t) {
        return source.equals("Z") || source.equals("B") && (t == Ir.Type.B || t == Ir.Type.S)
                || source.equals("S") && t == Ir.Type.S || source.equals("C") && t == Ir.Type.C;
    }
}
