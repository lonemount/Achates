package achates.own;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.fail;

import achates.ir.Ir;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;

/**
 * Hand-written IR for the tests of the checker: small builders for expressions, statements, methods and documents. The builders write the checks that
 * V-NN-1, V-IDX-1 and V-NEW-1 ask for before a heap access or an allocation ({@code get}, {@code put}, {@code newArr}), the copies of V-BOOL-1, and the
 * {@code locals} of V-LOC-1, so that a test says what its method does and the document is valid; the checker reads it back through the validator
 * ({@link OwnChecker#check(Ir.Document)}), so a document that is not valid fails the test with the validator's message.
 */
final class T {
    private T() {}

    // ---- expressions ---------------------------------------------------------------------------------------------------------

    static Ir.Expr n(int v) {
        return new Ir.Const(Ir.Type.I, Integer.toString(v));
    }

    static Ir.Expr nul(String arrayType) {
        return new Ir.Const(Ir.Type.valueOf(arrayType), "null");
    }

    static Ir.Expr v(String x) {
        return new Ir.Load(new Ir.LocalPlace(x));
    }

    static Ir.Expr len(String a) {
        return new Ir.Alen(new Ir.LocalPlace(a));
    }

    static Ir.Expr bin(Ir.BinOp op, Ir.Expr l, Ir.Expr r) {
        return new Ir.Binop(op, l, r);
    }

    static Ir.Expr add(Ir.Expr l, Ir.Expr r) {
        return bin(Ir.BinOp.iadd, l, r);
    }

    static Ir.Expr sub(Ir.Expr l, Ir.Expr r) {
        return bin(Ir.BinOp.isub, l, r);
    }

    static Ir.Expr and(Ir.Expr l, Ir.Expr r) {
        return bin(Ir.BinOp.iand, l, r);
    }

    static Ir.Expr conv(Ir.ConvOp op, Ir.Expr e) {
        return new Ir.Conv(op, e);
    }

    static Ir.Cond cmp(Ir.CmpOp op, Ir.Expr l, Ir.Expr r) {
        return new Ir.Cmp(op, l, r);
    }

    static Ir.Cond lt(Ir.Expr l, Ir.Expr r) {
        return cmp(Ir.CmpOp.icmplt, l, r);
    }

    static Ir.Cond ne(Ir.Expr l, Ir.Expr r) {
        return cmp(Ir.CmpOp.icmpne, l, r);
    }

    static Ir.Cond eq(Ir.Expr l, Ir.Expr r) {
        return cmp(Ir.CmpOp.icmpeq, l, r);
    }

    static Ir.Cond isNull(String x) {
        return new Ir.NullCmp(Ir.NullOp.isnull, v(x));
    }

    static Ir.Cond notNull(String x) {
        return new Ir.NullCmp(Ir.NullOp.notnull, v(x));
    }

    /** A condition on the constant {@code null} (what a lifter writes for a test that it can see through). */
    static Ir.Cond nullIsNull(String arrayType) {
        return new Ir.NullCmp(Ir.NullOp.isnull, nul(arrayType));
    }

    static Ir.Cond nullIsNotNull(String arrayType) {
        return new Ir.NullCmp(Ir.NullOp.notnull, nul(arrayType));
    }

    // ---- statements: each is a Code or a list of them; `seq` flattens ------------------------------------------------------------

    @SuppressWarnings("unchecked")
    static List<Ir.Code> seq(Object... parts) {
        List<Ir.Code> out = new ArrayList<>();
        for (Object p : parts) {
            if (p instanceof Ir.Code c) {
                out.add(c);
            } else if (p instanceof List<?> l) {
                out.addAll(seq(l.toArray()));
            } else {
                throw new IllegalArgumentException("not a statement: " + p);
            }
        }
        return out;
    }

    static Ir.Code set(String x, Ir.Expr e) {
        return new Ir.Assign(x, e, Optional.empty());
    }

    static Ir.Code setNull(String x, String arrayType) {
        return set(x, nul(arrayType));
    }

    /** {@code x = y}, both references. */
    static Ir.Code copy(String x, String y) {
        return set(x, v(y));
    }

