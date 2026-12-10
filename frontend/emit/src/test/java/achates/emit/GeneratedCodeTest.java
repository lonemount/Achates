package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URL;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * Builds generated code against {@code lean/} and runs it (M1-T6: "one test builds the generated code in a scratch Lake
 * package and runs one method, including one that throws"). One package holds the methods of the ten examples of
 * {@code docs/ir-spec.md}, hand-written methods whose names the emitter has to handle, and random methods. Each is run on
 * edge and sampled inputs through the executable, and the outcome lines are compared with
 * <ul>
 *   <li>the JVM, for the methods of the examples: their Java source is compiled here and called by reflection;
 *   <li>the interpreter of the spec ({@link IrInterp}), for all of them.
 * </ul>
 */
class GeneratedCodeTest {
    private static List<Ir.Type> paramTypes(Ir.Lifted m) {
        List<Ir.Type> ts = new ArrayList<>();
        for (Ir.Param p : m.params()) {
            ts.add(p.type());
        }
        return ts;
    }

    /** The JVM methods of one example, by id. */
    private static Map<String, Method> jvmMethods(SpecExamples.Example ex, Path work) throws Exception {
        Path src = work.resolve(ex.name() + "/src/p");
        Files.createDirectories(src);
        Files.writeString(src.resolve("A.java"), ex.source());
        Path classes = work.resolve(ex.name() + "/classes");
        Files.createDirectories(classes);
        JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
        int rc = javac.run(null, null, null, "--release", "21", "-g", "-d", classes.toString(), src.resolve("A.java").toString());
        assertEquals(0, rc, "javac of the source of example " + ex.name());
        URLClassLoader loader = new URLClassLoader(new URL[] {classes.toUri().toURL()}, GeneratedCodeTest.class.getClassLoader());
        Class<?> cls = loader.loadClass("p.A");
        Map<String, Method> out = new HashMap<>();
        for (Ir.Method im : ex.document().methods()) {
            if (im instanceof Ir.Lifted l) {
                Class<?>[] pts = new Class<?>[l.params().size()];
                for (int i = 0; i < pts.length; i++) {
                    pts[i] = switch (l.params().get(i).type().descriptor()) {
                        case "Z" -> boolean.class;
                        case "I" -> int.class;
                        case "J" -> long.class;
                        default -> throw new IllegalStateException("a type of M3 (" + l.params().get(i).type().descriptor() + ") reaches a test written for M1 and M2");
                    };
                }
                out.put(l.id(), cls.getMethod(l.id().substring(l.id().indexOf('#') + 1, l.id().indexOf('(')), pts));
            }
        }
        return out;
    }

    private static Outcome jvm(Method m, List<Value> args) throws IllegalAccessException {
        Object[] a = new Object[args.size()];
        for (int i = 0; i < a.length; i++) {
            a[i] = switch (args.get(i)) {
                case Value.Bool b -> (Object) b.value();
                case Value.Int n -> (Object) n.value();
                case Value.Long n -> (Object) n.value();
            };
        }
        try {
            Object r = m.invoke(null, a);
            return new Outcome.Ok(switch (r) {
                case Boolean b -> new Value.Bool(b);
                case Integer n -> new Value.Int(n);
                case Long n -> new Value.Long(n);
                default -> throw new AssertionError("unexpected result " + r);
            }, List.of());
        } catch (InvocationTargetException e) {
            return new Outcome.Threw(e.getCause().getClass().getName());
        }
    }

    /** Runs {@code m} in the executable on its rows, and compares each line with the interpreter and with the JVM. */
    private static int compare(LeanScratch scratch, Ir.Lifted m, Method jvmMethod, int cap, long seed, int[] threw) throws Exception {
        List<List<Value>> rows = Samples.rows(paramTypes(m), cap, seed);
        List<String> in = new ArrayList<>();
        for (List<Value> r : rows) {
            in.add(ValueCodec.encodeInput(r));
        }
        LeanScratch.Proc p = scratch.serve(m.id(), in);
        assertEquals(0, p.exit(), m.id() + ": exit code; stderr: " + p.err());
        String[] out = p.out().split("\n", -1);
        assertEquals(rows.size() + 1, out.length, m.id() + ": one output line for each input line");
        for (int i = 0; i < rows.size(); i++) {
            String expected = ValueCodec.encodeOutcome(IrInterp.run(m, rows.get(i)));
            assertEquals(expected, out[i], m.id() + " on " + in.get(i) + " (the model against the interpreter of the spec)");
            if (expected.contains("\"throw\"")) {
                threw[0]++;
            }
            if (jvmMethod != null) {
                assertEquals(ValueCodec.encodeOutcome(jvm(jvmMethod, rows.get(i))), out[i],
                        m.id() + " on " + in.get(i) + " (the model against the JVM)");
            }
        }
        return rows.size();
    }

    private static Ir.Document document(Map<String, Ir.Method> byId) {
        TreeMap<String, Ir.Method> sorted = new TreeMap<>(Samples.UTF8);
        sorted.putAll(byId);
        return new Ir.Document(new ArrayList<>(sorted.values()));
    }

    @Test
    void theBuiltModelsDoWhatTheJvmAndTheSpecSay(@org.junit.jupiter.api.io.TempDir Path work) throws Exception {
        runSuite(work, 60, 0x5EED, 500);
    }

    @Test
    @Tag("deep")
    void theBuiltModelsOnManyRandomMethods(@org.junit.jupiter.api.io.TempDir Path work) throws Exception {
        runSuite(work, 1500, 0xD33DL, 500);
    }

    private void runSuite(Path work, int randomMethods, long seed, int cap) throws Exception {
        Map<String, Ir.Method> methods = new HashMap<>();
        Map<String, Method> jvm = new HashMap<>();
        for (SpecExamples.Example ex : SpecExamples.load().values()) {
            for (Ir.Method m : ex.document().methods()) {
                methods.putIfAbsent(m.id(), m);
            }
            jvm.putAll(jvmMethods(ex, work));
        }
        for (Ir.Lifted m : Samples.nameStress()) {
            assertTrue(methods.put(m.id(), m) == null, "duplicate id " + m.id());
        }
        for (Ir.Lifted m : Samples.captureStress()) {
            assertTrue(methods.put(m.id(), m) == null, "duplicate id " + m.id());
        }
        Ir.Lifted unicode = Samples.unicode();
        methods.put(unicode.id(), unicode);

        RandomIr gen = new RandomIr(seed);
        List<String> classes = List.of("r.G", "r.Outer$Inner", "end.Gen", "Java", "r.unsafe.Sorry", "r.fun", "_hyg.K", "_root_.Z", "a.Java.K");
        List<String> names = List.of("m", "run", "end", "def", "f$", "axiom", "x_1", "sorry");
        Rng pick = new Rng(seed + 1);
        int made = 0;
        for (int k = 0; made < randomMethods && k < randomMethods * 4; k++) {
            Ir.Lifted m = gen.method(pick.pick(classes), pick.pick(names) + k, k % 2 == 0);
            if (methods.putIfAbsent(m.id(), m) == null) {
                made++;
            }
        }

        Ir.Document doc = document(methods);
        Emitted emitted = LeanEmitter.emit(doc);
        List<String> liftedIds = new ArrayList<>();
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Lifted) {
                liftedIds.add(m.id());
            }
        }
        assertEquals(liftedIds, emitted.methods().stream().map(Emitted.Method::id).toList());

        try (LeanScratch scratch = LeanScratch.build(emitted)) {
            assertEquals(liftedIds, scratch.list(), "the registry lists the lifted methods in document order");
            int rows = 0;
            int[] threw = new int[1];
            Set<String> run = new HashSet<>();
            for (Ir.Method im : doc.methods()) {
                if (!(im instanceof Ir.Lifted m) || m.id().chars().anyMatch(c -> c > 0x7e)) {
                    continue;
                }
                rows += compare(scratch, m, jvm.get(m.id()), cap, seed ^ m.id().hashCode(), threw);
                run.add(m.id());
            }
            assertTrue(run.size() >= randomMethods, "methods run: " + run.size());
            assertTrue(rows > 1000, "rows run: " + rows);
            assertTrue(threw[0] > 50, "rows that throw: " + threw[0] + " (the zero divisors must be reached)");
        }
    }

    @Test
    void theExecutableProtocol(@org.junit.jupiter.api.io.TempDir Path work) throws Exception {
        SpecExamples.Example ex = SpecExamples.load().get("two");
        Emitted emitted = LeanEmitter.emit(ex.document());
        try (LeanScratch scratch = LeanScratch.build(emitted)) {
            String id = "p.A#two(IIII)I";
            assertEquals(List.of(id), scratch.list());
            String ok = "{\"v\":\"achates-value/0.1\",\"args\":[7,2,9,3]}";
            String zero = "{\"v\":\"achates-value/0.1\",\"args\":[7,0,9,3]}";
            // one line out for each line in, in order, the last line without a newline is still a line
            LeanScratch.Proc p = scratch.serveRaw(List.of(id), ok + "\n" + zero + "\n" + ok);
            assertEquals(0, p.exit());
            assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":6,\"post\":[]}\n"
                    + "{\"v\":\"achates-value/0.1\",\"throw\":\"java.lang.ArithmeticException\"}\n"
                    + "{\"v\":\"achates-value/0.1\",\"ok\":6,\"post\":[]}\n", p.out());
            // the end of the input is the end: no input, no output
            p = scratch.serveRaw(List.of(id), "");
            assertEquals(0, p.exit());
            assertEquals("", p.out());
            // a line that is not an input line of this method has no outcome: stderr, exit 1, the lines before it written
            p = scratch.serveRaw(List.of(id), ok + "\n{\"v\":\"achates-value/0.1\",\"args\":[1,2,3]}\n" + ok + "\n");
            assertEquals(1, p.exit());
            assertEquals("{\"v\":\"achates-value/0.1\",\"ok\":6,\"post\":[]}\n", p.out());
            assertTrue(p.err().startsWith("input line 2: arity:"), p.err());
            // a blank line is a line, and a syntax error; it is not the end of the input
            p = scratch.serveRaw(List.of(id), ok + "\n\n" + ok + "\n");
            assertEquals(1, p.exit());
            assertTrue(p.err().startsWith("input line 2: syntax:"), p.err());
            // a value out of range is an error, never wrapped
            p = scratch.serveRaw(List.of(id), "{\"v\":\"achates-value/0.1\",\"args\":[2147483648,1,1,1]}\n");
            assertEquals(1, p.exit());
            assertTrue(p.err().startsWith("input line 1: range:"), p.err());
            // usage
            p = scratch.serveRaw(List.of("p.A#nosuch()I"), "");
            assertEquals(2, p.exit());
            assertTrue(p.err().startsWith("unknown method:"), p.err());
            p = scratch.serveRaw(List.of(), "");
            assertEquals(2, p.exit());
            p = scratch.serveRaw(List.of(id, "extra"), "");
            assertEquals(2, p.exit());
        }
    }
}
