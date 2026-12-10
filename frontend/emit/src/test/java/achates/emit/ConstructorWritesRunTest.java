package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.own.OwnChecker;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Test;

/** Constructor returns, bridge posts and chained calls preserve multiple written arguments. */
class ConstructorWritesRunTest {
    private static final Optional<Integer> LINE = Optional.empty();
    private static final Ir.Type C = Ir.Type.valueOf("Lp/C;");
    private static final Ir.Type H = Ir.Type.valueOf("Lp/H;");
    private static final Ir.Type BOX = Ir.Type.valueOf("Lp/Box;");
    private static final Ir.Type ROW = Ir.Type.valueOf("[I");
    private static final String CTOR = "p.C#<init>([ILp/H;I)V";
    private static final String CHAIN = "p.C#<init>([ILp/H;II)V";

    private static Ir.LocalPlace place(String name) { return new Ir.LocalPlace(name); }
    private static Ir.Load load(String name) { return new Ir.Load(place(name)); }
    private static Ir.Const number(int n) { return new Ir.Const(Ir.Type.I, Integer.toString(n)); }
    private static Ir.CheckNonNull nonnull(String name) { return new Ir.CheckNonNull(place(name), LINE); }
    private static Ir.FieldPlace field(String base, String cls, String name) { return new Ir.FieldPlace(place(base), cls, name); }
    private static Ir.ElemPlace slot(String base) { return new Ir.ElemPlace(place(base), number(0)); }
    private static Ir.Param param(String name, Ir.Type type) { return new Ir.Param(name, type, false, false); }
    private static Ir.Code call(String target, Ir.Expr... args) {
        return new Ir.CallStmt(new Ir.Call(target, List.of(args), Optional.of(Ir.Dispatch.exact)), LINE);
    }
    private static Ir.ClassRecord cls(String name, String... fields) {
        List<Ir.FieldRecord> fs = new ArrayList<>();
        for (int i = 0; i < fields.length; i += 2) fs.add(new Ir.FieldRecord(fields[i], fields[i + 1], false, false, false));
        return new Ir.ClassRecord(name, Ir.ClassKind.FINAL, "java.lang.Object", fs);
    }

    private static Ir.Document document() {
        List<Ir.Param> params = List.of(param("this", C), param("w", ROW), param("h", H), param("v", Ir.Type.I));
        Ir.Lifted ctor = new Ir.Lifted(CTOR, Ir.Compiler.javac, params, new Ir.Ret(Ir.Type.V, false, false), List.of(), List.of(
                nonnull("w"), new Ir.CheckIndex(place("w"), number(0), LINE), new Ir.Store(slot("w"), load("v"), LINE),
                nonnull("h"), new Ir.Store(field("h", "p.H", "y"), new Ir.Binop(Ir.BinOp.iadd, load("v"), number(1)), LINE),
                nonnull("this"), new Ir.Store(field("this", "p.C", "x"), load("v"), LINE), new Ir.ReturnVoid(LINE)));
        List<Ir.Param> chainParams = new ArrayList<>(params);
        chainParams.add(param("unused", Ir.Type.I));
        Ir.Lifted chain = new Ir.Lifted(CHAIN, Ir.Compiler.javac, chainParams, new Ir.Ret(Ir.Type.V, false, false), List.of(),
                List.of(nonnull("this"), call(CTOR, load("this"), load("w"), load("h"), load("v")), new Ir.ReturnVoid(LINE)));
        Ir.Lifted caller = new Ir.Lifted("p.C#use(Lp/Box;I)I", Ir.Compiler.javac,
                List.of(param("box", BOX), param("v", Ir.Type.I)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("w", ROW), new Ir.Local("h", H), new Ir.Local("c", C),
                        new Ir.Local("x", Ir.Type.I), new Ir.Local("y", Ir.Type.I), new Ir.Local("z", Ir.Type.I)), List.of(
                nonnull("box"), new Ir.Assign("w", new Ir.Load(field("box", "p.Box", "w")), LINE),
                nonnull("box"), new Ir.Assign("h", new Ir.Load(field("box", "p.Box", "h")), LINE),
                new Ir.Assign("c", new Ir.New("p.C"), LINE), nonnull("c"),
                call(CHAIN, load("c"), load("w"), load("h"), load("v"), number(0)),
                nonnull("w"), new Ir.CheckIndex(place("w"), number(0), LINE), new Ir.Assign("x", new Ir.Load(slot("w")), LINE),
                nonnull("h"), new Ir.Assign("y", new Ir.Load(field("h", "p.H", "y")), LINE),
                nonnull("c"), new Ir.Assign("z", new Ir.Load(field("c", "p.C", "x")), LINE),
                new Ir.Return(new Ir.Binop(Ir.BinOp.iadd, new Ir.Binop(Ir.BinOp.iadd, load("x"), load("y")), load("z")), LINE)));
        return new Ir.Document(List.of(ctor, chain, caller), List.of(
                cls("p.Box", "w", "[I", "h", "Lp/H;"), cls("p.C", "x", "I"), cls("p.H", "y", "I")));
    }

    @Test
    void constructorsAndTheirCallersReturnEveryWrittenTreeInParameterOrder() throws Exception {
        Ir.Document doc = document();
        var checked = OwnChecker.check(doc);
        for (Ir.Method m : doc.methods()) assertTrue(checked.accepted(m.id()).isPresent(), m.id() + ": " + checked.manifest());
        assertEquals(List.of("w", "h"), checked.accepted(CTOR).orElseThrow().writes());
        assertEquals(List.of("w", "h"), checked.accepted(CHAIN).orElseThrow().writes());
        assertEquals(List.of("box"), checked.accepted("p.C#use(Lp/Box;I)I").orElseThrow().writes());
        try (LeanScratch model = LeanScratch.build(LeanEmitter.emit(doc), 300)) {
            check(model, CTOR, "[[7,8],{\"y\":9},3]", "{\"x\":3}", "[[3,8],{\"y\":4}]");
            check(model, CHAIN, "[[7,8],{\"y\":9},3,0]", "{\"x\":3}", "[[3,8],{\"y\":4}]");
            check(model, "p.C#use(Lp/Box;I)I", "[{\"w\":[7,8],\"h\":{\"y\":9}},3]", "10", "[{\"w\":[3,8],\"h\":{\"y\":4}}]");
            check(model, CTOR, "[[],{\"y\":9},3]", null, null);
        }
    }

    private static void check(LeanScratch model, String id, String args, String value, String post) throws Exception {
        LeanScratch.Proc p = model.serve(id, List.of("{\"v\":\"achates-value/0.1\",\"args\":" + args + "}"));
        assertEquals(0, p.exit(), p.err());
        String expected = value == null ? "\"throw\":\"java.lang.ArrayIndexOutOfBoundsException\""
                : "\"ok\":" + value + ",\"post\":" + post;
        assertEquals("{\"v\":\"achates-value/0.1\"," + expected + "}\n", p.out());
    }
}