    /** {@code x = a[i]}: {@code check.nonnull a}, {@code check.index a i}, the heap read. */
    static List<Ir.Code> get(String x, String a, Ir.Expr i) {
        Ir.Place place = new Ir.ElemPlace(new Ir.LocalPlace(a), i);
        return seq(nonnull(a), new Ir.CheckIndex(new Ir.LocalPlace(a), i, Optional.empty()), set(x, new Ir.Load(place)));
    }

    /** {@code a[i] = v}: the two checks and the store. */
    static List<Ir.Code> put(String a, Ir.Expr i, Ir.Expr v) {
        Ir.ElemPlace place = new Ir.ElemPlace(new Ir.LocalPlace(a), i);
        return seq(nonnull(a), new Ir.CheckIndex(new Ir.LocalPlace(a), i, Optional.empty()), new Ir.Store(place, v, Optional.empty()));
    }

    /** {@code a[i] = t} for a row {@code t}. */
    static List<Ir.Code> putRow(String a, Ir.Expr i, String t) {
        return put(a, i, v(t));
    }

    /** {@code a[i] = null} for a row. */
    static List<Ir.Code> putNull(String a, Ir.Expr i, String rowType) {
        return put(a, i, nul(rowType));
    }

    /** {@code x = new T[n]}: {@code check.newsize n}, the allocation. {@code type} is the one-dimensional array type. */
    static List<Ir.Code> newArr(String x, String type, Ir.Expr n) {
        return seq(new Ir.CheckNewSize(n, Optional.empty()), set(x, new Ir.NewArray(Ir.Type.valueOf(type), n)));
    }

    /** {@code x = new T[n][m]…}: a check for each count, then the {@code multianewarray}. */
    static List<Ir.Code> newArrN(String x, String type, Ir.Expr... counts) {
        List<Object> parts = new ArrayList<>();
        for (Ir.Expr c : counts) {
            parts.add(new Ir.CheckNewSize(c, Optional.empty()));
        }
        parts.add(set(x, new Ir.MultiNewArray(Ir.Type.valueOf(type), Arrays.asList(counts))));
        return seq(parts.toArray());
    }

    static Ir.Code nonnull(String x) {
        return new Ir.CheckNonNull(new Ir.LocalPlace(x), Optional.empty());
    }

    static Ir.Code ret(Ir.Expr e) {
        return new Ir.Return(e, Optional.empty());
    }

    static Ir.Code retVoid() {
        return new Ir.ReturnVoid(Optional.empty());
    }

    /** {@code return x} for a reference. */
    static Ir.Code retRef(String x) {
        return ret(v(x));
    }

    static Ir.Code iff(Ir.Cond c, List<Ir.Code> then, List<Ir.Code> els) {
        return new Ir.If(c, then, els, Optional.empty());
    }

    static Ir.Code iff(Ir.Cond c, List<Ir.Code> then) {
        return iff(c, then, List.of());
    }

    static Ir.Code loop(int id, Object... body) {
        return new Ir.Loop(id, seq(body));
    }

    static Ir.Code block(int id, Object... body) {
        return new Ir.Block(id, seq(body));
    }

    static Ir.Code brk(int target) {
        return new Ir.Break(target);
    }

    static Ir.Code cont(int target) {
        return new Ir.Continue(target);
    }

    static Ir.Code outlined(int outline) {
        return new Ir.Outlined(outline);
    }

    static Ir.Code callStmt(String target, Ir.Expr... args) {
        return new Ir.CallStmt(new Ir.Call(target, Arrays.asList(args)), Optional.empty());
    }

    static Ir.Code setCall(String x, String target, Ir.Expr... args) {
        return new Ir.AssignCall(x, new Ir.Call(target, Arrays.asList(args)), Optional.empty());
    }

    static Ir.Code instanceCall(String target, Ir.Dispatch dispatch, Ir.Expr... args) {
        return new Ir.CallStmt(new Ir.Call(target, Arrays.asList(args), Optional.of(dispatch)), Optional.empty());
    }

    static Ir.Code setInstanceCall(String x, String target, Ir.Dispatch dispatch, Ir.Expr... args) {
        return new Ir.AssignCall(x, new Ir.Call(target, Arrays.asList(args), Optional.of(dispatch)), Optional.empty());
    }

