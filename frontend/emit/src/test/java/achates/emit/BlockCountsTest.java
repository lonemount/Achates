package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.own.Checked;
import achates.own.FixpointCheck;
import achates.own.OwnChecker;
import java.util.List;
import java.util.TreeMap;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class BlockCountsTest {
    @Test
    void aPlantedLowerCountStopsEmissionAndNamesTheBlock() throws Exception {
        Ir.Document doc = cycle();
        Checked checked = OwnChecker.check(doc);
        assertTrue(LeanEmitter.emitChecked(doc, checked, LeanEmitter.Options.defaults()).files().get("Funs.lean").contains("mutual\n"));
        var counts = new TreeMap<>(checked.fixpointBlocks());
        var block = counts.values().iterator().next();
        var f = block.functions().getFirst();
        var functions = new java.util.ArrayList<>(block.functions());
        for (var lower : List.of(
                new FixpointCheck.Function(f.method(), f.name(), f.steps(), f.binds(), f.nodes() - 1, f.references(),
                        f.parameters(), f.resultWidth()),
                new FixpointCheck.Function(f.method(), f.name(), f.steps(), f.binds(), f.nodes(), f.references(),
                        f.parameters() - 1, f.resultWidth()))) {
            functions.set(0, lower);
            counts.put(block.first(), new FixpointCheck.Block(functions));
            Checked plant = new Checked(checked.manifest(), checked.resolutions(), checked.classes(), checked.callable(), counts);
            EmitException e = assertThrows(EmitException.class, () -> LeanEmitter.emitChecked(doc, plant, LeanEmitter.Options.defaults()));
            assertTrue(e.internal());
            assertTrue(e.getMessage().contains("internal: fixpoint block " + block.first()));
            assertTrue(e.getMessage().contains("exceeds the checker's counts"));
        }
        Checked absent = new Checked(checked.manifest(), checked.resolutions(), checked.classes(), checked.callable());
        EmitException missing = assertThrows(EmitException.class, () -> LeanEmitter.emitChecked(doc, absent, LeanEmitter.Options.defaults()));
        assertTrue(missing.internal());
        assertTrue(missing.getCause().getMessage().contains(block.first()));
    }

    @Test
    void quotedArrowsFollowTheDecisionsLiteralNoArrowRule() {
        String body = "def A.f (x : Box) : JResult JInt := do\n  let y := x.«#field←»\n  A.g y\n";
        var count = BlockCounts.count("A.f", body, java.util.Set.of("A.f", "A.g"));
        assertEquals(2, count.steps());
        assertEquals(2, count.binds());
        assertEquals(10, count.nodes());
        assertEquals(1, count.references());
    }

    @Test
    void readsSignatureAndPatternTokensAndChecksTheActualResultWidth() throws Exception {
        String f = """
                def A.f (_ : Unit) (x : Option (Array «A×B»)) : JResult (JInt × Nat × Bool) := do
                  let (ret, _, tag) ← A.g x -- ignored comment
                  .ok (ret, tag, true)
                partial_fixpoint
                """;
        String g = "def A.g (x : Box) : JResult (JInt × Nat × Bool) := do\n  A.f () x\n";
        var names = List.of("A.f", "A.g");
        var members = java.util.Set.copyOf(names);
        var actual = BlockCounts.count("A.f", f, members);
        var other = BlockCounts.count("A.g", g, members);
        assertEquals(20, actual.nodes());
        assertEquals(2, actual.parameters());
        assertEquals(3, actual.resultWidth());
        var block = new FixpointCheck.Block(List.of(actual, other));
        assertEquals(java.math.BigInteger.valueOf(9), block.a());
        BlockCounts.verify(names, List.of(f, g), java.util.Map.of(block.first(), block));

        var lower = new FixpointCheck.Function("", "A.f", actual.steps(), actual.binds(), actual.nodes(),
                actual.references(), actual.parameters(), actual.resultWidth() - 1);
        var planted = new FixpointCheck.Block(List.of(lower, other));
        EmitException error = assertThrows(EmitException.class,
                () -> BlockCounts.verify(names, List.of(f, g), java.util.Map.of(planted.first(), planted)));
        assertTrue(error.internal());
        assertTrue(error.getMessage().startsWith("internal: fixpoint block A.f:"));
    }

    private static Ir.Document cycle() {
        return Cf.doc(Cf.method("p.C#f(I)I", Cf.params("x", "I"), Ir.Type.I, List.of(Cf.local("r", Ir.Type.I)),
                        Cf.setCall("r", "p.C#g(I)I", Cf.v("x")), Cf.ret(Cf.v("r"))),
                Cf.method("p.C#g(I)I", Cf.params("x", "I"), Ir.Type.I, List.of(Cf.local("r", Ir.Type.I)),
                        Cf.setCall("r", "p.C#f(I)I", Cf.v("x")), Cf.ret(Cf.v("r"))));
    }
}
