package achates.emit;

import static achates.emit.Cf.code;
import static achates.emit.Cf.i;
import static achates.emit.Cf.local;
import static achates.emit.Cf.method;
import static achates.emit.Cf.params;
import static achates.emit.Cf.ret;
import static achates.emit.Cf.set;
import static achates.emit.Cf.v;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.List;
import java.util.Optional;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The text that the emitter writes for arrays, narrow types, the checks, {@code void} and the null tests (docs/naming.md, "Arrays (M3)" and
 * "Generated code"), method by method: each is a small IR method written here, accepted by the checker, and its function is read as text. The
 * methods that run against the JVM are in {@link ArraysRunTest} (the examples of the spec) and in the gate's differential (the fixtures).
 */
@Tag("fast")
class ArraysTest {
    // ---- the nodes of M3 ----

    private static Ir.Place place(String n) {
        return new Ir.LocalPlace(n);
    }

    private static Ir.Place elem(String a, Ir.Expr index) {
        return new Ir.ElemPlace(new Ir.LocalPlace(a), index);
    }

    private static Ir.Code nonnull(String a) {
        return new Ir.CheckNonNull(place(a), Optional.empty());
    }

    private static Ir.Code index(String a, Ir.Expr i) {
        return new Ir.CheckIndex(place(a), i, Optional.empty());
    }

    private static Ir.Code newsize(Ir.Expr n) {
        return new Ir.CheckNewSize(n, Optional.empty());
    }

    private static Ir.Code read(String into, String a, Ir.Expr i) {
        return new Ir.Assign(into, new Ir.Load(elem(a, i)), Optional.empty());
    }

    private static Ir.Code write(String a, Ir.Expr i, Ir.Expr value) {
        return new Ir.Store((Ir.ElemPlace) elem(a, i), value, Optional.empty());
    }

    private static Ir.Expr alen(String a) {
        return new Ir.Alen(place(a));
    }

    private static Ir.Code allocate(String into, String type, Ir.Expr n) {
        return new Ir.Assign(into, new Ir.NewArray(Ir.Type.valueOf(type), n), Optional.empty());
    }

    private static Ir.Code returnVoid() {
        return new Ir.ReturnVoid(Optional.empty());
    }

    private static Ir.Expr nul(String type) {
        return new Ir.Const(Ir.Type.valueOf(type), "null");
    }

    private static Ir.Expr conv(Ir.ConvOp op, Ir.Expr e) {
        return new Ir.Conv(op, e);
    }

    // ---- the methods ----

    /** The methods that are modeled, by their ids: {@link ArraysRunTest} builds them all in one package and runs them. */
    static List<Ir.Lifted> shapes() {
        return List.of(get(), setIn(), both(), inc(), put(), mk(), len(), grid(), inc1(), nothing(), sc(), nul(), names(), constructors());
    }

    private static Ir.Lifted get() {
        return method("p.A#get([II)I", params("a", "[I", "i", "I"), Ir.Type.I, List.of(local("t", Ir.Type.I)),
                nonnull("a"), index("a", v("i")), read("t", "a", v("i")), ret(v("t")));
    }

    private static Ir.Lifted setIn() {
        return method("p.A#set([III)V", params("a", "[I", "i", "I", "v", "I"), Ir.Type.V, List.of(),
                nonnull("a"), index("a", v("i")), write("a", v("i"), v("v")), returnVoid());
    }

    /** a[0] = 1; b[0] = 2; return a[1] + b[1] (every access guarded). */
    private static Ir.Lifted both() {
        return method("p.A#both([I[I)I", params("a", "[I", "b", "[I"), Ir.Type.I, List.of(local("x", Ir.Type.I), local("y", Ir.Type.I)),
                nonnull("a"), index("a", i(0)), write("a", i(0), i(1)),
                nonnull("b"), index("b", i(0)), write("b", i(0), i(2)),
                nonnull("a"), index("a", i(1)), read("x", "a", i(1)),
                nonnull("b"), index("b", i(1)), read("y", "b", i(1)),
                ret(Cf.add(v("x"), v("y"))));
    }

    /** int[] t = m[i]; t[j] = 7. */
    private static Ir.Lifted inc() {
        return method("p.A#inc([[III)V", params("m", "[[I", "i", "I", "j", "I"), Ir.Type.V, List.of(local("t", Ir.Type.valueOf("[I"))),
                nonnull("m"), index("m", v("i")), read("t", "m", v("i")),
                nonnull("t"), index("t", v("j")), write("t", v("j"), i(7)), returnVoid());
    }

