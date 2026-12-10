package achates.emit;

import static achates.emit.Cf.*;
import static achates.emit.ConstantDocs.*;
import static org.junit.jupiter.api.Assertions.*;
import achates.cli.Main;
import achates.ir.Ir;
import achates.value.Outcome;
import achates.value.Datum;
import achates.value.Value;
import achates.value.ValueCodec;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Kernel-checked literal bounds and execution through the actual achates run command. */
@Tag("gate")
class ConstantsRunTest {
    record RunCase(String id, List<? extends Datum> input, Outcome outcome) {}

    @Test void everyWidthDimensionsAndTheExtractionBoundBuildAndRun(@TempDir Path work) throws Exception {
        List<Ir.Method> methods = new ArrayList<>();
        List<Ir.Constant> constants = new ArrayList<>();
        List<RunCase> cases = new ArrayList<>();
        for (int t = 0; t < TYPES.length; t++) {
            for (int edge = 0; edge < 2; edge++) {
                String value = edge == 0 ? LOW[t] : HIGH[t];
                Ir.FieldKey key = key("p.T" + t, "N" + edge, TYPES[t]);
                Ir.Lifted method = scalar("scalar" + t + "e" + edge, key);
                methods.add(method);
                constants.add(new Ir.ScalarConstant(key, value));
                cases.add(ok(method, List.of(), number(TYPES[t], value)));
            }
            for (int d : new int[] {1, 2, 3, 255}) {
                Ir.FieldKey key = key("p.T" + t + "d" + d, "A", "[".repeat(d) + TYPES[t]);
                constants.add(chain(key, LOW[t], HIGH[t]));
                // Maximum-dimensional declarations build too; their outer length avoids a quadratic path descent in this scale case.
                Ir.Lifted method = d == 255 ? length("len" + t + "d255", key) : array("array" + t + "d" + d, key);
                methods.add(method);
                if (d == 255) cases.add(ok(method, List.of(), new Value.Int(1)));
                else {
                    cases.add(ok(method, List.of(new Value.Int(0)), number(TYPES[t], LOW[t])));
                    cases.add(ok(method, List.of(new Value.Int(1)), number(TYPES[t], HIGH[t])));
                    for (int bad : new int[] {-1, 2}) cases.add(threw(method, bad));
                }
            }
        }
        Ir.FieldKey bound = key("p.Bound", "A", "[J");
        String[] values = new String[Ir.MAX_CONSTANT_ELEMENTS];
        for (int n = 0; n < values.length; n++) values[n] = n % 2 == 0 ? LOW[5] : HIGH[5];
        constants.add(chain(bound, values));
        Ir.Lifted atBound = array("bound", bound);
        methods.add(atBound);
        cases.add(ok(atBound, List.of(new Value.Int(0)), number("J", LOW[5])));
        cases.add(ok(atBound, List.of(new Value.Int(values.length - 1)), number("J", HIGH[5])));
        cases.add(threw(atBound, values.length));

        Ir.FieldKey empty = key("p.Empty", "A", "[[I");
        List<Ir.ConstantArray> nodes = new ArrayList<>();
        List<Ir.ConstantElement> children = new ArrayList<>();
        for (int n = 0; n < Ir.MAX_CONSTANT_ELEMENTS; n++) {
            nodes.add(new Ir.ConstantArray(n, (Ir.ArrayType) Ir.Type.valueOf("[I"), List.of()));
            children.add(new Ir.ArrayElement(n));
        }
        nodes.add(new Ir.ConstantArray(nodes.size(), (Ir.ArrayType) empty.type(), children));
        constants.add(new Ir.ArrayConstant(empty, nodes.size() - 1, nodes));
        Ir.Lifted len = length("emptyRows", empty), read = array("emptyCell", empty);
        methods.add(len); methods.add(read);
        cases.add(ok(len, List.of(), new Value.Int(Ir.MAX_CONSTANT_ELEMENTS)));
        cases.add(threw(read, 0));

        Ir.FieldKey name = key("p.😀", "e\u0301", "I");
        Ir.Lifted named = scalar("unicode", name);
        methods.add(named); constants.add(new Ir.ScalarConstant(name, "-7"));
        cases.add(ok(named, List.of(), new Value.Int(-7)));
        run(document(methods, constants), cases, work, LeanEmitter.Recursion.FIXPOINT);
    }

