package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;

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
import java.util.List;
import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;

/** What the tests that build generated code and run it share: the JVM's side, and the comparison of a row. */
final class Harness {
    private Harness() {}

    static List<Ir.Type> paramTypes(Ir.Lifted m) {
        List<Ir.Type> ts = new ArrayList<>();
        for (Ir.Param p : m.params()) {
            ts.add(p.type());
        }
        return ts;
    }

    /** Compiles {@code source} (a class {@code p.A}, as the examples of the spec are) with javac and loads it. */
    static Class<?> compile(Path work, String name, String source) throws Exception {
        Path src = work.resolve(name + "/src/p");
        Files.createDirectories(src);
        Files.writeString(src.resolve("A.java"), source);
        Path classes = work.resolve(name + "/classes");
        Files.createDirectories(classes);
        JavaCompiler javac = ToolProvider.getSystemJavaCompiler();
        int rc = javac.run(null, null, null, "--release", "21", "-g", "-d", classes.toString(), src.resolve("A.java").toString());
        assertEquals(0, rc, "javac of the source of " + name);
        URLClassLoader loader = new URLClassLoader(new URL[] {classes.toUri().toURL()}, Harness.class.getClassLoader());
        return loader.loadClass("p.A");
    }

    /** The JVM method that a lifted method stands for: the name after the {@code #} and the parameter types of the signature. */
    static Method jvmMethod(Class<?> cls, Ir.Lifted m) throws NoSuchMethodException {
        Class<?>[] pts = new Class<?>[m.params().size()];
        for (int i = 0; i < pts.length; i++) {
            pts[i] = switch (m.params().get(i).type().descriptor()) {
                case "Z" -> boolean.class;
                case "I" -> int.class;
                case "J" -> long.class;
                default -> throw new IllegalStateException("a type of M3 (" + m.params().get(i).type().descriptor() + ") reaches a test written for M1 and M2");
            };
        }
        // A method of an example may be package-private (the call of a method with a boolean parameter): reach it anyway.
        Method found = cls.getDeclaredMethod(m.id().substring(m.id().indexOf('#') + 1, m.id().indexOf('(')), pts);
        found.setAccessible(true);
        return found;
    }

    static Outcome jvm(Method m, List<Value> args) throws IllegalAccessException {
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

    /**
     * Runs {@code m} in the executable on {@code rows} and compares each output line with the interpreter of the spec on
     * the whole document and, when there is one, with the JVM. Returns the number of rows; {@code threw[0]} counts the rows
     * whose outcome is an exception.
     */
    static int compare(LeanScratch scratch, Ir.Document doc, Ir.Lifted m, Method jvmMethod, List<List<Value>> rows, int[] threw)
            throws Exception {
        List<String> in = new ArrayList<>();
        for (List<Value> r : rows) {
            in.add(ValueCodec.encodeInput(r));
        }
        LeanScratch.Proc p = scratch.serve(m.id(), in);
        assertEquals(0, p.exit(), m.id() + ": exit code; stderr: " + p.err());
        String[] out = p.out().split("\n", -1);
        assertEquals(rows.size() + 1, out.length, m.id() + ": one output line for each input line");
        for (int i = 0; i < rows.size(); i++) {
            Outcome ex = IrInterp.run(doc, m.id(), rows.get(i));
            if (ex instanceof Outcome.Div) {
                throw new AssertionError(m.id() + " on " + in.get(i) + ": the interpreter ran out of fuel, so the program does not end");
            }
            String expected = ValueCodec.encodeOutcome(ex);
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

    /** Whether a method has a loop or a call: its inputs are small, or the JVM takes seconds. */
    static boolean loopsOrCalls(Ir.Lifted m) {
        return hasLoopOrCall(m.code(), false);
    }

    /** Whether a method calls another: a recursion may count down to a base case, so its inputs are not negative. */
    static boolean calls(Ir.Lifted m) {
        return hasLoopOrCall(m.code(), true);
    }

    private static boolean hasLoopOrCall(List<Ir.Code> arr, boolean callsOnly) {
        for (Ir.Code c : arr) {
            boolean found = switch (c) {
                case Ir.Loop l -> !callsOnly || hasLoopOrCall(l.body(), true);
                case Ir.CallStmt k -> true;
                case Ir.AssignCall k -> true;
                case Ir.If i -> hasLoopOrCall(i.then(), callsOnly) || hasLoopOrCall(i.els(), callsOnly);
                case Ir.Switch s -> {
                    boolean f = hasLoopOrCall(s.dflt(), callsOnly);
                    for (Ir.Case k : s.cases()) {
                        f = f || hasLoopOrCall(k.body(), callsOnly);
                    }
                    yield f;
                }
                case Ir.Block b -> hasLoopOrCall(b.body(), callsOnly);
                default -> false;
            };
            if (found) {
                return true;
            }
        }
        return false;
    }
}
