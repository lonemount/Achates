package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.regex.Pattern;

/**
 * What the lifter promises of every block form it writes, checked here from {@code docs/ir-spec.md} and not by the lifter:
 * the blocks are numbered in order and every arm names one; every block can be reached; a block ends with {@code exit} exactly
 * when its last statement is the {@code return} (L8, L14); names are unique and well formed (2.5); every expression is well typed
 * and at most 64 deep, a {@code cmp} counting one level (3.4, L13, L16); no {@code Z}, {@code B}, {@code S} or {@code C} is read but
 * by its boundary conversion (V-BOOL-1); a division is guarded by an earlier {@code check.divisor} of the same divisor in the same
 * block, with no assignment between to a local the divisor reads (V-DIV-1, L4, section 5 rule 6); and every local that is read is
 * assigned on every path that reaches the read (V-USE-2, which is what L15's flush is for). It is the part of the validator of
 * sections 10, 10a and 10b that applies to a graph of blocks, which the validator itself cannot read.
 *
 * <p>M3 adds: the arrays of the types of section 1 (V-ELEM-1: the array of an {@code elem}, an {@code alen} and a check is a local
 * of an array type; V-STORE-1: a {@code store} takes the access type of its place); a heap read, {@code newarray} and
 * {@code multianewarray} only as the whole value of an {@code assign} (V-HEAP-1); and the three guards of V-NN-1 (an {@code alen}, an
 * {@code elem} and a {@code check.index} on a local {@code a} have an earlier {@code check.nonnull(a)} of the block), V-IDX-1 (an
 * {@code elem} has an earlier {@code check.index} of the same array and the same index tree) and V-NEW-1 (every count of an allocation
 * has an earlier {@code check.newsize} of the same tree), each broken by an assignment to a local that the guard reads.
 *
 * <p>M4 adds: the class types of section 1 (a local, a parameter or a {@code const} {@code null} of a class type); the place {@code field}
 * (3.1: its base is a local of a class type, and a read or a store has an earlier {@code check.nonnull} of the base, V-NN-1) and {@code store} to
 * a field; {@code new} as the whole value of an {@code assign} of the local of its class type (V-HEAP-1, V-NEW-2); {@code throw}, which ends its
 * block as a {@code return} does (13.1); a call of a constructor or of an instance method (the receiver first, a {@code load} of a local, and the
 * member {@code dispatch}, V-CALL-1, V-CALL-3) whose arguments have the types of the callee's descriptor; and the {@code nullcmp} of a class type.
 */
final class BlockCheck {
    private BlockCheck() {}

    private static final Pattern NAME = Pattern.compile("[A-Za-z_][A-Za-z0-9_]*");
    /** A binary class name: parts between dots, none of which has a character that 2.2 forbids (the part of the rule that a pattern can say). */
    private static final Pattern NAME_OF_CLASS = Pattern.compile("[^.;\\[/#()<>\"\\\\\\s]+(\\.[^.;\\[/#()<>\"\\\\\\s]+)*");

    /** The checks that stand before the statement being judged in its block, each until a local it reads is assigned. */
    private static final class Guards {
        final List<Ir.Expr> divisors = new ArrayList<>();
        final Set<String> nonnull = new HashSet<>();
        final List<Ir.CheckIndex> indices = new ArrayList<>();
        final List<Ir.Expr> sizes = new ArrayList<>();

        void assigned(String local) {
            divisors.removeIf(g -> reads(g).contains(local));
            nonnull.remove(local);
            indices.removeIf(k -> local.equals(((Ir.LocalPlace) k.array()).name()) || reads(k.index()).contains(local));
            sizes.removeIf(g -> reads(g).contains(local));
        }
    }