    /** int[] t = new int[n]; t[0] = 1; m[i] = t. */
    private static Ir.Lifted put() {
        return method("p.A#put([[III)V", params("m", "[[I", "i", "I", "n", "I"), Ir.Type.V, List.of(local("t", Ir.Type.valueOf("[I"))),
                newsize(v("n")), allocate("t", "[I", v("n")),
                nonnull("t"), index("t", i(0)), write("t", i(0), i(1)),
                nonnull("m"), index("m", v("i")),
                new Ir.Store((Ir.ElemPlace) elem("m", v("i")), v("t"), Optional.empty()), returnVoid());
    }

    /** int[] r = new int[n]; r[0] = 5; return r. */
    private static Ir.Lifted mk() {
        return method("p.A#mk(I)[I", params("n", "I"), Ir.Type.valueOf("[I"), List.of(local("r", Ir.Type.valueOf("[I"))),
                newsize(v("n")), allocate("r", "[I", v("n")), nonnull("r"), index("r", i(0)), write("r", i(0), i(5)), ret(v("r")));
    }

    /** if (a != null) return a.length; else return -1 (nonnull(a) is assumed, but the test is modeled). */
    private static Ir.Lifted len() {
        return method("p.A#len([I)I", params("a", "[I"), Ir.Type.I, List.of(),
                Cf.when(new Ir.NullCmp(Ir.NullOp.notnull, v("a")), code(nonnull("a"), ret(alen("a"))), code(ret(i(-1)))));
    }

    private static Ir.Lifted grid() {
        return method("p.A#grid(II)[[I", params("n", "I", "m", "I"), Ir.Type.valueOf("[[I"), List.of(local("g", Ir.Type.valueOf("[[I"))),
                newsize(v("n")), newsize(v("m")),
                new Ir.Assign("g", new Ir.MultiNewArray(Ir.Type.valueOf("[[I"), List.of(v("n"), v("m"))), Optional.empty()), ret(v("g")));
    }

    /** byte f(byte x) { return (byte) (x + 1); } with the copy of L7 on entry. */
    private static Ir.Lifted inc1() {
        return method("p.A#f(B)B", params("x", "B"), Ir.Type.B, List.of(local("x_1", Ir.Type.I)),
                set("x_1", conv(Ir.ConvOp.ofByte, v("x"))),
                ret(conv(Ir.ConvOp.toByte, conv(Ir.ConvOp.i2b, Cf.add(v("x_1"), i(1))))));
    }

    private static Ir.Lifted nothing() {
        return method("p.A#nothing(I)V", params("x", "I"), Ir.Type.V, List.of(), returnVoid());
    }

    private static Ir.Lifted sc() {
        return method("p.A#sc(SC)I", params("s", "S", "c", "C"), Ir.Type.I, List.of(local("a", Ir.Type.I), local("b", Ir.Type.I)),
                set("a", conv(Ir.ConvOp.ofShort, v("s"))), set("b", conv(Ir.ConvOp.ofChar, v("c"))), ret(Cf.add(v("a"), v("b"))));
    }

    /** int[] t = null; return t[0]: the check.nonnull throws on every path, so the read after it is unreachable (binding Null). */
    private static Ir.Lifted nul() {
        return method("p.A#nul()I", params(), Ir.Type.I, List.of(local("t", Ir.Type.valueOf("[I")), local("x", Ir.Type.I)),
                set("t", nul("[I")), nonnull("t"), index("t", i(0)), read("x", "t", i(0)), ret(v("x")));
    }

    private static Ir.Lifted names() {
        return method("p.A#names([II)I", params("some", "[I", "none", "I"), Ir.Type.I, List.of(local("Java", Ir.Type.I)),
                nonnull("some"), index("some", v("none")), read("Java", "some", v("none")), ret(v("Java")));
    }

    /**
     * Names of the constructors of the types of locals, on an array parameter (`none`, `some`), an array local (`cons`), `int`s (`true`, `false`,
     * `nil`, `mk`, `ofFin`), and a local that is the spelling the rule gives `none` (`j_none_`): int[] cons = new int[nil]; cons[0] = none[true] + some[false]; return cons[0].
     */
    private static Ir.Lifted constructors() {
        return method("p.A#ctors([I[IIII)I", params("none", "[I", "some", "[I", "true", "I", "false", "I", "nil", "I"), Ir.Type.I,
                List.of(local("mk", Ir.Type.I), local("ofFin", Ir.Type.I), local("cons", Ir.Type.valueOf("[I")), local("j_none_", Ir.Type.I)),
                nonnull("none"), index("none", v("true")), read("mk", "none", v("true")),
                nonnull("some"), index("some", v("false")), read("ofFin", "some", v("false")),
                newsize(v("nil")), allocate("cons", "[I", v("nil")),
                nonnull("cons"), index("cons", i(0)), write("cons", i(0), Cf.add(v("mk"), v("ofFin"))),
                nonnull("cons"), index("cons", i(0)), read("j_none_", "cons", i(0)), ret(v("j_none_")));
    }

