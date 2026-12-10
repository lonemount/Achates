package achates.lift;

import achates.fixture.ClassFile;
import achates.fixture.FixtureError;
import achates.fixture.Header;
import achates.fixture.HeaderParser;
import achates.fixture.Part;
import achates.fixture.Resolver;
import achates.fixture.Selector;
import java.io.IOException;
import java.math.BigInteger;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;

/**
 * The bounds of the fixtures' headers ({@code // bound: n in -3..40}, docs/fixture-format.md section 9.2) for the JVM comparison
 * of the kit's harness (C2-T1zs; the person, 2026-11-21: generated test inputs stay at real sizes). The kit's harness draws every
 * {@code int} and {@code long} argument from the whole range of its type. For {@code new int[a][b][c]} that is an input like
 * (256, 1363239288, -2147483648): the JVM allocates the outer dimensions, gigabytes, before it meets the negative count, and the
 * run does not end, where the header says {@code a in -2..4, b in -2..4, c in -2..4}.
 *
 * <p>{@link #read} reads a fixture's header with the product's parser and keeps the ranges of each method by parameter position.
 * {@link #within} is called on the inputs the harness has drawn for one method, through the one line that run.sh changes in its
 * copy of the kit's Harness.java (the kit is not the reviewer's to edit). A value outside its parameter's range is replaced by one
 * inside it: first the range's ends and the values next to them, then the drawn value folded into the range. Both ends occur at
 * least once whatever was drawn. An array outside a {@code len(...)} range is replaced by another array drawn for the parameter
 * that is inside it ({@code null} stays: it has no length). Nothing else changes: the number of inputs, their order, every value
 * of a parameter without a range, the arrays and their aliasing, and the generator's stream, so a method whose header states no
 * bound gets the inputs it got before. An {@code elem(...)} bound is a problem: this driver does not apply one.
 *
 * <p>{@link #unbounded} is the other half of the rule: a lifted method whose {@code int}, {@code long}, {@code short} or
 * {@code char} parameter sizes an array allocation (read by a count directly, through the locals assigned from it, or through an
 * argument of a call whose parameter does) must state a bound for it. Where the format has no place for one (a {@code REJECT}
 * part, which the kit's lifter lifts all the same: its verdict is the ownership checker's; a program without a header), the
 * parameter is drawn in {@link #DEFAULT}.
 */
final class Bounds {
    private Bounds() {}

    /** One method's ranges by parameter position ({lo, hi}, or null where the header states none). */
    private record Ranges(long[][] scalar, long[][] len) {}

    private static final Map<String, Ranges> BY_ID = new HashMap<>();

    /** The methods of an {@code ACCEPT} part: the header is where their bounds are stated. */
    private static final Set<String> ACCEPT = new HashSet<>();

    /** The range of a parameter that sizes an allocation in a method whose header can state none: the counts' range of this set's headers (from 0 for a {@code char}). */
    static final long[] DEFAULT = {-3, 40};

    /** How often the harness asked: zero after a comparison means that the kit was compiled without the changed line. */
    static int calls;

    /** Values and arrays replaced, for the driver's line. */
    static int replaced;