    static void assertSound(BlockForm.Lifted m) {
        String id = m.id();
        int n = m.blocks().size();
        assertTrue(n > 0, id + ": no block");

        // names and types
        Map<String, Ir.Type> types = new HashMap<>();
        for (Ir.Param p : m.params()) {
            assertTrue(NAME.matcher(p.name()).matches(), id + ": parameter name " + p.name());
            assertTrue(types.put(p.name(), p.type()) == null, id + ": name twice: " + p.name());
            assertTrue(p.type() != Ir.Type.V, id + ": a parameter of type V");
        }
        for (Ir.Local l : m.locals()) {
            assertTrue(NAME.matcher(l.name()).matches(), id + ": local name " + l.name());
            assertTrue(l.type() == Ir.Type.I || l.type() == Ir.Type.J || l.type() instanceof Ir.ArrayType || l.type() instanceof Ir.ClassType,
                    id + ": local " + l.name() + " has type " + l.type());
            assertTrue(types.put(l.name(), l.type()) == null, id + ": name twice: " + l.name());
        }

        // blocks and arms
        for (int k = 0; k < n; k++) {
            BlockForm.Block b = m.blocks().get(k);
            assertEquals(k, b.number(), id + ": block numbers");
            for (int target : b.terminator().arms()) {
                assertTrue(target >= 0 && target < n, id + ": block " + k + " has an arm to " + target);
            }
            boolean returns = !b.statements().isEmpty() && isReturn(b.statements().get(b.statements().size() - 1));
            assertEquals(b.terminator() instanceof BlockForm.Exit, returns, id + ": block " + k + ": exit and the last return agree");
            for (int s = 0; s + 1 < b.statements().size(); s++) {
                assertTrue(!isReturn(b.statements().get(s)), id + ": block " + k + ": a return that does not end its block");
            }
        }
        boolean[] reached = new boolean[n];
        Deque<Integer> todo = new ArrayDeque<>(List.of(0));
        reached[0] = true;
        while (!todo.isEmpty()) {
            for (int t : m.blocks().get(todo.pop()).terminator().arms()) {
                if (!reached[t]) {
                    reached[t] = true;
                    todo.push(t);
                }
            }
        }
        for (int k = 0; k < n; k++) {
            assertTrue(reached[k], id + ": block " + k + " is not reached from block 0");
        }

        // statements: types, depth, guards
        for (BlockForm.Block b : m.blocks()) {
            Guards guards = new Guards();
            for (Ir.Code c : b.statements()) {
                switch (c) {
                    case Ir.Assign a -> {
                        Ir.Type local = types.get(a.local());
                        assertNotNull(local, id + ": assignment to the unknown " + a.local());
                        assertTrue(!(local instanceof Ir.Prim p && p.isNarrow()), id + ": assignment to a " + local + " local");
                        assertTrue(!m.params().stream().anyMatch(p -> p.name().equals(a.local()) && p.type() instanceof Ir.Prim q && q.isNarrow()),
                                id + ": assignment to a narrow parameter");
                        Ir.Type value = topType(id, a.value(), types, guards);
                        if (value == null) { // a field read: the local has the field's access type, which is I, J, an array type or a class type
                            assertTrue(local == Ir.Type.I || local == Ir.Type.J || local.isReference(), id + ": the local " + a.local() + " takes a field");
                        } else if (local instanceof Ir.ClassType && value instanceof Ir.ClassType) {
                            // the IR does not compare classes (section 1)
                        } else {
                            assertEquals(local, value, id + ": the local " + a.local() + " takes " + Lift.show(a.value()));
                        }
                        assertTrue(Depth.of(a.value()) <= Ir.MAX_EXPR_DEPTH, id + ": an expression " + Depth.of(a.value()) + " deep (3.4: at most 64)");
                        guards.assigned(a.local());
                    }
                    case Ir.CheckDivisor d -> {
                        Ir.Type t = typeOf(id, d.divisor(), types, guards);
                        assertTrue(t == Ir.Type.I || t == Ir.Type.J, id + ": check.divisor of a " + t);
                        guards.divisors.add(d.divisor());
                    }
                    case Ir.CheckNonNull k -> {
                        referenceLocal(id, k.place(), types);
                        guards.nonnull.add(((Ir.LocalPlace) k.place()).name());
                    }
                    case Ir.CheckIndex k -> {
                        arrayLocal(id, k.array(), types);
                        assertTrue(guards.nonnull.contains(((Ir.LocalPlace) k.array()).name()), id + ": check.index of " + Lift.show(k.array()) + " with no check.nonnull before it (V-NN-1)");
                        expr(id, k.index(), types, guards, Ir.Type.I);
                        guards.indices.add(k);
                    }
                    case Ir.CheckNewSize k -> {
                        expr(id, k.length(), types, guards, Ir.Type.I);
                        guards.sizes.add(k.length());
                    }
                    case Ir.Store s -> {
                        if (s.place() instanceof Ir.FieldPlace f) {
                            fieldBase(id, f, types, guards);
                            Ir.Type value = typeOf(id, s.value(), types, guards);
                            assertTrue(value == Ir.Type.I || value == Ir.Type.J || value.isReference(), id + ": a store of " + value + " to a field");
                            assertTrue(Depth.of(s.value()) <= Ir.MAX_EXPR_DEPTH, id + ": a store deeper than 64");
                        } else {
                            Ir.Type access = elem(id, (Ir.ElemPlace) s.place(), types, guards);
                            expr(id, s.value(), types, guards, access);
                        }
                    }
                    case Ir.Throw t -> assertTrue(NAME_OF_CLASS.matcher(t.className()).matches(), id + ": a throw of " + t.className());
                    case Ir.Return r -> {
                        assertTrue(m.ret().type() != Ir.Type.V, id + ": a return with a value in a method that returns V");
                        expr(id, r.value(), types, guards, m.ret().type());
                    }
                    case Ir.ReturnVoid r -> assertEquals(Ir.Type.V, m.ret().type(), id + ": a return with no value in a method that returns " + m.ret().type());
                    case Ir.CallStmt k -> call(id, k.call(), types, guards);
                    case Ir.AssignCall a -> {
                        Ir.Type local = types.get(a.local());
                        assertNotNull(local, id + ": assignment to the unknown " + a.local());
                        assertTrue(!m.params().stream().anyMatch(p -> p.name().equals(a.local()) && p.type() == Ir.Type.Z), id + ": assignment to a Z parameter");
                        assertEquals(local, call(id, a.call(), types, guards), id + ": the local " + a.local() + " takes the result of " + a.call().target());
                        guards.assigned(a.local());
                    }
                    default -> throw new AssertionError(id + ": statement " + c + " is not in the block form");
                }
            }
            switch (b.terminator()) {
                case BlockForm.Branch br -> {
                    switch (br.cond()) {
                        case Ir.Cmp cmp -> {
                            expr(id, cmp.left(), types, guards, Ir.Type.I);
                            expr(id, cmp.right(), types, guards, Ir.Type.I);
                            assertTrue(Depth.depthOfCondition(cmp) <= Ir.MAX_EXPR_DEPTH, id + ": a cmp deeper than 64");
                        }
                        case Ir.NullCmp nc -> {
                            assertTrue(typeOf(id, nc.arg(), types, guards).isReference(), id + ": a nullcmp of " + Lift.show(nc.arg()));
                            assertTrue(Depth.depthOfCondition(nc) <= Ir.MAX_EXPR_DEPTH, id + ": a nullcmp deeper than 64");
                        }
                    }
                }
                case BlockForm.Switch s -> expr(id, s.selector(), types, guards, Ir.Type.I);
                default -> { }
            }
        }

        // V-USE-2: a local that is read is assigned on every path that reaches the read
        Set<String> entry = new HashSet<>();
        m.params().forEach(p -> entry.add(p.name()));
        List<Set<String>> in = new ArrayList<>();
        for (int k = 0; k < n; k++) {
            in.add(null); // null: not reached yet (the top of the lattice)
        }
        in.set(0, entry);
        Deque<Integer> work = new ArrayDeque<>(List.of(0));
        while (!work.isEmpty()) {
            int k = work.pop();
            Set<String> out = new HashSet<>(in.get(k));
            for (Ir.Code c : m.blocks().get(k).statements()) {
                if (c instanceof Ir.Assign a) {
                    out.add(a.local());
                } else if (c instanceof Ir.AssignCall a) {
                    out.add(a.local());
                }
            }
            for (int t : m.blocks().get(k).terminator().arms()) {
                Set<String> old = in.get(t);
                Set<String> next = old == null ? new HashSet<>(out) : intersect(old, out);
                if (old == null || !next.equals(old)) {
                    in.set(t, next);
                    work.push(t);
                }
            }
        }
        for (BlockForm.Block b : m.blocks()) {
            Set<String> assigned = new HashSet<>(in.get(b.number()));
            for (Ir.Code c : b.statements()) {
                for (String name : readsOf(c)) {
                    assertTrue(assigned.contains(name), id + ": block " + b.number() + " reads " + name + ", which is not assigned on every path to it");
                }
                if (c instanceof Ir.Assign a) {
                    assigned.add(a.local());
                } else if (c instanceof Ir.AssignCall a) {
                    assigned.add(a.local());
                }
            }
            switch (b.terminator()) {
                case BlockForm.Branch br -> {
                    switch (br.cond()) {
                        case Ir.Cmp cmp -> {
                            mustBeAssigned(id, b, cmp.left(), assigned);
                            mustBeAssigned(id, b, cmp.right(), assigned);
                        }
                        case Ir.NullCmp nc -> mustBeAssigned(id, b, nc.arg(), assigned);
                    }
                }
                case BlockForm.Switch s -> mustBeAssigned(id, b, s.selector(), assigned);
                default -> { }
            }
        }
    }

