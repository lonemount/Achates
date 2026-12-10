package achates.emit;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.cli.Main;
import achates.ir.IrReader;
import achates.ir.IrWriter;
import achates.own.OwnChecker;
import achates.value.ClassTable;
import achates.value.Datum;
import achates.value.Outcome;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueType;
import java.lang.reflect.Array;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Modifier;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.Map;
import org.junit.jupiter.api.io.TempDir;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Test;

/** The M4 specification examples use the actual generated executable and runtime bridge. */
class ObjectsRunTest {
    @Test
    void specificationExamplesRunLikeTheJvm(@TempDir Path work) throws Exception {
        List<Ir.Method> methods = new ArrayList<>();
        List<Ir.ClassRecord> classes = new ArrayList<>();
        int k = 0;
        Map<String, Class<?>> jvmClasses = new HashMap<>();
        for (SpecExamples.Example example : SpecExamples.loadM4().values()) {
            jvmClasses.put("e" + k + ".A", Harness.compile(work, example.name(), example.source()));
            Ir.Document doc = IrReader.read(example.json().replace("p.A", "e" + k + ".A").replace("Lp/A", "Le" + k++ + "/A").getBytes(StandardCharsets.UTF_8));
            methods.addAll(doc.methods());
            classes.addAll(doc.classes());
        }
        Ir.Document doc = new Ir.Document(methods, classes);
        var checked = OwnChecker.check(doc);
        Emitted emitted = LeanEmitter.emit(doc);
        assertEquals(doc.methods().stream().filter(m -> checked.accepted(m.id()).isPresent()).map(Ir.Method::id).toList(),
                emitted.methods().stream().map(Emitted.Method::id).toList());
        assertEquals(24, emitted.methods().size(), "eight object methods, five dispatch methods, three throws, seven descriptor-call methods and one leaf method");
        assertTrue(checked.accepted("e5.A#readLone(Le5/A$Lone;)I").orElseThrow().assumes().contains("closed_world"));
        assertTrue(checked.accepted("e5.A#readBase(Le5/A$Base;)I").isEmpty());
        ClassTable table = new ClassTable(classes.stream().map(c -> new ClassTable.Layout(c.name(),
                ClassTable.Kind.valueOf(c.kind().name()), c.fields().stream().map(f -> new ClassTable.FieldDecl(f.name(), f.type())).toList())).toList());
        try (LeanScratch model = LeanScratch.build(emitted, 300)) {
            assertEquals(emitted.methods().stream().map(Emitted.Method::id).toList(), model.list());
            int rows = 0;
            for (Ir.Method entry : doc.methods()) {
                if (!(entry instanceof Ir.Lifted m) || checked.accepted(m.id()).isEmpty()) continue;
                String binary = LeanNames.split(m.id()).cls();
                Class<?> root = jvmClasses.get(binary.split("\\$")[0]);
                Class<?> declaring = Class.forName(binary.replaceFirst("e[0-9]+\\.A", "p.A"), true, root.getClassLoader());
                boolean ctor = ObjectTypes.constructor(m);
                boolean receiver = !m.params().isEmpty() && m.params().getFirst().name().equals("this");
                int first = receiver ? 1 : 0;
                List<ValueType> types = new ArrayList<>();
                for (int i = ctor ? 1 : 0; i < m.params().size(); i++) types.add(ValueCodec.parseTypes(m.params().get(i).type().descriptor(), table).getFirst());
                ValueType ret = ctor ? new ValueType.Obj(binary) : m.ret().type() == Ir.Type.V ? null : ValueCodec.parseTypes(m.ret().type().descriptor(), table).getFirst();
                List<Integer> written = new ArrayList<>();
                for (int i = ctor ? 1 : 0; i < m.params().size(); i++) {
                    if (checked.accepted(m.id()).orElseThrow().writes().contains(m.params().get(i).name())) written.add(i - (ctor ? 1 : 0));
                }
                List<ValueType> posts = written.stream().map(types::get).toList();
                Class<?>[] pts = new Class<?>[m.params().size() - first];
                for (int i = first; i < m.params().size(); i++) pts[i - first] = javaType(ValueCodec.parseTypes(m.params().get(i).type().descriptor(), table).getFirst(), root.getClassLoader());
                java.lang.reflect.Executable target = ctor ? declaring.getDeclaredConstructor(pts) : declaring.getDeclaredMethod(LeanNames.split(m.id()).name(), pts);
                target.setAccessible(true);
                List<String> inputs = new ArrayList<>();
                List<String> expected = new ArrayList<>();
                for (int row = 0; row < 6; row++) {
                    List<Datum> data = new ArrayList<>();
                    for (ValueType type : types) data.add(sample(type, row, table));
                    inputs.add(ValueCodec.encodeInput(data));
                    Object[] values = new Object[data.size()];
                    for (int i = 0; i < values.length; i++) values[i] = toJava(data.get(i), types.get(i), table, root.getClassLoader());
                    Object recv = receiver && !ctor ? values[0] : null;
                    Object[] args = receiver && !ctor ? java.util.Arrays.copyOfRange(values, 1, values.length) : values;
                    Outcome outcome;
                    try {
                        Object value = target instanceof java.lang.reflect.Constructor<?> c ? c.newInstance(args) : ((java.lang.reflect.Method) target).invoke(recv, args);
                        List<Datum> post = new ArrayList<>();
                        for (int i : written) post.add(fromJava(values[i], types.get(i), table));
                        outcome = new Outcome.Ok(ret == null ? null : fromJava(value, ret, table), post);
                    } catch (InvocationTargetException e) {
                        outcome = new Outcome.Threw(e.getCause().getClass().getName().replace("p.A", binary.split("\\$")[0]));
                    } catch (NullPointerException e) {
                        outcome = new Outcome.Threw("java.lang.NullPointerException");
                    }
                    expected.add(ValueCodec.encodeOutcome(outcome));
                }
                LeanScratch.Proc result = model.serve(m.id(), inputs);
                assertEquals(0, result.exit(), m.id() + ": " + result.err());
                LeanScratch.Proc semantics = model.serveRaw(List.of("--sem", "run", m.id()), String.join("\n", inputs) + "\n");
                assertEquals(0, semantics.exit(), m.id() + ": " + semantics.err());
                assertEquals(result.out(), semantics.out(), "semantics versus model and JVM: " + m.id());
                assertEquals(expected.size() + 1, result.out().split("\n", -1).length, m.id());
                String[] outputs = result.out().split("\n", -1);
                for (int row = 0; row < expected.size(); row++) {
                    assertEquals(expected.get(row), outputs[row], m.id() + " on " + inputs.get(row));
                    assertEquals(ValueCodec.decodeOutcome(expected.get(row), ret, posts, table), ValueCodec.decodeOutcome(outputs[row], ret, posts, table));
                }
                rows += inputs.size();
            }
            assertEquals(144, rows, "six rows for each of the 24 accepted specification methods");
            constructorThroughAchatesRun(model, table, doc, work);
        }
    }

