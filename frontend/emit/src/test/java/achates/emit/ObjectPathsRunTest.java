package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.own.OwnChecker;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Test;

/** Hand-written IR pins field/index write-back and every narrow field operation. */
class ObjectPathsRunTest {
    private static final Optional<Integer> LINE = Optional.empty();
    private static final Ir.Type BOX = Ir.Type.valueOf("Lp/Box;");
    private static final Ir.Type CELL = Ir.Type.valueOf("Lp/Cell;");
    private static final Ir.Type NARROW = Ir.Type.valueOf("Lp/N;");
    private static final Ir.Type ARRAY = Ir.Type.valueOf("[[I");
    private static final Ir.Type ROW = Ir.Type.valueOf("[I");
    private static Ir.LocalPlace place(String name) { return new Ir.LocalPlace(name); }
    private static Ir.Load load(String name) { return new Ir.Load(place(name)); }
    private static Ir.Const number(int n) { return new Ir.Const(Ir.Type.I, Integer.toString(n)); }
    private static Ir.CheckNonNull nonnull(String name) { return new Ir.CheckNonNull(place(name), LINE); }
    private static Ir.FieldPlace field(String base, String cls, String name) { return new Ir.FieldPlace(place(base), cls, name); }
    private static Ir.ElemPlace slot(String base, int index) { return new Ir.ElemPlace(place(base), number(index)); }
    private static Ir.Assign readField(String target, String base, String cls, String name) { return new Ir.Assign(target, new Ir.Load(field(base, cls, name)), LINE); }
    private static Ir.Param param(String name, Ir.Type type) { return new Ir.Param(name, type, false, false); }
    private static Ir.Lifted method(String id, List<Ir.Param> params, List<Ir.Local> locals, List<Ir.Code> body) {
        return new Ir.Lifted(id, Ir.Compiler.javac, params, new Ir.Ret(Ir.Type.I, false, false), locals, body);
    }
    private static Ir.ClassRecord cls(String name, String... fields) {
        List<Ir.FieldRecord> fs = new ArrayList<>();
        for (int i = 0; i < fields.length; i += 2) fs.add(new Ir.FieldRecord(fields[i], fields[i + 1], false, false, false));
        return new Ir.ClassRecord(name, Ir.ClassKind.FINAL, "java.lang.Object", fs);
    }