    /** A statement that ends its block with the terminator {@code exit}: a return, with or without a value, and (L35) a throw. */
    private static boolean isReturn(Ir.Code c) {
        return c instanceof Ir.Return || c instanceof Ir.ReturnVoid || c instanceof Ir.Throw;
    }

    private static Set<String> intersect(Set<String> a, Set<String> b) {
        Set<String> r = new HashSet<>(a);
        r.retainAll(b);
        return r;
    }

    private static void mustBeAssigned(String id, BlockForm.Block b, Ir.Expr e, Set<String> assigned) {
        for (String name : reads(e)) {
            assertTrue(assigned.contains(name), id + ": block " + b.number() + " reads " + name + ", which is not assigned on every path to it");
        }
    }

    /** The locals that a statement reads. */
    static Set<String> readsOf(Ir.Code c) {
        Set<String> out = new HashSet<>();
        switch (c) {
            case Ir.Assign a -> out.addAll(reads(a.value()));
            case Ir.CheckDivisor d -> out.addAll(reads(d.divisor()));
            case Ir.CheckNonNull k -> out.add(((Ir.LocalPlace) k.place()).name());
            case Ir.CheckIndex k -> {
                out.add(((Ir.LocalPlace) k.array()).name());
                out.addAll(reads(k.index()));
            }
            case Ir.CheckNewSize k -> out.addAll(reads(k.length()));
            case Ir.Store s -> {
                if (s.place() instanceof Ir.FieldPlace f) {
                    out.add(((Ir.LocalPlace) f.base()).name());
                } else {
                    out.add(((Ir.LocalPlace) ((Ir.ElemPlace) s.place()).array()).name());
                    out.addAll(reads(((Ir.ElemPlace) s.place()).index()));
                }
                out.addAll(reads(s.value()));
            }
            case Ir.Return r -> out.addAll(reads(r.value()));
            case Ir.CallStmt k -> k.call().args().forEach(x -> out.addAll(reads(x)));
            case Ir.AssignCall a -> a.call().args().forEach(x -> out.addAll(reads(x)));
            default -> { }
        }
        return out;
    }

