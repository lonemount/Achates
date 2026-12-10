package achates.structure;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.lift.Lifter;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** The structurer keeps the ordered if chain and its default, and the structured validator reproves every cast. */
@Tag("fast")
class ClosedTreeStructureTest {
    @ParameterizedTest @ValueSource(strings = {"javac", "ecj", "kotlinc"})
    void aCopiedSubjectAndItsDefaultSurviveStructuring(String compiler) throws Exception {
        String source = compiler.equals("kotlinc") ? """
                package p
                sealed class R
                class A(val x: Int): R()
                class B: R()
                fun f(flag: Boolean): Int {
                  val r: R = if (flag) A(7) else B()
                  val copy = r
                  if (r is A) return (copy as A).x
                  if (r is B) return 0
                  throw NoWhenBranchMatchedException()
                }
                """ : """
                package p;
                public class C {
                  sealed static abstract class R permits A, B { private R() {} }
                  static final class A extends R { final int x; A(int x) { this.x = x; } }
                  static final class B extends R { B() {} }
                  static int f(boolean flag) {
                    R r = flag ? new A(7) : new B(); R copy = r;
                    if (r instanceof A) return ((A) copy).x;
                    if (r instanceof B) return 0;
                    throw new IllegalStateException();
                  }
                }
                """;
        var classes = Compile.with(compiler, compiler.equals("kotlinc") ? "C.kt" : "C.java", source);
        String id = compiler.equals("kotlinc") ? "p.CKt#f(Z)I" : "p.C#f(Z)I";
        Ir.Document doc = Lifter.liftDocument(Compile.classPath(compiler, classes), List.of(id), Ir.Compiler.valueOf(compiler),
                true, Structurer::structure, Lifter.Dialect.M4);
        assertTrue(doc.methods().stream().allMatch(m -> m instanceof Ir.Lifted), doc.toString());
        String json = new String(IrWriter.write(doc), java.nio.charset.StandardCharsets.UTF_8);
        assertTrue(json.contains("\"narrow\":true"), json);
        assertTrue(json.contains("\"k\":\"test\""), json);
        assertTrue(doc.methods().stream().filter(Ir.Lifted.class::isInstance).map(Ir.Lifted.class::cast)
                .flatMap(m -> m.code().stream()).anyMatch(Ir.If.class::isInstance));
        assertTrue(json.contains(compiler.equals("kotlinc") ? "kotlin.NoWhenBranchMatchedException" : "java.lang.IllegalStateException"), json);
        assertEquals(doc, IrReader.read(IrWriter.write(doc)));
    }
}
