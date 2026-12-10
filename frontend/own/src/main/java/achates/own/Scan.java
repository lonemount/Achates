package achates.own;

import achates.ir.Ir;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.SortedSet;
import java.util.TreeMap;
import java.util.TreeSet;

/**
 * What the checker reads off the IR of a method with no analysis ({@code docs/ownership.md} sections 8 and 5): its callees, its hazards, the numbers of
 * its allocation statements, the class types of its constants. Every statement counts, whatever the state of the analysis at it (a statement in {@code ⊥} included), and the body and the
 * body of each outline are read once each, so the outlines are not followed.
 */
final class Scan {
    /** A {@code call} of the IR: its target, and the line of the statement that holds it. */
    record Call(String target, Optional<Integer> line) {}

    /** The flags of {@code docs/ownership.md} section 8, "Hazards", in the order that the manifest writes them. */
    enum Hazard {
        SHIFT("shift"),
        DIVISION("division"),
        NARROWING("narrowing"),
        NARROW_ARRAY("narrow-array"),
        NARROW_FIELD("narrow-field");

        final String word;

        Hazard(String word) {
            this.word = word;
        }
    }

    /** UTF-8 bytes, unsigned: the order of {@code docs/ir-spec.md} 2.1 and of {@code callees}. */
    static final Comparator<String> BYTES = (a, b) -> Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));

    final List<Call> calls = new ArrayList<>();
    /** At least one call has dispatch cha, reachable or not (section 8, assumes). */
    boolean cha;
    /** Syntactic tag/narrow flag; the manifest uses the named-node trigger of promise v4. */
    boolean closedTree;
    final EnumSet<Hazard> hazards = EnumSet.noneOf(Hazard.class);
    /**
     * The number of each allocation statement (newarray, multianewarray, new, or a call with an array or object result), by address,
     * in text order (section 5.1, rule 6). Dropped results consume a number even though no local keeps their root.
     */
    final Map<StmtAddr, Integer> allocations = new HashMap<>();
    /** The class types that a {@code const} of the method has ({@code null} of a class type), in order of first occurrence. */
    final Set<Ir.ClassType> constClasses = new LinkedHashSet<>();
    /** The class seeds of N (section 8, assumes, item 7); const types are deliberately absent. */
    final Set<String> namedClasses = new LinkedHashSet<>();
    /** Every static triple read in the method text, including dead code and outlines (M5, section 6). */
    final Set<Ir.FieldKey> staticReads = new LinkedHashSet<>();

    private final Map<String, Ir.Type> types;
    private final TypeClasses classes;

    private Scan(Map<String, Ir.Type> types, TypeClasses classes) {
        this.types = types;
        this.classes = classes;
    }

    static Scan of(Ir.Lifted m, Map<String, Ir.Type> types, TypeClasses classes) {
        Scan s = new Scan(types, classes);
        types.values().forEach(s::nameType);
        s.nameType(m.ret().type());
        if (m.hasReceiver()) {
            s.namedClasses.add(m.id().substring(0, m.id().indexOf('#')));
        }
        s.list(m.code(), StmtAddr.list(-1));
        for (Ir.Outline o : m.outlines()) {
            s.list(o.body(), StmtAddr.list(o.id()));
        }
        return s;
    }

    /** The targets of the calls, ascending by the bytes of the ids, each once. */
    SortedSet<String> callees() {
        SortedSet<String> out = new TreeSet<>(BYTES);
        calls.forEach(c -> out.add(c.target()));
        return out;
    }

    private void list(List<Ir.Code> stmts, StmtAddr listAddr) {
        for (int i = 0; i < stmts.size(); i++) {
            stmt(stmts.get(i), listAddr.at(i));
        }
    }

    private void stmt(Ir.Code s, StmtAddr a) {
        switch (s) {
            case Ir.Assign x -> {
                closedTree |= x.narrow();
                if (x.value() instanceof Ir.NewArray || x.value() instanceof Ir.MultiNewArray || x.value() instanceof Ir.New) {
                    allocations.put(a, allocations.size());
                }
                expr(x.value());
            }
            case Ir.CheckDivisor c -> {
                hazards.add(Hazard.DIVISION);
                expr(c.divisor());
            }
            case Ir.Return r -> expr(r.value());
            case Ir.ReturnVoid r -> { }
            case Ir.Store st -> {
                place(st.place());
                expr(st.value());
            }
            case Ir.CheckNonNull c -> { }
            case Ir.CheckIndex c -> {
                expr(c.index());
            }
            case Ir.CheckNewSize c -> expr(c.length());
            case Ir.Throw t -> { }
            case Ir.CallStmt c -> {
                // Validated ids exclude parentheses in name components (IR 2.2), so ')' ends the parameter descriptor.
                String target = c.call().target();
                Ir.Type result = Ir.Type.valueOf(target.substring(target.indexOf(')') + 1));
                if (result.isReference()) {
                    allocations.put(a, allocations.size());
                }
                call(c.call(), c.line());
            }
            case Ir.AssignCall c -> {
                if (types.get(c.local()).isReference()) {
                    allocations.put(a, allocations.size());
                }
                call(c.call(), c.line());
            }
            case Ir.If i -> {
                switch (i.cond()) {
                    case Ir.Cmp c -> {
                        expr(c.left());
                        expr(c.right());
                    }
                    case Ir.NullCmp c -> expr(c.arg());
                }
                list(i.then(), a.in(0));
                list(i.els(), a.in(1));
            }
            case Ir.Switch sw -> {
                expr(sw.selector());
                for (int k = 0; k < sw.cases().size(); k++) {
                    list(sw.cases().get(k).body(), a.in(k));
                }
                list(sw.dflt(), a.in(sw.cases().size()));
            }
            case Ir.Loop l -> list(l.body(), a.in(0));
            case Ir.Block b -> list(b.body(), a.in(0));
            case Ir.Break b -> { }
            case Ir.Continue c -> { }
            case Ir.Outlined o -> { }
        }
    }

    private void call(Ir.Call c, Optional<Integer> line) {
        calls.add(new Call(c.target(), line));
        cha |= c.dispatch().orElse(null) == Ir.Dispatch.cha;
        c.args().forEach(this::expr);
    }

    private void place(Ir.Place p) {
        if (p instanceof Ir.StaticPlace s) {
            staticReads.add(s.key());
        }
        if (p instanceof Ir.ElemPlace e) {
            // An element of type Z, B, S or C: the array local has the type [Z, [B, [S or [C. The read of a row of a [[B is the read of an
            // element of type [B, which is no such element (section 8, "Hazards").
            if (types.get(Exprs.local(e.array())) instanceof Ir.ArrayType t && t.element() instanceof Ir.Prim leaf && leaf.isNarrow()) {
                hazards.add(Hazard.NARROW_ARRAY);
            }
            expr(e.index());
        } else if (p instanceof Ir.FieldPlace f) {
            // A field of type Z, B, S or C: the putfield narrowing of D10 is the operation that tends to be modeled wrongly (section 8, "Hazards").
            if (classes.fieldType(f.className(), f.name()) instanceof Ir.Prim leaf && leaf.isNarrow()) {
                hazards.add(Hazard.NARROW_FIELD);
            }
        }
    }

    private void expr(Ir.Expr e) {
        switch (e) {
            case Ir.Test t -> { closedTree = true; expr(t.arg()); }
            case Ir.Const c -> {
                if (c.type() instanceof Ir.ClassType t) {
                    constClasses.add(t);
                }
            }
            case Ir.Load l -> place(l.place());
            case Ir.Unop u -> expr(u.arg());
            case Ir.Binop b -> {
                switch (b.op()) {
                    case ishl, ishr, iushr, lshl, lshr, lushr -> hazards.add(Hazard.SHIFT);
                    case idiv, irem, ldiv, lrem -> hazards.add(Hazard.DIVISION);
                    default -> { }
                }
                expr(b.left());
                expr(b.right());
            }
            case Ir.Conv c -> {
                switch (c.op()) {
                    case l2i, i2b, i2s, i2c, toByte, toShort, toChar -> hazards.add(Hazard.NARROWING);
                    default -> { }
                }
                expr(c.arg());
            }
            case Ir.Alen a -> { }
            case Ir.NewArray n -> expr(n.length());
            case Ir.MultiNewArray m -> m.lengths().forEach(this::expr);
            case Ir.New n -> namedClasses.add(n.className());
        }
    }

    private void nameType(Ir.Type t) {
        if (t instanceof Ir.ClassType c) {
            namedClasses.add(c.name());
        }
    }

    /** The second closed_world trigger, using this scan's document-wide class records and field closure. */
    boolean namesLeaf() {
        return classes.namesLeaf(namedClasses);
    }

    /** Promise v4's named-node trigger; no closure over a variant's superclasses. */
    boolean namesNode() {
        return classes.namesNode(namedClasses);
    }

    /** The types of a method's parameters and locals, by name. */
    static Map<String, Ir.Type> typesOf(Ir.Lifted m) {
        Map<String, Ir.Type> t = new TreeMap<>();
        m.ordinaryParams().forEach(p -> t.put(p.name(), p.type()));
        m.locals().forEach(l -> t.put(l.name(), l.type()));
        return t;
    }

    /** Which flags a method has, as the words of the manifest in order. */
    List<String> hazardWords() {
        List<String> out = new ArrayList<>();
        Set<Hazard> h = hazards;
        for (Hazard x : Hazard.values()) {
            if (h.contains(x)) {
                out.add(x.word);
            }
        }
        return out;
    }
}
