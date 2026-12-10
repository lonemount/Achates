package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrReader;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.OwnChecker;
import achates.value.Datum;
import achates.value.Outcome;
import achates.value.ValueCodec;
import achates.value.ValueType;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * The examples of M3 in {@code docs/ir-spec.md} section 11 (arrays, narrow types, null tests, {@code void}), emitted, built and run next to the
 * JVM: the Java source of each is compiled with javac and called on copies of the same inputs, and the outcome of the model (the result, or the
 * exception class, and the arrays of the written parameters) must be the JVM's. The written parameters are the manifest's {@code writes}, as the
 * differential reads them. The methods that the checker rejects have no model, and say why.
 */
class ArraysRunTest {
    @Test
    void theExamplesOfM3RunLikeTheJvm(@TempDir Path work) throws Exception {
        examples(work, LeanEmitter.Recursion.FIXPOINT);
    }

    /** The same programs with the loops written with fuel (the named fallback of D2, an option of the emitter): arrays do not change the scheme. */
    @Test
    void theExamplesOfM3RunLikeTheJvmWithFuel(@TempDir Path work) throws Exception {
        examples(work, LeanEmitter.Recursion.FUEL);
    }

    private void examples(Path work, LeanEmitter.Recursion mode) throws Exception {
        Map<String, Ir.Method> methods = new HashMap<>();
        Map<String, Method> jvm = new HashMap<>();
        int k = 0;
        for (SpecExamples.Example ex : SpecExamples.loadM3().values()) {
            String cls = "e" + k++ + ".A#";
            Ir.Document doc = IrReader.read(ex.json().replace("\"p.A#", "\"" + cls).getBytes(StandardCharsets.UTF_8));
            Class<?> compiled = ex.source().isEmpty() ? null : Harness.compile(work, ex.name(), ex.source());
            for (Ir.Method m : doc.methods()) {
                assertTrue(methods.put(m.id(), m) == null, "duplicate id " + m.id());
                if (m instanceof Ir.Lifted l && compiled != null) {
                    jvm.put(l.id(), ArrayHarness.jvmMethod(compiled, l));
                }
            }
        }
        int acceptedMethods = 0;
        boolean checkerRefused = false;
        int rows = 0;
        int arrays = 0;
        int threw = 0;
        // KN5 applies to the entire document. Keep the examples' actual compilers and flags rather than merging
        // nullable kotlinc signatures into a mixed-compiler document. Every method/input and aggregate check stays.
        for (Ir.Compiler compiler : Ir.Compiler.values()) {
            List<Ir.Method> group = methods.values().stream().filter(m -> m.compiler() == compiler).toList();
            if (group.isEmpty()) { continue; }
            Ir.Document doc = Samples.document(group);
            Checked checked = OwnChecker.check(doc);
            Emitted emitted = LeanEmitter.emit(doc, new LeanEmitter.Options(false, mode));

            // what the checker accepts is what is modeled, in the order of the document; every other lifted method says why not
            List<String> accepted = new ArrayList<>();
            Map<String, List<String>> writes = new HashMap<>();
            for (Ir.Method m : doc.methods()) {
                if (m instanceof Ir.Lifted) {
                    checked.accepted(m.id()).ifPresent(a -> {
                        accepted.add(a.id());
                        writes.put(a.id(), a.writes());
                    });
                }
            }
            assertEquals(accepted, emitted.methods().stream().map(Emitted.Method::id).toList());
            acceptedMethods += accepted.size();
            for (Emitted.NotEmitted n : emitted.notEmitted()) {
                assertFalse(n.reasons().isEmpty(), n.id());
                Ir.Method m = methods.get(n.id());
                assertEquals(m instanceof Ir.Refused ? Emitted.Source.LIFTER : Emitted.Source.CHECKER, n.source(), n.id());
            }
            checkerRefused |= emitted.notEmitted().stream().anyMatch(n -> n.source() == Emitted.Source.CHECKER);

            try (LeanScratch scratch = LeanScratch.build(emitted, 300)) {
                assertEquals(accepted, scratch.list());
                for (Ir.Method im : doc.methods()) {
                    if (!(im instanceof Ir.Lifted m) || !accepted.contains(m.id()) || jvm.get(m.id()) == null) {
                        continue;
                    }
                    List<ValueType> types = ArrayHarness.valueTypes(m);
                    List<Integer> w = new ArrayList<>();
                    for (int i = 0; i < m.params().size(); i++) {
                        if (writes.get(m.id()).contains(m.params().get(i).name())) {
                            w.add(i);
                        }
                    }
                    // an int that sizes an array or counts a loop stays small (an array of 2^31 ints is the JVM's OutOfMemoryError, A9)
                    boolean small = Harness.loopsOrCalls(m) || allocates(m.code());
                    List<List<Datum>> inputs = ArrayHarness.rows(types, 150, 0xA77A + m.id().hashCode(), small);
                    List<String> in = new ArrayList<>();
                    for (List<Datum> r : inputs) {
                        in.add(ArrayHarness.line(r));
                    }
                    LeanScratch.Proc p = scratch.serve(m.id(), in);
                    assertEquals(0, p.exit(), m.id() + ": exit code; stderr: " + p.err());
                    String[] out = p.out().split("\n", -1);
                    assertEquals(inputs.size() + 1, out.length, m.id() + ": one output line for each input line");
                    for (int i = 0; i < inputs.size(); i++) {
                        Outcome ex = ArrayHarness.jvm(jvm.get(m.id()), types, inputs.get(i), w);
                        assertEquals(ValueCodec.encodeOutcome(ex), out[i], m.id() + " on " + in.get(i) + " (the model against the JVM)");
                        if (ex instanceof Outcome.Threw) {
                            threw++;
                        }
                    }
                    rows += inputs.size();
                    arrays += types.stream().anyMatch(t -> t instanceof ValueType.Array) ? 1 : 0;
                }
            }
        }
        assertTrue(acceptedMethods >= 20, "methods modeled: " + acceptedMethods);
        assertTrue(checkerRefused, "m3-stack's row() is rejected by the checker");
        assertTrue(rows > 3000, "rows run: " + rows);
        assertTrue(arrays >= 12, "methods with an array parameter run: " + arrays);
        assertTrue(threw > 100, "rows that throw: " + threw + " (the null, index and size checks must be reached)");
    }