    /**
     * Reads the header of the fixture {@code file} ({@code text}; a file without the fixture marker has none) and keeps the bounds
     * of its parts for the methods of the compiled {@code classNames} under {@code classDir}. Returns the problems: a header that
     * does not parse, a bound whose part selects no method or more than one, a target the product's build check refuses, and a
     * form this driver does not apply.
     */
    static List<String> read(String file, String text, Path classDir, List<String> classNames) throws IOException {
        List<String> problems = new ArrayList<>();
        if (!text.startsWith(HeaderParser.MARKER)) {
            return problems;
        }
        String ext = file.substring(file.lastIndexOf('.') + 1);
        HeaderParser.Result parsed = HeaderParser.parse(file, text, ext);
        if (parsed.header().isEmpty()) {
            for (FixtureError e : parsed.errors()) {
                problems.add("bounds: the header does not parse: " + e);
            }
            if (problems.isEmpty()) {
                problems.add("bounds: the header does not parse");
            }
            return problems;
        }
        Header header = parsed.header().get();
        Map<String, ClassFile> classes = new HashMap<>();
        for (String cn : classNames) {
            Path f = classDir.resolve(cn.replace('.', '/') + ".class");
            if (Files.isRegularFile(f)) {
                classes.put(cn, ClassFile.parse(Files.readAllBytes(f)));
            }
        }
        for (Part p : header.parts()) {
            if (p.selector() == null) {
                if (!p.bounds().isEmpty()) {
                    problems.add("bounds: line " + p.line() + ": a bound of the file part is not read by this driver: put it on the method's part");
                }
                continue;
            }
            Selector s = Selector.parse(p.selector());
            List<String> hitClass = new ArrayList<>();
            List<ClassFile.Method> hits = new ArrayList<>();
            for (String cn : new TreeSet<>(classes.keySet())) {
                if (s == null || s.cls() != null && !s.cls().equals(cn) && !cn.endsWith("." + s.cls())) {
                    continue;
                }
                for (ClassFile.Method m : classes.get(cn).methods()) {
                    if (s.matchesName(m.name()) && (s.desc() == null || s.desc().equals(m.desc()))) {
                        hitClass.add(cn);
                        hits.add(m);
                    }
                }
            }
            if (hits.size() != 1) {
                if (!p.bounds().isEmpty()) {
                    problems.add("bounds: line " + p.line() + ": selector '" + p.selector() + "' selects " + hits.size() + " methods of the compiled classes");
                }
                continue;
            }
            ClassFile.Method m = hits.get(0);
            String id = hitClass.get(0) + "#" + m.name() + m.desc();
            if (p.accept()) {
                ACCEPT.add(id);
            }
            if (p.bounds().isEmpty()) {
                continue;
            }
            int n = m.paramTypes().size();
            Ranges r = BY_ID.computeIfAbsent(id, k -> new Ranges(new long[n][], new long[n][]));
            for (Part.Bound b : p.bounds()) {
                Resolver.BoundError err = Resolver.checkBound(new Resolver.Entry(hitClass.get(0).replace('.', '/'), m), b);
                if (err != null) {
                    problems.add("bounds: " + id + ": " + err.rule() + ": " + err.message());
                    continue;
                }
                String target = b.target();
                boolean len = target.startsWith("len(");
                if (target.startsWith("elem(")) {
                    problems.add("bounds: " + id + ": '" + target + "': this driver applies no bound on elements");
                    continue;
                }
                int at = Resolver.paramIndex(m, len ? target.substring(4, target.length() - 1) : target);
                long[][] to = len ? r.len() : r.scalar();
                to[at] = to[at] == null ? new long[] {b.lo(), b.hi()} : new long[] {Math.min(to[at][0], b.lo()), Math.max(to[at][1], b.hi())};
            }
        }
        return problems;
    }

    /** The inputs of the method {@code id}, each argument inside the range its header states. Called by the kit's harness. */
    static List<Object[]> within(String id, List<String> pt, List<Object[]> inputs) {
        calls++;
        Ranges r = BY_ID.get(id);
        if (r == null || inputs.isEmpty()) {
            return inputs;
        }
        List<Object[]> out = new ArrayList<>();
        for (Object[] in : inputs) {
            out.add(in.clone());
        }
        for (int p = 0; p < pt.size(); p++) {
            char t = pt.get(p).charAt(0);
            if (r.scalar()[p] != null && "BSCIJ".indexOf(t) >= 0) {
                scalar(out, p, t, r.scalar()[p][0], r.scalar()[p][1]);
            }
            if (r.len()[p] != null) {
                len(id, out, p, r.len()[p][0], r.len()[p][1]);
            }
        }
        // what this class is for, checked on what it hands back: every argument inside its range, both ends of a scalar's range drawn
        for (int p = 0; p < pt.size(); p++) {
            long[] sc = "BSCIJ".indexOf(pt.get(p).charAt(0)) >= 0 ? r.scalar()[p] : null;
            long[] ln = r.len()[p];
            boolean lo = false;
            boolean hi = false;
            for (Object[] in : out) {
                if (sc != null && (value(in[p]) < sc[0] || value(in[p]) > sc[1]) || ln != null && in[p] != null && (length(in[p]) < ln[0] || length(in[p]) > ln[1])) {
                    throw new IllegalStateException("bounds: " + id + ": an argument of parameter " + p + " is outside its range");
                }
                lo |= sc != null && value(in[p]) == sc[0];
                hi |= sc != null && value(in[p]) == sc[1];
            }
            if (sc != null && !(lo && hi)) {
                throw new IllegalStateException("bounds: " + id + ": an end of the range of parameter " + p + " is not drawn");
            }
        }
        return out;
    }