    // ---- objects (M4-T1d): classes, fields, new, throw ----------------------------------------------------------------------------

    /** {@code null} of the class type {@code classType} (a descriptor such as {@code Lp/Box;}). */
    static Ir.Expr nulC(String classType) {
        return nul(classType);
    }

    private static Ir.Place fieldPlace(String base, String cls, String field) {
        return new Ir.FieldPlace(new Ir.LocalPlace(base), cls, field);
    }

    /** {@code x = base.field}: {@code check.nonnull base}, the heap read. */
    static List<Ir.Code> getF(String x, String base, String cls, String field) {
        return seq(nonnull(base), set(x, new Ir.Load(fieldPlace(base, cls, field))));
    }

    /** {@code base.field = v}: {@code check.nonnull base}, the store. */
    static List<Ir.Code> putF(String base, String cls, String field, Ir.Expr v) {
        return seq(nonnull(base), new Ir.Store(fieldPlace(base, cls, field), v, Optional.empty()));
    }

    /** {@code x = new cls}: the allocation (no constructor call: the lifter writes one, and a call of M4 is M4-T2b's). */
    static Ir.Code newObj(String x, String cls) {
        return set(x, new Ir.New(cls));
    }

    static Ir.Code thr(String cls) {
        return new Ir.Throw(cls, Optional.empty());
    }

    static Ir.FieldRecord fld(String name, String type, boolean isFinal) {
        return new Ir.FieldRecord(name, type, isFinal, false, false);
    }

    static Ir.ClassRecord cls(String name, Ir.ClassKind kind, String superName, Ir.FieldRecord... fields) {
        return new Ir.ClassRecord(name, kind, superName, Arrays.asList(fields));
    }

    /** A final class that extends {@code Object}. */
    static Ir.ClassRecord finalCls(String name, Ir.FieldRecord... fields) {
        return cls(name, Ir.ClassKind.FINAL, "java.lang.Object", fields);
    }

    /** The descriptor {@code L<name>;} of a class. */
    static String desc(String cls) {
        return "L" + cls.replace('.', '/') + ";";
    }

    /** An instance method of {@code cls}: the receiver {@code this} first. */
    static M inst(String cls, String name) {
        return M.of(cls, name).p("this", desc(cls)).instance();
    }

    /** A constructor of {@code cls}: an instance method named {@code <init>} that returns {@code V}. */
    static M ctor(String cls) {
        return inst(cls, "<init>");
    }

    /** A static method of the class {@code G} (the one of the examples of section 11). */
    static M g(String name) {
        return M.of("p.G", name);
    }

    /**
     * A document of {@code methods} and, of the class records in {@code universe}, those that V-CLS-2 asks for: the classes that a method names (a
     * type, a {@code const}, a {@code field} place, a {@code new}, a {@code throw}) and what they reach by their {@code super} and the types of their
     * fields, and by rule 4 (the subclasses of an object class of kind class). The records are sorted by name, as 2.1 asks.
     * A test passes the same universe each time and writes only the methods.
     */
    static Ir.Document doc(List<Ir.ClassRecord> universe, M... methods) {
        List<Ir.Method> ms = new ArrayList<>(Arrays.stream(methods).map(M::build).toList());
        ms.sort(Comparator.comparing(Ir.Method::id, Scan.BYTES));
        Map<String, Ir.ClassRecord> byName = new LinkedHashMap<>();
        universe.forEach(c -> byName.put(c.name(), c));
        Set<String> named = new LinkedHashSet<>();
        for (Ir.Method m : ms) {
            if (m instanceof Ir.Lifted l) {
                l.params().forEach(p -> typeName(p.type(), named));
                typeName(l.ret().type(), named);
                l.locals().forEach(x -> typeName(x.type(), named));
                names(l.code(), named);
                l.outlines().forEach(o -> names(o.body(), named));
            }
        }
        List<String> work = new ArrayList<>(named);
        Set<String> reached = new LinkedHashSet<>();
        while (!work.isEmpty()) {
            String n = work.remove(work.size() - 1);
            Ir.ClassRecord c = byName.get(n);
            if (c == null || !reached.add(n)) {
                continue;
            }
            work.add(c.superName());
            if (c.kind() == Ir.ClassKind.CLASS) {
                universe.stream().filter(sub -> sub.superName().equals(n)).forEach(sub -> work.add(sub.name()));
            }
            for (Ir.FieldRecord f : c.fields()) {
                if (Ir.Type.of(f.type()).orElse(null) instanceof Ir.ClassType t) {
                    work.add(t.name());
                }
            }
        }
        List<Ir.ClassRecord> cs = new ArrayList<>(reached.stream().map(byName::get).toList());
        cs.sort(Comparator.comparing(Ir.ClassRecord::name, Scan.BYTES));
        return new Ir.Document(ms, cs);
    }