    /** The locals {@code e} reads: the locals it loads, the array of a heap read, and the array of an {@code alen}. */
    static Set<String> reads(Ir.Expr e) {
        Set<String> out = new HashSet<>();
        Deque<Ir.Expr> todo = new ArrayDeque<>(List.of(e));
        while (!todo.isEmpty()) {
            switch (todo.pop()) {
                case Ir.Test t -> todo.push(t.arg());
                case Ir.Const c -> { }
                case Ir.Load l -> {
                    switch (l.place()) {
                        case Ir.LocalPlace p -> out.add(p.name());
                        case Ir.ElemPlace p -> {
                            out.add(((Ir.LocalPlace) p.array()).name());
                            todo.push(p.index());
                        }
                        case Ir.StaticPlace p -> { }
                        case Ir.FieldPlace p -> out.add(((Ir.LocalPlace) p.base()).name());
                    }
                }
                case Ir.Alen a -> out.add(((Ir.LocalPlace) a.array()).name());
                case Ir.New n -> { }
                case Ir.Unop u -> todo.push(u.arg());
                case Ir.Conv c -> todo.push(c.arg());
                case Ir.Binop b -> {
                    todo.push(b.left());
                    todo.push(b.right());
                }
                case Ir.NewArray n -> todo.push(n.length());
                case Ir.MultiNewArray n -> n.lengths().forEach(todo::push);
            }
        }
        return out;
    }

