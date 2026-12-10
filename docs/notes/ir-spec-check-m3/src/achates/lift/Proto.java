package achates.lift;

import static achates.lift.Json.o;

import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.net.URI;
import java.net.URLClassLoader;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import java.util.TreeMap;
import javax.tools.JavaCompiler;
import javax.tools.JavaFileObject;
import javax.tools.SimpleJavaFileObject;
import javax.tools.ToolProvider;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;

/** SCRATCH, M2-T1a: the driver of the spec check. */
final class Proto {
    // ------------------------------------------------------------------ compile

    static Path compile(String className, String source) throws IOException {
        Path dir = Files.createTempDirectory("m2spec-classes");
        JavaCompiler jc = ToolProvider.getSystemJavaCompiler();
        JavaFileObject fo = new SimpleJavaFileObject(URI.create("string:///" + className.replace('.', '/') + ".java"), JavaFileObject.Kind.SOURCE) {
            @Override
            public CharSequence getCharContent(boolean ignore) {
                return source;
            }
        };
        var out = new java.io.StringWriter();
        boolean ok = jc.getTask(out, null, null, List.of("-g", "--release", "21", "-d", dir.toString(), "-proc:none"), null, List.of(fo)).call();
        if (!ok) {
            throw new IOException("javac failed:\n" + out + "\n" + source);
        }
        return dir;
    }

    // ------------------------------------------------------------------ the pipeline

    record Method1(String id, ClassNode cn, MethodNode mn, Code code, byte[] bytes) {}

    static final class Run {
        Map<String, Object> doc;
        List<String> notes = new ArrayList<>();
        Set<String> lifted = new HashSet<>();
    }

    static Run pipeline(Path classes, List<String> classNames, String compiler, Set<String> only) throws Exception {
        List<Method1> ms = new ArrayList<>();
        for (String cname : classNames) {
            byte[] bytes = Files.readAllBytes(classes.resolve(cname.replace('.', '/') + ".class"));
            ClassNode cn = new ClassNode();
            new ClassReader(bytes).accept(cn, ClassReader.EXPAND_FRAMES);
            for (MethodNode mn : cn.methods) {
                if ((mn.access & Opcodes.ACC_STATIC) == 0 || mn.name.equals("<clinit>") || (mn.access & Opcodes.ACC_SYNTHETIC) != 0 || mn.instructions.size() == 0) {
                    continue;
                }
                String id = cname + "#" + mn.name + mn.desc;
                if (only != null && !only.contains(id)) {
                    continue;
                }
                ms.add(new Method1(id, cn, mn, Code.read(id, bytes, mn), bytes));
            }
        }
        return pipeline(ms, compiler);
    }

    static Run pipeline(List<Method1> ms, String compiler) throws Exception {
        Map<String, List<BlockLifter.Reason>> own = new TreeMap<>(MethodIds::compareUtf8);
        Map<String, List<BlockLifter.Call>> calls = new HashMap<>();
        Map<String, BlockLifter.Result> lifted = new HashMap<>();
        Map<String, Structurer> structured = new HashMap<>();
        for (Method1 m : ms) {
            List<BlockLifter.Call> cs = new ArrayList<>();
            List<BlockLifter.Reason> rs = BlockLifter.ownReasons(m.cn(), m.mn(), m.code(), cs);
            calls.put(m.id(), cs);
            if (rs.isEmpty()) {
                var frames = RefAnalysis.analyze(m.id(), m.cn(), m.mn());
                RefAnalysis.crossCheck(m.id(), m.mn(), frames);
                rs = BlockLifter.typeReasons(m.cn(), m.mn(), m.code(), frames);
                if (rs.isEmpty()) {
                    try {
                        BlockLifter.Result lr = BlockLifter.lift(m.id(), m.mn(), m.code(), frames);
                        structured.put(m.id(), new Structurer(lr));
                        lifted.put(m.id(), lr);
                    } catch (BlockLifter.Refuse rf) {
                        rs = List.of(rf.reason);
                    } catch (Structurer.Irreducible ir) {
                        // the line of the first instruction of the block at that offset
                        int idx = m.code().indexAtOffset(ir.at);
                        int line = idx < 0 ? 0 : m.code().line[idx];
                        rs = List.of(new BlockLifter.Reason("IRREDUCIBLE_CFG", null, ir.at, line == 0 ? null : line));
                    }
                }
            }
            own.put(m.id(), rs);
        }
        Set<String> good = new HashSet<>(lifted.keySet());
        boolean changed = true;
        while (changed) {
            changed = false;
            for (String id : new ArrayList<>(good)) {
                for (BlockLifter.Call c : calls.get(id)) {
                    if (!good.contains(c.target()) || !c.modelable()) {
                        good.remove(id);
                        changed = true;
                        break;
                    }
                }
            }
        }
        Run run = new Run();
        run.lifted = good;
        List<Object> methods = new ArrayList<>();
        List<String> ids = new ArrayList<>(own.keySet());
        for (String id : ids) {
            if (good.contains(id)) {
                methods.add(record(id, compiler, lifted.get(id), structured.get(id)));
            } else {
                java.util.TreeSet<BlockLifter.Reason> rs = new java.util.TreeSet<>(BlockLifter::compare);
                rs.addAll(own.get(id));
                for (BlockLifter.Call c : calls.get(id)) {
                    if (c.idFits() && (!good.contains(c.target()) || !c.modelable())) {
                        rs.add(new BlockLifter.Reason("UNKNOWN_EXTERNAL", c.target(), c.at(), c.line() == 0 ? null : c.line()));
                    }
                }
                List<Object> rl = new ArrayList<>();
                for (BlockLifter.Reason r : rs) {
                    rl.add(o("code", r.code(), "detail", r.detail(), "at", r.at() == null ? null : (long) r.at(), "line", r.line() == null ? null : (long) r.line()));
                }
                methods.add(o("id", id, "compiler", compiler, "refused", rl));
            }
        }
        run.doc = o("schema", "achates-ir/0.1", "methods", methods);
        return run;
    }