    @Test void frozenRowsSurviveCallsLoopsOutlinesAndLocalRebinding(@TempDir Path work) throws Exception {
        Ir.FieldKey table = key("p.Tables", "A", "[[I");
        Ir.FieldKey second = key("p.Tables", "B", "[I");
        List<Ir.Constant> constants = List.of(chain(table, "4", "7"), chain(second, "10"));
        List<Ir.Method> methods = new ArrayList<>();
        List<RunCase> cases = new ArrayList<>();

        List<Ir.Code> sumBody = new ArrayList<>(List.of(load("t", table), set("i", i(0)), set("sum", i(0))));
        List<Ir.Code> loopBody = new ArrayList<>(List.of(when(cmp(Ir.CmpOp.icmpge, v("i"), i(2)), code(brk(0)))));
        loopBody.addAll(get("row", "t", i(0)));
        loopBody.add(set("alias", v("row")));
        loopBody.addAll(get("x", "alias", v("i")));
        loopBody.add(set("sum", add(v("sum"), v("x"))));
        loopBody.add(set("i", add(v("i"), i(1))));
        sumBody.add(new Ir.Loop(0, loopBody)); sumBody.add(ret(v("sum")));
        Ir.Lifted sum = method("p.Reader#sum()I", List.of(), Ir.Type.I,
                List.of(local("t", table.type()), local("i", Ir.Type.I), local("sum", Ir.Type.I),
                        local("row", Ir.Type.valueOf("[I")), local("alias", Ir.Type.valueOf("[I")), local("x", Ir.Type.I)), sumBody, List.of());
        methods.add(sum); cases.add(ok(sum, List.of(), new Value.Int(11)));

        List<Ir.Code> helperBody = new ArrayList<>(get("x", "a", i(0))); helperBody.add(ret(v("x")));
        Ir.Lifted helper = method("p.Reader#helper([I)I", params("a", "[I"), Ir.Type.I, List.of(local("x", Ir.Type.I)), helperBody, List.of());
        List<Ir.Code> callerBody = new ArrayList<>(List.of(load("t", table)));
        callerBody.addAll(get("row", "t", i(0)));
        callerBody.add(setCall("x", helper.id(), v("row"))); callerBody.add(ret(v("x")));
        Ir.Lifted caller = method("p.Reader#caller()I", List.of(), Ir.Type.I,
                List.of(local("t", table.type()), local("row", Ir.Type.valueOf("[I")), local("x", Ir.Type.I)), callerBody, List.of());
        methods.add(helper); methods.add(caller); cases.add(ok(caller, List.of(), new Value.Int(4)));

        List<Ir.Code> outlineBody = new ArrayList<>(List.of(load("t", table)));
        outlineBody.addAll(get("row", "t", i(0))); outlineBody.addAll(get("x", "row", i(1)));
        Ir.Lifted outlined = method("p.Reader#outlined()I", List.of(), Ir.Type.I,
                List.of(local("t", table.type()), local("row", Ir.Type.valueOf("[I")), local("x", Ir.Type.I)),
                List.of(new Ir.Outlined(0), ret(v("x"))), List.of(new Ir.Outline(0, outlineBody)));
        methods.add(outlined); cases.add(ok(outlined, List.of(), new Value.Int(7)));

        // Two frozen roots, P(0) and A(0) must stay distinct even though frozen roots have no numeric index.
        List<Ir.Code> mixBody = new ArrayList<>(List.of(load("t", table), load("b", second)));
        mixBody.addAll(get("row", "t", i(0))); mixBody.addAll(get("x", "row", i(0))); mixBody.addAll(get("y", "b", i(0)));
        mixBody.add(new Ir.CheckNewSize(i(1), Optional.empty()));
        mixBody.add(set("fresh", new Ir.NewArray(Ir.Type.valueOf("[I"), i(1))));
        mixBody.add(nonnull("fresh")); mixBody.add(new Ir.CheckIndex(new Ir.LocalPlace("fresh"), i(0), Optional.empty()));
        mixBody.add(new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("fresh"), i(0)), add(v("x"), v("y")), Optional.empty()));
        mixBody.addAll(get("z", "fresh", i(0))); mixBody.addAll(get("p", "arg", i(0)));
        // Rebinding the snapshot of t must not replace the frozen root followed by row.
        mixBody.add(set("t", new Ir.Const(table.type(), "null")));
        mixBody.addAll(get("again", "row", i(1)));
        mixBody.add(ret(add(add(v("z"), v("p")), v("again"))));
        Ir.Lifted mix = method("p.Reader#mix([I)I", params("arg", "[I"), Ir.Type.I,
                List.of(local("t", table.type()), local("b", second.type()), local("row", Ir.Type.valueOf("[I")),
                        local("x", Ir.Type.I), local("y", Ir.Type.I), local("fresh", Ir.Type.valueOf("[I")), local("z", Ir.Type.I),
                        local("p", Ir.Type.I), local("again", Ir.Type.I)), mixBody, List.of());
        methods.add(mix);
        cases.add(new RunCase(mix.id(), List.of(new Datum.Arr(List.of(new Value.Int(100)))), new Outcome.Ok(new Value.Int(121), List.of())));

        List<Ir.Code> copyBody = new ArrayList<>(List.of(load("t", table)));
        copyBody.addAll(get("row", "t", i(0))); copyBody.addAll(get("x", "row", i(1)));
        copyBody.add(new Ir.CheckNewSize(i(1), Optional.empty()));
        copyBody.add(set("fresh", new Ir.NewArray(Ir.Type.valueOf("[I"), i(1))));
        copyBody.add(nonnull("fresh")); copyBody.add(new Ir.CheckIndex(new Ir.LocalPlace("fresh"), i(0), Optional.empty()));
        copyBody.add(new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("fresh"), i(0)), v("x"), Optional.empty()));
        copyBody.add(ret(v("fresh")));
        Ir.Lifted copy = method("p.Reader#copy()[I", List.of(), Ir.Type.valueOf("[I"),
                List.of(local("t", table.type()), local("row", Ir.Type.valueOf("[I")), local("x", Ir.Type.I), local("fresh", Ir.Type.valueOf("[I"))), copyBody, List.of());
        methods.add(copy);
        cases.add(new RunCase(copy.id(), List.of(), new Outcome.Ok(new Datum.Arr(List.of(new Value.Int(7))), List.of())));

        List<Ir.Code> joinBody = new ArrayList<>(List.of(load("t", table)));
        joinBody.addAll(get("row", "t", i(0)));
        joinBody.add(when(cmp(Ir.CmpOp.icmpeq, v("n"), i(0)), code(set("alias", v("row"))), code(set("alias", v("row")))));
        joinBody.addAll(get("x", "alias", i(0))); joinBody.add(ret(v("x")));
        Ir.Lifted joined = method("p.Reader#joined(I)I", params("n", "I"), Ir.Type.I,
                List.of(local("t", table.type()), local("row", Ir.Type.valueOf("[I")), local("alias", Ir.Type.valueOf("[I")), local("x", Ir.Type.I)), joinBody, List.of());
        methods.add(joined);
        for (int branch : new int[] {0, 1}) cases.add(ok(joined, List.of(new Value.Int(branch)), new Value.Int(4)));

        List<Ir.Code> writeBody = new ArrayList<>(List.of(load("t", table)));
        writeBody.addAll(get("row", "t", i(0))); writeBody.addAll(get("x", "row", i(1)));
        writeBody.add(nonnull("arg")); writeBody.add(new Ir.CheckIndex(new Ir.LocalPlace("arg"), i(0), Optional.empty()));
        writeBody.add(new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("arg"), i(0)), v("x"), Optional.empty()));
        writeBody.add(new Ir.ReturnVoid(Optional.empty()));
        Ir.Lifted writes = method("p.Reader#writes([I)V", params("arg", "[I"), Ir.Type.V,
                List.of(local("t", table.type()), local("row", Ir.Type.valueOf("[I")), local("x", Ir.Type.I)), writeBody, List.of());
        methods.add(writes);
        cases.add(new RunCase(writes.id(), List.of(new Datum.Arr(List.of(new Value.Int(100)))),
                new Outcome.Ok(null, List.of(new Datum.Arr(List.of(new Value.Int(7)))))));

        Ir.Document doc = document(methods, constants);
        String funs = LeanEmitter.emit(doc).files().get("Funs.lean");
        assertFalse(funs.contains("decide"));
        assertFalse(funs.contains("#S"));
        for (LeanEmitter.Recursion mode : LeanEmitter.Recursion.values()) run(doc, cases, work, mode);
    }

    @Test void jdkCallsReadFrozenRowsAndWriteOnlyTheFreshCopy(@TempDir Path work) throws Exception {
        Ir.FieldKey table = key("p.Tables", "A", "[[I");
        Ir.Type array = Ir.Type.valueOf("[I");
        List<Ir.Code> body = new ArrayList<>(List.of(load("t", table)));
        body.addAll(get("row", "t", i(0)));
        body.add(nonnull("row"));
        body.add(setCall("copy", "java.util.Arrays#copyOf([II)[I", v("row"), i(2)));
        body.add(nonnull("copy"));
        body.add(call("java.util.Arrays#fill([II)V", v("copy"), i(9)));
        body.add(nonnull("row")); body.add(nonnull("copy"));
        body.add(call(achates.ir.JdkModels.ARRAYCOPY, v("row"), i(0), v("copy"), i(1), i(1)));
        body.addAll(get("first", "copy", i(0)));
        body.addAll(get("second", "copy", i(1)));
        body.addAll(get("original", "row", i(1)));
        body.add(ret(add(add(v("first"), v("second")), v("original"))));
        Ir.Lifted method = method("p.Reader#jdkFrozen()I", List.of(), Ir.Type.I,
                List.of(local("t", table.type()), local("row", array), local("copy", array),
                        local("first", Ir.Type.I), local("second", Ir.Type.I), local("original", Ir.Type.I)), body, List.of());
        Ir.Document doc = document(List.of(method), List.of(chain(table, "4", "7")));
        Emitted emitted = LeanEmitter.emit(doc);
        assertTrue(emitted.files().get("Consts.lean").contains("def «#constants»."));
        assertEquals(List.of("import AchatesExec.Jdk.Arrays", "import AchatesExec.Jdk.System"),
                emitted.files().get("Funs.lean").lines().filter(line -> line.startsWith("import AchatesExec.Jdk.")).toList());
        run(doc, List.of(ok(method, List.of(), new Value.Int(20))), work, LeanEmitter.Recursion.FIXPOINT);
    }

    private static Value number(String descriptor, String value) {
        return descriptor.equals("J") ? new Value.Long(Long.parseLong(value)) : new Value.Int(Integer.parseInt(value));
    }

    private static RunCase ok(Ir.Lifted method, List<Value> input, Value result) {
        return new RunCase(method.id(), input, new Outcome.Ok(result, List.of()));
    }

    private static RunCase threw(Ir.Lifted method, int index) {
        return new RunCase(method.id(), List.of(new Value.Int(index)), new Outcome.Threw("java.lang.ArrayIndexOutOfBoundsException"));
    }

    private static void run(Ir.Document doc, List<RunCase> cases, Path work, LeanEmitter.Recursion mode) throws Exception {
        Emitted emitted = LeanEmitter.emit(doc, new LeanEmitter.Options(false, mode));
        assertTrue(emitted.notEmitted().isEmpty(), emitted.notEmitted().toString());
        try (LeanScratch scratch = LeanScratch.build(emitted, 300)) {
            Path inputs = work.resolve("inputs.jsonl");
            for (RunCase c : cases) {
                Files.writeString(inputs, ValueCodec.encodeInput(c.input()) + "\n");
                StringWriter out = new StringWriter(), err = new StringWriter();
                var command = Main.commandLine().setOut(new PrintWriter(out)).setErr(new PrintWriter(err));
                int rc = command.execute("run", "--lean-exe", scratch.exe().toString(), "--method", c.id(), "--inputs", inputs.toString());
                assertEquals(0, rc, c.id() + ": " + err);
                assertEquals("", err.toString(), c.id());
                assertEquals(ValueCodec.encodeOutcome(c.outcome()) + "\n", out.toString(), c.id() + " in " + mode);
            }
        }
    }
}
