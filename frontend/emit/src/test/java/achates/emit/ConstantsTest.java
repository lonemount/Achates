package achates.emit;

import static achates.emit.Cf.*;
import static achates.emit.ConstantDocs.*;
import static org.junit.jupiter.api.Assertions.*;
import achates.ir.Ir;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ConstantsTest {
    @Test void scalarBoundaryTypesAndNarrowReadsFollowTheSpec() throws Exception {
        String[] types = {"Bool", "JByte", "JShort", "JChar", "JInt", "JLong"};
        String[] values = {"_root_.Bool.true", "(-128#8)", "(-32768#16)", "65535#16", "(-2147483648#32)", "(-9223372036854775808#64)"};
        String[] widening = {"_root_.Java.ofBool ", "_root_.Java.ofByte ", "_root_.Java.ofShort ", "_root_.Java.ofChar ", "", ""};
        for (int t = 0; t < TYPES.length; t++) {
            Ir.FieldKey key = key("p.T", "N", TYPES[t]);
            String value = t == 0 || t == 3 ? HIGH[t] : LOW[t];
            Emitted e = LeanEmitter.emit(document(List.of(scalar("f", key)), List.of(new Ir.ScalarConstant(key, value))));
            String name = "«#constants».f_702e54_4e_" + switch (TYPES[t]) {
                case "Z" -> "5a"; case "B" -> "42"; case "S" -> "53"; case "C" -> "43"; case "I" -> "49"; case "J" -> "4a";
                default -> throw new AssertionError();
            };
            assertTrue(e.files().get("Consts.lean").contains("def " + name + " : _root_." + types[t] + " := " + values[t]));
            assertTrue(e.files().get("Funs.lean").contains("let x := " + widening[t] + "_root_." + name));
            assertFalse(e.files().get("Funs.lean").contains("decide"));
        }
    }

    @Test void namesEncodeUtf8AndEveryComponentOfTheTriple() throws Exception {
        Ir.FieldKey k = key("p.😀", "e\u0301", "I");
        Ir.FieldKey j = key("p.😀", "e\u0301", "J");
        Ir.FieldKey u = key("p.\uD801\uDC00", "unsafe", "I");
        Emitted e = LeanEmitter.emit(document(List.of(scalar("a", k), scalar("b", j), scalar("c", u)),
                List.of(new Ir.ScalarConstant(k, "1"), new Ir.ScalarConstant(j, "2"), new Ir.ScalarConstant(u, "3"))));
        String text = e.files().get("Consts.lean");
        assertTrue(text.contains("«#constants».f_702ef09f9880_65cc81_49"));
        assertTrue(text.contains("«#constants».f_702ef09f9880_65cc81_4a"));
        assertTrue(text.contains("«#constants».f_702ef0909080_756e73616665_49"));
        assertFalse(text.contains("😀"));
        assertFalse(text.contains("unsafe"));
    }

    @Test void nodesAreDefinedOnceInPostorderIncludingEmptyRows() throws Exception {
        Ir.FieldKey k = key("p.T", "A", "[[I");
        Ir.Constant c = new Ir.ArrayConstant(k, 2, List.of(
                new Ir.ConstantArray(0, (Ir.ArrayType) Ir.Type.valueOf("[I"), List.of(new Ir.ScalarElement("-2"))),
                new Ir.ConstantArray(1, (Ir.ArrayType) Ir.Type.valueOf("[I"), List.of()),
                new Ir.ConstantArray(2, (Ir.ArrayType) k.type(), List.of(new Ir.ArrayElement(0), new Ir.ArrayElement(1)))));
        String text = LeanEmitter.emit(document(List.of(array("f", k)), List.of(c))).files().get("Consts.lean");
        String base = "«#constants».f_702e54_41_5b5b49";
        assertTrue(text.contains("def " + base + "_a0 : _root_.JArray _root_.JInt := ⟨[(-2#32)], by decide⟩"));
        assertTrue(text.contains("def " + base + "_a1 : _root_.JArray _root_.JInt := ⟨[], by decide⟩"));
        assertTrue(text.contains("def " + base + "_a2 : _root_.JArray (_root_.JArrayRef _root_.JInt) := ⟨[_root_.Option.some _root_." + base + "_a0, _root_.Option.some _root_." + base + "_a1], by decide⟩"));
        assertTrue(text.contains("def " + base + " : _root_.JArrayRef (_root_.JArrayRef _root_.JInt) := _root_.Option.some _root_." + base + "_a2"));
        assertEquals(4, text.lines().filter(line -> line.startsWith("def ")).count());
        assertFalse(text.contains("native_decide"));
        assertTrue(text.contains("set_option maxRecDepth 16384"));
    }

    @Test void everyElementTypeAndMaximumDimensionHaveFlatSource() throws Exception {
        List<Ir.Method> methods = new ArrayList<>();
        List<Ir.Constant> constants = new ArrayList<>();
        for (int t = 0; t < TYPES.length; t++) {
            for (int d : new int[] {1, 2, 3, 255}) {
                Ir.FieldKey key = key("p.T" + t + "d" + d, "A", "[".repeat(d) + TYPES[t]);
                methods.add(length("len" + t + "d" + d, key));
                constants.add(chain(key, LOW[t], HIGH[t]));
            }
        }
        String text = LeanEmitter.emit(document(methods, constants)).files().get("Consts.lean");
        assertEquals(6 * (1 + 2 + 3 + 255 + 4), text.lines().filter(line -> line.startsWith("def ")).count());
        assertEquals(6 * (1 + 2 + 3 + 255), text.lines().filter(line -> line.contains("by decide")).count());
    }

    @Test void constantReferencesCannotBeReturnedOrWritten() throws Exception {
        Ir.FieldKey k = key("p.T", "A", "[I");
        Ir.Lifted escape = method("p.Reader#escape()[I", List.of(), k.type(), List.of(local("a", k.type())), load("a", k), ret(v("a")));
        Ir.Lifted write = method("p.Reader#write()V", List.of(), Ir.Type.V, List.of(local("a", k.type())), load("a", k), nonnull("a"),
                new Ir.CheckIndex(new Ir.LocalPlace("a"), i(0), Optional.empty()),
                new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("a"), i(0)), i(7), Optional.empty()), new Ir.ReturnVoid(Optional.empty()));
        Emitted e = LeanEmitter.emit(document(List.of(escape, write), List.of(chain(k, "1"))));
        assertTrue(e.methods().isEmpty());
        assertEquals(List.of("ALIAS_RETURN", "STATIC_ARRAY_WRITE"), e.notEmitted().stream().map(m -> m.reasons().getFirst().code()).toList());
    }

    @Test void documentsWithoutConstantsRetainTheEmptyModule() throws Exception {
        Emitted e = LeanEmitter.emit(new Ir.Document(List.of(method("p.Reader#f()I", List.of(), Ir.Type.I, List.of(), ret(i(7))))));
        assertEquals("import AchatesExec\n\n-- Generated by `achates lean` from IR achates-ir/0.1 (docs/naming.md). Do not edit.\n-- Consts is empty in M1; it will hold the constants read from class initialization (M5).\n", e.files().get("Consts.lean"));
    }
}