    private static void typeName(Ir.Type t, Set<String> out) {
        if (t instanceof Ir.ClassType c) {
            out.add(c.name());
        }
    }

    private static void names(List<Ir.Code> stmts, Set<String> out) {
        for (Ir.Code c : stmts) {
            switch (c) {
                case Ir.Assign x -> expr(x.value(), out);
                case Ir.Store x -> {
                    place(x.place(), out);
                    expr(x.value(), out);
                }
                case Ir.CheckNonNull x -> place(x.place(), out);
                case Ir.Return x -> expr(x.value(), out);
                case Ir.Throw x -> out.add(x.className());
                case Ir.If x -> {
                    if (x.cond() instanceof Ir.NullCmp n) {
                        expr(n.arg(), out);
                    }
                    names(x.then(), out);
                    names(x.els(), out);
                }
                case Ir.Switch x -> {
                    x.cases().forEach(k -> names(k.body(), out));
                    names(x.dflt(), out);
                }
                case Ir.Loop x -> names(x.body(), out);
                case Ir.Block x -> names(x.body(), out);
                default -> { }
            }
        }
    }

    private static void expr(Ir.Expr e, Set<String> out) {
        switch (e) {
            case Ir.Const k -> typeName(k.type(), out);
            case Ir.New n -> out.add(n.className());
            case Ir.Load l -> place(l.place(), out);
            default -> { }
        }
    }

    private static void place(Ir.Place p, Set<String> out) {
        if (p instanceof Ir.FieldPlace f) {
            out.add(f.className());
        }
    }

    static Checked check(List<Ir.ClassRecord> universe, M... methods) {
        return check(doc(universe, methods));
    }

    static Ir.Code divCheck(Ir.Expr e) {
        return new Ir.CheckDivisor(e, Optional.empty());
    }

    static Ir.Code sw(Ir.Expr selector, List<Ir.Case> cases, List<Ir.Code> dflt) {
        return new Ir.Switch(selector, cases, dflt, Optional.empty());
    }

    static Ir.Case kase(List<Ir.Code> body, int... keys) {
        return new Ir.Case(Arrays.stream(keys).boxed().toList(), body);
    }

    /** The statements of {@code parts}, each of them (not what it holds) given the source line {@code line}. */
    static List<Ir.Code> at(int line, Object... parts) {
        List<Ir.Code> out = new ArrayList<>();
        for (Ir.Code c : seq(parts)) {
            out.add(withLine(c, line));
        }
        return out;
    }

    static Ir.Code withLine(Ir.Code c, int line) {
        Optional<Integer> l = Optional.of(line);
        return switch (c) {
            case Ir.Assign x -> new Ir.Assign(x.local(), x.value(), l);
            case Ir.CheckDivisor x -> new Ir.CheckDivisor(x.divisor(), l);
            case Ir.Return x -> new Ir.Return(x.value(), l);
            case Ir.ReturnVoid x -> new Ir.ReturnVoid(l);
            case Ir.Store x -> new Ir.Store(x.place(), x.value(), l);
            case Ir.CheckNonNull x -> new Ir.CheckNonNull(x.place(), l);
            case Ir.CheckIndex x -> new Ir.CheckIndex(x.array(), x.index(), l);
            case Ir.CheckNewSize x -> new Ir.CheckNewSize(x.length(), l);
            case Ir.CallStmt x -> new Ir.CallStmt(x.call(), l);
            case Ir.AssignCall x -> new Ir.AssignCall(x.local(), x.call(), l);
            case Ir.If x -> new Ir.If(x.cond(), x.then(), x.els(), l);
            case Ir.Switch x -> new Ir.Switch(x.selector(), x.cases(), x.dflt(), l);
            default -> c;
        };
    }

