package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.junit.jupiter.api.Assertions.fail;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class DocumentDerivationTest {
    static Ir.Document tableDocument() {
        var type = (Ir.ArrayType) Ir.Type.valueOf("[I");
        var key = new Ir.FieldKey("p.Tables", "T", type);
        var table = new Ir.ArrayConstant(key, 0, List.of(new Ir.ConstantArray(0, type, List.of(new Ir.ScalarElement("7")))));
        var method = new Ir.Lifted("p.A#aTable(Lp/Box;)I", Ir.Compiler.javac,
                List.of(new Ir.Param("b", new Ir.ClassType("p.Box"), false, false)), new Ir.Ret(Ir.Type.I, false, false),
                List.of(new Ir.Local("a", type)), List.of(
                    new Ir.Assign("a", new Ir.Load(new Ir.StaticPlace(key)), Optional.empty()),
                    new Ir.CheckNonNull(new Ir.LocalPlace("a"), Optional.empty()),
                    new Ir.Return(new Ir.Alen(new Ir.LocalPlace("a")), Optional.empty())), List.of());
        return new Ir.Document(List.of(method),
                List.of(new Ir.ClassRecord("p.Box", Ir.ClassKind.FINAL, "java.lang.Object", List.of())), List.of(table));
    }

    @Test
    void everyRecordComponentIsCarriedOrExplicitlyReplaced() throws Exception {
        Ir.Document original = tableDocument();
        assertTrue(IrValidator.validate(IrWriter.write(original)).isEmpty());
        List<Ir.Method> replacement = List.of();
        Ir.Document rewritten = DocumentDerivation.withMethods(original, replacement);
        Ir.Document merged = PackagePlan.mergedDocument(List.of(new PackagePlan.Member(null, "javac", "a", java.util.Map.of(), original)));
        for (var component : Ir.Document.class.getRecordComponents()) {
            // A newly added component fails here even if its compatibility constructor supplies an empty default.
            Object expected = switch (component.getName()) {
                case "methods" -> replacement;
                case "classes", "constants" -> component.getAccessor().invoke(original);
                default -> fail("DocumentDerivation needs a carry/merge rule for " + component.getName());
            };
            assertEquals(expected, component.getAccessor().invoke(rewritten), component.getName());
            Object before = component.getAccessor().invoke(original);
            assertFalse(((List<?>) before).isEmpty(), "exercise " + component.getName());
            assertEquals(before, component.getAccessor().invoke(merged), "merge " + component.getName());
        }
    }
}
