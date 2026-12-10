package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;

import achates.ir.Ir;
import achates.lift.BlockForm;
import achates.lift.Lifter;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Descriptor boundaries in both interpreters, compared with the compiled JVM program. */
@Tag("fast")
class InterpCallsTest {
    @Test
    void aBooleanReturnCanBePassedToAnotherCallAndEntryBooleansStillWork() throws Exception {
        Map<String, byte[]> classes = Compile.java("r.Flags", """
                package r;
                public class Flags {
                    public static boolean positive(int n) { return n > 0; }
                    public static boolean invert(boolean b) { return !b; }
                    public static int pick(boolean b, int n) { return b ? n : -n; }
                    public static int call(int n) { return pick(invert(positive(n)), n); }
                    public static int entry(boolean b, int n) { return pick(b, n); }
                }
                """);
        var cp = Compile.classPath(classes);
        List<String> entries = List.of("r.Flags#call(I)I", "r.Flags#entry(ZI)I");
        Map<String, Ir.Lifted> program = new HashMap<>();
        Lifter.liftDocument(cp, entries, Ir.Compiler.javac, true, Structurer::structure).methods()
                .forEach(m -> program.put(m.id(), assertInstanceOf(Ir.Lifted.class, m)));
        Map<String, BlockForm.Lifted> forms = new HashMap<>();
        Lifter.liftBlocks(cp, entries, Ir.Compiler.javac, true)
                .forEach(m -> forms.put(m.id(), assertInstanceOf(BlockForm.Lifted.class, m)));
        for (String entry : entries) {
            var jvm = Jvm.method(classes, entry);
            List<Object[]> inputs = entry.contains("(ZI)")
                    ? List.of(new Object[] {false, -1}, new Object[] {true, 1})
                    : List.of(new Object[] {-1}, new Object[] {0}, new Object[] {1});
            for (Object[] args : inputs) {
                Interp.Run structured = Interp.run(program.get(entry), program, 2_000, 20_000, args);
                Interp.Run blocks = Interp.runBlocks(forms.get(entry), forms, 2_000, 20_000, args);
                assertEquals(Jvm.invoke(jvm, args), structured.outcome(), entry);
                assertEquals(structured, blocks, entry + ": outcomes and traces of both forms");
            }
        }
    }
}