    // ---- methods and documents ---------------------------------------------------------------------------------------------------

    /** A lifted method under construction: parameters, declared locals, return type, body, outlines. */
    static final class M {
        private final String cls;
        private final String name;
        private final List<Ir.Param> params = new ArrayList<>();
        private final Map<String, Ir.Type> declared = new LinkedHashMap<>();
        private String ret = "V";
        private boolean instance;
        private List<Ir.Code> body = List.of();
        private final List<Ir.Outline> outlines = new ArrayList<>();

        private M(String cls, String name) {
            this.cls = cls;
            this.name = name;
        }

        static M of(String cls, String name) {
            return new M(cls, name);
        }

        M p(String pname, String type) {
            params.add(new Ir.Param(pname, Ir.Type.valueOf(type), false, false));
            return this;
        }

        M local(String lname, String type) {
            declared.put(lname, Ir.Type.valueOf(type));
            return this;
        }

        M ret(String type) {
            this.ret = type;
            return this;
        }

        M body(Object... parts) {
            this.body = seq(parts);
            return this;
        }

        M outline(int id, Object... parts) {
            outlines.add(new Ir.Outline(id, seq(parts)));
            return this;
        }

        /** An instance method: its first parameter is the receiver, which the descriptor of the id does not have (V-SIG-1). */
        M instance() {
            this.instance = true;
            return this;
        }

        String id() {
            StringBuilder sb = new StringBuilder(cls).append('#').append(name).append('(');
            params.stream().skip(instance ? 1 : 0).forEach(p -> sb.append(p.type().descriptor()));
            return sb.append(')').append(ret).toString();
        }

        Ir.Lifted build() {
            // V-BOOL-1 (c): a copy of each parameter of type Z, B, S or C, in parameter order, at the start of the body.
            List<Ir.Code> all = new ArrayList<>();
            for (Ir.Param p : params) {
                Ir.ConvOp op = switch (p.type().descriptor()) {
                    case "Z" -> Ir.ConvOp.ofBool;
                    case "B" -> Ir.ConvOp.ofByte;
                    case "S" -> Ir.ConvOp.ofShort;
                    case "C" -> Ir.ConvOp.ofChar;
                    default -> null;
                };
                if (op != null) {
                    all.add(set(p.name() + "_c", conv(op, v(p.name()))));
                    declared.put(p.name() + "_c", Ir.Type.I);
                }
            }
            all.addAll(body);
            // V-LOC-1: the locals other than parameters, in the order of the first assignment in the text of the method.
            Set<String> assigned = new LinkedHashSet<>();
            assigned(all, assigned);
            for (Ir.Outline o : outlines) {
                assigned(o.body(), assigned);
            }
            Set<String> paramNames = new LinkedHashSet<>();
            params.forEach(p -> paramNames.add(p.name()));
            List<Ir.Local> locals = new ArrayList<>();
            for (String a : assigned) {
                if (paramNames.contains(a)) {
                    continue;
                }
                Ir.Type t = declared.get(a);
                if (t == null) {
                    throw new IllegalStateException(id() + ": the local " + a + " is assigned and not declared");
                }
                locals.add(new Ir.Local(a, t));
            }
            return new Ir.Lifted(id(), Ir.Compiler.javac, params, new Ir.Ret(Ir.Type.valueOf(ret), false, false), locals, all, outlines);
        }

        private static void assigned(List<Ir.Code> stmts, Set<String> out) {
            for (Ir.Code c : stmts) {
                switch (c) {
                    case Ir.Assign x -> out.add(x.local());
                    case Ir.AssignCall x -> out.add(x.local());
                    case Ir.If x -> {
                        assigned(x.then(), out);
                        assigned(x.els(), out);
                    }
                    case Ir.Switch x -> {
                        x.cases().forEach(k -> assigned(k.body(), out));
                        assigned(x.dflt(), out);
                    }
                    case Ir.Loop x -> assigned(x.body(), out);
                    case Ir.Block x -> assigned(x.body(), out);
                    default -> { }
                }
            }
        }
    }