    /** {@code e} is at most 64 deep (checked first, without recursion), has type {@code want}, and every guarded node in it is guarded. */
    private static void expr(String id, Ir.Expr e, Map<String, Ir.Type> types, Guards guards, Ir.Type want) {
        assertTrue(Depth.of(e) <= Ir.MAX_EXPR_DEPTH, id + ": an expression " + Depth.of(e) + " deep (3.4: at most 64)");
        assertEquals(want, typeOf(id, e, types, guards), id + ": type of " + Lift.show(e));
    }

    /**
     * V-CALL-1, V-CALL-3 and 3.4 for a call: one argument for each parameter of the descriptor in the target's id (the receiver first when the call has a
     * {@code dispatch}: a {@code load} of a local), each of the parameter's type ({@code I} for {@code int}, {@code boolean}, {@code byte}, {@code short}
     * and {@code char} (3.2.3), {@code J}, an array type, a class type), the call at most 64 deep (it counts one level), and every division in an argument
     * guarded. An instance method other than a constructor needs an earlier {@code check.nonnull} of its receiver (V-NN-1). The type of the call is the
     * callee's return, with {@code boolean} and the narrow types read as {@code int}.
     */
    private static Ir.Type call(String id, Ir.Call call, Map<String, Ir.Type> types, Guards guards) {
        String desc = call.target().substring(call.target().indexOf('('));
        org.objectweb.asm.Type[] parameters = org.objectweb.asm.Type.getArgumentTypes(desc);
        int offset = call.dispatch().isPresent() ? 1 : 0;
        boolean arraycopy = call.target().equals("java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V");
        assertEquals(parameters.length + offset, call.args().size(), id + ": the arguments of " + call.target());
        int deepest = 0;
        if (offset == 1) {
            Ir.Expr receiver = call.args().get(0);
            assertTrue(receiver instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace, id + ": the receiver of " + call.target() + " is not a load of a local");
            assertTrue(typeOf(id, receiver, types, guards) instanceof Ir.ClassType, id + ": the receiver of " + call.target() + " has no class type");
            String name = ((Ir.LocalPlace) ((Ir.Load) receiver).place()).name();
            boolean constructor = call.target().contains("#<init>(");
            assertTrue(constructor || guards.nonnull.contains(name), id + ": the call of " + call.target() + " on " + name + " with no check.nonnull before it (V-NN-1)");
            if (constructor) {
                assertEquals(Ir.Dispatch.exact, call.dispatch().get(), id + ": constructor dispatch (L33)");
            }
        }
        for (int k = 0; k < parameters.length; k++) {
            Ir.Expr arg = call.args().get(k + offset);
            Ir.Type got = typeOf(id, arg, types, guards);
            if (arraycopy && (k == 0 || k == 2)) {
                assertEquals(0, offset, id + ": E2 arraycopy is static");
                assertTrue(got instanceof Ir.ArrayType a && a.element() instanceof Ir.Prim p && p != Ir.Prim.V,
                        id + ": E2 arraycopy primitive array");
                assertEquals(typeOf(id, call.args().get(0), types, guards), got, id + ": E2 arraycopy one type");
                assertTrue(arg instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace, id + ": E2 arraycopy local load");
                String name = ((Ir.LocalPlace) ((Ir.Load) arg).place()).name();
                assertTrue(guards.nonnull.contains(name), id + ": E2 arraycopy null check");
                deepest = Math.max(deepest, Depth.of(arg));
                continue;
            }
            switch (parameters[k].getSort()) {
                case org.objectweb.asm.Type.LONG -> assertEquals(Ir.Type.J, got, id + ": argument " + k + " of " + call.target());
                case org.objectweb.asm.Type.INT, org.objectweb.asm.Type.BOOLEAN, org.objectweb.asm.Type.BYTE, org.objectweb.asm.Type.SHORT, org.objectweb.asm.Type.CHAR ->
                        assertEquals(Ir.Type.I, got, id + ": argument " + k + " of " + call.target());
                case org.objectweb.asm.Type.ARRAY -> assertEquals(Ir.Type.of(parameters[k].getDescriptor()).orElse(null), got, id + ": argument " + k + " of " + call.target());
                default -> assertTrue(got instanceof Ir.ClassType, id + ": argument " + k + " of " + call.target() + " has type " + got);
            }
            deepest = Math.max(deepest, Depth.of(arg));
        }
        assertTrue(1 + deepest <= Ir.MAX_EXPR_DEPTH, id + ": a call " + (1 + deepest) + " deep (3.4: at most 64, the call counting one level)");
        org.objectweb.asm.Type returned = org.objectweb.asm.Type.getReturnType(desc);
        return switch (returned.getSort()) {
            case org.objectweb.asm.Type.LONG -> Ir.Type.J;
            case org.objectweb.asm.Type.INT, org.objectweb.asm.Type.BOOLEAN, org.objectweb.asm.Type.BYTE, org.objectweb.asm.Type.SHORT, org.objectweb.asm.Type.CHAR -> Ir.Type.I;
            case org.objectweb.asm.Type.ARRAY -> Ir.Type.of(returned.getDescriptor()).orElseThrow();
            case org.objectweb.asm.Type.OBJECT -> new Ir.ClassType(returned.getClassName());
            case org.objectweb.asm.Type.VOID -> Ir.Type.V;
            default -> throw new AssertionError(id + ": the result of " + call.target() + " is " + returned + ", which no assign takes");
        };
    }