    private static Ir.Document document() {
        Ir.Lifted fill = new Ir.Lifted("p.M#fill([I[II)V", Ir.Compiler.javac,
                List.of(param("a", ROW), param("b", ROW), param("v", Ir.Type.I)), new Ir.Ret(Ir.Type.V, false, false), List.of(),
                List.of(nonnull("a"), new Ir.CheckIndex(place("a"), number(0), LINE), new Ir.Store(slot("a", 0), load("v"), LINE),
                        nonnull("b"), new Ir.CheckIndex(place("b"), number(0), LINE),
                        new Ir.Store(slot("b", 0), new Ir.Binop(Ir.BinOp.iadd, load("v"), number(1)), LINE), new Ir.ReturnVoid(LINE)));
        Ir.Lifted pair = method("p.M#pair(Lp/Box;I)I", List.of(param("box", BOX), param("v", Ir.Type.I)),
                List.of(new Ir.Local("left", CELL), new Ir.Local("right", CELL), new Ir.Local("ma", ARRAY), new Ir.Local("mb", ARRAY),
                        new Ir.Local("a", ROW), new Ir.Local("b", ROW), new Ir.Local("x", Ir.Type.I), new Ir.Local("y", Ir.Type.I)),
                List.of(nonnull("box"), readField("left", "box", "p.Box", "left"), readField("right", "box", "p.Box", "right"),
                        nonnull("left"), readField("ma", "left", "p.Cell", "w"), nonnull("right"), readField("mb", "right", "p.Cell", "w"),
                        nonnull("ma"), new Ir.CheckIndex(place("ma"), number(0), LINE), new Ir.Assign("a", new Ir.Load(slot("ma", 0)), LINE),
                        nonnull("mb"), new Ir.CheckIndex(place("mb"), number(0), LINE), new Ir.Assign("b", new Ir.Load(slot("mb", 0)), LINE),
                        new Ir.CallStmt(new Ir.Call("p.M#fill([I[II)V", List.of(load("a"), load("b"), load("v"))), LINE),
                        nonnull("a"), new Ir.CheckIndex(place("a"), number(0), LINE), new Ir.Assign("x", new Ir.Load(slot("a", 0)), LINE),
                        nonnull("b"), new Ir.CheckIndex(place("b"), number(0), LINE), new Ir.Assign("y", new Ir.Load(slot("b", 0)), LINE),
                        new Ir.Return(new Ir.Binop(Ir.BinOp.iadd, load("x"), load("y")), LINE)));
        List<Ir.Code> body = new ArrayList<>();
        body.add(nonnull("n"));
        List<Ir.Local> locals = new ArrayList<>();
        for (String f : List.of("b", "s", "c", "z")) {
            body.add(new Ir.Store(field("n", "p.N", f), load("v"), LINE));
            locals.add(new Ir.Local(f, Ir.Type.I));
            body.add(readField(f, "n", "p.N", f));
        }
        Ir.Expr total = load("b");
        for (String f : List.of("s", "c", "z")) total = new Ir.Binop(Ir.BinOp.iadd, total, load(f));
        body.add(new Ir.Return(total, LINE));
        Ir.Lifted narrow = method("p.M#narrow(Lp/N;I)I", List.of(param("n", NARROW), param("v", Ir.Type.I)), locals, body);
        Ir.Lifted nullLocal = method("p.M#nullLocal()I", List.of(), List.of(new Ir.Local("n", NARROW)),
                List.of(new Ir.Assign("n", new Ir.Const(NARROW, "null"), LINE),
                        new Ir.If(new Ir.NullCmp(Ir.NullOp.isnull, load("n")), List.of(new Ir.Return(number(1), LINE)), List.of(new Ir.Return(number(0), LINE)), LINE)));
        return new Ir.Document(List.of(fill, narrow, nullLocal, pair), List.of(
                cls("p.Box", "left", "Lp/Cell;", "right", "Lp/Cell;"), cls("p.Cell", "w", "[[I"), cls("p.N", "b", "B", "s", "S", "c", "C", "z", "Z")));
    }

    @Test
    void siblingWriteBacksKeepBothUpdatesAndNarrowFieldsUseTheirWidths() throws Exception {
        Ir.Document doc = document();
        var checked = OwnChecker.check(doc);
        for (Ir.Method m : doc.methods()) assertTrue(checked.accepted(m.id()).isPresent(), m.id() + ": " + checked.manifest());
        Emitted emitted = LeanEmitter.emit(doc);
        try (LeanScratch model = LeanScratch.build(emitted, 300)) {
            check(model, "p.M#pair(Lp/Box;I)I",
                    "[{\"left\":{\"w\":[[1,2],[3]]},\"right\":{\"w\":[[4,5],[6]]}},9]",
                    "19", "[{\"left\":{\"w\":[[9,2],[3]]},\"right\":{\"w\":[[10,5],[6]]}}]");
            check(model, "p.M#narrow(Lp/N;I)I", "[{\"b\":0,\"s\":0,\"c\":0,\"z\":false},65535]",
                    "65534", "[{\"b\":-1,\"s\":-1,\"c\":65535,\"z\":true}]");
            check(model, "p.M#nullLocal()I", "[]", "1", "[]");
        }
    }

    private static void check(LeanScratch model, String id, String args, String value, String post) throws Exception {
        LeanScratch.Proc p = model.serve(id, List.of("{\"v\":\"achates-value/0.1\",\"args\":" + args + "}"));
        assertEquals(0, p.exit(), p.err());
        assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":" + value + ",\"post\":" + post + "}\n", p.out());
    }
}