    private static Emitted emit(Ir.Method... ms) throws Exception {
        return LeanEmitter.emit(Cf.doc(ms));
    }

    /** The text of {@code def <name>} up to the blank line (or the end of the file). */
    private static String definition(Emitted e, String name) {
        String funs = e.files().get("Funs.lean");
        int start = funs.indexOf("def " + name + " ");
        assertTrue(start >= 0, name + " in\n" + funs);
        int end = funs.indexOf("\n\n", start);
        return end < 0 ? funs.substring(start) : funs.substring(start, end);
    }

    private static void assertLines(String text, String... lines) {
        int from = 0;
        for (String l : lines) {
            int at = text.indexOf(l, from);
            assertTrue(at >= 0, "line `" + l + "` after offset " + from + " in\n" + text);
            from = at + l.length();
        }
    }

    // ---- reads and writes ----

    @Test
    void aReadIsTheChecksThenTheOperationOnTheRootOfTheParameter() throws Exception {
        Emitted e = emit(get());
        assertEquals(List.of("p.A#get([II)I"), e.methods().stream().map(Emitted.Method::id).toList());
        String text = definition(e, "p.A.get");
        assertLines(text,
                "def p.A.get (a : _root_.JArrayRef _root_.JInt) (i : _root_.JInt) : _root_.JResult _root_.JInt := do",
                "let «#P0» := a",
                "_root_.Java.checkNonnull a",
                "_root_.Java.checkIndex a i",
                "let t ← _root_.Java.iaload «#P0» i",
                ".ok t");
        // the parameter is not written: it is not handed back
        assertFalse(text.contains("Option.some"), text);
    }

    @Test
    void aStoreUpdatesTheRootAndTheMethodHandsTheWrittenParameterBack() throws Exception {
        Emitted e = emit(setIn());
        String text = definition(e, "p.A.set");
        // a void method that writes one array gives that array: one component is not a tuple
        assertLines(text,
                "def p.A.set (a : _root_.JArrayRef _root_.JInt) (i : _root_.JInt) (v : _root_.JInt) : _root_.JResult (_root_.JArrayRef _root_.JInt) := do",
                "let «#P0» := a",
                "_root_.Java.checkNonnull a",
                "_root_.Java.checkIndex a i",
                "let arr1 ← _root_.Java.iastore «#P0» i v",
                "let «#P0» := _root_.Option.some arr1",
                ".ok «#P0»");
        String bridge = e.files().get("Bridge.lean");
        assertTrue(bridge.contains("_root_.Bridge.respondOn [(_root_.Bridge.Ty.arr _root_.Bridge.Ty.int), _root_.Bridge.Ty.int, _root_.Bridge.Ty.int] _root_.Option.none"
                + " [(_root_.Bridge.Ty.arr _root_.Bridge.Ty.int)]"), bridge);
    }

    @Test
    void theResultComesFirstThenTheWrittenParametersInParameterOrder() throws Exception {
        Emitted e = emit(both());
        String text = definition(e, "p.A.both");
        assertLines(text,
                ": _root_.JResult (_root_.JInt × _root_.JArrayRef _root_.JInt × _root_.JArrayRef _root_.JInt) := do",
                "let «#P0» := a", "let «#P1» := b",
                "let arr1 ← _root_.Java.iastore «#P0» 0#32 1#32", "let «#P0» := _root_.Option.some arr1",
                "let arr2 ← _root_.Java.iastore «#P1» 0#32 2#32", "let «#P1» := _root_.Option.some arr2",
                "let x ← _root_.Java.iaload «#P0» 1#32", "let y ← _root_.Java.iaload «#P1» 1#32",
                ".ok (_root_.Java.iadd x y, «#P0», «#P1»)");
    }