    /** The place is a local of an array or class type (V-ELEM-1, V-FIELD-1); its type. */
    private static Ir.Type referenceLocal(String id, Ir.Place place, Map<String, Ir.Type> types) {
        assertTrue(place instanceof Ir.LocalPlace, id + ": a place that is not a local where V-ELEM-1 wants one: " + place);
        Ir.Type t = types.get(((Ir.LocalPlace) place).name());
        assertTrue(t != null && t.isReference(), id + ": " + Lift.show(place) + " is not a local of an array or class type: " + t);
        return t;
    }

    /**
     * A {@code field} place at a statement: its base is a local of a class type and the guard of V-NN-1 stands before it ({@code check.nonnull} of the base in the
     * block, not broken by an assignment to the base). The class that declares the field is a class name (V-FIELD-1 needs the records and is the validator's).
     */
    private static void fieldBase(String id, Ir.FieldPlace place, Map<String, Ir.Type> types, Guards guards) {
        assertTrue(place.base() instanceof Ir.LocalPlace, id + ": the base of " + place.className() + "." + place.name() + " is not a local (V-FIELD-1)");
        String name = ((Ir.LocalPlace) place.base()).name();
        assertTrue(types.get(name) instanceof Ir.ClassType, id + ": the base " + name + " of a field has type " + types.get(name));
        assertTrue(guards.nonnull.contains(name), id + ": the field " + place.className() + "." + place.name() + " of " + name + " with no check.nonnull(" + name + ") before it (V-NN-1)");
        assertTrue(NAME_OF_CLASS.matcher(place.className()).matches(), id + ": the class " + place.className() + " of a field");
    }