    static M m(String name) {
        return M.of("p.A", name);
    }

    /** A refused method of the lifter, with the reasons given as {@code CODE}, {@code CODE:detail}, optionally {@code @at}. */
    static Ir.Refused refused(String id, Ir.Reason... reasons) {
        return new Ir.Refused(id, Ir.Compiler.javac, Arrays.asList(reasons));
    }

    static Ir.Reason reason(String code, String detail, Integer at, Integer line) {
        return new Ir.Reason(code, Optional.ofNullable(detail), Optional.ofNullable(at), Optional.ofNullable(line));
    }

    /** A document of {@code methods}, in the order of the ids ({@code docs/ir-spec.md} 2.1). */
    static Ir.Document doc(Ir.Method... methods) {
        List<Ir.Method> ms = new ArrayList<>(Arrays.asList(methods));
        ms.sort(Comparator.comparing(Ir.Method::id, Scan.BYTES));
        return new Ir.Document(ms);
    }

    static Ir.Document doc(M... methods) {
        return doc(Arrays.stream(methods).map(M::build).toArray(Ir.Method[]::new));
    }

    // ---- running and judging -----------------------------------------------------------------------------------------------------

    static void assertCallableAssumptions(Checked checked) {
        for (Manifest.Entry entry : checked.manifest().methods()) {
            if (entry instanceof Manifest.Accepted accepted) {
                assertEquals(accepted.assumes(), checked.callable().get(entry.id()).assumes(), entry.id());
            }
        }
    }

    static Checked check(Ir.Document d) {
        try {
            Checked checked = OwnChecker.check(d);
            assertCallableAssumptions(checked);
            return checked;
        } catch (achates.ir.IrException e) {
            return fail("the document is not valid:\n" + e.errors().stream().map(Object::toString).reduce("", (a, b) -> a + "\n" + b));
        } catch (OwnException e) {
            return fail("no manifest: " + e.getMessage());
        }
    }

    static Checked check(M... methods) {
        return check(doc(methods));
    }

    static Manifest.Accepted accepted(Checked c, String id) {
        return c.accepted(id).orElseGet(() -> fail(id + " is not accepted: " + c.rejected(id).map(r -> reasons(r.reasons())).orElse("not in the document")));
    }

    /** The reasons as {@code CODE}, {@code CODE:detail}, with {@code @line} when there is one, in the order of the entry. */
    static List<String> reasons(Checked c, String id) {
        Manifest.Rejected r = c.rejected(id).orElseGet(() -> fail(id + " is not rejected: " + c.accepted(id).map(a -> "accepted").orElse("not in the document")));
        return reasonList(r.reasons());
    }

    private static String reasons(List<Ir.Reason> rs) {
        return reasonList(rs).toString();
    }

    static List<String> reasonList(List<Ir.Reason> rs) {
        List<String> out = new ArrayList<>();
        for (Ir.Reason r : rs) {
            out.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "#" + a).orElse("") + r.line().map(l -> "@" + l).orElse(""));
        }
        return out;
    }

    static void assertAccepted(Checked c, String id) {
        accepted(c, id);
    }

    static void assertRejected(Checked c, String id, String... expected) {
        assertEquals(Arrays.asList(expected), reasons(c, id), id);
    }

    /** Accepted, with the summary: the parameters read and written. */
    static void assertSummary(Checked c, String id, List<String> reads, List<String> writes) {
        Manifest.Accepted a = accepted(c, id);
        assertEquals(reads, a.reads(), id + " reads");
        assertEquals(writes, a.writes(), id + " writes");
        assertEquals(writes, a.returns().updated(), id + " returns.updated");
    }

    static String text(Checked c) {
        return new String(c.manifestBytes(), StandardCharsets.UTF_8);
    }

    static void assertTrueMsg(boolean b, String msg) {
        assertTrue(b, msg);
    }
}
