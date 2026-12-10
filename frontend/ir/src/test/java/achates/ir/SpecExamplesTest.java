package achates.ir;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import com.fasterxml.jackson.databind.JsonNode;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.EnumSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** The example documents of {@code docs/ir-spec.md} section 11 (M1-T1b, M3-T1b, M4-T1b: parse, validate, re-serialize to the same bytes). */
@Tag("fast")
class SpecExamplesTest {
    private static final Set<String> M1_NAMES = Set.of("add", "two", "boolean", "long-mixed", "materialize", "wide", "constants", "int-ops", "long-ops", "refused");
    private static final Set<String> M2_NAMES = Set.of("m2-branch", "m2-values", "m2-loops", "m2-exits", "m2-switch", "m2-calls", "m2-outline", "m2-irreducible");
    private static final Set<String> M3_NAMES = Set.of("m3-arrays", "m3-narrow", "m3-new", "m3-null", "m3-stack", "m3-refused", "m3-kotlin");
    private static final Set<String> M4_NAMES = Set.of("m4-objects", "m4-dispatch", "m4-throw", "m4-args", "m4-refused", "m4-leaf");
    private static final Set<String> NAMES = Stream.of(M1_NAMES, M2_NAMES, M3_NAMES, M4_NAMES).flatMap(Set::stream).collect(java.util.stream.Collectors.toSet());

    static List<Path> validFiles() throws IOException {
        try (Stream<Path> s = Files.list(SpecDoc.resources().resolve("valid"))) {
            return s.filter(p -> p.toString().endsWith(".json")).sorted().toList();
        }
    }

    @Test
    void theFilesAreTheExamplesOfTheSpec() throws IOException {
        Map<String, byte[]> examples = SpecDoc.examples();
        assertEquals(NAMES, examples.keySet(), "the examples named in the spec");
        Path dir = SpecDoc.resources().resolve("valid");
        if (SpecDoc.regenerate()) {
            Files.createDirectories(dir);
            for (var e : examples.entrySet()) {
                Files.write(dir.resolve(e.getKey() + ".json"), e.getValue());
            }
        }
        assertEquals(new TreeSet<>(NAMES), new TreeSet<>(validFiles().stream().map(p -> p.getFileName().toString().replace(".json", "")).toList()));
        for (var e : examples.entrySet()) {
            assertArrayEquals(e.getValue(), Files.readAllBytes(dir.resolve(e.getKey() + ".json")), "valid/" + e.getKey() + ".json differs from the spec (run ./gradlew :frontend:ir:test -Pregenerate)");
        }
    }

    @Test
    void everyExampleValidatesAndRewritesToTheSameBytes() throws Exception {
        for (Path f : validFiles()) {
            byte[] bytes = Files.readAllBytes(f);
            assertEquals(List.of(), IrValidator.validate(bytes), f.toString());
            Ir.Document doc = IrReader.read(bytes);
            assertEquals(new String(bytes, StandardCharsets.UTF_8), IrWriter.text(doc), "canonical bytes of " + f.getFileName());
            assertEquals(doc, IrReader.read(IrWriter.write(doc)));
        }
    }

    @Test
    void everyExampleIsAcceptedByTheSchema() throws Exception {
        MiniSchema schema = new MiniSchema(SpecDoc.MAPPER.readTree(SpecExamplesTest.class.getResourceAsStream("/achates/ir/achates-ir-0.1.schema.json")));
        for (Path f : validFiles()) {
            JsonNode doc = SpecDoc.MAPPER.readTree(Files.readAllBytes(f));
            assertTrue(schema.accepts(doc), "the schema rejects " + f.getFileName());
        }
    }

    /** The statement and expression kinds that the examples of M1 and M2 contain together: every node of section 3. */
    @Test
    void theExamplesUseEveryNodeKindAndOperation() throws Exception {
        Set<Ir.BinOp> bin = EnumSet.noneOf(Ir.BinOp.class);
        Set<Ir.UnOp> un = EnumSet.noneOf(Ir.UnOp.class);
        Set<Ir.ConvOp> conv = EnumSet.noneOf(Ir.ConvOp.class);
        Set<Ir.CmpOp> cmp = EnumSet.noneOf(Ir.CmpOp.class);
        Set<Ir.NullOp> nul = EnumSet.noneOf(Ir.NullOp.class);
        Set<String> kinds = new TreeSet<>();
        for (Path f : validFiles()) {
            for (Ir.Method m : IrReader.read(f).methods()) {
                if (m instanceof Ir.Refused) {
                    kinds.add("refused");
                } else {
                    Ir.Lifted l = (Ir.Lifted) m;
                    kinds.add("lifted");
                    Walk w = new Walk(bin, un, conv, cmp, nul, kinds);
                    w.statements(l.code());
                    for (Ir.Outline o : l.outlines()) {
                        w.statements(o.body());
                    }
                }
            }
        }
        assertEquals(EnumSet.allOf(Ir.BinOp.class), bin);
        assertEquals(EnumSet.allOf(Ir.UnOp.class), un);
        assertEquals(EnumSet.allOf(Ir.ConvOp.class), conv);
        assertEquals(EnumSet.allOf(Ir.CmpOp.class), cmp);
        assertEquals(EnumSet.allOf(Ir.NullOp.class), nul);
        assertEquals(new TreeSet<>(Set.of("lifted", "refused", "assign", "check.divisor", "return", "return-void", "const", "load", "unop", "binop", "conv", "cmp", "nullcmp", "call", "assign-call", "if", "switch", "loop", "block", "break", "continue", "outlined",
                "store", "check.nonnull", "check.index", "check.newsize", "alen", "newarray", "multianewarray", "elem", "local",
                "throw", "new", "field", "dispatch-exact", "dispatch-cha")), kinds);
    }

