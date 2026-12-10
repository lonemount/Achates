package achates.own;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Ownership 3.1: types, first boundary, reference-preserving flows and the unchanged ownership failures. */
@Tag("fast")
class ClosedTreesTest {
    private static final Optional<Integer> LINE = Optional.empty();
    private static Ir.Type type(String name) { return new Ir.ClassType("r." + name); }
    private static Ir.FieldRecord field(String name, String type, boolean immutable) { return new Ir.FieldRecord(name, type, immutable, false, false); }
    private static Ir.ClassRecord variant(String name, String parent, Ir.FieldRecord... fields) { return new Ir.ClassRecord("r." + name, Ir.ClassKind.FINAL, "r." + parent, List.of(fields)); }
    private static Ir.ClassRecord node(String name, String parent, List<Ir.FieldRecord> fields, String... children) {
        return new Ir.ClassRecord("r." + name, Ir.ClassKind.ABSTRACT, parent, fields, true, List.of(children));
    }
    private static List<Ir.ClassRecord> classes(Ir.ClassRecord a, Ir.ClassRecord b) {
        return List.of(a, b, node("M", "r.S", List.of(), "r.A"), node("S", "java.lang.Object", List.of(), "r.B", "r.M"));
    }
    private static List<Ir.ClassRecord> mixed() { return classes(variant("A", "M", field("n", "I", false)), variant("B", "S")); }
    private static Ir.Expr load(String name) { return new Ir.Load(new Ir.LocalPlace(name)); }
    private static Ir.Expr integer(int n) { return new Ir.Const(Ir.Type.I, Integer.toString(n)); }
    private static Ir.Code copy(String to, String from) { return new Ir.Assign(to, load(from), LINE); }
    private static Ir.Code narrow(String to, String from) { return new Ir.Assign(to, load(from), true, LINE); }
    private static Ir.Code ret(int n) { return new Ir.Return(integer(n), LINE); }
    private static Ir.Code nonnull(String name) { return new Ir.CheckNonNull(new Ir.LocalPlace(name), LINE); }
    private static Ir.If whenA(String subject, List<Ir.Code> yes, List<Ir.Code> no) {
        return new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpne, new Ir.Test("r.A", load(subject)), integer(0)), yes, no, LINE);
    }
    private static Ir.Lifted method(String name, Ir.Ret ret, List<Ir.Local> locals, List<Ir.Code> body) {
        return new Ir.Lifted("r.Use#" + name + "(Lr/A;)" + ret.type().descriptor(), Ir.Compiler.assembler,
                List.of(new Ir.Param("a", type("A"), false, false)), ret, locals, body);
    }
    private static Ir.Local local(String name, String cls) { return new Ir.Local(name, type(cls)); }
    private static Checked check(Ir.Lifted method) throws Exception { return OwnChecker.check(new Ir.Document(List.of(method), mixed())); }

    @Test void classificationUsesAllVariantsForSupportAndTheSubtreeForItsFootprint() {
        TypeClasses classes = new TypeClasses(mixed());
        assertEquals(TypeClasses.Kind.OWNED, classes.kind("r.A"));
        assertEquals(TypeClasses.Kind.VALUE, classes.kind("r.B"));
        assertEquals(TypeClasses.Kind.OWNED, classes.kind("r.M"));
        assertEquals(TypeClasses.Kind.OWNED, classes.kind("r.S"));
        TypeClasses values = new TypeClasses(classes(variant("A", "M"), variant("B", "S")));
        assertEquals(TypeClasses.Kind.VALUE, values.kind("r.S"));
        TypeClasses valueSubtree = new TypeClasses(classes(variant("A", "M"), variant("B", "S", field("n", "I", false))));
        assertEquals(TypeClasses.Kind.VALUE, valueSubtree.kind("r.M"));
        assertEquals(TypeClasses.Kind.OWNED, valueSubtree.kind("r.S"));
        for (String descriptor : List.of("F", "D", "Ljava/lang/Object;", "Lr/S;")) {
            TypeClasses open = new TypeClasses(classes(variant("A", "M", field("bad", descriptor, true)), variant("B", "S")));
            assertEquals(TypeClasses.Kind.OPEN, open.kind("r.A"), descriptor);
            assertEquals(TypeClasses.Kind.VALUE, open.kind("r.B"), descriptor);
            assertEquals(TypeClasses.Kind.OPEN, open.kind("r.M"), descriptor);
            assertEquals(TypeClasses.Kind.OPEN, open.kind("r.S"), descriptor);
        }
    }

    @Test void inheritedStateAndUnlistedRecordsDoNotAcquireVariantTypes() {
        List<Ir.ClassRecord> records = new ArrayList<>(mixed());
        records.set(2, node("M", "r.S", List.of(field("hidden", "I", true)), "r.A"));
        records.add(new Ir.ClassRecord("r.Unlisted", Ir.ClassKind.FINAL, "r.S", List.of()));
        TypeClasses classes = new TypeClasses(records);
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("r.A"));
        assertEquals(TypeClasses.Kind.VALUE, classes.kind("r.B"));
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("r.M"));
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("r.S"));
        assertEquals(TypeClasses.Kind.OPEN, classes.kind("r.Unlisted"));
    }

    @Test void aNodeOutsideTheValueFormatNameGrammarIsOpenAtTheRootOrInsideTheTree() throws Exception {
        for (String bad : List.of("Bad-name", "Bad\u0085")) {
            for (boolean badRoot : List.of(true, false)) {
                for (boolean immutable : List.of(true, false)) {
                    String root = badRoot ? bad : "S";
                    String middle = badRoot ? "M" : bad;
                    List<Ir.ClassRecord> records = java.util.stream.Stream.of(
                            variant("A", middle, field("n", "I", immutable)), variant("B", root),
                            node(middle, "r." + root, List.of(), "r.A"),
                            node(root, "java.lang.Object", List.of(), "r.B", "r." + middle))
                            .sorted(java.util.Comparator.comparing(Ir.ClassRecord::name)).toList();
                    TypeClasses classes = new TypeClasses(records);
                    TypeClasses.Kind kind = immutable ? TypeClasses.Kind.VALUE : TypeClasses.Kind.OWNED;
                    assertEquals(TypeClasses.Kind.OPEN, classes.kind("r." + bad));
                    // A node's invalid name does not invalidate its variants or another node in its tree.
                    assertEquals(kind, classes.kind("r.A"));
                    assertEquals(TypeClasses.Kind.VALUE, classes.kind("r.B"));
                    assertEquals(kind, classes.kind("r." + (badRoot ? middle : root)));

                    Ir.Lifted method = method("badNodeName", new Ir.Ret(Ir.Type.I, false, false),
                            List.of(local("s", bad)), List.of(copy("s", "a"), ret(0)));
                    var rejected = OwnChecker.check(new Ir.Document(List.of(method), records)).rejected(method.id()).orElseThrow();
                    assertEquals(List.of(new Ir.Reason("UNSUPPORTED_TYPE", Optional.of("Lr/" + bad.replace('\u0085', '\uFFFD') + ";"),
                            Optional.empty(), Optional.empty())), rejected.reasons());
                }
            }
        }
    }

    @Test void aSupportedNodeIsABoundaryTypeAndItsMethodsAreJudged() throws Exception {
        Ir.Lifted boundary = new Ir.Lifted("r.Use#boundary(Lr/S;)I", Ir.Compiler.assembler,
                List.of(new Ir.Param("s", type("S"), false, false)), new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(ret(0)));
        var checked = OwnChecker.check(new Ir.Document(List.of(boundary), mixed()));
        assertTrue(checked.accepted(boundary.id()).orElseThrow().assumes().contains("closed_world"));
        Ir.Lifted member = new Ir.Lifted("r.S#g()I", Ir.Compiler.assembler,
                List.of(new Ir.Param("this", type("S"), false, false)), new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(ret(0)));
        assertTrue(OwnChecker.check(new Ir.Document(List.of(member), mixed())).accepted(member.id()).isPresent());
    }

    @Test void aTagReadHasNoFieldReadOrWriteAndListsClosedWorld() throws Exception {
        Ir.Lifted method = method("tag", new Ir.Ret(Ir.Type.I, false, false), List.of(local("s", "S")),
                List.of(copy("s", "a"), new Ir.Return(new Ir.Test("r.B", load("s")), LINE)));
        var accepted = check(method).accepted(method.id()).orElseThrow();
        assertEquals(List.of(), accepted.reads());
        assertEquals(List.of(), accepted.writes());
        assertTrue(accepted.assumes().contains("closed_world"));
    }

    @Test void aTagReadsTheSnapshotWithAMaybeNullOrMultiplePathBinding() throws Exception {
        for (boolean nullable : List.of(true, false)) {
            Ir.Lifted method = new Ir.Lifted("r.Use#tagJoin(Lr/A;Lr/A;I)I", Ir.Compiler.assembler,
                    List.of(new Ir.Param("a", type("A"), false, false), new Ir.Param("b", type("A"), false, false),
                            new Ir.Param("c", Ir.Type.I, false, false)), new Ir.Ret(Ir.Type.I, false, false), List.of(local("s", "S")),
                    List.of(new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpne, load("c"), integer(0)), List.of(copy("s", "a")),
                            List.of(nullable ? new Ir.Assign("s", new Ir.Const(type("S"), "null"), LINE) : copy("s", "b")), LINE),
                            new Ir.Return(new Ir.Binop(Ir.BinOp.iadd, new Ir.Test("r.A", load("s")), integer(2)), LINE)));
            Checked checked = check(method);
            var accepted = checked.accepted(method.id()).orElseThrow(() -> new AssertionError(checked.manifest()));
            assertEquals(List.of(), accepted.reads());
            assertEquals(List.of(), accepted.writes());
            assertTrue(checked.resolutions().get(method.id()).at(StmtAddr.list(-1).at(1)).flatMap(f -> f.use("s")).isEmpty());
        }
    }

    @Test void copiedSubjectsAndNarrowedWritesKeepTheOriginalParameterRoot() throws Exception {
        Ir.FieldPlace n = new Ir.FieldPlace(new Ir.LocalPlace("x"), "r.A", "n");
        Ir.Lifted method = method("update", new Ir.Ret(Ir.Type.I, false, false),
                List.of(local("s", "S"), local("t", "S"), local("x", "A"), new Ir.Local("r", Ir.Type.I)),
                List.of(copy("s", "a"), copy("t", "s"), whenA("t", List.of(narrow("x", "s"), nonnull("x"),
                        new Ir.Store(n, integer(7), LINE), nonnull("a"), new Ir.Assign("r", new Ir.Load(new Ir.FieldPlace(new Ir.LocalPlace("a"), "r.A", "n")), LINE),
                        new Ir.Return(load("r"), LINE)), List.of(ret(-1)))));
        var accepted = check(method).accepted(method.id()).orElseThrow();
        assertEquals(List.of("a"), accepted.writes());
        assertEquals(List.of("a"), accepted.reads());
    }

    @Test void missingNarrowAndBorrowedReturnRemainOwnershipFailures() throws Exception {
        Ir.Lifted ordinary = method("ordinary", new Ir.Ret(Ir.Type.I, false, false), List.of(local("s", "S"), local("x", "A")),
                List.of(copy("s", "a"), whenA("s", List.of(copy("x", "s"), ret(1)), List.of(ret(0)))));
        assertTrue(check(ordinary).rejected(ordinary.id()).orElseThrow().reasons().stream().anyMatch(r -> r.code().equals("UNSUPPORTED_TYPE")));
        Ir.Lifted borrowed = method("borrowed", new Ir.Ret(type("A"), false, false), List.of(local("s", "S"), local("x", "A")),
                List.of(copy("s", "a"), whenA("s", List.of(narrow("x", "s"), new Ir.Return(load("x"), LINE)), List.of(new Ir.Return(load("a"), LINE)))));
        assertTrue(check(borrowed).rejected(borrowed.id()).orElseThrow().reasons().stream().anyMatch(r -> r.code().equals("ALIAS_RETURN")));
    }

    @Test void selectingASingleNodeMethodThroughAVariantHasACallableModel() throws Exception {
        Ir.Lifted member = new Ir.Lifted("r.M#g()I", Ir.Compiler.assembler, List.of(new Ir.Param("this", type("M"), false, false)),
                new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(ret(0)));
        Ir.Lifted caller = method("call", new Ir.Ret(Ir.Type.I, false, false), List.of(new Ir.Local("r", Ir.Type.I)),
                List.of(nonnull("a"), new Ir.AssignCall("r", new Ir.Call(member.id(), List.of(load("a")), Optional.of(Ir.Dispatch.cha)), LINE), new Ir.Return(load("r"), LINE)));
        var checked = OwnChecker.check(new Ir.Document(List.of(member, caller), mixed()));
        assertTrue(checked.accepted(caller.id()).orElseThrow().assumes().contains("closed_world"));
    }

    @Test void equallyNamedFieldsOnDifferentVariantViewsJoinAsTheSameBorrowedPath() throws Exception {
        Ir.Type array = Ir.Type.valueOf("[I");
        Ir.Lifted method = method("fields", new Ir.Ret(Ir.Type.I, false, false),
                List.of(local("s", "S"), local("x", "A"), new Ir.Local("w", array), local("y", "B"), new Ir.Local("r", Ir.Type.I)),
                List.of(copy("s", "a"), whenA("s", List.of(narrow("x", "s"), nonnull("x"),
                        new Ir.Assign("w", new Ir.Load(new Ir.FieldPlace(new Ir.LocalPlace("x"), "r.A", "w")), LINE)),
                        List.of(new Ir.If(new Ir.Cmp(Ir.CmpOp.icmpne, new Ir.Test("r.B", load("s")), integer(0)),
                                List.of(narrow("y", "s"), nonnull("y"), new Ir.Assign("w", new Ir.Load(new Ir.FieldPlace(new Ir.LocalPlace("y"), "r.B", "w")), LINE)), List.of(ret(0)), LINE))),
                        nonnull("w"), new Ir.Assign("r", new Ir.Alen(new Ir.LocalPlace("w")), LINE), new Ir.Return(load("r"), LINE)));
        var checked = OwnChecker.check(new Ir.Document(List.of(method), classes(variant("A", "M", field("w", "[I", false)), variant("B", "S", field("w", "[I", false)))));
        var accepted = checked.accepted(method.id()).orElseThrow();
        assertEquals(List.of("a"), accepted.reads());
        assertEquals(List.of(), accepted.writes());
        assertEquals(new Bound.Ref(new Path(Root.param(0), List.of(PathStep.field("w")))),
                checked.resolutions().get(method.id()).at(StmtAddr.list(-1).at(2)).orElseThrow().use("w").orElseThrow());
    }
    @Test void nodeFieldsAndAcyclicTreesParticipateInTheSameLeastFixedPoint() {
        List<Ir.ClassRecord> records = new ArrayList<>(mixed());
        records.add(new Ir.ClassRecord("r.H", Ir.ClassKind.FINAL, "java.lang.Object", List.of(field("s", "Lr/S;", true))));
        records.add(variant("OtherA", "Other", field("child", "Lr/S;", true)));
        records.add(node("Other", "java.lang.Object", List.of(), "r.OtherA"));
        TypeClasses types = new TypeClasses(records);
        for (String name : List.of("r.H", "r.OtherA", "r.Other")) assertEquals(TypeClasses.Kind.OWNED, types.kind(name));
        records.set(0, variant("A", "M", field("cycle", "Lr/Other;", true)));
        types = new TypeClasses(records);
        for (String name : List.of("r.S", "r.M", "r.A", "r.H", "r.OtherA", "r.Other")) assertEquals(TypeClasses.Kind.OPEN, types.kind(name));
        assertEquals(TypeClasses.Kind.VALUE, types.kind("r.B"));
    }

    @Test void theNamedNodeRuleIncludesUnusedLocalsFieldsAndTransitiveCallsButNotVariantAncestors() throws Exception {
        List<Ir.ClassRecord> records = new ArrayList<>(classes(variant("A", "M"), variant("B", "S")));
        records.add(new Ir.ClassRecord("r.H", Ir.ClassKind.FINAL, "java.lang.Object", List.of(field("s", "Lr/S;", true))));
        Ir.Lifted local = new Ir.Lifted("r.Use#local()I", Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false),
                List.of(local("unused", "S")), List.of(new Ir.Assign("unused", new Ir.Const(type("S"), "null"), LINE), ret(1)));
        Ir.Lifted field = new Ir.Lifted("r.Use#field(Lr/H;)I", Ir.Compiler.assembler,
                List.of(new Ir.Param("h", type("H"), false, false)), new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(ret(2)));
        Ir.Lifted caller = new Ir.Lifted("r.Use#caller()I", Ir.Compiler.assembler, List.of(), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("v", Ir.Type.I)), List.of(new Ir.AssignCall("v", new Ir.Call(local.id(), List.of()), LINE), new Ir.Return(load("v"), LINE)));
        Ir.Lifted tag = method("variantTag", new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(new Ir.Return(new Ir.Test("r.A", load("a")), LINE)));
        Ir.Lifted declaredStatic = new Ir.Lifted("r.S#constant()I", Ir.Compiler.assembler, List.of(),
                new Ir.Ret(Ir.Type.I, false, false), List.of(), List.of(ret(3)));
        Checked checked = OwnChecker.check(new Ir.Document(java.util.stream.Stream.<Ir.Method>of(local, field, caller, tag, declaredStatic).sorted(java.util.Comparator.comparing(Ir.Method::id)).toList(), records.stream().sorted(java.util.Comparator.comparing(Ir.ClassRecord::name)).toList()));
        for (Ir.Lifted m : List.of(local, field, caller)) assertEquals(1, checked.accepted(m.id()).orElseThrow().assumes().stream().filter("closed_world"::equals).count(), m.id());
        assertFalse(checked.accepted(tag.id()).orElseThrow().assumes().contains("closed_world"));
        assertFalse(checked.accepted(declaredStatic.id()).orElseThrow().assumes().contains("closed_world"));
        records.add(new Ir.ClassRecord("r.Leaf", Ir.ClassKind.CLASS, "java.lang.Object", List.of()));
        records.set(0, variant("A", "M", field("leaf", "Lr/Leaf;", true)));
        TypeClasses types = new TypeClasses(records);
        assertTrue(types.namesLeaf(java.util.Set.of("r.S")), "the closure must traverse the permitted list and variant fields");
    }

    @Test void boundaryNodesKeepOwnedBorrowingAndValueCopiesAndDoNotAllocateAbstractNodes() throws Exception {
        Ir.Lifted identity = new Ir.Lifted("r.Use#identity(Lr/S;)Lr/S;", Ir.Compiler.kotlinc,
                List.of(new Ir.Param("s", type("S"), true, false)), new Ir.Ret(type("S"), true, false), List.of(), List.of(new Ir.Return(load("s"), LINE)));
        assertTrue(OwnChecker.check(new Ir.Document(List.of(identity), mixed())).rejected(identity.id()).orElseThrow().reasons().stream().anyMatch(r -> r.code().equals("ALIAS_RETURN")));
        assertTrue(OwnChecker.check(new Ir.Document(List.of(identity), classes(variant("A", "M"), variant("B", "S")))).accepted(identity.id()).isPresent());
        Ir.Lifted ctor = new Ir.Lifted("r.S#<init>()V", Ir.Compiler.assembler,
                List.of(new Ir.Param("this", type("S"), false, false)), new Ir.Ret(Ir.Type.V, false, false), List.of(), List.of(new Ir.ReturnVoid(LINE)));
        assertTrue(OwnChecker.check(new Ir.Document(List.of(ctor), mixed())).rejected(ctor.id()).orElseThrow().reasons().stream().anyMatch(r -> r.code().equals("UNSUPPORTED_TYPE")));
    }

    @Test void separateGetterResultsDoNotShareTheFirstResultsNarrowing() throws Exception {
        List<Ir.ClassRecord> values = classes(variant("A", "M"), variant("B", "S"));
        Ir.Lifted getter = new Ir.Lifted("r.Use#get(Lr/S;)Lr/S;", Ir.Compiler.assembler,
                List.of(new Ir.Param("s", type("S"), false, false)), new Ir.Ret(type("S"), false, false), List.of(), List.of(new Ir.Return(load("s"), LINE)));
        Ir.Lifted user = new Ir.Lifted("r.Use#repeated(Lr/S;)I", Ir.Compiler.assembler,
                List.of(new Ir.Param("s", type("S"), false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(local("first", "S"), local("second", "S"), local("a", "A")),
                List.of(new Ir.AssignCall("first", new Ir.Call(getter.id(), List.of(load("s"))), LINE),
                    whenA("first", List.of(new Ir.AssignCall("second", new Ir.Call(getter.id(), List.of(load("s"))), LINE), copy("a", "second"), ret(1)), List.of(ret(0)))));
        var refused = OwnChecker.check(new Ir.Document(List.of(getter, user), values)).rejected(user.id()).orElseThrow();
        assertTrue(refused.reasons().stream().anyMatch(r -> r.code().equals("UNSUPPORTED_TYPE") && r.detail().orElse("").equals("Lr/A;")));
    }

}
