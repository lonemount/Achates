package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.own.OwnChecker;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Hand-written IR, independent of the inactive lifter, run through the real generated package. */
@Tag("fast")
class ClosedTreesTest {
    @Test void generatedVariantConstructorsAreAvoidedAsBinders() throws Exception {
        assertEquals("«j_#v0_»", new LeanEmitter.Scope("m").bind("#v0"));
        assertEquals("«j_#v12_»", new LeanEmitter.Scope("m").bind("#v12"));
    }
    private static final Optional<Integer> LINE = Optional.empty();
    private static final Ir.Type A = new Ir.ClassType("r.A"), B = new Ir.ClassType("r.B"), C = new Ir.ClassType("r.C"),
            D = new Ir.ClassType("r.D"), M = new Ir.ClassType("r.M"), S = new Ir.ClassType("r.S"), ARRAY = Ir.Type.valueOf("[I");
    private static Ir.Expr load(String name) { return new Ir.Load(new Ir.LocalPlace(name)); }
    private static Ir.Expr integer(int n) { return new Ir.Const(Ir.Type.I, Integer.toString(n)); }
    private static Ir.Code check(String name) { return new Ir.CheckNonNull(new Ir.LocalPlace(name), LINE); }
    private static Ir.Code ret(Ir.Expr expr) { return new Ir.Return(expr, LINE); }
    private static Ir.FieldPlace field(String base, String cls, String name) { return new Ir.FieldPlace(new Ir.LocalPlace(base), cls, name); }
    private static Ir.Call call(String id, Ir.Dispatch dispatch, Ir.Expr... args) { return new Ir.Call(id, List.of(args), Optional.ofNullable(dispatch)); }
    private static Ir.If when(String name, String subject, List<Ir.Code> yes, List<Ir.Code> no) {
        return new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpne, new Ir.Test(name, load(subject)), integer(0)), yes, no, LINE);
    }
    private static Ir.Param param(String name, Ir.Type type) { return new Ir.Param(name, type, false, false); }
    private static Ir.FieldRecord member(String name, String type, boolean immutable) { return new Ir.FieldRecord(name, type, immutable, false, false); }
    private static Ir.ClassRecord leaf(String name, String parent, Ir.FieldRecord... fields) { return new Ir.ClassRecord(name, Ir.ClassKind.FINAL, parent, List.of(fields)); }

    private static final class Method {
        final String id;
        final Ir.Type result;
        final List<Ir.Param> params;
        final List<Ir.Local> locals = new ArrayList<>();
        final List<Ir.Code> body = new ArrayList<>();
        Method(String id, Ir.Type result, Ir.Param... params) { this.id = id; this.result = result; this.params = List.of(params); }
        void local(String name, Ir.Type type) {
            if (params.stream().noneMatch(p -> p.name().equals(name)) && locals.stream().noneMatch(l -> l.name().equals(name))) locals.add(new Ir.Local(name, type));
        }
        Ir.Assign assign(String name, Ir.Type type, Ir.Expr expr) { local(name, type); return new Ir.Assign(name, expr, LINE); }
        Ir.Assign narrow(String name, Ir.Type type, String source) { local(name, type); return new Ir.Assign(name, load(source), true, LINE); }
        Ir.AssignCall invoke(String name, Ir.Type type, Ir.Call call) { local(name, type); return new Ir.AssignCall(name, call, LINE); }
        Ir.Lifted build() { return new Ir.Lifted(id, Ir.Compiler.assembler, params, new Ir.Ret(result, false, false), locals, body); }
    }

    private static Ir.Document document() {
        List<Ir.Method> methods = new ArrayList<>();
        Method init = new Method("r.A#<init>(I)V", Ir.Type.V, param("this", A), param("n", Ir.Type.I));
        init.body.add(new Ir.CheckNewSize(integer(1), LINE));
        init.body.add(init.assign("w", ARRAY, new Ir.NewArray(ARRAY, integer(1))));
        init.body.add(check("this"));
        init.body.add(new Ir.Store(field("this", "r.A", "w"), load("w"), LINE));
        init.body.add(check("this"));
        init.body.add(new Ir.Store(field("this", "r.A", "n"), load("n"), LINE));
        init.body.add(new Ir.ReturnVoid(LINE));
        methods.add(init.build());

        Method set = new Method("r.A#set(I)V", Ir.Type.V, param("this", A), param("n", Ir.Type.I));
        set.body.add(check("this")); set.body.add(new Ir.Store(field("this", "r.A", "n"), load("n"), LINE)); set.body.add(new Ir.ReturnVoid(LINE));
        methods.add(set.build());

        Method make = new Method("r.Use#make(I)Lr/A;", A, param("n", Ir.Type.I));
        make.body.add(make.assign("a", A, new Ir.New("r.A")));
        make.body.add(new Ir.CallStmt(call(init.id, Ir.Dispatch.exact, load("a"), load("n")), LINE));
        make.body.add(ret(load("a"))); methods.add(make.build());

        // The call's fresh result retains its variant root while s and t hold node-typed views.
        Method update = new Method("r.Use#update(I)I", Ir.Type.I, param("n", Ir.Type.I));
        update.body.add(update.invoke("s", S, call(make.id, null, load("n"))));
        update.body.add(update.assign("t", S, load("s")));
        List<Ir.Code> yes = new ArrayList<>();
        yes.add(update.narrow("x", A, "s")); yes.add(check("x"));
        yes.add(new Ir.CallStmt(call(set.id, Ir.Dispatch.exact, load("x"), new Ir.Binop(Ir.BinOp.iadd, load("n"), integer(1))), LINE));
        yes.add(check("x")); yes.add(update.assign("w", ARRAY, new Ir.Load(field("x", "r.A", "w"))));
        yes.add(check("w")); yes.add(new Ir.CheckIndex(new Ir.LocalPlace("w"), integer(0), LINE));
        yes.add(new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("w"), integer(0)), load("n"), LINE));
        yes.add(update.narrow("y", A, "t")); yes.add(check("y"));
        yes.add(update.assign("w2", ARRAY, new Ir.Load(field("y", "r.A", "w"))));
        yes.add(check("w2")); yes.add(new Ir.CheckIndex(new Ir.LocalPlace("w2"), integer(0), LINE));
        yes.add(update.assign("v", Ir.Type.I, new Ir.Load(new Ir.ElemPlace(new Ir.LocalPlace("w2"), integer(0)))));
        yes.add(check("y")); yes.add(update.assign("r", Ir.Type.I, new Ir.Load(field("y", "r.A", "n"))));
        yes.add(ret(new Ir.Binop(Ir.BinOp.iadd, load("v"), load("r"))));
        update.body.add(when("r.A", "t", yes, List.of(ret(integer(-1))))); methods.add(update.build());

        Method loop = new Method("r.Use#loop(I)I", Ir.Type.I, param("n", Ir.Type.I));
        loop.body.add(loop.invoke("s", S, call(make.id, null, load("n"))));
        loop.body.add(loop.assign("t", S, load("s")));
        loop.body.add(loop.assign("i", Ir.Type.I, integer(0)));
        List<Ir.Code> loopBody = List.of(loop.narrow("x", A, "s"), check("x"), new Ir.CallStmt(call(set.id, Ir.Dispatch.exact, load("x"), load("n")), LINE),
                new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpeq, load("i"), integer(0)),
                        List.of(loop.assign("i", Ir.Type.I, integer(1)), new Ir.Continue(0)), List.of(new Ir.Break(0)), LINE));
        loop.body.add(when("r.A", "t", List.of(new Ir.Loop(0, loopBody), loop.narrow("y", A, "t"), check("y"),
                loop.assign("r", Ir.Type.I, new Ir.Load(field("y", "r.A", "n"))), ret(load("r"))), List.of(ret(integer(-1)))));
        methods.add(loop.build());

        // N7's unreachable sibling write must still compile at its correct types; a parameter root is A, with no sum case.
        Method dead = new Method("r.Use#dead(Lr/A;)I", Ir.Type.I, param("a", A));
        dead.body.add(dead.assign("s", S, load("a")));
        dead.body.add(when("r.B", "s", List.of(dead.narrow("b", B, "s"), check("b"), new Ir.Store(field("b", "r.B", "n"), integer(7), LINE), ret(integer(7))), List.of(ret(integer(0)))));
        methods.add(dead.build());

        // S has [B,A,C,D], M has [A,C,D]. Intermediate injection must re-number by the unchanged variant identity.
        Method intermediate = new Method("r.Use#intermediate(Lr/C;)I", Ir.Type.I, param("c", C));
        intermediate.body.add(intermediate.assign("m", M, load("c")));
        intermediate.body.add(intermediate.assign("s", S, load("m")));
        intermediate.body.add(ret(new Ir.Test("r.C", load("s")))); methods.add(intermediate.build());
        Method project = new Method("r.Use#project(Lr/C;)I", Ir.Type.I, param("c", C));
        project.body.add(project.assign("s", S, load("c")));
        project.body.add(when("r.C", "s", List.of(project.narrow("m", M, "s"), ret(new Ir.Test("r.C", load("m")))), List.of(ret(integer(0)))));
        methods.add(project.build());
        for (String variant : List.of("C", "D")) {
            Ir.Type type = variant.equals("C") ? C : D;
            Method empty = new Method("r.Use#from" + variant + "(Lr/" + variant + ";)I", Ir.Type.I, param("v", type));
            empty.body.add(empty.assign("s", S, load("v")));
            empty.body.add(ret(new Ir.Test("r.C", load("s")))); methods.add(empty.build());
        }
        Method nullTest = new Method("r.Use#nullTest()I", Ir.Type.I);
        nullTest.body.add(nullTest.assign("c", C, new Ir.Const(C, "null")));
        nullTest.body.add(nullTest.assign("m", M, load("c")));
        nullTest.body.add(nullTest.assign("s", S, load("m")));
        nullTest.body.add(ret(new Ir.Test("r.A", load("s")))); methods.add(nullTest.build());

        methods.sort(Comparator.comparing(Ir.Method::id));
        return new Ir.Document(methods, List.of(
                leaf("r.A", "r.M", member("n", "I", false), member("w", "[I", true)),
                leaf("r.B", "r.S", member("n", "I", false)), leaf("r.C", "r.M"), leaf("r.D", "r.M"),
                new Ir.ClassRecord("r.M", Ir.ClassKind.ABSTRACT, "r.S", List.of(), true, List.of("r.A", "r.C", "r.D")),
                new Ir.ClassRecord("r.S", Ir.ClassKind.ABSTRACT, "java.lang.Object", List.of(), true, List.of("r.B", "r.M"))));
    }

    /** F3/F4: a call result injected into a node local keeps its concrete root for moves and interior calls. */
    @Test void freshCallResultsMoveAndWriteBackAtTheirConcreteReturnType() throws Exception {
        Ir.Type kType = new Ir.ClassType("r.K"), hType = new Ir.ClassType("r.H");
        List<Ir.Method> methods = new ArrayList<>();
        Method kInit = new Method("r.K#<init>()V", Ir.Type.V, param("this", kType));
        kInit.body.add(check("this"));
        kInit.body.add(new Ir.Store(field("this", "r.K", "n"), integer(0), LINE));
        kInit.body.add(new Ir.ReturnVoid(LINE)); methods.add(kInit.build());
        Method init = new Method("r.A#<init>()V", Ir.Type.V, param("this", A));
        init.body.add(new Ir.CheckNewSize(integer(1), LINE));
        init.body.add(init.assign("w", ARRAY, new Ir.NewArray(ARRAY, integer(1))));
        init.body.add(init.assign("k", kType, new Ir.New("r.K")));
        init.body.add(new Ir.CallStmt(call(kInit.id, Ir.Dispatch.exact, load("k")), LINE));
        init.body.add(check("this"));
        init.body.add(new Ir.Store(field("this", "r.A", "w"), load("w"), LINE));
        init.body.add(new Ir.Store(field("this", "r.A", "k"), load("k"), LINE));
        init.body.add(new Ir.ReturnVoid(LINE)); methods.add(init.build());
        Method make = new Method("r.Use#make()Lr/A;", A);
        make.body.add(make.assign("a", A, new Ir.New("r.A")));
        make.body.add(new Ir.CallStmt(call(init.id, Ir.Dispatch.exact, load("a")), LINE));
        make.body.add(ret(load("a"))); methods.add(make.build());
        Method setK = new Method("r.Use#setK(Lr/K;I)V", Ir.Type.V, param("k", kType), param("n", Ir.Type.I));
        setK.body.add(check("k")); setK.body.add(new Ir.Store(field("k", "r.K", "n"), load("n"), LINE));
        setK.body.add(new Ir.ReturnVoid(LINE)); methods.add(setK.build());
        Method fill = new Method("r.Use#fill([II)V", Ir.Type.V, param("w", ARRAY), param("n", Ir.Type.I));
        fill.body.add(check("w")); fill.body.add(new Ir.CheckIndex(new Ir.LocalPlace("w"), integer(0), LINE));
        fill.body.add(new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("w"), integer(0)), load("n"), LINE));
        fill.body.add(new Ir.ReturnVoid(LINE)); methods.add(fill.build());
        // Also retain a returned variant when the callee writes an argument before returning it.
        Method makeWriting = new Method("r.Use#makeWriting(Lr/K;I)Lr/A;", A, param("k", kType), param("n", Ir.Type.I));
        makeWriting.body.add(new Ir.CallStmt(call(setK.id, null, load("k"), load("n")), LINE));
        makeWriting.body.add(makeWriting.invoke("a", A, call(make.id, null)));
        makeWriting.body.add(ret(load("a"))); methods.add(makeWriting.build());
        for (String mode : List.of("move", "field", "array", "jdk", "writingResult")) {
            Method m = new Method("r.Use#" + mode + "(Lr/H;I)I", Ir.Type.I, param("h", hType), param("n", Ir.Type.I));
            if (mode.equals("writingResult")) {
                m.body.add(m.assign("out", kType, new Ir.New("r.K")));
                m.body.add(new Ir.CallStmt(call(kInit.id, Ir.Dispatch.exact, load("out")), LINE));
                m.body.add(m.invoke("s", S, call(makeWriting.id, null, load("out"), load("n"))));
            } else m.body.add(m.invoke("s", S, call(make.id, null)));
            List<Ir.Code> yes = new ArrayList<>();
            yes.add(m.narrow("x", A, "s")); yes.add(check("x"));
            if (mode.equals("move") || mode.equals("writingResult")) {
                yes.add(check("h")); yes.add(new Ir.Store(field("h", "r.H", "a"), load("x"), LINE));
                yes.add(ret(integer(1)));
            } else if (mode.equals("field")) {
                yes.add(m.assign("k", kType, new Ir.Load(field("x", "r.A", "k")))); yes.add(check("k"));
                yes.add(new Ir.CallStmt(call(setK.id, null, load("k"), load("n")), LINE));
                yes.add(m.narrow("y", A, "s")); yes.add(check("y"));
                yes.add(m.assign("k2", kType, new Ir.Load(field("y", "r.A", "k")))); yes.add(check("k2"));
                yes.add(m.assign("v", Ir.Type.I, new Ir.Load(field("k2", "r.K", "n")))); yes.add(ret(load("v")));
            } else {
                yes.add(m.assign("w", ARRAY, new Ir.Load(field("x", "r.A", "w")))); yes.add(check("w"));
                String target = mode.equals("jdk") ? "java.util.Arrays#fill([II)V" : fill.id;
                yes.add(new Ir.CallStmt(call(target, null, load("w"), load("n")), LINE));
                yes.add(m.narrow("y", A, "s")); yes.add(check("y"));
                yes.add(m.assign("w2", ARRAY, new Ir.Load(field("y", "r.A", "w")))); yes.add(check("w2"));
                yes.add(new Ir.CheckIndex(new Ir.LocalPlace("w2"), integer(0), LINE));
                yes.add(m.assign("v", Ir.Type.I, new Ir.Load(new Ir.ElemPlace(new Ir.LocalPlace("w2"), integer(0))))); yes.add(ret(load("v")));
            }
            m.body.add(when("r.A", "s", yes, List.of(ret(integer(-1))))); methods.add(m.build());
        }
        methods.sort(Comparator.comparing(Ir.Method::id));
        Ir.Document doc = IrReader.read(IrWriter.write(new Ir.Document(methods, List.of(
                leaf("r.A", "r.S", member("k", "Lr/K;", false), member("w", "[I", false)), leaf("r.B", "r.S"),
                leaf("r.H", "java.lang.Object", member("a", "Lr/A;", false)), leaf("r.K", "java.lang.Object", member("n", "I", false)),
                new Ir.ClassRecord("r.S", Ir.ClassKind.ABSTRACT, "java.lang.Object", List.of(), true, List.of("r.A", "r.B"))))));
        var checked = OwnChecker.check(doc);
        assertTrue(checked.manifest().methods().stream().allMatch(m -> m instanceof achates.own.Manifest.Accepted), checked.manifest().toString());
        try (LeanScratch model = LeanScratch.build(LeanEmitter.emit(doc))) {
            String h = "{\"a\":{\"k\":{\"n\":4},\"w\":[9]}}";
            for (String mode : List.of("move", "field", "array", "jdk", "writingResult")) {
                for (int n : new int[] {6, -6, Integer.MIN_VALUE, Integer.MAX_VALUE}) {
                    var result = model.serve("r.Use#" + mode + "(Lr/H;I)I", List.of("{\"v\":\"achates-value/0.1\",\"args\":[" + h + "," + n + "]}"));
                    assertEquals(0, result.exit(), result.err());
                    boolean moved = mode.equals("move") || mode.equals("writingResult");
                    String post = moved ? "[{\"a\":{\"k\":{\"n\":0},\"w\":[0]}}]" : "[]";
                    assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":" + (moved ? 1 : n) + ",\"post\":" + post + "}\n", result.out());
                }
            }
        }
    }

    /** F6: a dead narrowing's moved value is its snapshot, including as an input to a loop. */
    @Test void deadSiblingMovesUseTheNarrowedValueAndLeaveTheDestinationUnchanged() throws Exception {
        Ir.Document base = document();
        List<Ir.Method> methods = new ArrayList<>(base.methods());
        Method initB = new Method("r.B#<init>()V", Ir.Type.V, param("this", B));
        initB.body.add(check("this"));
        initB.body.add(new Ir.Store(field("this", "r.B", "n"), integer(0), LINE));
        initB.body.add(new Ir.ReturnVoid(LINE)); methods.add(initB.build());
        Method makeB = new Method("r.Use#makeB()Lr/B;", B);
        makeB.body.add(makeB.assign("b", B, new Ir.New("r.B")));
        makeB.body.add(new Ir.CallStmt(call(initB.id, Ir.Dispatch.exact, load("b")), LINE));
        makeB.body.add(ret(load("b"))); methods.add(makeB.build());
        List<String> ids = new ArrayList<>();
        for (String origin : List.of("call", "new", "intermediate")) {
            boolean intermediate = origin.equals("intermediate");
            String holder = intermediate ? "r.HA" : "r.HB", slot = intermediate ? "a" : "b";
            Ir.Type target = intermediate ? A : B;
            for (boolean loop : new boolean[] {false, true}) {
                Method m = new Method("r.Use#deadMove" + origin + (loop ? "Loop" : "") + "(L" + holder.replace('.', '/') + ";)I",
                        Ir.Type.I, param("h", new Ir.ClassType(holder)));
                ids.add(m.id);
                if (origin.equals("new")) {
                    m.body.add(m.assign("a", A, new Ir.New("r.A")));
                    m.body.add(new Ir.CallStmt(call("r.A#<init>(I)V", Ir.Dispatch.exact, load("a"), integer(7)), LINE));
                    m.body.add(m.assign("s", S, load("a")));
                } else m.body.add(m.invoke("s", S, intermediate ? call(makeB.id, null) : call("r.Use#make(I)Lr/A;", null, integer(7))));
                if (intermediate) m.local("m", M);
                List<Ir.Code> dead = new ArrayList<>();
                dead.add(m.narrow("x", target, intermediate ? "m" : "s"));
                Ir.Store store = new Ir.Store(field("h", holder, slot), load("x"), LINE);
                if (loop) dead.add(new Ir.Loop(0, List.of(check("h"), store, new Ir.Break(0))));
                else { dead.add(check("h")); dead.add(store); }
                if (intermediate) {
                    m.body.add(when("r.M", "s", List.of(m.narrow("m", M, "s"), when("r.A", "m", dead, List.of())), List.of()));
                } else m.body.add(when("r.B", "s", dead, List.of()));
                m.body.add(ret(integer(0))); methods.add(m.build());
            }
        }
        List<Ir.ClassRecord> classes = new ArrayList<>(base.classes());
        classes.add(leaf("r.HA", "java.lang.Object", member("a", "Lr/A;", false)));
        classes.add(leaf("r.HB", "java.lang.Object", member("b", "Lr/B;", false)));
        classes.sort(Comparator.comparing(Ir.ClassRecord::name)); methods.sort(Comparator.comparing(Ir.Method::id));
        Ir.Document doc = IrReader.read(IrWriter.write(new Ir.Document(methods, classes)));
        var checked = OwnChecker.check(doc);
        assertTrue(checked.manifest().methods().stream().allMatch(m -> m instanceof achates.own.Manifest.Accepted), checked.manifest().toString());
        try (LeanScratch model = LeanScratch.build(LeanEmitter.emit(doc))) {
            for (String id : ids) {
                String h = id.contains("intermediate") ? "{\"a\":{\"n\":4,\"w\":[3]}}" : "{\"b\":{\"n\":5}}";
                var result = model.serve(id, List.of("{\"v\":\"achates-value/0.1\",\"args\":[" + h + "]}"));
                assertEquals(0, result.exit(), result.err());
                assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[" + h + "]}\n", result.out(), id);
            }
        }
    }

    /** F5: dead sibling paths are typed snapshots, including in loops and at call write-backs. */
    @Test void deadSiblingFieldPathsBuildAndLeaveEveryConcreteRootUnchanged() throws Exception {
        Ir.Type kType = new Ir.ClassType("r.K"), hType = new Ir.ClassType("r.H");
        Ir.Document base = document();
        List<Ir.Method> methods = new ArrayList<>(base.methods());
        Method bump = new Method("r.Use#bump(Lr/K;)V", Ir.Type.V, param("k", kType));
        bump.body.add(check("k"));
        bump.body.add(new Ir.Store(field("k", "r.K", "n"), integer(7), LINE));
        bump.body.add(new Ir.ReturnVoid(LINE)); methods.add(bump.build());
        List<String> ids = new ArrayList<>();
        for (String root : List.of("param", "field", "call")) {
            for (boolean sameName : new boolean[] {false, true}) {
                // A.w is an array; B.w is K. Only B declares bk and bw.
                String kField = sameName ? "w" : "bk", wField = "bw";
                Method m = new Method("r.Use#dead" + root + (sameName ? "Same" : "Only") + "(Lr/A;Lr/H;I)I",
                        Ir.Type.I, param("a", A), param("h", hType), param("q", Ir.Type.I));
                ids.add(m.id);
                switch (root) {
                    case "param" -> m.body.add(m.assign("s", S, load("a")));
                    case "field" -> {
                        m.body.add(check("h"));
                        m.body.add(m.assign("s", S, new Ir.Load(field("h", "r.H", "a"))));
                    }
                    case "call" -> m.body.add(m.invoke("s", S, call("r.Use#make(I)Lr/A;", null, load("q"))));
                }
                List<Ir.Code> dead = new ArrayList<>();
                dead.add(m.narrow("y", B, "s")); dead.add(check("y"));
                dead.add(m.assign("k", kType, new Ir.Load(field("y", "r.B", kField)))); dead.add(check("k"));
                dead.add(m.assign("r", Ir.Type.I, new Ir.Load(field("k", "r.K", "n"))));
                dead.add(new Ir.Store(field("k", "r.K", "n"), integer(9), LINE));
                dead.add(m.assign("w", ARRAY, new Ir.Load(field("y", "r.B", wField)))); dead.add(check("w"));
                dead.add(new Ir.CheckIndex(new Ir.LocalPlace("w"), integer(0), LINE));
                dead.add(new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("w"), integer(0)), integer(9), LINE));
                // k's snapshot must be passed to the generated loop function; its concrete path is impossible.
                dead.add(new Ir.Loop(0, List.of(new Ir.CallStmt(call(bump.id, null, load("k")), LINE), new Ir.Break(0))));
                dead.add(new Ir.CallStmt(call("java.util.Arrays#fill([II)V", null, load("w"), integer(9)), LINE));
                m.body.add(when("r.B", "s", dead, List.of()));
                m.body.add(when("r.A", "s", List.of(m.narrow("x", A, "s"), check("x"),
                        m.assign("n", Ir.Type.I, new Ir.Load(field("x", "r.A", "n"))),
                        m.assign("aw", ARRAY, new Ir.Load(field("x", "r.A", "w"))), check("aw"),
                        new Ir.CheckIndex(new Ir.LocalPlace("aw"), integer(0), LINE),
                        m.assign("v", Ir.Type.I, new Ir.Load(new Ir.ElemPlace(new Ir.LocalPlace("aw"), integer(0)))),
                        ret(new Ir.Binop(Ir.BinOp.iadd, load("n"), load("v")))), List.of(ret(integer(-1)))));
                methods.add(m.build());
            }
        }
        Method live = new Method("r.Use#liveSibling(Lr/B;)I", Ir.Type.I, param("b", B));
        live.body.add(live.assign("s", S, load("b")));
        live.body.add(when("r.B", "s", List.of(live.narrow("y", B, "s"), check("y"),
                live.assign("k", kType, new Ir.Load(field("y", "r.B", "w"))),
                new Ir.CallStmt(call(bump.id, null, load("k")), LINE),
                live.assign("again", kType, new Ir.Load(field("y", "r.B", "w"))), check("again"),
                live.assign("n", Ir.Type.I, new Ir.Load(field("again", "r.K", "n"))), ret(load("n"))),
                List.of(ret(integer(-1)))));
        methods.add(live.build());
        List<Ir.ClassRecord> classes = new ArrayList<>(base.classes().stream().filter(c -> !c.name().equals("r.B")).toList());
        classes.add(leaf("r.B", "r.S", member("bk", "Lr/K;", false), member("bw", "[I", false),
                member("n", "I", false), member("w", "Lr/K;", false)));
        classes.add(leaf("r.H", "java.lang.Object", member("a", "Lr/A;", false)));
        classes.add(leaf("r.K", "java.lang.Object", member("n", "I", false)));
        classes.sort(Comparator.comparing(Ir.ClassRecord::name)); methods.sort(Comparator.comparing(Ir.Method::id));
        Ir.Document doc = IrReader.read(IrWriter.write(new Ir.Document(methods, classes)));
        var checked = OwnChecker.check(doc);
        assertTrue(checked.manifest().methods().stream().allMatch(m -> m instanceof achates.own.Manifest.Accepted), checked.manifest().toString());
        try (LeanScratch model = LeanScratch.build(LeanEmitter.emit(doc))) {
            String a = "{\"n\":4,\"w\":[3]}", h = "{\"a\":{\"n\":5,\"w\":[8]}}";
            for (String id : ids) {
                String post = "[]"; // TJ4: the first field junction ends each impossible sibling arm before any write.
                int want = id.contains("param") ? 7 : id.contains("field") ? 13 : 6;
                var result = model.serve(id, List.of("{\"v\":\"achates-value/0.1\",\"args\":[" + a + "," + h + ",6]}"));
                assertEquals(0, result.exit(), result.err());
                assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":" + want + ",\"post\":" + post + "}\n", result.out(), id);
            }
            var result = model.serve(live.id, List.of("{\"v\":\"achates-value/0.1\",\"args\":[{\"bk\":{\"n\":1},\"bw\":[2],\"n\":3,\"w\":{\"n\":4}}]}"));
            assertEquals(0, result.exit(), result.err());
            assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":7,\"post\":[{\"bk\":{\"n\":1},\"bw\":[2],\"n\":3,\"w\":{\"n\":7}}]}\n", result.out());
        }
    }

    @Test void tagsConversionsAndWriteBacksRunThroughTheGeneratedPackage() throws Exception {
        Ir.Document doc = IrReader.read(IrWriter.write(document()));
        var checked = OwnChecker.check(doc);
        assertTrue(checked.manifest().methods().stream().allMatch(m -> m instanceof achates.own.Manifest.Accepted), checked.manifest().toString());
        Emitted emitted = LeanEmitter.emit(doc);
        String types = emitted.files().get("Types.lean");
        assertTrue(types.contains("achates_node \"r.S\" r.S.«#T»\n  (\"r.B\" _root_.r.B.«#T»)\n  (\"r.A\" _root_.r.A.«#T»)\n"), types);
        assertFalse(types.contains("r.S.«#zero»"), types);
        assertTrue(emitted.files().get("Bridge.lean").contains("r.S.«#fmt»"));
        try (LeanScratch model = LeanScratch.build(emitted)) {
            for (int n : new int[] {0, -1, Integer.MIN_VALUE, Integer.MAX_VALUE}) {
                var result = model.serve("r.Use#update(I)I", List.of("{\"v\":\"achates-value/0.1\",\"args\":[" + n + "]}"));
                assertEquals(0, result.exit(), result.err());
                assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":" + (n + (n + 1)) + ",\"post\":[]}\n", result.out());
            }
            for (String name : List.of("intermediate", "project", "fromC", "fromD")) {
                String variant = name.equals("fromD") ? "D" : "C";
                var result = model.serve("r.Use#" + name + "(Lr/" + variant + ";)I", List.of("{\"v\":\"achates-value/0.1\",\"args\":[{}]}"));
                assertEquals(0, result.exit(), result.err());
                assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":" + (name.equals("fromD") ? 0 : 1) + ",\"post\":[]}\n", result.out());
            }
            var nullResult = model.serve("r.Use#nullTest()I", List.of("{\"v\":\"achates-value/0.1\",\"args\":[]}"));
            assertEquals(0, nullResult.exit(), nullResult.err());
            assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[]}\n", nullResult.out());
            var loopResult = model.serve("r.Use#loop(I)I", List.of("{\"v\":\"achates-value/0.1\",\"args\":[31]}"));
            assertEquals(0, loopResult.exit(), loopResult.err());
            assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":31,\"post\":[]}\n", loopResult.out());
            String a = "{\"n\":4,\"w\":[3]}";
            var dead = model.serve("r.Use#dead(Lr/A;)I", List.of("{\"v\":\"achates-value/0.1\",\"args\":[" + a + "]}"));
            assertEquals(0, dead.exit(), dead.err());
            assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[]}\n", dead.out());
        }
    }
    @Test void nodesCrossEveryBoundaryWithExactTagsAndWritesThroughNodeFields() throws Exception {
        Ir.Document base = document();
        List<Ir.Method> methods = new ArrayList<>(base.methods());
        Ir.Type hType = new Ir.ClassType("r.H"), eType = new Ir.ClassType("r.E");
        Method touch = new Method("r.Use#touch(Lr/S;)I", Ir.Type.I, param("s", S));
        touch.body.add(touch.assign("alias", S, load("s")));
        touch.body.add(when("r.A", "s", List.of(touch.narrow("a", A, "alias"), check("a"),
                new Ir.Store(field("a", "r.A", "n"), integer(7), LINE),
                touch.assign("w", ARRAY, new Ir.Load(field("a", "r.A", "w"))), check("w"),
                new Ir.CallStmt(call("java.util.Arrays#fill([II)V", null, load("w"), integer(9)), LINE),
                new Ir.Loop(0, List.of(check("a"), new Ir.CallStmt(call("r.A#set(I)V", Ir.Dispatch.exact, load("a"), integer(8)), LINE), new Ir.Break(0))),
                touch.narrow("again", A, "s"), check("again"),
                touch.assign("n", Ir.Type.I, new Ir.Load(field("again", "r.A", "n"))), ret(load("n"))), List.of(ret(integer(-1)))));
        methods.add(touch.build());
        Method throughCall = new Method("r.Use#throughCall(Lr/S;)I", Ir.Type.I, param("s", S));
        throughCall.body.add(throughCall.invoke("r", Ir.Type.I, call(touch.id, null, load("s"))));
        throughCall.body.add(ret(load("r"))); methods.add(throughCall.build());
        Method holder = new Method("r.Use#holder(Lr/H;)I", Ir.Type.I, param("h", hType));
        holder.body.add(check("h")); holder.body.add(holder.assign("s", S, new Ir.Load(field("h", "r.H", "s"))));
        holder.body.add(holder.invoke("r", Ir.Type.I, call(touch.id, null, load("s"))));
        holder.body.add(ret(load("r"))); methods.add(holder.build());
        Method make = new Method("r.Use#makeNode(I)Lr/S;", S, param("n", Ir.Type.I));
        make.body.add(make.invoke("s", S, call("r.Use#make(I)Lr/A;", null, load("n"))));
        make.body.add(ret(load("s"))); methods.add(make.build());
        Method variantCall = new Method("r.Use#variantCall(Lr/A;)I", Ir.Type.I, param("a", A));
        variantCall.body.add(variantCall.invoke("r", Ir.Type.I, call(touch.id, null, load("a"))));
        variantCall.body.add(ret(load("r"))); methods.add(variantCall.build());
        Method direct = new Method("r.Use#direct(I)Lr/S;", S, param("n", Ir.Type.I));
        direct.body.add(direct.invoke("a", A, call("r.Use#make(I)Lr/A;", null, load("n"))));
        direct.body.add(ret(load("a"))); methods.add(direct.build());
        Method replace = new Method("r.Use#replace(Lr/H;I)I", Ir.Type.I, param("h", hType), param("n", Ir.Type.I));
        replace.body.add(replace.invoke("a", A, call("r.Use#make(I)Lr/A;", null, load("n"))));
        replace.body.add(check("h")); replace.body.add(new Ir.Store(field("h", "r.H", "s"), load("a"), LINE));
        replace.body.add(replace.invoke("r", Ir.Type.I, call(touch.id, null, load("a"))));
        replace.body.add(ret(load("r"))); methods.add(replace.build());
        Ir.Type variantHolder = new Ir.ClassType("r.VH");
        Method moveNode = new Method("r.Use#moveNode(Lr/VH;I)I", Ir.Type.I, param("h", variantHolder), param("n", Ir.Type.I));
        moveNode.body.add(moveNode.invoke("s", S, call(make.id, null, load("n"))));
        moveNode.body.add(when("r.A", "s", List.of(moveNode.narrow("a", A, "s"), check("h"),
                new Ir.Store(field("h", "r.VH", "a"), load("a"), LINE),
                moveNode.invoke("r", Ir.Type.I, call(touch.id, null, load("s"))), ret(load("r"))), List.of(ret(integer(-1)))));
        methods.add(moveNode.build());
        Method member = new Method("r.S#tag()I", Ir.Type.I, param("this", S));
        member.body.add(ret(new Ir.Test("r.A", load("this")))); methods.add(member.build());
        Method callMember = new Method("r.Use#member(Lr/S;)I", Ir.Type.I, param("s", S));
        callMember.body.add(check("s")); callMember.body.add(callMember.invoke("r", Ir.Type.I, call(member.id, Ir.Dispatch.cha, load("s"))));
        callMember.body.add(ret(load("r"))); methods.add(callMember.build());
        Method identity = new Method("r.Use#identity(Lr/E;)Lr/E;", eType, param("e", eType));
        identity.body.add(ret(load("e"))); methods.add(identity.build());
        Ir.Type middleType = new Ir.ClassType("r.EM"), jType = new Ir.ClassType("r.J"),
                jaType = new Ir.ClassType("r.JA"), jbType = new Ir.ClassType("r.JB"), kType = new Ir.ClassType("r.K"), lType = new Ir.ClassType("r.L");
        Method up = new Method("r.Use#up(Lr/EM;)Lr/E;", eType, param("m", middleType));
        up.body.add(ret(load("m"))); methods.add(up.build());
        Method middleTag = new Method("r.Use#middleTag(Lr/M;)I", Ir.Type.I, param("m", M));
        middleTag.body.add(ret(new Ir.Test("r.C", load("m")))); methods.add(middleTag.build());
        Method joined = new Method("r.Use#joined(Lr/J;)I", Ir.Type.I, param("j", jType));
        List<Ir.Code> first = List.of(joined.narrow("ja", jaType, "j"), check("ja"),
                joined.assign("k", kType, new Ir.Load(field("ja", "r.JA", "box"))), check("k"),
                joined.assign("w", ARRAY, new Ir.Load(field("k", "r.K", "w"))));
        List<Ir.Code> second = List.of(joined.narrow("jb", jbType, "j"), check("jb"),
                joined.assign("l", lType, new Ir.Load(field("jb", "r.JB", "box"))), check("l"),
                joined.assign("w", ARRAY, new Ir.Load(field("l", "r.L", "w"))));
        joined.body.add(when("r.JA", "j", first, List.of(when("r.JB", "j", second, List.of(ret(integer(-1)))))));
        joined.body.add(check("w"));
        joined.body.add(new Ir.CallStmt(call("java.util.Arrays#fill([II)V", null, load("w"), integer(17)), LINE));
        joined.body.add(joined.assign("len", Ir.Type.I, new Ir.Alen(new Ir.LocalPlace("w"))));
        joined.body.add(ret(load("len"))); methods.add(joined.build());
        List<Ir.ClassRecord> records = new ArrayList<>(base.classes());
        records.add(new Ir.ClassRecord("r.E", Ir.ClassKind.ABSTRACT, "java.lang.Object", List.of(), true, List.of("r.EM")));
        records.add(new Ir.ClassRecord("r.EM", Ir.ClassKind.ABSTRACT, "r.E", List.of(), true, List.of("r.E2", "r.E1")));
        records.add(leaf("r.E1", "r.EM")); records.add(leaf("r.E2", "r.EM"));
        records.add(new Ir.ClassRecord("r.J", Ir.ClassKind.ABSTRACT, "java.lang.Object", List.of(), true, List.of("r.JA", "r.JB")));
        records.add(leaf("r.JA", "r.J", member("box", "Lr/K;", true)));
        records.add(leaf("r.JB", "r.J", member("box", "Lr/L;", true)));
        records.add(leaf("r.K", "java.lang.Object", member("keep", "I", false), member("w", "[I", false)));
        records.add(leaf("r.L", "java.lang.Object", member("keep", "J", false), member("w", "[I", false)));
        records.add(leaf("r.H", "java.lang.Object", member("s", "Lr/S;", false)));
        records.add(leaf("r.VH", "java.lang.Object", member("a", "Lr/A;", false)));
        methods.sort(Comparator.comparing(Ir.Method::id)); records.sort(Comparator.comparing(Ir.ClassRecord::name));
        Ir.Document doc = IrReader.read(IrWriter.write(new Ir.Document(methods, records)));
        var checked = OwnChecker.check(doc);
        assertTrue(checked.manifest().methods().stream().allMatch(m -> m instanceof achates.own.Manifest.Accepted), checked.manifest().toString());
        var emitted = LeanEmitter.emit(doc);
        try (LeanScratch model = LeanScratch.build(emitted)) {
            String a = "{\"r.A\":{\"n\":4,\"w\":[3]}}", updated = "{\"r.A\":{\"n\":8,\"w\":[9]}}";
            for (String name : List.of("touch", "throughCall", "holder")) {
                String arg = name.equals("holder") ? "{\"s\":" + a + "}" : a;
                String post = name.equals("holder") ? "{\"s\":" + updated + "}" : updated;
                assertCall(model, "r.Use#" + name + "(Lr/" + (name.equals("holder") ? "H" : "S") + ";)I", arg, "8", "[" + post + "]");
            }
            assertCall(model, moveNode.id, "{\"a\":{\"n\":1,\"w\":[2]}},5", "8", "[{\"a\":{\"n\":8,\"w\":[9]}}]");
            assertCall(model, variantCall.id, "{\"n\":4,\"w\":[3]}", "8", "[{\"n\":8,\"w\":[9]}]");
            assertCall(model, direct.id, "6", "{\"r.A\":{\"n\":6,\"w\":[0]}}", "[]");
            assertCall(model, replace.id, "{\"s\":" + a + "},5", "8", "[{\"s\":" + updated + "}]");
            assertCall(model, "r.Use#touch(Lr/S;)I", "{\"r.B\":{\"n\":6}}", "-1", "[{\"r.B\":{\"n\":6}}]");
            assertCall(model, "r.Use#makeNode(I)Lr/S;", "5", "{\"r.A\":{\"n\":5,\"w\":[0]}}", "[]");
            assertCall(model, "r.Use#member(Lr/S;)I", a, "1", "[]");
            assertCall(model, "r.Use#member(Lr/S;)I", "{\"r.C\":{}}", "0", "[]");
            for (String value : List.of("{\"r.E1\":{}}", "{\"r.E2\":{}}", "null")) {
                assertCall(model, identity.id, value, value, "[]");
                assertCall(model, up.id, value, value, "[]");
            }
            assertCall(model, middleTag.id, "{\"r.C\":{}}", "1", "[]");
            assertCall(model, middleTag.id, "{\"r.D\":{}}", "0", "[]");
            assertCall(model, middleTag.id, a, "0", "[]");
            assertCall(model, joined.id, "{\"r.JA\":{\"box\":{\"keep\":3,\"w\":[2,5]}}}", "2",
                    "[{\"r.JA\":{\"box\":{\"keep\":3,\"w\":[17,17]}}}]");
            assertCall(model, joined.id, "{\"r.JB\":{\"box\":{\"keep\":\"-9\",\"w\":[5]}}}", "1",
                    "[{\"r.JB\":{\"box\":{\"keep\":\"-9\",\"w\":[17]}}}]");
            for (String bad : List.of("{}", "{\"r.S\":{}}", "{\"r.E1\":{}}", "{\"r.A\":null}",
                    "{\"r.A\":{\"n\":4}}", "{\"r.A\":{\"n\":4,\"w\":[3],\"extra\":0}}",
                    "{\"r.C\":{},\"r.D\":{}}", "{\"r.A\":{\"n\":2147483648,\"w\":[3]}}")) {
                var refused = model.serve(touch.id, List.of("{\"v\":\"achates-value/0.1\",\"args\":[" + bad + "]}"));
                assertEquals(1, refused.exit(), bad + refused.err()); assertEquals("", refused.out(), bad);
            }
        }
    }

    private static void assertCall(LeanScratch model, String id, String args, String value, String post) throws Exception {
        var result = model.serve(id, List.of("{\"v\":\"achates-value/0.1\",\"args\":[" + args + "]}"));
        assertEquals(0, result.exit(), id + result.err());
        assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":" + value + ",\"post\":" + post + "}\n", result.out(), id);
    }

}