    /** A walk over the tree of statements and expressions that notes what it meets. */
    private record Walk(Set<Ir.BinOp> bin, Set<Ir.UnOp> un, Set<Ir.ConvOp> conv, Set<Ir.CmpOp> cmp, Set<Ir.NullOp> nul, Set<String> kinds) {
        void statements(List<Ir.Code> items) {
            items.forEach(this::statement);
        }

        void statement(Ir.Code s) {
            switch (s) {
                case Ir.Assign a -> {
                    kinds.add("assign");
                    expr(a.value());
                }
                case Ir.AssignCall a -> {
                    kinds.add("assign-call");
                    call(a.call());
                }
                case Ir.CheckDivisor c -> {
                    kinds.add("check.divisor");
                    expr(c.divisor());
                }
                case Ir.Return r -> {
                    kinds.add("return");
                    expr(r.value());
                }
                case Ir.ReturnVoid r -> kinds.add("return-void");
                case Ir.Store st -> {
                    kinds.add("store");
                    place(st.place());
                    expr(st.value());
                }
                case Ir.CheckNonNull c -> {
                    kinds.add("check.nonnull");
                    place(c.place());
                }
                case Ir.CheckIndex c -> {
                    kinds.add("check.index");
                    place(c.array());
                    expr(c.index());
                }
                case Ir.CheckNewSize c -> {
                    kinds.add("check.newsize");
                    expr(c.length());
                }
                case Ir.Throw t -> kinds.add("throw");
                case Ir.CallStmt c -> call(c.call());
                case Ir.If i -> {
                    kinds.add("if");
                    cond(i.cond());
                    statements(i.then());
                    statements(i.els());
                }
                case Ir.Switch w -> {
                    kinds.add("switch");
                    expr(w.selector());
                    w.cases().forEach(c -> statements(c.body()));
                    statements(w.dflt());
                }
                case Ir.Loop l -> {
                    kinds.add("loop");
                    statements(l.body());
                }
                case Ir.Block b -> {
                    kinds.add("block");
                    statements(b.body());
                }
                case Ir.Break b -> kinds.add("break");
                case Ir.Continue c -> kinds.add("continue");
                case Ir.Outlined o -> kinds.add("outlined");
            }
        }

        void call(Ir.Call c) {
            kinds.add("call");
            c.dispatch().ifPresent(d -> kinds.add("dispatch-" + d.name()));
            c.args().forEach(this::expr);
        }

        void cond(Ir.Cond c) {
            switch (c) {
                case Ir.Cmp m -> {
                    kinds.add("cmp");
                    cmp.add(m.op());
                    expr(m.left());
                    expr(m.right());
                }
                case Ir.NullCmp n -> {
                    kinds.add("nullcmp");
                    nul.add(n.op());
                    expr(n.arg());
                }
            }
        }

        void place(Ir.Place p) {
            switch (p) {
                case Ir.StaticPlace s -> kinds.add("static");
                case Ir.LocalPlace l -> kinds.add("local");
                case Ir.ElemPlace e -> {
                    kinds.add("elem");
                    place(e.array());
                    expr(e.index());
                }
                case Ir.FieldPlace f -> {
                    kinds.add("field");
                    place(f.base());
                }
            }
        }

        void expr(Ir.Expr e) {
            switch (e) {
                case Ir.Test t -> { kinds.add("test"); expr(t.arg()); }
                case Ir.Const c -> kinds.add("const");
                case Ir.Load l -> {
                    kinds.add("load");
                    place(l.place());
                }
                case Ir.Alen a -> {
                    kinds.add("alen");
                    place(a.array());
                }
                case Ir.New n -> kinds.add("new");
                case Ir.NewArray n -> {
                    kinds.add("newarray");
                    expr(n.length());
                }
                case Ir.MultiNewArray n -> {
                    kinds.add("multianewarray");
                    n.lengths().forEach(this::expr);
                }
                case Ir.Unop u -> {
                    kinds.add("unop");
                    un.add(u.op());
                    expr(u.arg());
                }
                case Ir.Conv c -> {
                    kinds.add("conv");
                    conv.add(c.op());
                    expr(c.arg());
                }
                case Ir.Binop b -> {
                    kinds.add("binop");
                    bin.add(b.op());
                    expr(b.left());
                    expr(b.right());
                }
            }
        }
    }
}
