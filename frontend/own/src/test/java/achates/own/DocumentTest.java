package achates.own;

import static achates.own.T.m;
import static achates.own.T.n;
import static achates.own.T.put;
import static achates.own.T.retVoid;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrException;
import achates.ir.IrWriter;
import java.nio.charset.StandardCharsets;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The checker as a library: what it reads, what it refuses before it judges, and what it gives back (docs/ownership.md sections 1 and 8). */
@Tag("fast")
class DocumentTest {
    @Test
    void aTextThatIsNotAnIrDocumentIsRefusedWithTheReadersMessage() {
        assertThrows(IrException.class, () -> OwnChecker.check("not json".getBytes(StandardCharsets.UTF_8)));
        assertThrows(IrException.class, () -> OwnChecker.check("{}".getBytes(StandardCharsets.UTF_8)));
        assertThrows(IrException.class, () -> OwnChecker.check(new byte[0]));
    }

    @Test
    void aDocumentThatBreaksARuleOfTheValidatorGetsNoManifest() {
        // V-USE-1: t is neither a parameter nor a declared local
        T.M bad = m("bad").p("a", "[I").local("t", "[I").body(T.put("t", n(0), n(1)), retVoid());
        IrException e = assertThrows(IrException.class, () -> OwnChecker.check(IrWriter.write(rawDoc(bad))));
        assertTrue(e.errors().stream().anyMatch(x -> x.rule().equals("V-USE-1")), e.errors().toString());
    }

    /** A document with the method as it is, whatever the validator says (the builder's own checks of {@code T.M} are for valid documents). */
    private static Ir.Document rawDoc(T.M mm) {
        Ir.Lifted l = mm.build();
        return new Ir.Document(List.of(new Ir.Lifted(l.id(), l.compiler(), l.params(), l.ret(), l.locals(), l.code(), l.outlines())));
    }

    @Test
    void theSameDocumentGivesTheSameBytes() {
        Ir.Document d = T.doc(m("f").p("a", "[I").body(put("a", n(0), n(1)), retVoid()), m("g").p("x", "I").ret("I").body(T.ret(v("x"))));
        assertArrayEquals(T.check(d).manifestBytes(), T.check(d).manifestBytes());
        byte[] ir = IrWriter.write(d);
        try {
            assertArrayEquals(OwnChecker.check(ir).manifestBytes(), OwnChecker.check(ir).manifestBytes());
        } catch (Exception e) {
            throw new AssertionError(e);
        }
    }

    @Test
    void theEntriesCanBeLookedUpById() {
        Checked c = T.check(m("f").p("a", "[I").body(put("a", n(0), n(1)), retVoid()),
                m("g").p("m", "[[I").p("b", "[I").body(T.putRow("m", n(0), "b"), retVoid()));
        assertTrue(c.accepted("p.A#f([I)V").isPresent());
        assertEquals(Optional.empty(), c.rejected("p.A#f([I)V"));
        assertTrue(c.rejected("p.A#g([[I[I)V").isPresent());
        assertEquals(Optional.empty(), c.accepted("p.A#g([[I[I)V"));
        assertEquals(Optional.empty(), c.accepted("p.A#nothing()V"));
        assertEquals(List.of("p.A#f([I)V"), List.copyOf(c.resolutions().keySet()));
    }

    @Test
    void aDocumentOfRefusedMethodsOnlyHasOneRejectedEntryEach() {
        Checked c = T.check(T.doc(T.refused("p.A#a(I)I", T.reason("MONITOR", null, null, null)), T.refused("p.A#b(I)I", T.reason("FLOAT", "F", null, null))));
        assertEquals(List.of("MONITOR"), T.reasons(c, "p.A#a(I)I"));
        assertEquals(List.of("FLOAT:F"), T.reasons(c, "p.A#b(I)I"));
        assertEquals(java.util.Map.of(), c.resolutions());
    }

    @Test
    void aMethodIsNeverRejectedBecauseAnotherInTheDocumentWas() {
        Checked c = T.check(T.doc(m("ok").p("a", "[I").body(put("a", n(0), n(1)), retVoid()).build(),
                T.refused("p.A#zz(I)I", T.reason("MONITOR", null, null, null))));
        assertTrue(c.accepted("p.A#ok([I)V").isPresent());
    }

    @Test
    void aTypeThatSection3HasNoRuleForIsUnsupportedTypeWithTheDescriptor() {
        // the reader lets no such type through (V-TYP-1), so the rule is exercised on the model of the checker directly: V is no type of a parameter or a local
        Ir.Lifted l = new Ir.Lifted("p.A#f()V", Ir.Compiler.javac, List.of(new Ir.Param("x", Ir.Prim.V, false, false)), new Ir.Ret(Ir.Type.V, false, false),
                List.of(new Ir.Local("y", Ir.Prim.V)), List.of(new Ir.ReturnVoid(Optional.empty())));
        assertEquals(List.of("UNSUPPORTED_TYPE:V"), T.reasonList(MethodAnalysis.unsupportedTypes(l, TypeClasses.NONE, java.util.Set.of())));
        // and every type that the model has is supported
        assertEquals(List.of(), MethodAnalysis.unsupportedTypes(m("f").p("a", "[[J").p("b", "Z").p("c", "[B").ret("[B").body(T.ret(T.nul("[B"))).build(), TypeClasses.NONE, java.util.Set.of()));
    }

    @Test
    void theBytesOfTheResultAreUtf8WithNoByteOrderMark() {
        byte[] b = T.check(m("f").p("a", "[I").body(retVoid())).manifestBytes();
        assertEquals('{', b[0]);
        assertEquals('\n', b[b.length - 1]);
    }
}
