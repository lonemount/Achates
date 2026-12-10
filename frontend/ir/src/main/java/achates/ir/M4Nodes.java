package achates.ir;

import java.util.List;
import java.util.Optional;

/**
 * Finds what M4 added to a document (docs/ir-spec.md section 0, "The M4 subset"), so that a consumer that does not handle
 * it yet can end its run with an error that names the task that will (decision "M4-plan", item 3; {@link NodeNotHandled}).
 *
 * <p>The constructs are of two kinds. The <em>objects</em>: a class type (in a parameter, a return, a local or a
 * {@code const}), the place {@code field}, the expression {@code new}, the statement {@code throw} and the member
 * {@code classes}. The <em>calls</em>: a {@code dispatch} on a call, and a call whose callee has an array or a narrow type
 * in its descriptor or returns {@code V} (before M4 a callee had parameters {@code I} and {@code J} and a result
 * {@code I}, {@code J} or {@code Z}); a callee with a class in its descriptor is also found as the class type of a
 * parameter, which is an object. The two kinds are for the two tasks that handle them in a consumer: its task for objects
 * and its task for calls are the two task arguments of {@link #requireNone}. A refused method has no node: its reasons are
 * the lifter's, and a code that only M4 writes is not a node.
 *
 * <p>A component that handles the objects and not yet the calls asks for the calls alone ({@link #requireNoCalls}): the checker
 * after M4-T1d, whose objects are its own and whose calls wait for M4-T2b. {@link #callStop} is the same test for one call, for the
 * second line that such a component keeps where it reads a call.
 *
 * <p>A component that moves statements and does not read the descriptor of a callee asks for the objects alone
 * ({@link #requireNoObjects}): the structurer is also given the block form of a caller whose callee has no model, with the call
 * as the lifter read it, whatever its descriptor. Its input has expressions outside the statements, in the terminators of the
 * blocks (the condition of a branch, the selector of a switch), and the walk reads them too.
 *
 * <p>The walks are exhaustive switches with no default branch, so a node that a later milestone adds to {@link Ir} stops
 * this class from compiling until it says whether the node is one of these. They recurse to the depth of the document, at
 * most 64 for an expression and 32 for statements (V-SYN-4, V-NEST-1): an outline is a list of its own, not a nest.
 */
public final class M4Nodes {
    private M4Nodes() {}

    /** A construct of M4, spelled for a message; {@code call} says which of the two kinds it is. */
    public record Found(boolean call, String what) {}

    /** The first construct of M4 in the document, in the order of the text; empty when there is none. */
    public static Optional<Found> first(Ir.Document doc) {
        for (Ir.Method m : doc.methods()) {
            Optional<Found> f = first(m);
            if (f.isPresent()) {
                return f;
            }
        }
        if (!doc.classes().isEmpty()) {
            return Optional.of(new Found(false, "the member classes (the record of " + doc.classes().get(0).name() + ")"));
        }
        return Optional.empty();
    }

    /** The first construct of M4 in the method; empty when there is none. */
    public static Optional<Found> first(Ir.Method m) {
        return switch (m) {
            case Ir.Refused r -> Optional.empty();
            case Ir.Lifted l -> {
                List<List<Ir.Code>> bodies = new java.util.ArrayList<>();
                bodies.add(l.code());
                l.outlines().forEach(o -> bodies.add(o.body()));
                yield first(l.id(), l.params(), l.ret(), l.locals(), bodies, List.of(), List.of(), true);
            }
        };
    }