    @Test
    void aRowIsReadFromTheRootAndAWriteThroughItGoesBackUpThePath() throws Exception {
        Emitted e = emit(inc());
        String text = definition(e, "p.A.inc");
        assertLines(text,
                "def p.A.inc (m : _root_.JArrayRef (_root_.JArrayRef _root_.JInt)) (i : _root_.JInt) (j : _root_.JInt)"
                        + " : _root_.JResult (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) := do",
                "let «#P0» := m",
                "let t ← _root_.Java.aaload «#P0» i",      // the snapshot: its length and nullness are read, not its contents
                "_root_.Java.checkNonnull t", "_root_.Java.checkIndex t j",
                "let row1 ← _root_.Java.aaload «#P0» i",   // the write follows the path: the row of the root
                "let arr1 ← _root_.Java.iastore row1 j 7#32",
                "let arr2 ← _root_.Java.aastore «#P0» i (_root_.Option.some arr1)",
                "let «#P0» := _root_.Option.some arr2",
                ".ok «#P0»");
    }

    @Test
    void aFreshArrayIsARootOfItsOwnAndAMoveStoresItsTreeIntoTheSlot() throws Exception {
        Emitted e = emit(put());
        String text = definition(e, "p.A.put");
        assertLines(text,
                "_root_.Java.checkNewsize n",
                "let arr1 ← _root_.Java.newarrayI n",
                "let «#A0» := _root_.Option.some arr1",       // the root of the allocation
                "let t := _root_.Option.some arr1",            // the local: a snapshot
                "let arr2 ← _root_.Java.iastore «#A0» 0#32 1#32",   // the write goes to the root, not to the local
                "let «#A0» := _root_.Option.some arr2",
                "let arr3 ← _root_.Java.aastore «#P0» i «#A0»",     // the move: the root's tree is the element
                "let «#P0» := _root_.Option.some arr3",
                ".ok «#P0»");
    }

    @Test
    void aFreshArrayThatIsReturnedIsReturnedFromItsRoot() throws Exception {
        String text = definition(emit(mk()), "p.A.mk");
        assertLines(text, ": _root_.JResult (_root_.JArrayRef _root_.JInt) := do", "let arr2 ← _root_.Java.iastore «#A0» 0#32 5#32",
                "let «#A0» := _root_.Option.some arr2", ".ok «#A0»");
    }

    @Test
    void theLengthAndTheNullTestsReadTheLocalNotTheTree() throws Exception {
        String text = definition(emit(len()), "p.A.len");
        assertLines(text, "if _root_.Java.notnull a then", "_root_.Java.checkNonnull a", "let len1 ← _root_.Java.arraylength a", ".ok len1", "else", ".ok (-1#32)");
        assertFalse(text.contains("«#P0»"), "nothing reads the contents, so there is no root");
    }

    // ---- allocation ----

    @Test
    void aMultiDimensionalAllocationNamesItsTypeAndCountsTheRestInAList() throws Exception {
        String text = definition(emit(grid()), "p.A.grid");
        assertLines(text,
                ": _root_.JResult (_root_.JArrayRef (_root_.JArrayRef _root_.JInt)) := do",
                "_root_.Java.checkNewsize n", "_root_.Java.checkNewsize m",
                "let arr1 : _root_.JArray (_root_.JArrayRef _root_.JInt) ← _root_.Java.multianewarrayI n [m]",
                "let «#A0» := _root_.Option.some arr1",
                ".ok «#A0»");
    }

    // ---- narrow types, void ----

    @Test
    void aNarrowParameterAndResultAreTheirOwnTypesAndTheBoundaryConversionsAreOperations() throws Exception {
        Emitted e = emit(inc1());
        assertLines(definition(e, "p.A.f"),
                "def p.A.f (x : _root_.JByte) : _root_.JResult _root_.JByte := do",
                "let x_1 := _root_.Java.ofByte x",
                ".ok (_root_.Java.toByte (_root_.Java.i2b (_root_.Java.iadd x_1 1#32)))");
        assertTrue(e.files().get("Bridge.lean").contains("_root_.Bridge.respondOn [_root_.Bridge.Ty.byte] (_root_.Option.some _root_.Bridge.Ty.byte) []"), e.files().get("Bridge.lean"));
    }

    @Test
    void aVoidMethodThatWritesNothingGivesUnitAndKeepsTheOldBridge() throws Exception {
        Emitted e = emit(nothing());
        assertLines(definition(e, "p.A.nothing"), ": _root_.JResult _root_.Unit := do", ".ok ()");
        assertTrue(e.files().get("Bridge.lean").contains("_root_.Bridge.respond (fun («#a» : _root_.JInt × _root_.Unit) =>"), e.files().get("Bridge.lean"));
    }

    @Test
    void aShortAndACharAreTwoTypesOfOneLeanWidth() throws Exception {
        Emitted e = emit(sc());
        assertLines(definition(e, "p.A.sc"), "(s : _root_.JShort) (c : _root_.JChar)", "let a := _root_.Java.ofShort s", "let b := _root_.Java.ofChar c");
        assertTrue(e.files().get("Bridge.lean").contains("[_root_.Bridge.Ty.short, _root_.Bridge.Ty.char]"), e.files().get("Bridge.lean"));
    }

