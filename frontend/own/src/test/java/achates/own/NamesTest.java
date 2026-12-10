package achates.own;

import static achates.own.T.n;
import static achates.own.T.ret;
import static achates.own.T.v;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The {@code lean} member of an entry (docs/ownership.md section 8): the name that {@code docs/naming.md} gives the function of a method (the rules of
 * "Names", "Overloads" and "Functions under functions"), and the refusal of a document for which the text refuses a name.
 */
@Tag("fast")
class NamesTest {
    private static T.M f(String cls, String name, String params, String ret) {
        T.M mm = T.M.of(cls, name);
        for (int k = 0; k < params.length(); k++) {
            mm.p("p" + k, String.valueOf(params.charAt(k)));
        }
        Ir.Expr zero = ret.equals("J") ? new Ir.Const(Ir.Type.J, "0") : n(0);
        return mm.ret(ret).body(ret.equals("V") ? List.of(T.retVoid()) : List.of(ret(zero)));
    }

    private static T.M f(String cls, String name) {
        return f(cls, name, "I", "I");
    }

    private static String lean(Checked c, String id) {
        return T.accepted(c, id).lean();
    }

    private static void refused(Ir.Document d, String... mentions) {
        OwnException e = assertThrows(OwnException.class, () -> OwnChecker.check(d));
        for (String s : mentions) {
            assertTrue(e.getMessage().contains(s), e.getMessage() + " does not mention " + s);
        }
    }

    // ---- components ------------------------------------------------------------------------------------------------------------------

    @Test
    void aMethodIsItsClassAndItsName() {
        Checked c = T.check(f("p.A", "add", "II", "I"));
        assertEquals("p.A.add", lean(c, "p.A#add(II)I"));
    }

    @Test
    void aComponentThatIsNotAnIdentifierIsQuoted() {
        Checked c = T.check(f("p.Outer$In", "f"), f("p.A", "end"), f("p.def", "g"), f("p.A", "1x"), f("q._x", "h"), f("p.Type", "this"));
        assertEquals("p.\u00abOuter$In\u00bb.f", lean(c, "p.Outer$In#f(I)I"));
        assertEquals("p.A.\u00abend\u00bb", lean(c, "p.A#end(I)I"));
        assertEquals("p.\u00abdef\u00bb.g", lean(c, "p.def#g(I)I"));
        assertEquals("p.A.\u00ab1x\u00bb", lean(c, "p.A#1x(I)I"));
        assertEquals("q.\u00ab_x\u00bb.h", lean(c, "q._x#h(I)I"));
        assertEquals("p.\u00abType\u00bb.\u00abthis\u00bb", lean(c, "p.Type#this(I)I"));
    }

    @Test
    void everyTokenOfTheListIsQuotedAndAnOrdinaryWordIsNot() throws Exception {
        Set<String> tokens = FunctionNames.reserved();
        assertTrue(tokens.contains("end") && tokens.contains("fun") && tokens.contains("def"));
        for (String t : tokens) {
            if (t.matches("[A-Za-z][A-Za-z0-9_]*") && !t.toLowerCase(java.util.Locale.ROOT).matches(".*(sorry|axiom|implemented_by|unsafe).*")) {
                assertEquals("\u00ab" + t + "\u00bb", FunctionNames.component(t, "x"), t);
            }
        }
        assertEquals("add", FunctionNames.component("add", "x"));
        assertEquals("a_1", FunctionNames.component("a_1", "x"));
    }

    @Test
    void theListOfTokensIsTheEmittersFile() throws Exception {
        byte[] ours = FunctionNames.class.getResourceAsStream("lean-reserved.txt").readAllBytes();
        byte[] theirs = Files.readAllBytes(Path.of(System.getProperty("achates.emit.reserved")));
        assertEquals(new String(theirs, StandardCharsets.UTF_8), new String(ours, StandardCharsets.UTF_8));
    }

    @Test
    void theFourWordsAreBroken() throws Exception {
        assertEquals("getUn_safe", FunctionNames.component("getUnsafe", "x"));
        assertEquals("So_rry", FunctionNames.component("Sorry", "x"));
        assertEquals("ax_iom", FunctionNames.component("axiom", "x"));
        assertEquals("im_plemented_by", FunctionNames.component("implemented_by", "x"));
        assertEquals("un_safe_un_safe", FunctionNames.component("unsafe_unsafe", "x"));
        assertEquals("\u00abun_SAFE$\u00bb", FunctionNames.component("unSAFE$", "x"));
    }

    @Test
    void hygAndRootGetAnUnderscore() throws Exception {
        assertEquals("\u00ab_hyg_\u00bb", FunctionNames.component("_hyg", "x"));
        assertEquals("\u00ab_root__\u00bb", FunctionNames.component("_root_", "x"));
    }

    @Test
    void aCharacterThatIsNotWrittenIsRefused() throws Exception {
        Ir.Document d = T.doc(f("p.A", "a\ud83d\ude00"));
        refused(d, "a\\u{1f600}");
        // a letter of Unicode is written between guillemets; the four letters that fold to ASCII are not
        assertEquals("\u00ab\u00e9\u00bb", FunctionNames.component("\u00e9", "x"));
        assertThrows(OwnException.class, () -> FunctionNames.component("a\u017f", "x"));
        assertThrows(OwnException.class, () -> FunctionNames.component("a\u212a", "x"));
        assertThrows(OwnException.class, () -> FunctionNames.component("a\u0130", "x"));
        assertThrows(OwnException.class, () -> FunctionNames.component("a\u0131", "x"));
        assertThrows(OwnException.class, () -> FunctionNames.component("a\u00ab", "x"));
        assertThrows(OwnException.class, () -> FunctionNames.component("a b", "x"));
        assertThrows(OwnException.class, () -> FunctionNames.component("", "x"));
    }