    /** The place is a local of an array type (V-ELEM-1); its type. */
    private static Ir.ArrayType arrayLocal(String id, Ir.Place place, Map<String, Ir.Type> types) {
        assertTrue(place instanceof Ir.LocalPlace, id + ": a place that is not a local where V-ELEM-1 wants one: " + place);
        Ir.Type t = types.get(((Ir.LocalPlace) place).name());
        assertTrue(t instanceof Ir.ArrayType, id + ": " + Lift.show(place) + " is not a local of an array type (V-ELEM-1): " + t);
        return (Ir.ArrayType) t;
    }

    /**
     * An {@code elem} place at a statement: its array is a local of an array type, its index has type {@code I}, and the guards of V-NN-1 and
     * V-IDX-1 stand before it. The type of the place is the access type of the element type (3.1).
     */
    private static Ir.Type elem(String id, Ir.ElemPlace place, Map<String, Ir.Type> types, Guards guards) {
        Ir.ArrayType array = arrayLocal(id, place.array(), types);
        String name = ((Ir.LocalPlace) place.array()).name();
        expr(id, place.index(), types, guards, Ir.Type.I);
        assertTrue(guards.nonnull.contains(name), id + ": the element of " + name + " with no check.nonnull(" + name + ") before it (V-NN-1)");
        assertTrue(guards.indices.stream().anyMatch(k -> k.array().equals(place.array()) && k.index().equals(place.index())),
                id + ": the element " + Lift.show(place) + " with no check.index of the same array and index before it (V-IDX-1)");
        return array.access();
    }

    /** The type of the whole {@code value} of an {@code assign}, the one place where a heap read and an allocation stand (V-HEAP-1). */
    private static Ir.Type topType(String id, Ir.Expr e, Map<String, Ir.Type> types, Guards guards) {
        switch (e) {
            case Ir.Load l when l.place() instanceof Ir.ElemPlace p -> {
                return elem(id, p, types, guards);
            }
            case Ir.Load l when l.place() instanceof Ir.FieldPlace p -> {
                fieldBase(id, p, types, guards);
                return null; // the access type of a field is the field's: the records are the document's (V-FIELD-1), so the caller only asks that it is a type a local has
            }
            case Ir.New n -> {
                assertTrue(NAME_OF_CLASS.matcher(n.className()).matches(), id + ": new of " + n.className());
                return new Ir.ClassType(n.className());
            }
            case Ir.NewArray n -> {
                assertTrue(n.type() instanceof Ir.ArrayType a && !(a.element() instanceof Ir.ArrayType), id + ": newarray of " + n.type() + " (V-NEW-1)");
                counted(id, List.of(n.length()), types, guards);
                return n.type();
            }
            case Ir.MultiNewArray n -> {
                assertTrue(n.type() instanceof Ir.ArrayType a && a.dimensions() == n.lengths().size() && n.lengths().size() >= 2,
                        id + ": multianewarray of " + n.type() + " with " + n.lengths().size() + " counts (V-NEW-1)");
                counted(id, n.lengths(), types, guards);
                return n.type();
            }
            default -> {
                return typeOf(id, e, types, guards);
            }
        }
    }