    // ---- what is not written ----

    @Test
    void aRowStoredFromAParameterIsRejectedByTheCheckerAndListedWithItsReason() throws Exception {
        // m[i] = r with r a parameter: the heap is no longer a forest (ALIAS_STORE)
        Ir.Lifted bad = method("p.A#alias([[II[I)V", params("m", "[[I", "i", "I", "r", "[I"), Ir.Type.V, List.of(),
                nonnull("m"), index("m", v("i")), new Ir.Store((Ir.ElemPlace) elem("m", v("i")), v("r"), Optional.empty()), returnVoid());
        Emitted e = emit(bad, get());
        assertEquals(List.of("p.A#get([II)I"), e.methods().stream().map(Emitted.Method::id).toList());
        assertEquals(List.of("p.A#alias([[II[I)V"), e.notEmitted().stream().map(Emitted.NotEmitted::id).toList());
        Emitted.NotEmitted n = e.notEmitted().get(0);
        assertEquals(Emitted.Source.CHECKER, n.source());
        assertEquals(List.of("ALIAS_STORE"), n.reasons().stream().map(Ir.Reason::code).toList());
        String funs = e.files().get("Funs.lean");
        assertTrue(funs.contains("-- No model, rejected by the checker (docs/ownership.md section 7):\n--   p.A#alias([[II[I)V: ALIAS_STORE;\n"), funs);
        assertFalse(funs.contains("refused by the lifter"), funs);
        assertFalse(funs.contains("def p.A.alias"), funs);
        // the entry of the registry and the bridge are for the model that exists
        assertFalse(e.files().get("Main.lean").contains("alias"), e.files().get("Main.lean"));
    }

    @Test
    void aStatementThatNoExecutionReachesIsWrittenOverTheLocalsOwnValue() throws Exception {
        String text = definition(emit(nul()), "p.A.nul");
        assertLines(text, "let t := (_root_.Option.none : _root_.JArrayRef _root_.JInt)", "_root_.Java.checkNonnull t",
                "_root_.Java.checkIndex t 0#32", "let x ← _root_.Java.iaload t 0#32", ".ok x");
        assertFalse(text.contains("«#"), "no root: nothing reachable reads a tree");
    }

    @Test
    void aLocalCalledLikeAConstructorOfTheTextIsNotHiddenByIt() throws Exception {
        // the text writes `_root_.Option.some` and `_root_.Option.none` from the root, so locals of those names hide nothing; Lean's linter still
        // reads a binder `none` of an `Option` type, and the build allows no warning, so they are spelled `j_none_` (docs/naming.md, rule 4a)
        Emitted e = emit(names());
        assertLines(definition(e, "p.A.names"), "(j_some_ : _root_.JArrayRef _root_.JInt) (j_none_ : _root_.JInt)", "let «#P0» := j_some_",
                "let Java_ ← _root_.Java.iaload «#P0» j_none_", ".ok Java_");
    }

    @Test
    void everyNameOfAConstructorOfATypeOfLocalsIsSpelledJBeforeAndUnderscoreAfter() throws Exception {
        Emitted e = emit(constructors());
        String text = definition(e, "p.A.ctors");
        assertLines(text,
                "def p.A.ctors (j_none_ : _root_.JArrayRef _root_.JInt) (j_some_ : _root_.JArrayRef _root_.JInt) (j_true_ : _root_.JInt)"
                        + " (j_false_ : _root_.JInt) (j_nil_ : _root_.JInt) : _root_.JResult _root_.JInt := do",
                "_root_.Java.checkNonnull j_none_",
                "_root_.Java.checkIndex j_none_ j_true_",
                "let j_mk_ ← _root_.Java.iaload «#P0» j_true_",
                "_root_.Java.checkNonnull j_some_",
                "let j_ofFin_ ← _root_.Java.iaload «#P1» j_false_",
                "_root_.Java.checkNewsize j_nil_",
                "let j_cons_ := _root_.Option.some");
        // the IR's own `j_none_` is bound after the parameter `none`, which has that spelling already: it gets one more underscore
        assertTrue(text.contains("let j_none__ ← "), text);
        // no binder, argument or pattern of the text is the bare name of a constructor
        for (String c : LeanNames.CONSTRUCTORS) {
            assertFalse(Pattern.compile("(?<![\\w.#_])" + c + "(?![\\w_])").matcher(text.replaceAll("--.*", "")).find(), c + " is a bare name in\n" + text);
        }
    }
}