    @Test
    void aMethodNameThatStartsWithAnUnderscoreIsRefused() {
        refused(T.doc(f("p.A", "_cstage1")), "p.A#_cstage1(I)I", "starts with `_`");
        // a class or a package may
        assertEquals("\u00ab_p\u00bb.\u00ab_A\u00bb.f", lean(T.check(f("_p._A", "f")), "_p._A#f(I)I"));
    }

    // ---- overloads ---------------------------------------------------------------------------------------------------------------------

    @Test
    void anOverloadGetsTheSuffixOfItsDescriptor() {
        Checked c = T.check(f("r.O", "f", "I", "I"), f("r.O", "f", "IJ", "J"));
        assertEquals("r.O.f_I_I", lean(c, "r.O#f(I)I"));
        assertEquals("r.O.f_IJ_J", lean(c, "r.O#f(IJ)J"));
    }

    @Test
    void theSameMethodWithoutItsOverloadHasThePlainName() {
        assertEquals("r.O.f", lean(T.check(f("r.O", "f", "I", "I")), "r.O#f(I)I"));
    }

    @Test
    void aRefusedMethodCountsForTheOverload() {
        Checked c = T.check(T.doc(f("r.O", "f", "I", "I").build(), T.refused("r.O#f(II)I", T.reason("MONITOR", null, null, null))));
        assertEquals("r.O.f_I_I", lean(c, "r.O#f(I)I"));
    }

    @Test
    void arrayOverloadsUseTheirWholeDescriptors() {
        Ir.Document d = T.doc(f("r.O", "f", "I", "I"), T.M.of("r.O", "f").p("a", "[I").ret("I").body(ret(n(0))));
        Checked c = T.check(d);
        assertEquals("r.O.«f_[I_I»", lean(c, "r.O#f([I)I"));
    }

    @Test
    void aSuffixForAnOverloadThatIsNotAcceptedIsNotNeeded() {
        // the array overload is rejected (it stores a parameter into a row): no name is needed for it, and the int overload is named
        T.M bad = T.M.of("r.O", "f").p("m", "[[I").p("b", "[I").ret("I").body(T.putRow("m", n(0), "b"), ret(n(0)));
        Checked c = T.check(T.doc(f("r.O", "f", "I", "I").build(), bad.build()));
        assertEquals("r.O.f_I_I", lean(c, "r.O#f(I)I"));
        assertTrue(c.rejected("r.O#f([[I[I)I").isPresent());
    }

    @Test
    void aMethodWhoseNameIsTheSuffixedNameOfAnotherIsRefusedAndBothAreNamed() {
        Ir.Document d = T.doc(f("r.O", "f", "I", "I"), f("r.O", "f", "J", "J"), f("r.O", "f_I_I", "I", "I").ret("I"));
        // f_I_I(I)I is no overload, so it is literally r.O.f_I_I, which is the name of f(I)I
        refused(d, "r.O#f(I)I", "r.O#f_I_I(I)I", "r.O.f_I_I");
    }

    @Test
    void twoNamesThatDifferOnlyInWhatTheEmitterChangesAreRefused() {
        refused(T.doc(f("p.A", "unsafe"), f("p.A", "un_safe")), "p.A#unsafe(I)I", "p.A#un_safe(I)I");
        refused(T.doc(f("p.A", "_hyg_"), f("p.A", "_hyg")), "_hyg");
    }

    // ---- functions under functions -------------------------------------------------------------------------------------------------------

    @Test
    void aNameUnderAFunctionIsRefused() {
        refused(T.doc(f("n.f", "eq_1"), f("n", "f")), "n.f.eq_1", "n.f");
    }

    @Test
    void aFunctionThatIsNotAcceptedMakesNoNameUnderWhichAnotherIsRefused() {
        T.M bad = T.M.of("n", "f").p("m", "[[I").p("b", "[I").ret("V").body(T.putRow("m", n(0), "b"), T.retVoid());
        Checked c = T.check(T.doc(f("n.f", "eq_1").build(), bad.build()));
        assertEquals("n.f.eq_1", lean(c, "n.f#eq_1(I)I"));
    }

    @Test
    void theEmittersOwnFunctionsHaveNamesOfTheirOwn() {
        refused(T.doc(f("registry", "eq_1")), "registry");
        refused(T.doc(f("main", "f")), "main");
        refused(T.doc(f("main.A", "f")), "main");
        // not under them
        assertEquals("Main.f", lean(T.check(f("Main", "f")), "Main#f(I)I"));
        assertEquals("Registry.f", lean(T.check(f("Registry", "f")), "Registry#f(I)I"));
        assertEquals("registry2.f", lean(T.check(f("registry2", "f")), "registry2#f(I)I"));
        assertEquals("p.main.f", lean(T.check(f("p.main", "f")), "p.main#f(I)I"));
    }

    @Test
    void theNamesAreOfTheAcceptedMethodsAndInTheOrderOfTheDocument() throws Exception {
        Map<String, String> names = FunctionNames.of(T.doc(f("p.B", "b"), f("p.A", "a"), f("p.C", "c")), Set.of("p.A#a(I)I", "p.C#c(I)I"));
        assertEquals(List.of("p.A#a(I)I", "p.C#c(I)I"), List.copyOf(names.keySet()));
        assertFalse(names.containsKey("p.B#b(I)I"));
    }
}
