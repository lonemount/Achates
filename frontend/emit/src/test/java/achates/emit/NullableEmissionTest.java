package achates.emit;

import static achates.emit.Cf.*;
import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.own.Bound;
import achates.own.OwnChecker;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** E1–E3 on hand-set nullable documents, including execution of both presence cases. */
@Tag("fast")
class NullableEmissionTest {
    private static final Ir.Type ARR = Ir.Type.valueOf("[I");
    private static final Optional<Integer> LINE = Optional.empty();
    private static Ir.Code nn(String x) { return new Ir.CheckNonNull(new Ir.LocalPlace(x), LINE); }
    private static Ir.Expr nil() { return new Ir.Const(ARR, "null"); }
    private static Ir.Code done() { return new Ir.ReturnVoid(LINE); }
    private static Ir.Code iff(String x, List<Ir.Code> yes, List<Ir.Code> no) {
        return new Ir.If(new Ir.NullCmp(Ir.NullOp.isnull, v(x)), yes, no, LINE);
    }
    private static Ir.Code nz(List<Ir.Code> yes) {
        return new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpne, v("n"), i(0)), yes, List.of(), LINE);
    }
    private static List<Ir.Code> alloc(String x) {
        return List.of(new Ir.CheckNewSize(i(1), LINE), set(x, new Ir.NewArray(ARR, i(1))));
    }
    private static Ir.Lifted flagged(Ir.Lifted m, boolean result, String... names) {
        Set<String> nullable = Set.of(names);
        return new Ir.Lifted(m.id(), Ir.Compiler.kotlinc,
                m.params().stream().map(p -> new Ir.Param(p.name(), p.type(), nullable.contains(p.name()), false)).toList(),
                new Ir.Ret(m.ret().type(), result, false), m.locals(), m.code(), m.outlines());
    }
    private static Ir.Code fieldRead(String target) {
        return set(target, new Ir.Load(new Ir.FieldPlace(new Ir.LocalPlace("this"), "p.Box", "v")));
    }
    private static Ir.Code fieldStore(Ir.Expr value) {
        return new Ir.Store(new Ir.FieldPlace(new Ir.LocalPlace("this"), "p.Box", "v"), value, LINE);
    }
    private static Ir.Code call(String target, Ir.Expr arg) { return new Ir.CallStmt(new Ir.Call(target, List.of(arg)), LINE); }

    private static Ir.Document document() {
        List<Ir.Method> methods = new ArrayList<>();
        methods.add(flagged(method("p.N#len([I)I", params("a", "[I"), Ir.Type.I, List.of(local("b", ARR)),
                set("b", v("a")), iff("a", List.of(ret(i(-1))), List.of()), nn("b"), ret(new Ir.Alen(new Ir.LocalPlace("b")))), false, "a"));
        methods.add(flagged(method("p.N#mk(I)[I", params("n", "I"), ARR, List.of(local("r", ARR)),
                set("r", nil()), nz(alloc("r")), ret(v("r"))), true));
        methods.add(flagged(method("p.N#loopMk(I)[I", params("n", "I"), ARR, List.of(local("r", ARR)),
                set("r", nil()), loop(0,
                        when(new Ir.Cmp(Ir.CmpOp.icmpeq, v("n"), i(0)), List.of(brk(0))),
                        new Ir.CheckNewSize(i(1), LINE), set("r", new Ir.NewArray(ARR, i(1))),
                        set("n", sub(v("n"), i(1))), cont(0)), ret(v("r"))), true));
        methods.add(flagged(method("p.N#outer(I)I", params("n", "I"), Ir.Type.I, List.of(local("r", ARR)),
                new Ir.AssignCall("r", new Ir.Call("p.N#mk(I)[I", List.of(v("n"))), LINE),
                iff("r", List.of(ret(i(-2))), List.of()), nn("r"), ret(new Ir.Alen(new Ir.LocalPlace("r")))), false));
        methods.add(flagged(method("p.N#write([I)V", params("a", "[I"), Ir.Type.V, List.of(),
                iff("a", List.of(done()), List.of()), nn("a"), new Ir.CheckIndex(new Ir.LocalPlace("a"), i(0), LINE),
                new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("a"), i(0)), i(7), LINE), done()), false, "a"));
        methods.add(flagged(method("p.N#pass([I)V", params("a", "[I"), Ir.Type.V, List.of(),
                call("p.N#write([I)V", v("a")), done()), false, "a"));
        methods.add(flagged(method("p.N#aliasK([II)I", params("a", "[I", "n", "I"), Ir.Type.I, List.of(local("x", ARR), local("y", ARR)),
                new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpne, v("n"), i(0)), List.of(set("x", v("a")), set("y", nil())),
                        List.of(set("x", nil()), set("y", v("a"))), LINE),
                iff("x", List.of(ret(i(0))), List.of()), nn("y"), ret(new Ir.Alen(new Ir.LocalPlace("y")))), false, "a"));
        methods.add(flagged(method("p.Box#clearV()V", params("this", "Lp/Box;"), Ir.Type.V, List.of(),
                nn("this"), fieldStore(nil()), done()), false));
        methods.add(flagged(method("p.Box#passField()V", params("this", "Lp/Box;"), Ir.Type.V, List.of(local("t", ARR)),
                nn("this"), fieldRead("t"), call("p.N#write([I)V", v("t")), done()), false));
        methods.add(flagged(method("p.Box#clearThenReread()I", params("this", "Lp/Box;"), Ir.Type.I, List.of(local("t", ARR), local("u", ARR)),
                nn("this"), fieldRead("t"),
                new Ir.CallStmt(new Ir.Call("p.Box#clearV()V", List.of(v("this")), Optional.of(Ir.Dispatch.exact)), LINE),
                nn("this"), fieldRead("u"), iff("u", List.of(ret(i(-5))), List.of()), nn("u"), ret(new Ir.Alen(new Ir.LocalPlace("u")))), false));
        List<Ir.Code> move = new ArrayList<>();
        move.add(set("r", nil()));
        move.add(nz(alloc("r")));
        move.add(nn("this"));
        move.add(fieldStore(v("r")));
        move.add(iff("r", List.of(ret(i(-1))), List.of()));
        move.add(nn("r"));
        move.add(ret(new Ir.Alen(new Ir.LocalPlace("r"))));
        methods.add(flagged(method("p.Box#setV(I)I", params("this", "Lp/Box;", "n", "I"), Ir.Type.I,
                List.of(local("r", ARR)), move.toArray(Ir.Code[]::new)), false));
        methods.add(flagged(method("p.Holder#setMaybe(Lp/Value;)V", params("this", "Lp/Holder;", "obj", "Lp/Value;"), Ir.Type.V, List.of(),
                nn("this"), new Ir.Store(new Ir.FieldPlace(new Ir.LocalPlace("this"), "p.Holder", "o"), v("obj"), LINE), done()), false, "obj"));
        methods.add(flagged(method("p.N#value(Lp/Value;)Lp/Value;", params("obj", "Lp/Value;"), Ir.Type.valueOf("Lp/Value;"), List.of(),
                ret(v("obj"))), true, "obj"));
        methods.sort(Comparator.comparing(Ir.Method::id));
        return new Ir.Document(methods, List.of(new Ir.ClassRecord("p.Box", Ir.ClassKind.FINAL, "java.lang.Object",
                List.of(new Ir.FieldRecord("v", "[I", false, true, false))),
                new Ir.ClassRecord("p.Holder", Ir.ClassKind.FINAL, "java.lang.Object",
                        List.of(new Ir.FieldRecord("o", "Lp/Value;", false, true, false))),
                new Ir.ClassRecord("p.Value", Ir.ClassKind.FINAL, "java.lang.Object",
                        List.of(new Ir.FieldRecord("x", "I", true, false, false)))));
    }

    private static void check(LeanScratch model, String id, String args, String result) throws Exception {
        var out = model.serve(id, List.of("{\"v\":\"achates-value/0.1\",\"args\":" + args + "}"));
        assertEquals(0, out.exit(), out.err());
        assertEquals("{\"v\":\"achates-value/0.1\"," + result + "}\n", out.out(), id + " " + args);
    }

    @Test void nullableModelsBuildAndRunInBothCases() throws Exception {
        Ir.Document doc = document();
        Emitted emitted = LeanEmitter.emit(doc);
        assertEquals(List.of(), emitted.notEmitted());
        String funs = emitted.files().get("Funs.lean");
        assertTrue(funs.contains("Option.none :"), "allocation placeholder has its type");
        assertTrue(funs.contains("then .ok _root_.Option.none else (do"), "snapshot guards boundary reads");
        try (LeanScratch model = LeanScratch.build(emitted, 300)) {
            check(model, "p.N#len([I)I", "[null]", "\"ok\":-1,\"post\":[]");
            check(model, "p.N#len([I)I", "[[4,5]]", "\"ok\":2,\"post\":[]");
            check(model, "p.N#mk(I)[I", "[0]", "\"ok\":null,\"post\":[]");
            check(model, "p.N#mk(I)[I", "[1]", "\"ok\":[0],\"post\":[]");
            check(model, "p.N#loopMk(I)[I", "[0]", "\"ok\":null,\"post\":[]");
            check(model, "p.N#loopMk(I)[I", "[2]", "\"ok\":[0],\"post\":[]");
            check(model, "p.N#outer(I)I", "[0]", "\"ok\":-2,\"post\":[]");
            check(model, "p.N#outer(I)I", "[1]", "\"ok\":1,\"post\":[]");
            check(model, "p.N#pass([I)V", "[null]", "\"ok\":null,\"post\":[null]");
            check(model, "p.N#pass([I)V", "[[4,5]]", "\"ok\":null,\"post\":[[7,5]]");
            check(model, "p.N#aliasK([II)I", "[[4],1]", "\"throw\":\"java.lang.NullPointerException\"");
            check(model, "p.N#aliasK([II)I", "[[4],0]", "\"ok\":0,\"post\":[]");
            check(model, "p.Box#clearV()V", "[{\"v\":[4]}]", "\"ok\":null,\"post\":[{\"v\":null}]");
            check(model, "p.Box#clearThenReread()I", "[{\"v\":[4]}]", "\"ok\":-5,\"post\":[{\"v\":null}]");
            check(model, "p.Box#passField()V", "[{\"v\":null}]", "\"ok\":null,\"post\":[{\"v\":null}]");
            check(model, "p.Box#passField()V", "[{\"v\":[4]}]", "\"ok\":null,\"post\":[{\"v\":[7]}]");
            check(model, "p.Box#setV(I)I", "[{\"v\":[4]},0]", "\"ok\":-1,\"post\":[{\"v\":null}]");
            check(model, "p.Box#setV(I)I", "[{\"v\":null},1]", "\"ok\":1,\"post\":[{\"v\":[0]}]");
            check(model, "p.Holder#setMaybe(Lp/Value;)V", "[{\"o\":{\"x\":1}},null]", "\"ok\":null,\"post\":[{\"o\":null}]");
            check(model, "p.Holder#setMaybe(Lp/Value;)V", "[{\"o\":null},{\"x\":8}]", "\"ok\":null,\"post\":[{\"o\":{\"x\":8}}]");
            check(model, "p.N#value(Lp/Value;)Lp/Value;", "[null]", "\"ok\":null,\"post\":[]");
            check(model, "p.N#value(Lp/Value;)Lp/Value;", "[{\"x\":8}]", "\"ok\":{\"x\":8},\"post\":[]");
        }
    }

    @Test void r11NamedPackagesWithNoMaybeUsesMatchEveryCommittedModule() throws Exception {
        Path root = Path.of(System.getProperty("achates.spec")).getParent().getParent();
        Path expected = root.resolve("tests/fixtures/expected");
        for (String fixture : List.of("java/ownership/OwnParamReadOnly", "java/ownership/OwnMoveSlotLen", "java/spec/StaticTableRead")) {
            Ir.Document doc = IrReader.read(Files.readAllBytes(expected.resolve("ir/javac/" + fixture + ".ir.json")));
            var checked = OwnChecker.check(doc);
            assertFalse(checked.resolutions().values().stream().flatMap(r -> r.statements().values().stream())
                    .flatMap(f -> f.uses().values().stream()).anyMatch(b -> b instanceof Bound.Maybe));
            Map<String, String> baseline = new TreeMap<>();
            Path dir = expected.resolve("lean/javac/" + fixture);
            try (var files = Files.list(dir)) {
                for (Path file : files.toList()) baseline.put(file.getFileName().toString(), Files.readString(file));
            }
            assertFalse(baseline.isEmpty(), fixture);
            assertEquals(baseline, LeanEmitter.emit(doc).files(), fixture);
        }
    }
}
