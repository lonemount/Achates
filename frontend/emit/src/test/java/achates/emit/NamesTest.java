package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class NamesTest {
    private static String c(String s) throws EmitException {
        return LeanNames.component(s, "test");
    }

    /** The Lean name of a method's function, as the emitter writes it. */
    private static String fn(String id, String suffix) throws EmitException {
        return String.join(".", LeanNames.functionComponents(LeanNames.split(id), suffix, id));
    }

    private static final String O = String.valueOf(LeanNames.OPEN);
    private static final String C = String.valueOf(LeanNames.CLOSE);

    @Test
    void plainNamesAreBareAndWordsOfLeanAreQuoted() throws Exception {
        assertEquals("add", c("add"));
        assertEquals("Foo_2", c("Foo_2"));
        for (String w : List.of("end", "fun", "def", "let", "in", "at", "by", "do", "if", "then", "else", "match", "with", "from",
                "open", "Type", "Prop", "Sort", "this", "where", "theorem", "instance", "deriving")) {
            String expected = LeanNames.RESERVED.contains(w) ? O + w + C : w;
            assertEquals(expected, c(w), w);
        }
        assertEquals(O + "end" + C, c("end"));
        assertEquals(O + "this" + C, c("this"));
        // not plain: a dollar, a digit first, an underscore first, a dash
        assertEquals(O + "Outer$1" + C, c("Outer$1"));
        assertEquals(O + "1x" + C, c("1x"));
        assertEquals(O + "_x" + C, c("_x"));
        assertEquals(O + "_" + C, c("_"));
        assertEquals(O + "a-b" + C, c("a-b"));
        assertEquals(O + "<init>" + C, c("<init>"));
        // letters beyond ASCII are written, between guillemets
        assertEquals(O + "Gr\u00f6\u00dfe" + C, c("Gr\u00f6\u00dfe"));
    }

    @Test
    void theFourWordsAreBrokenWhateverTheirCapitalization() throws Exception {
        assertEquals("un_safe", c("unsafe"));
        assertEquals("Un_safe", c("Unsafe"));
        assertEquals("UN_SAFE", c("UNSAFE"));
        assertEquals("so_rry", c("sorry"));
        assertEquals("ax_iom", c("axiom"));
        assertEquals("im_plemented_by", c("implemented_by"));
        assertEquals("getUn_safeValue", c("getUnsafeValue"));
        assertEquals("a_b", c("a_b"));
        // two in a row, and one around another
        assertEquals("un_safeun_safe", c("unsafeunsafe"));
        assertEquals("unsun_safeafe", c("unsunsafeafe"));
        assertEquals(O + "$un_safe" + C, c("$unsafe"));
        for (String s : List.of("unsafe", "Unsafe", "sorry", "AXIOM", "implemented_by", "xunsafey", "unsunsafeafe", "sorrysorry",
                "implemented_implemented_byby", "axiomaxiom")) {
            assertFalse(LeanNames.holdsForbidden(c(s)), s + " -> " + c(s));
        }
    }

    @Test
    void namesThatCannotBeWrittenAreRefused() {
        // a bidi control, a guillemet, a combining mark, an emoji, and letters that an ASCII-insensitive grep may take for ASCII
        for (String bad : List.of("a\u202eb", "a\u00bbb", "a\u00abb", "e\u0301", "a\ud83d\ude00", "\u017forry", "ax\u0131om", "\u0130mplemented", "\u212aey")) {
            assertThrows(EmitException.class, () -> c(bad), LeanNames.printable(bad));
        }
        assertThrows(EmitException.class, () -> c(""));
    }

    @Test
    void stringLiteralsAndCommentsHideTheFourWords() {
        assertEquals("\"p.A#\\x75nsafe(I)I\"", LeanNames.literal("p.A#unsafe(I)I"));
        assertEquals("\"\\x53ORRY\"", LeanNames.literal("SORRY"));
        assertEquals("\"q\\\"b\\\\\"", LeanNames.literal("q\"b\\"));
        assertEquals("\"\\x61xiom\\x61xiom\"", LeanNames.literal("axiomaxiom"));
        assertEquals("p.A#\\x75nsafe(I)I", LeanNames.comment("p.A#unsafe(I)I"));
        assertEquals("a\\u{a}b", LeanNames.comment("a\nb"));
        for (String s : List.of("unsafe", "xSorryx", "p.implemented_by#f()I", "AxIoM")) {
            assertFalse(LeanNames.holdsForbidden(LeanNames.literal(s)), s);
            assertFalse(LeanNames.holdsForbidden(LeanNames.comment(s)), s);
        }
    }

    @Test
    void functionNamesSplitTheClassAtDotsAndKeepTheDollar() throws Exception {
        assertEquals("p.A.add", fn("p.A#add(II)I", ""));
        assertEquals("Limbs.norm", fn("Limbs#norm()J", ""));
        assertEquals("p." + O + "Outer$Inner" + C + "." + O + "f$1" + C,
                fn("p.Outer$Inner#f$1(I)I", ""));
        assertEquals("a." + O + "end" + C + "." + O + "def" + C + ".x",
                fn("a.end.def#x()I", ""));
        assertEquals("p.A.add_II_I", fn("p.A#add(II)I", LeanNames.overloadSuffix("(II)I")));
        assertEquals("_ZJ_J", LeanNames.overloadSuffix("(ZJ)J"));
        assertEquals("__I", LeanNames.overloadSuffix("()I"));
        assertEquals("_B_I", LeanNames.overloadSuffix("(B)I"));
    }

    @Test
    void namesThatLeanReadsAsSyntaxOfItsOwnGetAnUnderscore() throws Exception {
        // `_hyg` ends a name with macro scopes (a Lean panic, or `Unknown identifier`), `_root_` is the root namespace
        assertEquals(O + "_hyg_" + C, c("_hyg"));
        assertEquals(O + "_root__" + C, c("_root_"));
        assertEquals(O + "_hyg_" + C, c("_hyg_"), "the renamed spelling is also what `_hyg_` is: the clash is the caller's to see");
        assertEquals(O + "_hyg__" + C, c("_hyg__"));
        assertEquals(O + "_hygiene" + C, c("_hygiene"));
        assertEquals("x_hyg", c("x_hyg"));
        assertEquals("a." + O + "_hyg_" + C + ".b." + O + "_root__" + C + ".f", fn("a._hyg.b._root_#f()I", ""));
        assertEquals(O + "_root__" + C + ".C.g", fn("_root_.C#g(I)I", ""));
        // as a local: the two spellings stay apart
        LeanEmitter.Scope scope = new LeanEmitter.Scope("m");
        assertEquals(O + "_hyg_" + C, scope.bind("_hyg"));
        assertEquals(O + "_hyg__" + C, scope.bind("_hyg_"));
        assertEquals(O + "_root__" + C, scope.bind("_root_"));
        assertEquals(O + "_root___" + C, scope.bind("_root__"));
    }

    @Test
    void aMethodNameThatStartsWithAnUnderscoreIsRefused() throws Exception {
        // f._cstage1, f._spec_1, f._closed_1, f._lambda_1, f._boxed, ... are the compiler's names under a function f
        for (String m : List.of("_cstage1", "_cstage2", "_spec_1", "_closed_1", "_lambda_1", "_boxed", "_rarg", "_redArg", "_hyg",
                "_root_", "_", "__", "_x", "_eq_1", "_unsafe_rec")) {
            EmitException ex = assertThrows(EmitException.class, () -> fn("p.A#" + m + "(I)I", ""), m);
            assertTrue(ex.getMessage().contains("starts with `_`") && ex.getMessage().contains("p.A#" + m), ex.getMessage());
        }
        // not at the start: fine; and a class or a package may start with one
        assertEquals("p.A.a_", fn("p.A#a_(I)I", ""));
        assertEquals("p.A.x__y", fn("p.A#x__y(I)I", ""));
        assertEquals("p." + O + "_Impl" + C + ".f", fn("p._Impl#f(I)I", ""));
    }

    @Test
    void lettersThatAGrepMayFoldAreNotWrittenInComments() {
        String bs = String.valueOf((char) 92);
        for (int cp : new int[] {0x17f, 0x131, 0x130, 0x212a}) {
            String in = "a" + new String(Character.toChars(cp)) + "b";
            assertTrue(LeanNames.holdsFoldingLetter(in));
            String out = LeanNames.comment(in);
            assertFalse(LeanNames.holdsFoldingLetter(out), out);
            assertEquals("a" + bs + "u{" + Integer.toHexString(cp) + "}b", out);
        }
        // the four words through those letters: no word is formed, and no letter is left
        String out = LeanNames.comment("p.A#" + (char) 0x17f + "orry(I)I; ax" + (char) 0x131 + "om; " + (char) 0x130 + "mplemented_by; un"
                + (char) 0x17f + "afe");
        assertFalse(LeanNames.holdsForbidden(out), out);
        assertFalse(LeanNames.holdsFoldingLetter(out), out);
        // other letters beyond ASCII are still written; ASCII never counts
        assertFalse(LeanNames.holdsFoldingLetter("Gr\u00f6\u00dfe \u00e9cole sorry"));
        assertEquals("Gr\u00f6\u00dfe", LeanNames.comment("Gr\u00f6\u00dfe"));
    }

    @Test
    void reservedWordsAreAllIdentifiersOfLeanWeKnow() {
        // The file must be non-trivial, sorted, free of duplicates and of the four words.
        assertTrue(LeanNames.RESERVED.size() > 150);
        for (String w : LeanNames.RESERVED) {
            assertTrue(w.matches("[A-Za-z][A-Za-z0-9_]*"), w);
        }
        for (String w : List.of("fun", "end", "def", "let", "in", "at", "Type", "match", "with", "this", "theorem", "instance")) {
            assertTrue(LeanNames.RESERVED.contains(w), w);
        }
    }

    @Test
    void spellingsOfAMethodAreDistinctAndNeverHideARuntimeRoot() throws Exception {
        Rng rng = new Rng(7);
        List<String> pool = new java.util.ArrayList<>(RandomIr.PLAIN);
        pool.addAll(RandomIr.TRICKY);
        pool.addAll(List.of("Java_", "Java__", "JInt_", "end_", "un_safe", "unsafe_", "x_", "x__", "q3", "q4"));
        // the constructors, the spellings that rule 4a gives them, and a name that is that spelling already
        pool.addAll(LeanNames.CONSTRUCTORS);
        pool.addAll(List.of("j_none_", "j_none__", "j_true_", "j_some_", "j_nil_"));
        for (int round = 0; round < 300; round++) {
            Set<String> irNames = new HashSet<>();
            int n = 1 + rng.below(12);
            while (irNames.size() < n) {
                irNames.add(rng.pick(pool));
            }
            LeanEmitter.Scope scope = new LeanEmitter.Scope("m");
            Set<String> spellings = new HashSet<>();
            for (String ir : irNames) {
                String s = scope.bind(ir);
                assertTrue(spellings.add(s), "spelling " + s + " is used twice, for " + irNames);
                assertFalse(LeanNames.CAPTURED.contains(s), ir + " -> " + s + " hides a global");
                String bare = s.startsWith(O) ? s.substring(1, s.length() - 1) : s;
                assertFalse(LeanNames.SYNTAX.contains(bare), ir + " -> " + s + " is a name that Lean reads as syntax");
                assertFalse(LeanNames.holdsForbidden(s), s);
                assertFalse(LeanNames.CONSTRUCTORS.contains(bare), ir + " -> " + s + " is the name of a constructor, which Lean's linter reads");
            }
            for (int k = 0; k < 3; k++) {
                String s = scope.fresh(k % 2 == 0 ? "q" : "r");
                assertTrue(spellings.add(s), "temporary " + s + " is not new");
            }
        }
    }

    @Test
    void aVariableNamedLikeAConstructorGetsJBeforeAndAnUnderscoreAfter() throws Exception {
        for (String c : LeanNames.CONSTRUCTORS) {
            assertEquals("j_" + c + "_", new LeanEmitter.Scope("m").bind(c), c);
        }
        assertEquals("j_none_", new LeanEmitter.Scope("m").bind("none"));
        assertEquals("j_some_", new LeanEmitter.Scope("m").bind("some"));
        assertEquals("j_true_", new LeanEmitter.Scope("m").bind("true"));
        assertEquals("j_false_", new LeanEmitter.Scope("m").bind("false"));
        assertEquals("j_nil_", new LeanEmitter.Scope("m").bind("nil"));
        assertEquals("j_cons_", new LeanEmitter.Scope("m").bind("cons"));
        // a name that only looks like one is written as it is: the case of the name counts, so does the underscore
        // (`unit` is the constructor of Unit, which no local has: V is a result only)
        for (String n : List.of("None", "Some", "TRUE", "none_", "_none", "j_none", "nones", "unit", "ok", "x")) {
            assertEquals(n.startsWith("_") ? O + n + C : n, new LeanEmitter.Scope("m").bind(n), n);
        }
        // the spelling is bound like any other: a variable that has it already makes the next one take another, in either order
        LeanEmitter.Scope a = new LeanEmitter.Scope("m");
        assertEquals("j_none_", a.bind("none"));
        assertEquals("j_none__", a.bind("j_none_"));
        assertEquals("j_none___", a.bind("j_none__"));
        LeanEmitter.Scope b = new LeanEmitter.Scope("m");
        assertEquals("j_none_", b.bind("j_none_"));
        assertEquals("j_none__", b.bind("none"));
        // the renamed variable and the global it would be taken for: the rename of a captured name is the old one
        assertEquals("Java_", new LeanEmitter.Scope("m").bind("Java"));
        assertTrue(java.util.Collections.disjoint(LeanNames.CAPTURED, LeanNames.CONSTRUCTORS));
    }
}
