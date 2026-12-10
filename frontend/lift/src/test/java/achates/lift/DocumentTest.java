package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertSame;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrWriter;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * {@link Lifter#liftDocument}: the run of {@code docs/ir-spec.md} 7.1 as a document, with the structurer's verdict part of
 * {@code S0} (an irreducible method has no model, so its callers have none). The structurer is a stand-in here (the module that has
 * the real one depends on this one): it structures a method of one block and refuses any other with {@code IRREDUCIBLE_CFG}, which is
 * all the closure needs of it. The real structurer's run through {@code liftDocument} is in {@code frontend/structure}.
 */
@Tag("fast")
class DocumentTest {
    private static final String SOURCE = """
            package p;
            public class D {
                static int g(int x) { return x * 3 + 1; }
                static int h(int x) { return x - 2; }
                static int loop(int n) { int s = 0; while (n > 0) { s += g(n); n--; } return s; }
                static int needsLoop(int n) { return loop(n) + 1; }
                static int viaNeedsLoop(int n) { return needsLoop(n) * 2; }
                static int independent(int n) { return h(n) + g(n); }
                static int loopAndJdk(int n) { int s = Math.abs(n); while (n > 0) { n--; } return s + g(n); }
                static int callsLoopAndJdk(int n) { return loopAndJdk(n); }
                static int selfCall(int n) { return n + selfCall(n); }
                static void v(int x) { }
                static Object o(int x) { return null; }
                static int voidInLoop(int n) { while (n > 0) { v(n); n--; } return n; }
                static int voidOnce(int n) { v(n); return n; }
                static int referenceDroppedInLoop(int n) { while (n > 0) { o(n); n--; } return n; }
            }
            """;

    private static Map<String, byte[]> classes;

    @BeforeAll
    static void compile() {
        classes = Compile.java("p.D", SOURCE);
    }

    private static String id(String name, String desc) {
        return "p.D#" + name + desc;
    }

    /** A stand-in structurer: a method of one block is its statements; any other is {@code IRREDUCIBLE_CFG}. */
    private static final class Straight implements Lifter.Structure<RuntimeException> {
        final List<String> called = new ArrayList<>();

        @Override
        public Ir.Method structure(BlockForm.Lifted m) {
            called.add(m.id());
            if (m.blocks().size() == 1 && m.blocks().get(0).terminator() instanceof BlockForm.Exit) {
                return new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), m.locals(), m.blocks().get(0).statements());
            }
            return new Ir.Refused(m.id(), m.compiler(), List.of(new Ir.Reason("IRREDUCIBLE_CFG", Optional.empty(), Optional.of(m.blocks().get(1).at()), m.blocks().get(1).line())));
        }
    }

    /** A stand-in that keeps what it is asked about, and answers as {@link Straight} does. */
    private static final class Recording implements Lifter.Structure<RuntimeException> {
        final Straight inner = new Straight();
        final Map<String, BlockForm.Lifted> asked = new java.util.LinkedHashMap<>();

        @Override
        public Ir.Method structure(BlockForm.Lifted m) {
            asked.put(m.id(), m);
            return inner.structure(m);
        }
    }

    private static Ir.Document document(Straight structure, boolean closure, String... entries) throws Exception {
        return Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(entries), Ir.Compiler.javac, closure, structure, Lifter.Dialect.M3);
    }

    private static Ir.Method method(Ir.Document doc, String id) {
        return doc.methods().stream().filter(m -> m.id().equals(id)).findFirst().orElseThrow();
    }

    private static List<String> reasons(Ir.Method m) {
        List<String> out = new ArrayList<>();
        for (Ir.Reason r : ((Ir.Refused) m).reasons()) {
            out.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse(""));
        }
        return out;
    }

    @Test
    void aStraightLineRunIsADocumentWithItsCallsAndIsValid() throws Exception {
        Straight s = new Straight();
        Ir.Document doc = document(s, true, id("independent", "(I)I"));
        assertEquals(List.of(id("g", "(I)I"), id("h", "(I)I"), id("independent", "(I)I")), doc.methods().stream().map(Ir.Method::id).toList());
        assertTrue(doc.methods().stream().allMatch(m -> m instanceof Ir.Lifted));
        Ir.Lifted independent = (Ir.Lifted) method(doc, id("independent", "(I)I"));
        assertEquals(List.of(Ir.AssignCall.class, Ir.AssignCall.class, Ir.Return.class), independent.code().stream().map(Object::getClass).toList());
        // the structurer is called once for each method the lifter accepts, in the order of the ids
        assertEquals(List.of(id("g", "(I)I"), id("h", "(I)I"), id("independent", "(I)I")), s.called);
    }

    @Test
    void aCallerOfAMethodTheStructurerRefusesIsRefusedAndSoAreItsCallers() throws Exception {
        Straight s = new Straight();
        Ir.Document doc = document(s, true, id("viaNeedsLoop", "(I)I"));
        assertEquals(List.of(id("g", "(I)I"), id("loop", "(I)I"), id("needsLoop", "(I)I"), id("viaNeedsLoop", "(I)I")), doc.methods().stream().map(Ir.Method::id).toList());
        assertTrue(method(doc, id("g", "(I)I")) instanceof Ir.Lifted);
        assertEquals(1, reasons(method(doc, id("loop", "(I)I"))).size());
        assertTrue(reasons(method(doc, id("loop", "(I)I"))).get(0).startsWith("IRREDUCIBLE_CFG@"));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.D#loop(I)I@1"), reasons(method(doc, id("needsLoop", "(I)I"))));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.D#needsLoop(I)I@1"), reasons(method(doc, id("viaNeedsLoop", "(I)I"))));
    }

    @Test
    void theLiftersPartAloneWouldHaveLiftedTheCallersWhichIsWhatTheStructurersVerdictChanges() throws Exception {
        List<BlockForm.Method> blocks = Lifter.liftBlocks(ClassPath.ofClasses(classes), List.of(id("viaNeedsLoop", "(I)I")), Ir.Compiler.javac, true, Lifter.Dialect.M3);
        assertTrue(blocks.stream().allMatch(m -> m instanceof BlockForm.Lifted), blocks.toString());
    }

    @Test
    void aMethodTheStructurerRefusesKeepsItsOwnReasonAndGetsOneForEachCallWithNoModel() throws Exception {
        Ir.Document doc = document(new Straight(), true, id("callsLoopAndJdk", "(I)I"));
        // loopAndJdk: IRREDUCIBLE_CFG (the stand-in's reason) and UNKNOWN_EXTERNAL for Math.abs; g is lifted and not named
        List<String> r = reasons(method(doc, id("loopAndJdk", "(I)I")));
        assertEquals(2, r.size(), r.toString());
        assertTrue(r.stream().anyMatch(x -> x.equals("UNKNOWN_EXTERNAL:java.lang.Math#abs(I)I@1")), r.toString());
        assertTrue(r.stream().anyMatch(x -> x.startsWith("IRREDUCIBLE_CFG@")), r.toString());
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.D#loopAndJdk(I)I@1"), reasons(method(doc, id("callsLoopAndJdk", "(I)I"))));
    }

    @Test
    void aMethodThatCallsItselfIsAModeledCycleOfOne() throws Exception {
        Ir.Document doc = document(new Straight(), false, id("selfCall", "(I)I"));
        assertTrue(method(doc, id("selfCall", "(I)I")) instanceof Ir.Lifted);
    }

    @Test
    void withoutTheClosureTheEntriesAreTheRun() throws Exception {
        Ir.Document alone = document(new Straight(), false, id("independent", "(I)I"));
        assertEquals(List.of(id("independent", "(I)I")), alone.methods().stream().map(Ir.Method::id).toList());
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.D#h(I)I@1", "UNKNOWN_EXTERNAL:p.D#g(I)I@5"), reasons(alone.methods().get(0)));
    }

    @Test
    void theDocumentIsTheSameBytesEveryTime() throws Exception {
        String once = IrWriter.text(document(new Straight(), true, id("viaNeedsLoop", "(I)I"), id("independent", "(I)I")));
        String again = IrWriter.text(document(new Straight(), true, id("independent", "(I)I"), id("viaNeedsLoop", "(I)I"), id("independent", "(I)I")));
        assertEquals(once, again);
    }

    @Test
    void aStructurerThatAnswersForAnotherMethodOrThrowsIsAFailureAndAnException() {
        // a record that would be valid for the method that it names, which is not the one asked about
        Ir.Reason plausible = new Ir.Reason("MONITOR", Optional.empty(), Optional.of(0), Optional.empty());
        assertThrows(LiftFailure.class, () -> Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(id("g", "(I)I")), Ir.Compiler.javac, false,
                (Lifter.Structure<RuntimeException>) m -> new Ir.Refused(id("h", "(I)I"), Ir.Compiler.javac, List.of(plausible)), Lifter.Dialect.M3));
        assertThrows(LiftFailure.class, () -> Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(id("g", "(I)I")), Ir.Compiler.javac, false,
                (Lifter.Structure<RuntimeException>) m -> new Ir.Refused(m.id(), Ir.Compiler.ecj, List.of(plausible)), Lifter.Dialect.M3));
        IllegalStateException boom = new IllegalStateException("boom");
        IllegalStateException thrown = assertThrows(IllegalStateException.class, () -> Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(id("g", "(I)I")), Ir.Compiler.javac, false,
                (Lifter.Structure<RuntimeException>) m -> {
                    throw boom;
                }, Lifter.Dialect.M3));
        assertSame(boom, thrown);
    }

    @Test
    void aStructuredMethodThatIsNotAValidDocumentIsAFailureOfTheTool() {
        // a body that ends in no return: V-BODY-1 / V-RET, which the structurer's own validation is there to keep out
        LiftFailure e = assertThrows(LiftFailure.class, () -> Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(id("g", "(I)I")), Ir.Compiler.javac, false,
                (Lifter.Structure<RuntimeException>) m -> new Ir.Lifted(m.id(), m.compiler(), m.params(), m.ret(), List.of(), List.<Ir.Code>of()), Lifter.Dialect.M3));
        assertTrue(e.getMessage().startsWith(id("g", "(I)I") + ": "), e.getMessage());
    }

    @Test
    void theStructurerIsNotAskedAboutAMethodTheLifterRefused() throws Exception {
        Straight s = new Straight();
        Ir.Document doc = document(s, true, id("callsLoopAndJdk", "(I)I"));
        assertTrue(s.called.contains(id("g", "(I)I")));
        // a refused method never reaches the structurer (here none of the three is refused by the scan, so all three are)
        assertEquals(doc.methods().size(), s.called.size(), s.called.toString());
        Straight t = new Straight();
        Map<String, byte[]> withFloat = Compile.java("p.F", "package p; public class F { static int bad(int x) { return (int) (x * 1.5f); } public static int f(int x) { return bad(x); } }");
        Ir.Document d = Lifter.liftDocument(ClassPath.ofClasses(withFloat), List.of("p.F#f(I)I"), Ir.Compiler.javac, true, t, Lifter.Dialect.M3);
        assertEquals(List.of("p.F#f(I)I"), t.called); // bad is refused by the scan and never structured; f is lifted by the lifter and structured, then leaves M*
        assertTrue(d.methods().stream().allMatch(m -> m instanceof Ir.Refused));
    }

    // ---- a method that is not translated: its callee has no model, and step 3 still looks at its blocks (L19) ----

    @Test
    void aCallerOfAVoidCalleeIsAskedAboutItsBlocksAndTheStructurersRefusalIsItsReasonBesideTheCallees() throws Exception {
        Recording s = new Recording();
        Ir.Document doc = Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(id("voidInLoop", "(I)I")), Ir.Compiler.javac, true, s, Lifter.Dialect.M3);
        assertEquals(List.of(id("v", "(I)V"), id("voidInLoop", "(I)I")), doc.methods().stream().map(Ir.Method::id).toList());
        // the loop has three blocks, which the stand-in refuses at the second; the call is at offset 5 and the second block at 4
        assertEquals(List.of("IRREDUCIBLE_CFG@4", "UNKNOWN_EXTERNAL:p.D#v(I)V@5"), reasons(method(doc, id("voidInLoop", "(I)I"))));
        // since M3 a method that returns nothing is lifted (L8: `return` has no value); its callers have no model of it for a call (V-CALL-1, 7.1)
        assertTrue(method(doc, id("v", "(I)V")) instanceof Ir.Lifted);
        // the callee is structured as any lifted method is; the caller is asked about once, with its blocks
        assertEquals(List.of(id("v", "(I)V"), id("voidInLoop", "(I)I")), new ArrayList<>(s.asked.keySet()));
        BlockForm.Lifted shape = s.asked.get(id("voidInLoop", "(I)I"));
        assertEquals(3, shape.blocks().size());
        assertEquals(List.of(Ir.CallStmt.class, Ir.Assign.class), shape.blocks().get(1).statements().stream().<Class<?>>map(Object::getClass).toList());
    }

    @Test
    void aVerdictThatIsNotARefusalGivesTheCallerOnlyTheReasonsOfItsCalls() throws Exception {
        Recording s = new Recording();
        Ir.Document doc = Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(id("voidOnce", "(I)I")), Ir.Compiler.javac, true, s, Lifter.Dialect.M3);
        // the stand-in structures the one block, and the record that comes of it is not used: the method has no body, and its callee no model
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.D#v(I)V@1"), reasons(method(doc, id("voidOnce", "(I)I"))));
        assertEquals(List.of(Ir.CallStmt.class, Ir.Return.class), s.asked.get(id("voidOnce", "(I)I")).blocks().get(0).statements().stream().<Class<?>>map(Object::getClass).toList());
        // the callee has a record with a body (7.1: a callee with V is in S0 from M3) and no call of it is a call node: the caller is refused
        assertTrue(method(doc, id("v", "(I)V")) instanceof Ir.Lifted);
        assertTrue(method(doc, id("voidOnce", "(I)I")) instanceof Ir.Refused);
        // the statement of the call has the line of its instruction, as a call that is translated does (L10)
        assertTrue(((Ir.CallStmt) s.asked.get(id("voidOnce", "(I)I")).blocks().get(0).statements().get(0)).line().isPresent());
    }

    @Test
    void aCallerOfAReferenceReturningCalleeIsAskedAboutItsBlocksToo() throws Exception {
        Recording s = new Recording();
        Ir.Document doc = Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(id("referenceDroppedInLoop", "(I)I")), Ir.Compiler.javac, true, s, Lifter.Dialect.M3);
        assertEquals(List.of("IRREDUCIBLE_CFG@4", "UNKNOWN_EXTERNAL:p.D#o(I)Ljava/lang/Object;@5"), reasons(method(doc, id("referenceDroppedInLoop", "(I)I"))));
        // o(n) and the pop that drops it are one statement: the entry the call leaves is a reference, which only a shape holds
        assertEquals(List.of(Ir.CallStmt.class, Ir.Assign.class), s.asked.get(id("referenceDroppedInLoop", "(I)I")).blocks().get(1).statements().stream().<Class<?>>map(Object::getClass).toList());
    }

    @Test
    void theLiftersPartAloneIsUnchangedByAShapeAndRefusesTheCallerWithTheCalleesReasonOnly() throws Exception {
        List<BlockForm.Method> run = Lifter.liftBlocks(ClassPath.ofClasses(classes), List.of(id("voidInLoop", "(I)I")), Ir.Compiler.javac, true, Lifter.Dialect.M3);
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.D#v(I)V@5"), ((BlockForm.Refused) BlockLift.of(run, id("voidInLoop", "(I)I"))).record().reasons().stream()
                .map(r -> r.code() + r.detail().map(d -> ":" + d).orElse("") + "@" + r.at().orElseThrow()).toList());
    }

    @Test
    void aStructurerThatFailsOnAShapeFailsTheRunAsItDoesOnABody() {
        IllegalStateException boom = new IllegalStateException("boom");
        IllegalStateException thrown = assertThrows(IllegalStateException.class, () -> Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(id("voidOnce", "(I)I")),
                Ir.Compiler.javac, true, (Lifter.Structure<RuntimeException>) m -> {
                    throw boom;
                }, Lifter.Dialect.M3));
        assertSame(boom, thrown);
        // and the answer for another method is as much a failure as for a body
        assertThrows(LiftFailure.class, () -> Lifter.liftDocument(ClassPath.ofClasses(classes), List.of(id("voidOnce", "(I)I")), Ir.Compiler.javac, true,
                (Lifter.Structure<RuntimeException>) m -> new Ir.Refused(id("g", "(I)I"), Ir.Compiler.javac, List.of(new Ir.Reason("MONITOR", Optional.empty(), Optional.of(0), Optional.empty()))), Lifter.Dialect.M3));
    }

    @Test
    void aCallerWithAReferenceAtAJoinIsNotAskedAboutBecauseTheStackEntryRowFiredFirst() throws Exception {
        Asm asm = new Asm("a.F", true).method("f", "(I)I", mv -> {
            org.objectweb.asm.Label l = new org.objectweb.asm.Label();
            mv.visitMethodInsn(org.objectweb.asm.Opcodes.INVOKESTATIC, "a/F", "s", "()Ljava/lang/String;", false);
            mv.visitVarInsn(org.objectweb.asm.Opcodes.ILOAD, 0);
            mv.visitJumpInsn(org.objectweb.asm.Opcodes.IFEQ, l);
            mv.visitInsn(org.objectweb.asm.Opcodes.POP);
            mv.visitInsn(org.objectweb.asm.Opcodes.ICONST_1);
            mv.visitInsn(org.objectweb.asm.Opcodes.IRETURN);
            mv.visitLabel(l);
            mv.visitInsn(org.objectweb.asm.Opcodes.POP);
            mv.visitInsn(org.objectweb.asm.Opcodes.ICONST_2);
            mv.visitInsn(org.objectweb.asm.Opcodes.IRETURN);
        });
        Recording s = new Recording();
        Ir.Document doc = Lifter.liftDocument(ClassPath.ofClasses(asm.classes()), List.of(asm.id("f", "(I)I")), Ir.Compiler.javac, false, s, Lifter.Dialect.M3);
        assertEquals(List.of(), new ArrayList<>(s.asked.keySet()));
        assertEquals(List.of("UNKNOWN_EXTERNAL:a.F#s()Ljava/lang/String;@0", "UNSUPPORTED_INSN:pop@7", "UNSUPPORTED_INSN:pop@10"), reasons(doc.methods().get(0)));
    }
}