    @SuppressWarnings("unchecked")
    static Map<String, Object> record(String id, String compiler, BlockLifter.Result lr, Structurer st) {
        List<Object> body = st.build();
        List<List<Object>> outlines = Structurer.outline(body);
        Structurer.number(body, outlines);
        // text order (3.5): outlines expanded in place
        Map<Long, List<Object>> byId = new HashMap<>();
        for (int i = 0; i < outlines.size(); i++) {
            byId.put((long) i, outlines.get(i));
        }
        List<String> order = new ArrayList<>();
        textOrder(body, byId, order);
        for (List<Object> ob : outlines) {
            textOrder(ob, byId, order);
        }
        List<Object> locals = new ArrayList<>();
        Map<String, Map<String, Object>> byName = new HashMap<>();
        for (var l : lr.locals) {
            byName.put((String) l.get("name"), l);
        }
        for (String n : order) {
            if (byName.containsKey(n)) {
                locals.add(byName.remove(n));
            }
        }
        if (!byName.isEmpty()) {
            throw new IllegalStateException("locals never assigned in " + id + ": " + byName.keySet());
        }
        List<Object> outs = new ArrayList<>();
        for (int i = 0; i < outlines.size(); i++) {
            outs.add(o("id", (long) i, "body", outlines.get(i)));
        }
        Map<String, Object> ret = o("type", lr.ret, "nullable", false, "unsigned", false);
        return o("id", id, "compiler", compiler, "params", new ArrayList<>(lr.params), "ret", ret, "locals", locals, "body", body,
                "outlines", outs.isEmpty() ? null : outs);
    }

    @SuppressWarnings("unchecked")
    static void textOrder(List<Object> arr, Map<Long, List<Object>> outlines, List<String> acc) {
        for (Object x : arr) {
            Map<String, Object> s = Json.m(x);
            switch (Json.k(s)) {
                case "assign" -> {
                    String l = (String) s.get("local");
                    if (!acc.contains(l)) {
                        acc.add(l);
                    }
                }
                case "outlined" -> { }
                default -> {
                    for (List<Object> c : Structurer.childArrays(s)) {
                        textOrder(c, outlines, acc);
                    }
                }
            }
        }
    }

    // ------------------------------------------------------------------ comparing with the JVM

    static final long[] LONGS = {0, 1, -1, 2, -2, 3, 5, 7, 10, 31, 32, 33, 63, 64, 65, 100, 127, 128, 255, 256, 32767, 65536, Integer.MAX_VALUE,
        Integer.MIN_VALUE, (long) Integer.MAX_VALUE + 1, (long) Integer.MIN_VALUE - 1, 4294967296L, Long.MAX_VALUE, Long.MIN_VALUE, Long.MAX_VALUE - 1, Long.MIN_VALUE + 1};

    static Object[][] inputs(String desc, Random rnd, int limit, long[] bound) {
        Type[] ts = Type.getArgumentTypes(desc);
        List<Object[]> out = new ArrayList<>();
        List<Object[]> choices = new ArrayList<>();
        for (Type t : ts) {
            List<Object> vs = new ArrayList<>();
            if (t.getSort() == Type.BOOLEAN) {
                vs.add(false);
                vs.add(true);
            } else {
                for (long v : LONGS) {
                    if (bound == null || (v >= bound[0] && v <= bound[1])) {
                        vs.add(t.getSort() == Type.INT ? (Object) (int) v : (Object) v);
                    }
                }
                for (int k = 0; k < 4; k++) {
                    long v = bound == null ? rnd.nextLong() : bound[0] + (long) (rnd.nextDouble() * (bound[1] - bound[0] + 1));
                    vs.add(t.getSort() == Type.INT ? (Object) (int) v : (Object) v);
                }
            }
            choices.add(vs.toArray());
        }
        long total = 1;
        for (Object[] c : choices) {
            total *= c.length;
            if (total > 1_000_000) {
                break;
            }
        }
        if (total <= limit) {
            product(choices, 0, new Object[ts.length], out);
        } else {
            for (int i = 0; i < limit; i++) {
                Object[] a = new Object[ts.length];
                for (int k = 0; k < ts.length; k++) {
                    a[k] = choices.get(k)[rnd.nextInt(choices.get(k).length)];
                }
                out.add(a);
            }
        }
        return out.toArray(new Object[0][]);
    }

