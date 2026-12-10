package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Kernel/build validation of every row; the overlap reads through its updated root. */
@Tag("gate")
class JdkRunTest {
    @Test void everySignatureBuildsAndOverlapCopiesTheSavedSource() throws Exception {
        Emitted e = LeanEmitter.emit(JdkCallsTest.wrappers());
        try (LeanScratch scratch = LeanScratch.build(e, 300)) {
            assertEquals(e.methods().stream().map(Emitted.Method::id).toList(), scratch.list());
            var run = scratch.serve("p.J#overlap([I)[I", List.of("{\"v\":\"achates-value/0.1\",\"args\":[[1,2,3,4]]}"));
            assertEquals(0, run.exit(), run.err());
            assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":[1,1,2,3],\"post\":[[1,1,2,3]]}\n", run.out());
        }
    }

    @Test void kotlinRowsBuildAndNarrowResultsAreSignedIntAccessValues() throws Exception {
        var byteResult = Cf.method("p.K#byte(I)I", Cf.params("x", "I"), Ir.Type.I, List.of(Cf.local("r", Ir.Type.I)),
                Cf.setCall("r", "kotlin.UByte#constructor-impl(B)B", new Ir.Conv(Ir.ConvOp.i2b, Cf.v("x"))), Cf.ret(Cf.v("r")));
        var shortResult = Cf.method("p.K#short(I)I", Cf.params("x", "I"), Ir.Type.I, List.of(Cf.local("r", Ir.Type.I)),
                Cf.setCall("r", "kotlin.UShort#constructor-impl(S)S", new Ir.Conv(Ir.ConvOp.i2s, Cf.v("x"))), Cf.ret(Cf.v("r")));
        var signed = Cf.method("p.K#signed(II)I", Cf.params("x", "I", "y", "I"), Ir.Type.I, List.of(Cf.local("r", Ir.Type.I)),
                Cf.setCall("r", "kotlin.jvm.internal.Intrinsics#compare(II)I", Cf.v("x"), Cf.v("y")), Cf.ret(Cf.v("r")));
        var unsigned = Cf.method("p.K#unsigned(II)I", Cf.params("x", "I", "y", "I"), Ir.Type.I, List.of(Cf.local("r", Ir.Type.I)),
                Cf.setCall("r", "kotlin.UnsignedKt#uintCompare(II)I", Cf.v("x"), Cf.v("y")), Cf.ret(Cf.v("r")));
        Emitted e = LeanEmitter.emit(Samples.document(List.of(byteResult, shortResult, signed, unsigned)));
        String funs = e.files().get("Funs.lean");
        assertTrue(funs.contains("_root_.Java.ofByte"));
        assertTrue(funs.contains("_root_.Java.ofShort"));
        try (LeanScratch scratch = LeanScratch.build(e, 300)) {
            for (String type : List.of("byte", "short")) {
                int high = type.equals("byte") ? 128 : 32768;
                var run = scratch.serve("p.K#" + type + "(I)I", List.of(
                        "{\"v\":\"achates-value/0.1\",\"args\":[-1]}",
                        "{\"v\":\"achates-value/0.1\",\"args\":[" + high + "]}"));
                assertEquals(0, run.exit(), run.err());
                assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":-1,\"post\":[]}\n"
                        + "{\"v\":\"achates-value/0.1\",\"ok\":" + (-high) + ",\"post\":[]}\n", run.out());
            }
            for (String name : List.of("signed", "unsigned")) {
                var run = scratch.serve("p.K#" + name + "(II)I", List.of("{\"v\":\"achates-value/0.1\",\"args\":[-1,0]}"));
                assertEquals(0, run.exit(), run.err());
                assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":" + (name.equals("signed") ? -1 : 1) + ",\"post\":[]}\n", run.out());
            }
        }
    }
}