    private static void constructorThroughAchatesRun(LeanScratch model, ClassTable table, Ir.Document doc, Path work) throws Exception {
        Path ir = work.resolve("objects.json");
        Files.write(ir, IrWriter.write(doc));
        Path input = work.resolve("constructor.ndjson");
        Files.writeString(input, ValueCodec.encodeInput(List.of(new Value.Int(7), new Value.Int(2))) + "\n"
                + ValueCodec.encodeInput(List.of(new Value.Int(-3), new Value.Int(0))) + "\n");
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        var cli = Main.commandLine().setOut(new PrintWriter(out)).setErr(new PrintWriter(err));
        assertEquals(0, cli.execute("run", "--lean-exe", model.exe().toString(), "--method", "e0.A#<init>(II)V", "--ir", ir.toString(), "--inputs", input.toString()), err.toString());
        List<String> expected = List.of(
                "{\"v\":\"achates-value/0.1\",\"ok\":{\"x\":7,\"w\":[0,0],\"f\":false,\"b\":0},\"post\":[]}",
                "{\"v\":\"achates-value/0.1\",\"ok\":{\"x\":-3,\"w\":[],\"f\":false,\"b\":0},\"post\":[]}");
        assertEquals(expected, out.toString().lines().toList());
        for (String line : out.toString().lines().toList()) {
            assertTrue(ValueCodec.decodeOutcome(line, new ValueType.Obj("e0.A"), List.of(), table) instanceof Outcome.Ok);
        }
    }
    private static Datum sample(ValueType type, int row, ClassTable table) {
        if (type instanceof ValueType.Obj obj) {
            return new Datum.Obj(table.fields(obj).stream().map(f -> new Datum.Obj.Member(f.name(), sample(f.type(), row, table))).toList());
        }
        if (type instanceof ValueType.Array arr) {
            if (row == 1) return new Datum.Arr(List.of());
            return new Datum.Arr(List.of(sample(arr.element(), row, table), sample(arr.element(), 3, table)));
        }
        int i = new int[] {-1, 0, 1, 2, 5, 128}[row];
        return switch ((ValueType.Prim) type) {
            case BOOLEAN -> new Value.Bool(row % 2 == 1);
            case BYTE -> new Value.Int((byte) i);
            case SHORT -> new Value.Int((short) i);
            case CHAR -> new Value.Int(Math.max(0, i));
            case INT -> new Value.Int(i);
            case LONG -> new Value.Long(i);
        };
    }

