package achates.emit;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.JdkModels;
import achates.ir.IrWriter;
import achates.own.Manifest;
import achates.own.OwnChecker;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class JdkCallsTest {
    private static final Optional<Integer> LINE = Optional.empty();
    private static Ir.Code nn(String name) { return new Ir.CheckNonNull(new Ir.LocalPlace(name), LINE); }

    /** Every admitted runtime signature, including narrow fills and all arraycopy specializations. */
    static Ir.Document wrappers() {
        List<Ir.Method> methods = new ArrayList<>();
        int index = 0;
        for (JdkModels.Row row : JdkModels.admitted()) {
            List<Ir.Type> copyTypes = row.arraycopy() ? List.of("[I", "[J", "[B", "[S", "[C", "[Z").stream().map(Ir.Type::valueOf).toList()
                    : List.of(Ir.Type.valueOf("[I"));
            for (Ir.Type copyType : copyTypes) {
                List<Ir.Param> params = new ArrayList<>();
                List<Ir.Expr> args = new ArrayList<>();
                List<Ir.Code> body = new ArrayList<>();
                StringBuilder desc = new StringBuilder("(");
                for (int k = 0; k < row.params().size(); k++) {
                    Ir.Type type = row.arraycopy() && (k == 0 || k == 2) ? copyType : row.params().get(k);
                    // Narrow fills use a proved-in-range constant; all other parameters remain variable.
                    if (type instanceof Ir.Prim p && p.isNarrow()) { args.add(Cf.i(0)); continue; }
                    String name = "a" + k;
                    params.add(new Ir.Param(name, type, false, false));
                    desc.append(type.descriptor());
                    args.add(Cf.v(name));
                    if (type.isReference()) body.add(nn(name));
                }
                desc.append(')').append(row.ret().descriptor());
                Ir.Call call = new Ir.Call(row.id(), args);
                List<Ir.Local> locals = new ArrayList<>();
                if (row.ret() == Ir.Type.V) {
                    body.add(new Ir.CallStmt(call, LINE));
                    body.add(new Ir.ReturnVoid(LINE));
                } else {
                    boolean narrow = row.ret() instanceof Ir.Prim p && p.isNarrow();
                    locals.add(new Ir.Local("r", narrow ? Ir.Type.I : row.ret()));
                    body.add(new Ir.AssignCall("r", call, LINE));
                    Ir.Expr result = row.ret() == Ir.Type.B ? new Ir.Conv(Ir.ConvOp.toByte, Cf.v("r"))
                            : row.ret() == Ir.Type.S ? new Ir.Conv(Ir.ConvOp.toShort, Cf.v("r")) : Cf.v("r");
                    body.add(new Ir.Return(result, LINE));
                }
                methods.add(Cf.method("p.J#r" + index++ + desc, params, row.ret(), locals, body, List.of()));
            }
        }
        // Equal-path overlap must update the one root and later reads must see that update.
        methods.add(Cf.method("p.J#overlap([I)[I", Cf.params("a", "[I"), Ir.Type.valueOf("[I"), List.of(Cf.local("r", Ir.Type.valueOf("[I"))),
                nn("a"), new Ir.CallStmt(new Ir.Call(JdkModels.ARRAYCOPY, List.of(Cf.v("a"), Cf.i(0), Cf.v("a"), Cf.i(1), Cf.i(3))), LINE),
                nn("a"), Cf.setCall("r", "java.util.Arrays#copyOf([II)[I", Cf.v("a"), Cf.i(4)), Cf.ret(Cf.v("r"))));
        return Samples.document(methods);
    }

    @Test void callsUseTheFixedNamesAndOnlyDirectModelImports() throws Exception {
        Emitted e = LeanEmitter.emit(wrappers());
        assertEquals(49, e.methods().size()); // Seven J and seven K scalar wrappers.
        assertEquals(List.of(), e.notEmitted());
        String funs = e.files().get("Funs.lean");
        for (JdkModels.Row row : JdkModels.admitted()) assertTrue(funs.contains("_root_." + row.model()), row.id());
        assertTrue(funs.contains("_root_.Java.toByte"));
        assertTrue(funs.contains("_root_.Java.toBool"));
        assertTrue(funs.contains("_root_.Java.ofByte"), "B model results become I access values");
        assertTrue(funs.contains("_root_.Java.ofShort"), "S model results become I access values");
        assertFalse(funs.contains("JdkExternal_Template"));
        assertFalse(e.files().containsKey(ExternalTemplate.FILE));
        assertEquals(List.of("import AchatesExec.Jdk.Arrays", "import AchatesExec.Jdk.Integer", "import AchatesExec.Jdk.Kotlin",
                "import AchatesExec.Jdk.Long", "import AchatesExec.Jdk.Math", "import AchatesExec.Jdk.System"),
                funs.lines().filter(l -> l.startsWith("import AchatesExec.Jdk.")).toList());
    }

    @Test void narrowKotlinResultsUseFreshBoundaryBinders() throws Exception {
        var method = Cf.method("p.J#narrow(I)I", Cf.params("x", "I"), Ir.Type.I,
                List.of(Cf.local("byteValue", Ir.Type.I), Cf.local("shortValue", Ir.Type.I)),
                Cf.setCall("byteValue", "kotlin.UByte#constructor-impl(B)B", new Ir.Conv(Ir.ConvOp.i2b, Cf.v("x"))),
                Cf.setCall("shortValue", "kotlin.UShort#constructor-impl(S)S", new Ir.Conv(Ir.ConvOp.i2s, Cf.v("byteValue"))),
                Cf.ret(Cf.v("shortValue")));
        Emitted e = LeanEmitter.emit(Samples.document(List.of(method)));
        assertEquals(List.of(), e.notEmitted());
        String funs = e.files().get("Funs.lean");
        assertEquals(1, funs.lines().filter(l -> l.contains("← _root_.Jdk.Kotlin.ubyteConstructor ")).count());
        assertEquals(1, funs.lines().filter(l -> l.contains("← _root_.Jdk.Kotlin.ushortConstructor ")).count());
        assertTrue(funs.contains("let b1 ← _root_.Jdk.Kotlin.ubyteConstructor "), funs);
        assertTrue(funs.contains("let byteValue := _root_.Java.ofByte b1"), funs);
        assertTrue(funs.contains("let b2 ← _root_.Jdk.Kotlin.ushortConstructor "), funs);
        assertTrue(funs.contains("let shortValue := _root_.Java.ofShort b2"), funs);
    }

    @Test void deadCallsKeepTheirBodyClosureAndImportOnlyTheirDirectRuntimeModule() throws Exception {
        String target = "java.util.Arrays#copyOf([II)[I";
        Ir.Type array = Ir.Type.valueOf("[I");
        var method = Cf.method("p.J#dead()V", List.of(), Ir.Type.V, List.of(Cf.local("a", array)),
                Cf.set("a", new Ir.Const(array, "null")), nn("a"), Cf.call(target, Cf.v("a"), Cf.i(-1)), new Ir.ReturnVoid(LINE));
        Ir.Document doc = Samples.document(List.of(method));
        var accepted = (Manifest.Accepted) OwnChecker.check(IrWriter.write(doc)).manifest().methods().getFirst();
        assertEquals(List.of("java.lang.Math#min(II)I", JdkModels.ARRAYCOPY, target), accepted.externals());
        String funs = LeanEmitter.emit(doc).files().get("Funs.lean");
        assertEquals(List.of("import AchatesExec.Jdk.Arrays"), funs.lines().filter(l -> l.startsWith("import AchatesExec.Jdk.")).toList());
        assertTrue(funs.contains("_root_.Jdk.Arrays.copyOf_i"));
    }

    @Test void templateDeduplicatesAfterReplacementAndSortsUnicodeScalarsBeforeEscaping(@TempDir Path out) throws Exception {
        var reasonA = new Ir.Reason("UNKNOWN_EXTERNAL", Optional.of("gone.A#m\u0085(I)I"), Optional.of(2), LINE);
        var reasonB = new Ir.Reason("UNKNOWN_EXTERNAL", Optional.of("gone.A#m\u007f(I)I"), Optional.of(1), LINE);
        var refused = new Ir.Refused("p.J#unknown()V", Ir.Compiler.javac, List.of(reasonA, reasonB));
        String template = ExternalTemplate.render(new Ir.Document(List.of(refused)), new Manifest("0", List.of(new Manifest.Rejected(refused.id(), List.of(reasonA)))));
        assertEquals("""
                -- Achates external template; entries are comments for user models.
                -- callee detail: gone.A#m\\u{FFFD}(I)I
                -- reason: UNKNOWN_EXTERNAL
                -- site: caller=p.J#unknown()V at=1 line=-
                -- site: caller=p.J#unknown()V at=2 line=-
                -- model: user supplies receiver, types, reads and writes
                """, template);
        var e = new Emitted(java.util.Map.of(ExternalTemplate.FILE, template), List.of(), List.of());
        e.writeTo(out);
        Path file = out.resolve(ExternalTemplate.FILE);
        Files.writeString(file, "-- user copy\n");
        e.writeTo(out);
        assertEquals("-- user copy\n", Files.readString(file));
        LeanEmitter.check(java.util.Map.of(ExternalTemplate.FILE, "-- gone.sorry#axiom()V\n"));
        assertThrows(EmitException.class, () -> LeanEmitter.check(java.util.Map.of(ExternalTemplate.FILE, "def x := 0\n")));
    }

    @Test void recordedKeysSuppressEntriesEvenForRefusedCallees() {
        var reason = new Ir.Reason("UNKNOWN_EXTERNAL", Optional.of("gone.A#m\u0085(I)I"), Optional.of(2), LINE);
        var recorded = new Ir.Refused("gone.A#m\u007f(I)I", Ir.Compiler.javac, List.of(reason));
        assertNull(ExternalTemplate.render(new Ir.Document(List.of(recorded)), new Manifest("0", List.of())));
    }

    @Test void supplementaryScalarsSortByUtf8AndConstructorsStayMetadataOnly() {
        var before = new Ir.Reason("UNKNOWN_EXTERNAL", Optional.of("gone.\uE000#<init>()V"), LINE, LINE);
        var after = new Ir.Reason("UNKNOWN_EXTERNAL", Optional.of("gone.\uD800\uDC00#sorry()V"), LINE, LINE);
        var literal = new Ir.Reason("UNKNOWN_EXTERNAL", Optional.of("gone.A#\\u{85}()V"), LINE, LINE);
        var r = new Ir.Refused("p.J#f\u0085()V", Ir.Compiler.javac, List.of(after, before, literal));
        String text = ExternalTemplate.render(new Ir.Document(List.of(r)), new Manifest("0", List.of()));
        assertTrue(text.indexOf("\\u{E000}") < text.indexOf("\\u{10000}"));
        assertTrue(text.contains("caller=p.J#f\\u{85}()V"));
        assertTrue(text.contains("gone.A#\\\\u{85}()V"));
        assertTrue(text.contains("#<init>()V"));
        assertTrue(text.lines().allMatch(l -> l.startsWith("--")));
        assertFalse(text.contains("signature:"));
    }
}