    private static void scalar(List<Object[]> inputs, int p, char t, long lo, long hi) {
        List<Long> first = new ArrayList<>();
        for (long v : new long[] {lo, hi, lo + 1, hi - 1}) {
            if (v >= lo && v <= hi && !first.contains(v)) {
                first.add(v);
            }
        }
        BigInteger span = BigInteger.valueOf(hi).subtract(BigInteger.valueOf(lo)).add(BigInteger.ONE);
        int k = 0;
        for (Object[] in : inputs) {
            long v = value(in[p]);
            if (v < lo || v > hi) {
                long w = k < first.size() ? first.get(k) : BigInteger.valueOf(v).subtract(BigInteger.valueOf(lo)).mod(span).longValueExact() + lo;
                k++;
                in[p] = box(t, w);
                replaced++;
            }
        }
        // the ends, whatever was drawn: in place of the last value that an earlier input holds too (no value is lost), else in one more input
        for (long end : new long[] {lo, hi}) {
            Map<Long, Integer> count = new HashMap<>();
            for (Object[] in : inputs) {
                count.merge(value(in[p]), 1, Integer::sum);
            }
            if (count.containsKey(end)) {
                continue;
            }
            int at = -1;
            for (int i = inputs.size() - 1; i >= 0 && at < 0; i--) {
                if (count.get(value(inputs.get(i)[p])) > 1) {
                    at = i;
                }
            }
            if (at < 0) {
                inputs.add(inputs.get(inputs.size() - 1).clone());
                at = inputs.size() - 1;
            }
            inputs.get(at)[p] = box(t, end);
            replaced++;
        }
    }

    private static void len(String id, List<Object[]> inputs, int p, long lo, long hi) {
        List<Object> inside = new ArrayList<>();   // each array once (the kit's descriptions compare by identity)
        for (Object[] in : inputs) {
            Object a = in[p];
            if (a != null && length(a) >= lo && length(a) <= hi && !inside.contains(a)) {
                inside.add(a);
            }
        }
        int k = 0;
        for (Object[] in : inputs) {
            Object a = in[p];
            if (a == null || length(a) >= lo && length(a) <= hi) {
                continue;
            }
            if (inside.isEmpty()) {
                throw new IllegalStateException("bounds: " + id + ": no array drawn for parameter " + p + " has a length in " + lo + ".." + hi);
            }
            Object with = inside.get(k++ % inside.size());
            for (int q = 0; q < in.length; q++) {
                if (in[q] == a) {
                    in[q] = with;   // the same object where the input had the same object
                }
            }
            replaced++;
        }
    }

    /** The length of an array of the kit's harness (its {@code Spec}, a private class: read by reflection). */
    private static long length(Object spec) {
        try {
            java.lang.reflect.Method m = spec.getClass().getDeclaredMethod("length");
            m.setAccessible(true);
            return (Integer) m.invoke(spec);
        } catch (ReflectiveOperationException e) {
            throw new IllegalStateException("bounds: the kit's array description has no length(): " + e);
        }
    }

    private static long value(Object boxed) {
        return boxed instanceof Character c ? c : ((Number) boxed).longValue();
    }

    private static Object box(char t, long v) {
        return switch (t) {
            case 'B' -> (Object) (byte) v;
            case 'S' -> (Object) (short) v;
            case 'C' -> (Object) (char) v;
            case 'I' -> (Object) (int) v;
            default -> (Object) v;
        };
    }

    // ------------------------------------------------------------------ a parameter that sizes an allocation states a bound