    private static Class<?> javaType(ValueType type, ClassLoader loader) throws Exception {
        if (type instanceof ValueType.Obj obj) return Class.forName(obj.name().replaceFirst("e[0-9]+\\.A", "p.A"), true, loader);
        if (type instanceof ValueType.Array arr) return Array.newInstance(javaType(arr.element(), loader), 0).getClass();
        return switch ((ValueType.Prim) type) {
            case BOOLEAN -> boolean.class;
            case BYTE -> byte.class;
            case SHORT -> short.class;
            case CHAR -> char.class;
            case INT -> int.class;
            case LONG -> long.class;
        };
    }

    private static Object toJava(Datum d, ValueType type, ClassTable table, ClassLoader loader) throws Exception {
        if (d instanceof Datum.Null) return null;
        if (type instanceof ValueType.Array arr) {
            List<Datum> data = ((Datum.Arr) d).elements();
            Object result = Array.newInstance(javaType(arr.element(), loader), data.size());
            for (int i = 0; i < data.size(); i++) Array.set(result, i, toJava(data.get(i), arr.element(), table, loader));
            return result;
        }
        if (type instanceof ValueType.Obj obj) {
            Class<?> cls = javaType(type, loader);
            // Only the specification's A and Sq are inputs; their constructors only initialize these fields.
            java.lang.reflect.Constructor<?> c = cls.getDeclaredConstructors()[0];
            c.setAccessible(true);
            Object[] zero = new Object[c.getParameterCount()];
            for (int i = 0; i < zero.length; i++) zero[i] = 0;
            Object result = c.newInstance(zero);
            for (ClassTable.Field f : table.fields(obj)) {
                var field = cls.getDeclaredField(f.name());
                field.setAccessible(true);
                field.set(result, toJava(((Datum.Obj) d).get(f.name()), f.type(), table, loader));
            }
            return result;
        }
        return ArrayHarness.toJava(d, type);
    }

    private static Datum fromJava(Object v, ValueType type, ClassTable table) throws Exception {
        if (v == null) return Datum.NULL;
        if (type instanceof ValueType.Array arr) {
            List<Datum> data = new ArrayList<>();
            for (int i = 0; i < Array.getLength(v); i++) data.add(fromJava(Array.get(v, i), arr.element(), table));
            return new Datum.Arr(data);
        }
        if (type instanceof ValueType.Obj obj) {
            List<Datum.Obj.Member> data = new ArrayList<>();
            for (ClassTable.Field f : table.fields(obj)) {
                var field = v.getClass().getDeclaredField(f.name());
                field.setAccessible(true);
                data.add(new Datum.Obj.Member(f.name(), fromJava(field.get(v), f.type(), table)));
            }
            return new Datum.Obj(data);
        }
        return ArrayHarness.fromJava(v, type);
    }

}
