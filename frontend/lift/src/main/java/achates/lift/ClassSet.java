package achates.lift;

import achates.ir.Ir;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.List;
import java.util.TreeSet;
import org.objectweb.asm.Type;

/**
 * The class set of a document ({@code docs/ir-spec.md} 2.6) and its records: the smallest set of analysed classes such that
 * <ol>
 *   <li>it holds every analysed class that a type {@code L<c>;} names in a {@code params}, {@code ret} or {@code locals} entry or in a
 *       {@code const}, and the {@code class} of every {@code field} place, of every {@code new} and of every {@code throw} that is analysed;
 *   <li>it holds the superclass of each of its members, when that is an analysed class;
 *   <li>it holds each object class that the {@code type} of a field of a member names (so that the type of every field is known).
 * </ol>
 * A refused method has no types, no places and no nodes, so only the lifted methods count. The records are in ascending order of name (2.1).
 * Rule 4 adds every analysed direct subclass of an object class of kind {@code class}, from the complete class-path index.
 * KS1 rule 5 follows every node's permitted list; the superclass rule also reaches its root and therefore its siblings.
 * KS4 additionally reaches modeled library exceptions from throws and follows their non-predefined superclass chain.
 */
final class ClassSet {
    private ClassSet() {}

    /** The records of the class set of the lifted methods in {@code methods}, in the order of 2.1. */
    static List<Ir.ClassRecord> records(World world, List<Ir.Method> methods, Ir.Compiler compiler) throws LiftFailure {
        TreeSet<String> names = new TreeSet<>(MethodIds::compareUtf8); // binary names
        for (Ir.Method m : methods) {
            if (m instanceof Ir.Lifted l) {
                new Collector(names).method(l);
            }
        }
        TreeSet<String> set = new TreeSet<>(MethodIds::compareUtf8);
        Deque<String> todo = new ArrayDeque<>();
        for (String name : names) {
            if ((world.analysed(World.internal(name)) || world.libraryException(World.internal(name))) && set.add(name)) {
                todo.add(name);
            }
        }
        while (!todo.isEmpty()) {
            String name = todo.poll();
            World.Known k = world.known(World.internal(name));
            for (String child : world.trees().permitted(k.node().name)) {
                if (set.add(World.binary(child))) todo.add(World.binary(child));
            }
            String sup = k.node().superName;
            if (sup != null && (world.analysed(sup) || world.libraryException(sup)) && world.canWrite(sup) && set.add(World.binary(sup))) {
                todo.add(World.binary(sup));
            }
            for (var f : k.node().fields) {
                if ((f.access & org.objectweb.asm.Opcodes.ACC_STATIC) != 0) {
                    continue; // static fields are not listed (2.6)
                }
                Type t = Type.getType(f.desc);
                if (t.getSort() == Type.OBJECT && world.objectClass(t.getInternalName()) && set.add(World.binary(t.getInternalName()))) {
                    todo.add(World.binary(t.getInternalName()));
                }
            }
            if (world.objectClass(k.node().name)
                    && (k.node().access & (org.objectweb.asm.Opcodes.ACC_FINAL | org.objectweb.asm.Opcodes.ACC_ABSTRACT | org.objectweb.asm.Opcodes.ACC_INTERFACE)) == 0) {
                for (String child : world.subclasses(k.node().name)) {
                    if (!world.canWrite(child)) {
                        throw new LiftFailure(name, "an unwritable subclass escaped the class-set refusal");
                    }
                    if (set.add(World.binary(child))) {
                        todo.add(World.binary(child));
                    }
                }
            }
        }
        List<Ir.ClassRecord> out = new ArrayList<>();
        KotlinFlags flags = new KotlinFlags(compiler);
        for (String name : set) {
            out.add(flags.apply(world.known(World.internal(name)), world.record(World.internal(name))));
        }
        return out;
    }

    /** The names (binary) of the classes that a method names in its types, constants, places and nodes (rule 1). */
    private static final class Collector {
        private final java.util.Set<String> names;

        Collector(java.util.Set<String> names) {
            this.names = names;
        }

        void method(Ir.Lifted m) {
            m.ordinaryParams().forEach(p -> type(p.type()));
            type(m.ret().type());
            m.locals().forEach(l -> type(l.type()));
            code(m.code());
            m.outlines().forEach(o -> code(o.body()));
        }

        private void type(Ir.Type t) {
            if (t instanceof Ir.ClassType c) {
                names.add(c.name());
            }
        }

        private void code(List<Ir.Code> body) {
            for (Ir.Code c : body) {
                switch (c) {
                    case Ir.Assign a -> expr(a.value());
                    case Ir.CheckDivisor d -> expr(d.divisor());
                    case Ir.Return r -> expr(r.value());
                    case Ir.Throw t -> names.add(t.className());
                    case Ir.Store s -> {
                        place(s.place());
                        expr(s.value());
                    }
                    case Ir.CheckNonNull n -> place(n.place());
                    case Ir.CheckIndex x -> {
                        place(x.array());
                        expr(x.index());
                    }
                    case Ir.CheckNewSize n -> expr(n.length());
                    case Ir.ReturnVoid r -> { }
                    case Ir.CallStmt s -> call(s.call());
                    case Ir.AssignCall a -> call(a.call());
                    case Ir.If i -> {
                        cond(i.cond());
                        code(i.then());
                        code(i.els());
                    }
                    case Ir.Switch s -> {
                        expr(s.selector());
                        s.cases().forEach(k -> code(k.body()));
                        code(s.dflt());
                    }
                    case Ir.Loop l -> code(l.body());
                    case Ir.Block b -> code(b.body());
                    case Ir.Break b -> { }
                    case Ir.Continue c2 -> { }
                    case Ir.Outlined o -> { }
                }
            }
        }

        private void call(Ir.Call c) {
            c.args().forEach(this::expr);
        }

        private void cond(Ir.Cond c) {
            switch (c) {
                case Ir.Cmp cmp -> {
                    expr(cmp.left());
                    expr(cmp.right());
                }
                case Ir.NullCmp n -> expr(n.arg());
            }
        }

        private void place(Ir.Place p) {
            switch (p) {
                case Ir.StaticPlace s -> { } // Its holder belongs to constants, not the object class set.
                case Ir.LocalPlace l -> { }
                case Ir.ElemPlace e -> {
                    place(e.array());
                    expr(e.index());
                }
                case Ir.FieldPlace f -> {
                    names.add(f.className());
                    place(f.base());
                }
            }
        }

        private void expr(Ir.Expr e) {
            switch (e) {
                // The target is already reached through the operand's tree (2.6.1); a test adds no class-set seed.
                case Ir.Test t -> expr(t.arg());
                case Ir.Const c -> type(c.type());
                case Ir.Load l -> place(l.place());
                case Ir.Unop u -> expr(u.arg());
                case Ir.Binop b -> {
                    expr(b.left());
                    expr(b.right());
                }
                case Ir.Conv c -> expr(c.arg());
                case Ir.Alen a -> place(a.array());
                case Ir.NewArray n -> expr(n.length());
                case Ir.MultiNewArray n -> n.lengths().forEach(this::expr);
                case Ir.New n -> names.add(n.className());
            }
        }
    }
}
