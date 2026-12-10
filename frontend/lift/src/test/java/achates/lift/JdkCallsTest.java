package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** E2 links at the original bytecode site, before ownership or model selection. */
@Tag("fast")
class JdkCallsTest {
    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void admittedCallsKeepTypedArraysAndChecksWhileUnlistedCallsStayUnknown(String compiler) throws Exception {
        Built b = Built.compile(compiler, "J.java", """
                package p;
                public final class J {
                    static int scalar(int n) { return Math.abs(n) + Integer.bitCount(n) + Long.numberOfLeadingZeros(n); }
                    static int[] copy(int[] a, int n) { return java.util.Arrays.copyOf(a, n); }
                    static void move(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 1, n); }
                    static void nul(int[] b) { System.arraycopy(null, 0, b, 0, -1); }
                    static void bad(int[] a, long[] b) { System.arraycopy(a, 0, b, 0, 0); }
                    static void bothNull() { System.arraycopy(null, 0, null, 0, 0); }
                    static void nested(int[][] a) { System.arraycopy(a, 0, a, 0, 0); }
                    static void narrow(byte[] a, int n) { java.util.Arrays.fill(a, (byte)n); }
                    static void bool(boolean[] a, boolean n) { java.util.Arrays.fill(a, n); }
                    static void range(int[] a) { java.util.Arrays.fill(a, 0, 0, 1); }
                    static int unknown(int a, int b) { return Integer.sum(a, b); }
                }
                """);
        for (String id : List.of("scalar(I)I", "copy([II)[I", "move([I[II)V", "nul([I)V", "narrow([BI)V", "bool([ZZ)V")) {
            var m = assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(b, true, "p.J#" + id), "p.J#" + id));
            if (id.startsWith("copy")) {
                assertEquals(1, m.blocks().stream().flatMap(x -> x.statements().stream()).filter(x -> x instanceof Ir.CheckNonNull).count());
            }
            if (id.startsWith("move") || id.startsWith("nul")) {
                var stmts = m.blocks().stream().flatMap(x -> x.statements().stream()).toList();
                assertEquals(2, stmts.stream().filter(x -> x instanceof Ir.CheckNonNull).count());
                var call = stmts.stream().filter(x -> x instanceof Ir.CallStmt).map(x -> ((Ir.CallStmt)x).call()).findFirst().orElseThrow();
                assertTrue(call.args().get(0) instanceof Ir.Load);
                assertTrue(call.args().get(2) instanceof Ir.Load);
                assertTrue(call.dispatch().isEmpty());
            }
        }
        for (String id : List.of("bad([I[J)V", "bothNull()V", "nested([[I)V", "range([I)V", "unknown(II)I")) {
            assertTrue(BlockLift.reasonsOf(BlockLift.m4(b, true, "p.J#" + id), "p.J#" + id).stream()
                    .anyMatch(r -> r.startsWith("UNKNOWN_EXTERNAL:")), id);
        }
    }

    @Test void wrongReferenceKindAndRawNarrowIntAreUnknown() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/J 52
                .method public static wrong (I)I
                  iload_0
                  invokestatic java/lang/Math abs (I)I itf
                  ireturn
                .end
                .method public static raw ([B)V
                  aload_0
                  sipush 300
                  invokestatic java/util/Arrays fill ([BB)V
                  return
                .end
                """));
        for (String id : List.of("wrong(I)I", "raw([B)V")) {
            assertTrue(BlockLift.reasonsOf(BlockLift.m4(b, true, "p.J#" + id), "p.J#" + id).stream()
                    .anyMatch(r -> r.startsWith("UNKNOWN_EXTERNAL:")), id);
        }
    }

    @Test void aClasspathMathShadowIsNeverLiftedAsTheImageRowsBody() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class java/lang/Math 52
                .method public static abs (I)I
                  bipush 7
                  ireturn
                .end
                .class p/J 52
                .method public static f (I)I
                  iload_0
                  invokestatic java/lang/Math abs (I)I
                  ireturn
                .end
                """));
        var run = BlockLift.m4(b, true, "p.J#f(I)I");
        assertEquals(List.of("p.J#f(I)I"), run.stream().map(BlockForm.Method::id).toList());
        assertInstanceOf(BlockForm.Lifted.class, run.get(0));
    }
}