    /**
     * The lifted methods of {@code doc} with an {@code int}, {@code long}, {@code short} or {@code char} parameter that sizes an
     * array allocation and has no bound: one problem each for a method of an {@code ACCEPT} part; any other method's parameter
     * gets {@link #DEFAULT}. A parameter sizes an allocation when a count of a {@code newarray} or {@code multianewarray} reads it,
     * when a local that does is assigned from an expression that reads it, or when it is read by an argument of a call whose
     * parameter does (over the document's methods, to the fixed point; no path is followed, so this errs towards asking for a
     * bound). A quotient is read through its dividend only: {@code n / d} is no larger than {@code n}.
     */
    static List<String> unbounded(Map<String, Object> doc, Set<String> lifted) {
        Map<String, Map<String, Object>> methods = new HashMap<>();
        Map<String, Set<String>> sizing = new HashMap<>();
        for (Object o : Json.l(doc.get("methods"))) {
            Map<String, Object> m = Json.m(o);
            if (!m.containsKey("refused")) {
                methods.put((String) m.get("id"), m);
                sizing.put((String) m.get("id"), new HashSet<>());
            }
        }
        boolean changed = true;
        while (changed) {
            changed = false;
            for (Map.Entry<String, Map<String, Object>> e : methods.entrySet()) {
                changed |= grow(e.getValue(), sizing.get(e.getKey()), methods, sizing);
            }
        }
        List<String> problems = new ArrayList<>();
        for (String id : new TreeSet<>(lifted)) {
            Map<String, Object> m = methods.get(id);
            if (m == null) {
                continue;
            }
            List<Object> params = Json.l(m.get("params"));
            int off = params.size() - ClassFile.paramTypes(id.substring(id.indexOf('('))).size();   // a receiver comes first
            int n = params.size() - Math.max(off, 0);
            for (int i = Math.max(off, 0); i < params.size(); i++) {
                Map<String, Object> p = Json.m(params.get(i));
                Ranges r = BY_ID.get(id);
                if (!"IJSC".contains((String) p.get("type")) || !sizing.get(id).contains((String) p.get("name")) || r != null && r.scalar()[i - off] != null) {
                    continue;
                }
                if (!ACCEPT.contains(id)) {
                    long lo = "C".equals(p.get("type")) ? 0 : DEFAULT[0];   // a char has no negative value
                    BY_ID.computeIfAbsent(id, k -> new Ranges(new long[n][], new long[n][])).scalar()[i - off] = new long[] {lo, DEFAULT[1]};
                } else {
                    problems.add("bounds: " + id + ": parameter '" + p.get("name") + "' sizes an array allocation and its header states no bound for it"
                        + " (C2-T1zs: the JVM comparison runs at real sizes; add a bound line, docs/fixture-format.md section 9.2)");
                }
            }
        }
        return problems;
    }

    private static boolean grow(Object node, Set<String> names, Map<String, Map<String, Object>> methods, Map<String, Set<String>> sizing) {
        boolean changed = false;
        if (node instanceof Map<?, ?> map) {
            Object k = map.get("k");
            if ("newarray".equals(k)) {
                changed |= read(map.get("length"), names);
            } else if ("multianewarray".equals(k)) {
                changed |= read(map.get("lengths"), names);
            } else if ("assign".equals(k) && names.contains(map.get("local"))) {
                changed |= read(map.get("value"), names);
            } else if ("call".equals(k) && methods.containsKey(map.get("target"))) {
                List<Object> params = Json.l(methods.get(map.get("target")).get("params"));
                List<Object> args = Json.l(map.get("args"));
                for (int i = 0; i < Math.min(params.size(), args.size()); i++) {
                    if (sizing.get(map.get("target")).contains(Json.m(params.get(i)).get("name"))) {
                        changed |= read(args.get(i), names);
                    }
                }
            }
            for (Object v : map.values()) {
                changed |= grow(v, names, methods, sizing);
            }
        } else if (node instanceof List<?> list) {
            for (Object v : list) {
                changed |= grow(v, names, methods, sizing);
            }
        }
        return changed;
    }

    /** Adds the locals that {@code node} reads to {@code names}; true when one is new. */
    private static boolean read(Object node, Set<String> names) {
        boolean changed = false;
        if (node instanceof Map<?, ?> map) {
            if ("local".equals(map.get("k")) && map.get("name") instanceof String name) {
                changed |= names.add(name);
            }
            if ("binop".equals(map.get("k")) && ("idiv".equals(map.get("op")) || "ldiv".equals(map.get("op")))) {
                return changed | read(map.get("left"), names);
            }
            for (Object v : map.values()) {
                changed |= read(v, names);
            }
        } else if (node instanceof List<?> list) {
            for (Object v : list) {
                changed |= read(v, names);
            }
        }
        return changed;
    }
}