    /** The first call of M4 in the document, in the order of the text; empty when there is none. Objects are not looked for. */
    public static Optional<Found> firstCall(Ir.Document doc) {
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted l) {
                List<List<Ir.Code>> bodies = new java.util.ArrayList<>();
                bodies.add(l.code());
                l.outlines().forEach(o -> bodies.add(o.body()));
                Walk w = new Walk(true, false);
                Found f = w.signatureAndBodies(l.params(), l.ret(), l.locals(), bodies, List.of(), List.of());
                if (f != null) {
                    return Optional.of(new Found(f.call(), f.what() + " in " + l.id()));
                }
            }
        }
        return Optional.empty();
    }

    /**
     * Ends the run of {@code consumer} when the document has a call of M4 ({@link #firstCall}): a {@link NodeNotHandled} that names
     * {@code callsTask}. A consumer that handles the objects of M4 and not yet its calls.
     */
    public static void requireNoCalls(Ir.Document doc, String consumer, String callsTask) {
        stop(firstCall(doc), consumer, callsTask, callsTask);
    }

    /**
     * What makes one {@code call} a call of M4 (a {@code dispatch}, or a callee whose descriptor has an array, a narrow type or
     * {@code V}), spelled for a message; empty for a call that M3 had.
     */
    public static Optional<String> callStop(Ir.Call c) {
        return Optional.ofNullable(new Walk(true, false).call(c)).map(Found::what);
    }

    /**
     * Ends the run of {@code consumer} when the document has a construct of M4: a {@link NodeNotHandled} that names
     * {@code objectsTask} for the objects and {@code callsTask} for the calls (a consumer that handles neither yet names the
     * same task for both).
     */
    public static void requireNone(Ir.Document doc, String consumer, String objectsTask, String callsTask) {
        stop(first(doc), consumer, objectsTask, callsTask);
    }

    /** {@link #requireNone(Ir.Document, String, String, String)} for one method. */
    public static void requireNone(Ir.Method m, String consumer, String objectsTask, String callsTask) {
        stop(first(m), consumer, objectsTask, callsTask);
    }

    /**
     * For a component that holds a method as its parts, not as an {@link Ir.Lifted} (the structurer's input is the block form: the
     * statements are in the lists of its blocks, and a block's terminator holds a condition or a selector): ends the run of
     * {@code consumer} when the method has an object of M4, and says nothing of a call. {@code conditions} and {@code selectors} are
     * the expressions outside the statements, which the walk reads after them; {@code id} is for the message.
     */
    public static void requireNoObjects(String id, List<Ir.Param> params, Ir.Ret ret, List<Ir.Local> locals, List<List<Ir.Code>> statementLists,
            List<Ir.Cond> conditions, List<Ir.Expr> selectors, String consumer, String objectsTask) {
        stop(first(id, params, ret, locals, statementLists, conditions, selectors, false), consumer, objectsTask, objectsTask);
    }

    private static void stop(Optional<Found> found, String consumer, String objectsTask, String callsTask) {
        if (found.isPresent()) {
            throw new NodeNotHandled(consumer, found.get().what(), found.get().call() ? callsTask : objectsTask);
        }
    }

    private static Optional<Found> first(String id, List<Ir.Param> params, Ir.Ret ret, List<Ir.Local> locals, List<List<Ir.Code>> bodies,
            List<Ir.Cond> conditions, List<Ir.Expr> selectors, boolean calls) {
        Walk w = new Walk(calls, true);
        return Optional.ofNullable(w.signatureAndBodies(params, ret, locals, bodies, conditions, selectors)).map(f -> new Found(f.call(), f.what() + " in " + id));
    }

    /** One walk: it finds the objects when {@code objects} and the calls when {@code calls}. */
    private record Walk(boolean calls, boolean objects) {
        private Found object(String what) {
            return objects ? new Found(false, what) : null;
        }

        Found signatureAndBodies(List<Ir.Param> params, Ir.Ret ret, List<Ir.Local> locals, List<List<Ir.Code>> bodies, List<Ir.Cond> conditions, List<Ir.Expr> selectors) {
            for (Ir.Param p : params) {
                Found f = type(p.type(), "the parameter " + p.name());
                if (f != null) {
                    return f;
                }
            }
            Found f = type(ret.type(), "the return type");
            if (f != null) {
                return f;
            }
            for (Ir.Local x : locals) {
                f = type(x.type(), "the local " + x.name());
                if (f != null) {
                    return f;
                }
            }
            for (List<Ir.Code> body : bodies) {
                f = statements(body);
                if (f != null) {
                    return f;
                }
            }
            for (Ir.Cond c : conditions) {
                f = cond(c);
                if (f != null) {
                    return f;
                }
            }
            for (Ir.Expr x : selectors) {
                f = expr(x);
                if (f != null) {
                    return f;
                }
            }
            return null;
        }

        private Found type(Ir.Type t, String where) {
            return switch (t) {
                case Ir.Prim p -> null;
                case Ir.ArrayType a -> null;
                case Ir.ClassType c -> object("the class type " + c.descriptor() + " as " + where);
            };
        }

        private Found statements(List<Ir.Code> items) {
            for (Ir.Code s : items) {
                Found f = statement(s);
                if (f != null) {
                    return f;
                }
            }
            return null;
        }

        private Found statement(Ir.Code s) {
            return switch (s) {
                case Ir.Assign a -> expr(a.value());
                case Ir.AssignCall a -> call(a.call());
                case Ir.CheckDivisor c -> expr(c.divisor());
                case Ir.Return r -> expr(r.value());
                case Ir.ReturnVoid r -> null;
                case Ir.Store st -> first(place(st.place()), expr(st.value()));
                case Ir.CheckNonNull c -> place(c.place());
                case Ir.CheckIndex c -> first(place(c.array()), expr(c.index()));
                case Ir.CheckNewSize c -> expr(c.length());
                case Ir.Throw t -> object("the statement throw of " + t.className());
                case Ir.CallStmt c -> call(c.call());
                case Ir.If i -> first(cond(i.cond()), statements(i.then()), statements(i.els()));
                case Ir.Switch w -> {
                    Found f = expr(w.selector());
                    for (Ir.Case c : w.cases()) {
                        f = first(f, statements(c.body()));
                    }
                    yield first(f, statements(w.dflt()));
                }
                case Ir.Loop l -> statements(l.body());
                case Ir.Block b -> statements(b.body());
                case Ir.Break b -> null;
                case Ir.Continue c -> null;
                case Ir.Outlined o -> null;
            };
        }

        private Found call(Ir.Call c) {
            if (calls) {
                if (c.dispatch().isPresent()) {
                    return new Found(true, "a call of " + c.target() + " with the dispatch " + c.dispatch().get().name());
                }
                List<String> d = IrValidator.parseId(c.target());
                if (d != null) {
                    boolean before = d.subList(0, d.size() - 1).stream().allMatch(t -> t.equals("I") || t.equals("J")) && List.of("I", "J", "Z").contains(d.get(d.size() - 1));
                    if (!before) {
                        return new Found(true, "a call of " + c.target() + ", whose descriptor has an array, a narrow type or V");
                    }
                }
            }
            for (Ir.Expr a : c.args()) {
                Found f = expr(a);
                if (f != null) {
                    return f;
                }
            }
            return null;
        }

        private Found cond(Ir.Cond c) {
            return switch (c) {
                case Ir.Cmp m -> first(expr(m.left()), expr(m.right()));
                case Ir.NullCmp n -> expr(n.arg());
            };
        }

        private Found place(Ir.Place p) {
            return switch (p) {
                case Ir.LocalPlace l -> null;
                case Ir.ElemPlace e -> first(place(e.array()), expr(e.index()));
                case Ir.StaticPlace s -> throw new NodeNotHandled("the M4 node walker", "load static", "M5-T1d");
                case Ir.FieldPlace f -> object("the place field " + f.className() + "." + f.name());
            };
        }

        private Found expr(Ir.Expr e) {
            return switch (e) {
                case Ir.Test t -> object("a closed-tree test of " + t.className());
                case Ir.Const c -> type(c.type(), "the type of a const");
                case Ir.Load l -> place(l.place());
                case Ir.Unop u -> expr(u.arg());
                case Ir.Binop b -> first(expr(b.left()), expr(b.right()));
                case Ir.Conv c -> expr(c.arg());
                case Ir.Alen a -> place(a.array());
                case Ir.New n -> object("the expression new " + n.className());
                case Ir.NewArray n -> expr(n.length());
                case Ir.MultiNewArray m -> {
                    Found f = null;
                    for (Ir.Expr x : m.lengths()) {
                        f = first(f, expr(x));
                    }
                    yield f;
                }
            };
        }

        private static Found first(Found... found) {
            for (Found f : found) {
                if (f != null) {
                    return f;
                }
            }
            return null;
        }
    }
}