    private static void counted(String id, List<Ir.Expr> counts, Map<String, Ir.Type> types, Guards guards) {
        for (Ir.Expr count : counts) {
            expr(id, count, types, guards, Ir.Type.I);
            assertTrue(guards.sizes.contains(count), id + ": the count " + Lift.show(count) + " has no check.newsize of the same tree before it (V-NEW-1)");
        }
    }

    /** The type of an expression that is not a heap read or an allocation (those are {@link #topType}'s). */
    private static Ir.Type typeOf(String id, Ir.Expr e, Map<String, Ir.Type> types, Guards guards) {
        return switch (e) {
            case Ir.Test t -> {
                assertTrue(typeOf(id, t.arg(), types, guards) instanceof Ir.ClassType, id + ": test operand must be a class reference");
                yield Ir.Type.I;
            }
            case Ir.Const c -> {
                assertTrue(c.type() == Ir.Type.I || c.type() == Ir.Type.J || (c.type().isReference() && c.value().equals("null")), id + ": the constant " + Lift.show(e));
                yield c.type();
            }
            case Ir.Load l -> {
                assertTrue(l.place() instanceof Ir.LocalPlace, id + ": a heap read inside another expression (V-HEAP-1): " + Lift.show(e));
                Ir.Type t = types.get(((Ir.LocalPlace) l.place()).name());
                assertNotNull(t, id + ": load of the unknown " + Lift.show(e));
                assertTrue(!(t instanceof Ir.Prim p && p.isNarrow()), id + ": load of a " + t + " (V-BOOL-1): " + Lift.show(e));
                yield t;
            }
            case Ir.Alen a -> {
                arrayLocal(id, a.array(), types);
                assertTrue(guards.nonnull.contains(((Ir.LocalPlace) a.array()).name()), id + ": " + Lift.show(e) + " with no check.nonnull before it (V-NN-1)");
                yield Ir.Type.I;
            }
            case Ir.Unop u -> {
                assertEquals(u.op().arg(), typeOf(id, u.arg(), types, guards), id + ": " + Lift.show(e));
                yield u.op().result();
            }
            case Ir.Conv c -> {
                Ir.Type arg = c.arg() instanceof Ir.Load l && l.place() instanceof Ir.LocalPlace p && isNarrowParameter(types.get(p.name()))
                        ? types.get(p.name()) : typeOf(id, c.arg(), types, guards);
                assertEquals(c.op().arg(), arg, id + ": " + Lift.show(e));
                yield c.op().result();
            }
            case Ir.Binop b -> {
                assertEquals(b.op().left(), typeOf(id, b.left(), types, guards), id + ": " + Lift.show(e));
                assertEquals(b.op().right(), typeOf(id, b.right(), types, guards), id + ": " + Lift.show(e));
                if (b.op().needsDivisorCheck()) {
                    assertTrue(guards.divisors.contains(b.right()), id + ": the division " + Lift.show(e) + " has no check of its divisor before it in its block");
                }
                yield b.op().result();
            }
            case Ir.NewArray n -> throw new AssertionError(id + ": newarray inside another expression (V-HEAP-1)");
            case Ir.MultiNewArray n -> throw new AssertionError(id + ": multianewarray inside another expression (V-HEAP-1)");
            case Ir.New n -> throw new AssertionError(id + ": new inside another expression (V-HEAP-1)");
        };
    }

    /** A {@code Z}, {@code B}, {@code S} or {@code C} parameter, which only its boundary conversion reads (L7). */
    private static boolean isNarrowParameter(Ir.Type t) {
        return t instanceof Ir.Prim p && p.isNarrow();
    }
}