    private static void product(List<Object[]> cs, int i, Object[] cur, List<Object[]> out) {
        if (i == cs.size()) {
            out.add(cur.clone());
            return;
        }
        for (Object v : cs.get(i)) {
            cur[i] = v;
            product(cs, i + 1, cur, out);
        }
    }

    static final class Compare {
        int runs, skipped, mismatches;
        List<String> problems = new ArrayList<>();
    }

    static Compare compare(Path classes, List<String> classNames, Map<String, Object> doc, Set<String> lifted, long seed, int limit) throws Exception {
        Compare cmp = new Compare();
        Interp interp = new Interp(doc);
        interp.maxSteps = 3_000_000;
        try (URLClassLoader cl = new URLClassLoader(new java.net.URL[] {classes.toUri().toURL()}, Proto.class.getClassLoader())) {
            Random rnd = new Random(seed);
            for (String id : lifted) {
                String cname = id.substring(0, id.indexOf('#'));
                String rest = id.substring(id.indexOf('#') + 1);
                String name = rest.substring(0, rest.indexOf('('));
                String desc = rest.substring(rest.indexOf('('));
                Class<?> c = Class.forName(cname, true, cl);
                Method jm = null;
                for (Method m : c.getDeclaredMethods()) {
                    if (m.getName().equals(name) && Type.getMethodDescriptor(m).equals(desc)) {
                        jm = m;
                    }
                }
                jm.setAccessible(true);
                long[] bound = List.of("fact", "fibb", "ev", "od").contains(name) ? new long[] {0, 18} : null;
                if (System.getenv("BOUND") != null) {
                    String[] b = System.getenv("BOUND").split(",");
                    bound = new long[] {Long.parseLong(b[0]), Long.parseLong(b[1])};
                }
                for (Object[] args : inputs(desc, rnd, limit, bound)) {
                    cmp.runs++;
                    String jvm;
                    try {
                        jvm = "ok " + jm.invoke(null, args);
                    } catch (InvocationTargetException ite) {
                        if (ite.getCause() instanceof StackOverflowError) {
                            cmp.skipped++;
                            continue;
                        }
                        jvm = "throws " + ite.getCause().getClass().getName();
                    }
                    String model;
                    try {
                        model = "ok " + interp.invoke(id, args.clone());
                    } catch (Interp.Throws t) {
                        model = "throws " + t.cls;
                    } catch (Interp.Diverges d) {
                        cmp.skipped++;
                        continue;
                    }
                    if (!jvm.equals(model)) {
                        cmp.mismatches++;
                        if (cmp.problems.size() < 5) {
                            cmp.problems.add(id + " " + java.util.Arrays.toString(args) + ": jvm " + jvm + " model " + model);
                        }
                    }
                }
            }
        }
        return cmp;
    }

    // ------------------------------------------------------------------ checks of a document

    static List<String> check(Map<String, Object> doc, boolean verbose) {
        String text = Json.write(doc);
        List<String> errs = new ArrayList<>();
        Object back = Json.parse(text);
        String again = Json.write(Json.m(back));
        if (!text.equals(again)) {
            errs.add("round trip differs");
        }
        if (Json.nesting(doc) > 256) {
            errs.add("V-SYN-4 nesting " + Json.nesting(doc));
        }
        errs.addAll(Validator.validate(doc));
        return errs;
    }

    // ------------------------------------------------------------------ main

    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "file" -> {
                String src = Files.readString(Path.of(args[1]));
                String cls = args[2];
                Path dir = compile(cls, src);
                Run run = pipeline(dir, List.of(cls), "javac", null);
                String text = Json.write(run.doc);
                if (args.length > 3 && args[3].equals("print")) {
                    System.out.print(text);
                }
                List<String> errs = check(run.doc, true);
                errs.forEach(e -> System.out.println("INVALID " + e));
                Compare c = compare(dir, List.of(cls), run.doc, run.lifted, 1, 400);
                System.out.println("lifted " + run.lifted.size() + " runs " + c.runs + " skipped " + c.skipped + " mismatches " + c.mismatches + " nesting " + Json.nesting(run.doc));
                c.problems.forEach(System.out::println);
            }
            default -> throw new IllegalArgumentException(args[0]);
        }
    }
}
