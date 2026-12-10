package achates.own;

import static org.junit.jupiter.api.Assertions.*;
import achates.ir.Ir;
import achates.ir.IrReader;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class MarkersTest {
    private static Ir.Document example() throws Exception {
        try (var input = MarkersTest.class.getResourceAsStream("/m6-default.json")) { return IrReader.read(input.readAllBytes()); }
    }

    @Test void markerHasCallableWordsButNoAcceptedEntry() throws Exception {
        Checked c = OwnChecker.check(example());
        String helper = "p.A#d$default(ILjava/lang/Object;)I";
        assertEquals(List.of("UNSUPPORTED_TYPE:Ljava/lang/Object;"), c.rejected(helper).orElseThrow().reasons().stream().map(r -> r.code() + ":" + r.detail().orElseThrow()).toList());
        assertEquals(List.of(), c.callable().get(helper).writes());
        assertEquals(List.of("clinit_ok", "no_stack_overflow", "no_oom"), c.callable().get(helper).assumes());
        T.assertCallableAssumptions(c);
        assertTrue(c.resolutions().containsKey(helper));
        assertTrue(c.accepted("p.A#use(I)I").isPresent());
        assertTrue(c.accepted(helper).isEmpty());
        assertFalse(new String(c.manifestBytes(), java.nio.charset.StandardCharsets.UTF_8).contains("nonnull(marker)"));
    }

    @Test void failedBodyAndFailedClosureRemoveTheCallableModel() throws Exception {
        Ir.Document original = example();
        Ir.Lifted helper = (Ir.Lifted) original.methods().getFirst();
        Ir.Param arr = new Ir.Param("a", Ir.Type.valueOf("[I"), false, false);
        Ir.Lifted bad = new Ir.Lifted("p.A#bad([I)[I", Ir.Compiler.assembler, List.of(arr), new Ir.Ret(arr.type(), false, false), List.of(),
                List.of(new Ir.Return(new Ir.Load(new Ir.LocalPlace("a")), Optional.empty())));
        Ir.Lifted marker = new Ir.Lifted("p.A#bad$default([ILjava/lang/Object;)[I", Ir.Compiler.assembler,
                List.of(arr, helper.params().getLast()), bad.ret(), List.of(new Ir.Local("x", arr.type())),
                List.of(new Ir.AssignCall("x", new Ir.Call(bad.id(), List.of(new Ir.Load(new Ir.LocalPlace("a")))), Optional.empty()),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), Optional.empty())));
        Checked c = OwnChecker.check(new Ir.Document(List.of(marker, bad)));
        assertFalse(c.callable().containsKey(marker.id()));
        assertEquals(List.of("UNKNOWN_EXTERNAL", "UNSUPPORTED_TYPE"), c.rejected(marker.id()).orElseThrow().reasons().stream().map(Ir.Reason::code).toList());
    }

    @Test void objectMethodRuleIsBySignatureAndInstanceCount() throws Exception {
        Ir.ClassRecord cls = new Ir.ClassRecord("p.C", Ir.ClassKind.FINAL, "java.lang.Object", List.of());
        Ir.Param receiver = new Ir.Param("this", new Ir.ClassType("p.C"), false, false);
        Ir.Ret ret = new Ir.Ret(Ir.Type.I, false, false);
        Ir.Lifted hash = new Ir.Lifted("p.C#hashCode()I", Ir.Compiler.assembler, List.of(receiver), ret, List.of(),
                List.of(new Ir.Return(new Ir.Const(Ir.Type.I, "7"), Optional.empty())));
        Ir.Lifted caller = new Ir.Lifted("p.C#call(Lp/C;)I", Ir.Compiler.assembler, List.of(new Ir.Param("c", receiver.type(), false, false)), ret,
                List.of(new Ir.Local("x", Ir.Type.I)), List.of(new Ir.CheckNonNull(new Ir.LocalPlace("c"), Optional.empty()),
                        new Ir.AssignCall("x", new Ir.Call(hash.id(), List.of(new Ir.Load(new Ir.LocalPlace("c"))), Optional.of(Ir.Dispatch.exact)), Optional.empty()),
                        new Ir.Return(new Ir.Load(new Ir.LocalPlace("x")), Optional.empty())));
        Checked c = OwnChecker.check(new Ir.Document(List.of(caller, hash), List.of(cls)));
        assertEquals(List.of("OBJECT_METHOD"), c.rejected(hash.id()).orElseThrow().reasons().stream().map(Ir.Reason::code).toList());
        assertTrue(c.rejected(hash.id()).orElseThrow().reasons().stream().allMatch(r -> r.at().isEmpty() && r.line().isEmpty() && r.detail().isEmpty()));
        assertEquals(List.of("UNKNOWN_EXTERNAL"), c.rejected(caller.id()).orElseThrow().reasons().stream().map(Ir.Reason::code).toList());
        Ir.Lifted statik = new Ir.Lifted(hash.id(), hash.compiler(), List.of(), ret, List.of(), hash.code());
        assertTrue(OwnChecker.check(new Ir.Document(List.of(statik))).accepted(statik.id()).isPresent());
    }
    @Test void markerContributesNoSummaryPositionAndOrdinaryWritesStillPropagate() throws Exception {
        try(var in=getClass().getResourceAsStream("/m6-marker-write.json")) {
            Checked c=OwnChecker.check(in.readAllBytes());
            T.assertCallableAssumptions(c);
            assertEquals(List.of("nonnull(a)", "unshared(a)", "clinit_ok", "no_stack_overflow", "no_oom"),
                    c.callable().get("p.A#fill$default([ILjava/lang/Object;)V").assumes());
            assertEquals(List.of("a"),c.callable().get("p.A#fill$default([ILjava/lang/Object;)V").writes());
            assertEquals(List.of("a"),c.accepted("p.A#fillUse([I)V").orElseThrow().writes());
            assertTrue(c.accepted("p.A#fillUse([I)V").orElseThrow().assumes().stream().noneMatch(a->a.contains("marker")));
        }
    }

}