    private static String in(String args) {
        return "{\"v\":\"achates-value/0.1\",\"args\":[" + args + "]}";
    }

    private static String ok(String value, String post) {
        return "{\"v\":\"achates-value/0.1\",\"ok\":" + value + ",\"post\":[" + post + "]}";
    }

    private static String threw(String cls) {
        return "{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang." + cls + "\"}";
    }

    /**
     * The small methods of {@link ArraysTest}, built together as Lean and run on inputs whose outcomes are worked out here from JVMS 6.5: the
     * text is typed (the tests of {@link ArraysTest} only read it), the roots are carried through the path, the move, the allocation and the
     * unreachable read, and the bridge reads and writes the arrays of the written parameters.
     */
    @Test
    void theSmallShapesBuildAndGiveWhatTheJvmGives() throws Exception {
        Ir.Lifted alias = Cf.method("p.A#alias([[II[I)V", Cf.params("m", "[[I", "i", "I", "r", "[I"), Ir.Type.V, List.of(),
                new Ir.CheckNonNull(new Ir.LocalPlace("m"), java.util.Optional.empty()),
                new Ir.CheckIndex(new Ir.LocalPlace("m"), Cf.v("i"), java.util.Optional.empty()),
                new Ir.Store(new Ir.ElemPlace(new Ir.LocalPlace("m"), Cf.v("i")), Cf.v("r"), java.util.Optional.empty()),
                new Ir.ReturnVoid(java.util.Optional.empty()));
        List<Ir.Method> all = new ArrayList<>(ArraysTest.shapes());
        all.add(alias);
        Emitted emitted = LeanEmitter.emit(Samples.document(all));
        assertEquals(ArraysTest.shapes().stream().map(Ir.Lifted::id).sorted().toList(), emitted.methods().stream().map(Emitted.Method::id).toList());
        assertEquals(List.of("p.A#alias([[II[I)V"), emitted.notEmitted().stream().map(Emitted.NotEmitted::id).toList());

        Map<String, List<String[]>> cases = new java.util.LinkedHashMap<>();
        cases.put("p.A#get([II)I", List.of(
                new String[] {in("[10,20,30],1"), ok("20", "")},
                new String[] {in("[10],5"), threw("ArrayIndexOutOfBoundsException")},
                new String[] {in("[10],-1"), threw("ArrayIndexOutOfBoundsException")}));
        cases.put("p.A#set([III)V", List.of(
                new String[] {in("[1,2,3],1,9"), ok("null", "[1,9,3]")},
                new String[] {in("[1,2,3],3,9"), threw("ArrayIndexOutOfBoundsException")}));
        cases.put("p.A#both([I[I)I", List.of(
                new String[] {in("[0,5],[0,6]"), ok("11", "[1,5],[2,6]")},
                new String[] {in("[0],[0,6]"), threw("ArrayIndexOutOfBoundsException")},
                new String[] {in("[0,5],[]"), threw("ArrayIndexOutOfBoundsException")}));
        cases.put("p.A#inc([[III)V", List.of(
                new String[] {in("[[1,2],[3,4]],1,0"), ok("null", "[[1,2],[7,4]]")},
                new String[] {in("[[1,2],[3,4]],2,0"), threw("ArrayIndexOutOfBoundsException")},
                new String[] {in("[[1,2],[]],1,0"), threw("ArrayIndexOutOfBoundsException")}));
        cases.put("p.A#put([[III)V", List.of(
                new String[] {in("[[0],[0]],1,2"), ok("null", "[[0],[1,0]]")},
                new String[] {in("[[0],[0]],5,2"), threw("ArrayIndexOutOfBoundsException")},
                new String[] {in("[[0],[0]],1,0"), threw("ArrayIndexOutOfBoundsException")},
                new String[] {in("[[0],[0]],1,-1"), threw("NegativeArraySizeException")}));
        cases.put("p.A#mk(I)[I", List.of(
                new String[] {in("3"), ok("[5,0,0]", "")},
                new String[] {in("0"), threw("ArrayIndexOutOfBoundsException")},
                new String[] {in("-1"), threw("NegativeArraySizeException")}));
        cases.put("p.A#len([I)I", List.of(
                new String[] {in("[1,2]"), ok("2", "")},
                new String[] {in("[]"), ok("0", "")}));
        cases.put("p.A#grid(II)[[I", List.of(
                new String[] {in("2,3"), ok("[[0,0,0],[0,0,0]]", "")},
                new String[] {in("0,-1"), threw("NegativeArraySizeException")},
                new String[] {in("-1,3"), threw("NegativeArraySizeException")},
                new String[] {in("0,3"), ok("[]", "")}));
        cases.put("p.A#f(B)B", List.of(
                new String[] {in("127"), ok("-128", "")},
                new String[] {in("5"), ok("6", "")},
                new String[] {in("-128"), ok("-127", "")}));
        cases.put("p.A#nothing(I)V", List.<String[]>of(new String[] {in("5"), ok("null", "")}));
        cases.put("p.A#sc(SC)I", List.of(
                new String[] {in("-1,65535"), ok("65534", "")},
                new String[] {in("-32768,0"), ok("-32768", "")}));
        cases.put("p.A#nul()I", List.<String[]>of(new String[] {in(""), threw("NullPointerException")}));
        cases.put("p.A#names([II)I", List.of(
                new String[] {in("[4,5,6],2"), ok("6", "")},
                new String[] {in("[4,5,6],3"), threw("ArrayIndexOutOfBoundsException")}));
        // the names of constructors: none[true] = 2 and some[false] = 30, so cons = new int[5] has cons[0] = 32; the empty cons has no element 0
        cases.put("p.A#ctors([I[IIII)I", List.of(
                new String[] {in("[1,2,3],[10,20,30],1,2,5"), ok("32", "")},
                new String[] {in("[1,2,3],[10,20,30],1,2,0"), threw("ArrayIndexOutOfBoundsException")},
                new String[] {in("[1,2,3],[10,20,30],1,2,-1"), threw("NegativeArraySizeException")},
                new String[] {in("[1,2,3],[10,20,30],3,2,5"), threw("ArrayIndexOutOfBoundsException")}));
        assertEquals(ArraysTest.shapes().stream().map(Ir.Lifted::id).sorted().toList(), cases.keySet().stream().sorted().toList(), "every shape has cases");

        try (LeanScratch scratch = LeanScratch.build(emitted, 300)) {
            for (Map.Entry<String, List<String[]>> c : cases.entrySet()) {
                List<String> lines = new ArrayList<>();
                for (String[] kase : c.getValue()) {
                    lines.add(kase[0]);
                }
                LeanScratch.Proc p = scratch.serve(c.getKey(), lines);
                assertEquals(0, p.exit(), c.getKey() + ": " + p.err());
                StringBuilder expected = new StringBuilder();
                for (String[] kase : c.getValue()) {
                    expected.append(kase[1]).append('\n');
                }
                assertEquals(expected.toString(), p.out(), c.getKey());
            }
        }
    }

    private static boolean allocates(List<Ir.Code> arr) {
        for (Ir.Code c : arr) {
            boolean found = switch (c) {
                case Ir.Assign a -> a.value() instanceof Ir.NewArray || a.value() instanceof Ir.MultiNewArray;
                case Ir.Loop l -> allocates(l.body());
                case Ir.Block b -> allocates(b.body());
                case Ir.If i -> allocates(i.then()) || allocates(i.els());
                case Ir.Switch s -> {
                    boolean f = allocates(s.dflt());
                    for (Ir.Case kase : s.cases()) {
                        f = f || allocates(kase.body());
                    }
                    yield f;
                }
                default -> false;
            };
            if (found) {
                return true;
            }
        }
        return false;
    }

    /** The manifest of the checker, for the tests that read the emitted text next to what the checker said. */
    static Manifest.Accepted accepted(Checked checked, String id) {
        return checked.accepted(id).orElseThrow(() -> new AssertionError(id + " is not accepted"));
    }
}
