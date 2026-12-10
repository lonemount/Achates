package achates.cli;

import achates.diff.DiffInputs;
import achates.diff.Pins;
import achates.diff.Unit;
import achates.jvmrun.MethodId;
import achates.jvmrun.RunShape;
import achates.value.Datum;
import achates.value.Value;
import achates.value.ValueCodec;
import achates.value.ValueType;
import achates.verify.MemoCache;
import achates.verify.Profile;
import java.io.PrintWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;

/**
 * The M5-deeprow-f1 review's judge of the generated rows (not a fixture: no header). It asks the product for the units of the differential
 * exactly as {@code achates diff} and {@code achates evidence} do ({@code DiffUnits.fixtures}: the header, the resolver, {@code addRanges}),
 * then for the input lines of each method as {@code Diff.inputs} does ({@code DiffInputs.lines} with the unit's ranges, the unit's array options
 * and the pins of {@code corpora/regression}), at smoke, quick and deep, and judges every row against the reviewer's reading of the headers,
 * written by hand in a table (never derived from the product):
 *
 * <pre>
 *   &lt;method id&gt;  -                      no range on any position
 *   &lt;method id&gt;  &lt;k&gt;=&lt;lo&gt;..&lt;hi&gt; ...     the range of position k of the inputs (an instance method's receiver is position 0)
 *   ... r3=deep                            (last) R3 at deep only: a long range that holds most of the type's 375 edge values
 * </pre>
 *
 * Checks: (R1) the unit's ranges are the table's, position by position; (R2) every innermost element of a bounded array parameter, and every
 * value of a bounded scalar, lies in its range in every generated row of every profile; (R3) the range's own values are drawn: lo, hi and the
 * values next to them, among the elements at quick and deep (deep only for a line with r3=deep: the range's own values come after the
 * type's edge values inside it, and quick's curated rows and arrays reach only the first of a long list); (R4) the pins come first, unchanged and unbounded; (R5) an array parameter with no
 * range keeps the elements of the run without any range (the same smallest and largest element); (R6) the random part of a profile holds as
 * many rows as the run without any range, or the line says how many fewer (a note: docs/testing.md 2.2 counts no draw that repeats a row,
 * up to three times as many draws, so a narrow range can leave fewer distinct rows than the profile wants).
 * An object parameter (an instance method's receiver) gets one stand-in candidate: the rows are judged on their arrays and scalars only.
 *
 * <p>Usage: {@code java -cp <this>:<the CLI's lib> achates.cli.Rows5 rows <root> <built> <milestone> <table> <cache dir> <fixture path>...};
 * exit 0 when every check holds. For M3-T4b's {@code review.Checks#sizeFromElem([II)I} it also reads which of the method's behaviours each
 * row takes (an index out of range before the count is read, a negative count, zero, a positive count): quick and deep must reach all four,
 * smoke every one that the run without any range reaches, and no count may pass 1,000,000 (far below 2^26, where the model fails, and the JVM's limit at -Xmx512m).
 */
public final class Rows5 {
    private static int problems;
    private static final java.util.Set<String> r3Deep = new java.util.HashSet<>();

    private static void problem(String s) {
        System.out.println("  PROBLEM " + s);
        problems++;
    }

    public static void main(String[] args) throws Exception {
        String mode = args[0];
        Path root = Path.of(args[1]).toAbsolutePath().normalize();
        Path built = Path.of(args[2]).toAbsolutePath().normalize();
        int ms = Integer.parseInt(args[3]);
        Map<String, List<DiffInputs.Range>> table = readTable(Path.of(args[4]));
        MemoCache store = new MemoCache(Path.of(args[5]).toAbsolutePath());
        List<Path> paths = new ArrayList<>();
        for (int i = 6; i < args.length; i++) {
            paths.add(root.resolve(args[i]));
        }
        DiffUnits du = new DiffUnits(root, ms, built, paths, 1, 0, 10, store);
        List<Unit> units = new ArrayList<>();
        PrintWriter err = new PrintWriter(System.out, true);
        int code = du.fixtures(units, new ArrayList<>(), err);
        if (code != 0) {
            System.out.println("PROBLEM DiffUnits.fixtures exit " + code);
            System.exit(2);
        }
        units.sort((a, b) -> a.name().compareTo(b.name()));
        int methods = 0;
        long rows = 0;
        Map<String, Boolean> listed = new TreeMap<>();
        table.keySet().forEach(k -> listed.put(k, false));
        for (Unit u : units) {
            List<String> ids = new ArrayList<>(u.methods());
            Collections.sort(ids);
            for (String id : ids) {
                methods++;
                System.out.println(u.name() + " " + id);
                if (!table.containsKey(id)) {
                    problem("not in the table: " + id);
                    continue;
                }
                listed.put(id, true);
                rows += method(mode, root, u, id, table.get(id));
            }
        }
        for (var e : listed.entrySet()) {
            if (!e.getValue()) {
                problem("a method of the table is in no unit: " + e.getKey());
            }
        }
        System.out.println("methods: " + methods + ", generated rows judged: " + rows);
        System.out.println("problems: " + problems);
        System.exit(problems == 0 ? 0 : 1);
    }

    private static Map<String, List<DiffInputs.Range>> readTable(Path p) throws Exception {
        Map<String, List<DiffInputs.Range>> out = new LinkedHashMap<>();
        for (String line : Files.readAllLines(p)) {
            line = line.strip();
            if (line.isEmpty() || line.startsWith("#")) {
                continue;
            }
            String[] f = line.split("\\s+");
            List<DiffInputs.Range> r = new ArrayList<>();
            for (int i = 1; i < f.length; i++) {
                if (f[i].equals("-")) {
                    continue;
                }
                if (f[i].equals("r3=deep")) {
                    r3Deep.add(f[0]);
                    continue;
                }
                int eq = f[i].indexOf('=');
                int k = Integer.parseInt(f[i].substring(0, eq));
                String[] lh = f[i].substring(eq + 1).split("\\.\\.");
                while (r.size() <= k) {
                    r.add(null);
                }
                r.set(k, new DiffInputs.Range(Long.parseLong(lh[0]), Long.parseLong(lh[1])));
            }
            out.put(f[0], r);
        }
        return out;
    }

    private static DiffInputs.Range at(List<DiffInputs.Range> l, int k) {
        return k < l.size() ? l.get(k) : null;
    }

    private static long method(String mode, Path root, Unit u, String id, List<DiffInputs.Range> want) throws Exception {
        Unit.Shape shape = u.shape(id).orElse(null);
        RunShape run = shape == null ? RunShape.STATIC : shape.run();
        MethodId mid = MethodId.parse(id, run);
        List<ValueType> params = mid.params();
        List<DiffInputs.Range> got = u.ranges(id);
        boolean sizeFromElem = id.equals("review.Checks#sizeFromElem([II)I");
        int n = params.size();
        // R1
        for (int k = 0; k < Math.max(n, Math.max(got.size(), want.size())); k++) {
            if (!java.util.Objects.equals(at(got, k), at(want, k))) {
                problem("R1 " + id + " position " + k + ": the unit's range is " + at(got, k) + ", the header's (the table) " + at(want, k));
            }
        }
        if (shape == null && params.stream().anyMatch(t -> t instanceof ValueType.Array)) {
            problem("no shape for " + id + " (a refused method has no rows)");
            return 0;
        }
        DiffInputs.ArrayOptions arrays = shape == null ? DiffInputs.ArrayOptions.NONE : shape.arrays();
        Map<Integer, List<Datum>> objects = new LinkedHashMap<>();
        for (int k = 0; k < n; k++) {
            if (params.get(k) instanceof ValueType.Obj) {
                objects.put(k, List.of(Datum.NULL));
            }
        }
        List<String> pins = Pins.load(root.resolve(Pins.DIRECTORY), id, params, run.classes());
        List<DiffInputs.Range> none = new ArrayList<>(Collections.nCopies(got.size(), (DiffInputs.Range) null));
        long judged = 0;
        for (Profile p : List.of(Profile.SMOKE, Profile.QUICK, Profile.DEEP)) {
            List<String> lines = DiffInputs.lines(id, params, p, achates.conformance.Rows.DEFAULT_SEED, pins, got, arrays, objects);
            List<String> free = DiffInputs.lines(id, params, p, achates.conformance.Rows.DEFAULT_SEED, pins, none, arrays, objects);
            Profile curatedOnly = new Profile(p.name(), p.maxCuratedPerTarget(), p.exhaustiveSmallDomains(), p.randomPerOperation(), 0, p.fixedSeed());
            int curated = DiffInputs.lines(id, params, curatedOnly, achates.conformance.Rows.DEFAULT_SEED, pins, got, arrays, objects).size();
            int curatedFree = DiffInputs.lines(id, params, curatedOnly, achates.conformance.Rows.DEFAULT_SEED, pins, none, arrays, objects).size();
            // R4
            if (lines.size() < pins.size() || !lines.subList(0, pins.size()).equals(pins)) {
                problem("R4 " + id + " " + p.name() + ": the pins are not the first lines, unchanged");
            }
            long[] lo = new long[n], hi = new long[n], loFree = new long[n], hiFree = new long[n];
            Arrays.fill(lo, Long.MAX_VALUE);
            Arrays.fill(hi, Long.MIN_VALUE);
            Arrays.fill(loFree, Long.MAX_VALUE);
            Arrays.fill(hiFree, Long.MIN_VALUE);
            long[] outside = new long[n];
            long[] example = new long[n];
            List<java.util.Set<Long>> seen = new ArrayList<>();
            for (int k = 0; k < n; k++) {
                seen.add(new java.util.HashSet<>());
            }
            Map<String, Integer> behaviours = new TreeMap<>();
            long maxCount = Long.MIN_VALUE;
            for (String line : lines.subList(pins.size(), lines.size())) {
                List<Datum> row = ValueCodec.decodeInput(line, params, run.classes());
                judged++;
                for (int k = 0; k < n; k++) {
                    if (params.get(k) instanceof ValueType.Obj) {
                        continue;
                    }
                    List<Long> vs = new ArrayList<>();
                    values(row.get(k), vs);
                    for (long v : vs) {
                        lo[k] = Math.min(lo[k], v);
                        hi[k] = Math.max(hi[k], v);
                        seen.get(k).add(v);
                        DiffInputs.Range w = at(want, k);
                        if (w != null && (v < w.lo() || v > w.hi())) {
                            if (outside[k]++ == 0) {
                                example[k] = v;
                            }
                        }
                    }
                }
                if (sizeFromElem) {
                    behaviours.merge(behaviour(row), 1, Integer::sum);
                    int[] a = ints(row.get(0));
                    int i = ((Value.Int) row.get(1)).value();
                    if (i >= 0 && i < a.length) {
                        maxCount = Math.max(maxCount, a[i]);
                    }
                }
            }
            java.util.Set<String> behavioursFree = new java.util.TreeSet<>();
            for (String line : free.subList(pins.size(), free.size())) {
                List<Datum> row = ValueCodec.decodeInput(line, params, run.classes());
                if (sizeFromElem) {
                    behavioursFree.add(behaviour(row));
                }
                for (int k = 0; k < n; k++) {
                    if (!(params.get(k) instanceof ValueType.Obj)) {
                        List<Long> vs = new ArrayList<>();
                        values(row.get(k), vs);
                        for (long v : vs) {
                            loFree[k] = Math.min(loFree[k], v);
                            hiFree[k] = Math.max(hiFree[k], v);
                        }
                    }
                }
            }
            StringBuilder sb = new StringBuilder("  " + p.name() + ": rows " + (lines.size() - pins.size()) + " (curated " + (curated - pins.size())
                    + ", random " + (lines.size() - curated) + "; without a range " + (free.size() - pins.size()) + ": curated "
                    + (curatedFree - pins.size()) + ", random " + (free.size() - curatedFree) + "), pins " + pins.size());
            for (int k = 0; k < n; k++) {
                if (params.get(k) instanceof ValueType.Obj) {
                    continue;
                }
                DiffInputs.Range w = at(want, k);
                sb.append("; #").append(k).append(params.get(k) instanceof ValueType.Array ? " elements " : " values ")
                        .append(lo[k] == Long.MAX_VALUE ? "none" : lo[k] + ".." + hi[k]);
                if (w != null) {
                    sb.append(" in ").append(w.lo()).append("..").append(w.hi());
                }
                // R2
                if (outside[k] > 0) {
                    problem("R2 " + id + " " + p.name() + " position " + k + ": " + outside[k] + " generated value(s) outside " + w.lo() + ".." + w.hi()
                            + ", e.g. " + example[k]);
                }
                // R3: lo, lo + 1, hi - 1 and hi are among the values once the profile draws at random
                if (w != null && p != Profile.SMOKE && (p == Profile.DEEP || !r3Deep.contains(id))) {
                    for (long v : new long[] {w.lo(), w.lo() + 1, w.hi() - 1, w.hi()}) {
                        if (!seen.get(k).contains(v)) {
                            problem("R3 " + id + " " + p.name() + " position " + k + ": " + v + " of the range is never drawn");
                        }
                    }
                }
                // R5: an unbounded array keeps the elements of the run without any range
                if (w == null && params.get(k) instanceof ValueType.Array && (lo[k] != loFree[k] || hi[k] != hiFree[k])) {
                    problem("R5 " + id + " " + p.name() + " position " + k + ": unbounded, elements " + lo[k] + ".." + hi[k] + " but " + loFree[k] + ".."
                            + hiFree[k] + " without any range");
                }
            }
            // R6 (a note, not a check): docs/testing.md 2.2 counts no draw that repeats a row and stops at three times as many draws
            int random = lines.size() - curated;
            int randomFree = free.size() - curatedFree;
            if (random < Math.min(randomFree, p.randomPerMethod())) {
                sb.append("; note: ").append(random).append(" random rows, fewer than the ").append(p.randomPerMethod()).append(" wanted");
            }
            System.out.println(sb);
            if (sizeFromElem) {
                System.out.println("  " + p.name() + " behaviours: " + behaviours + ", largest count " + maxCount + "; without a range: " + behavioursFree);
                // smoke's 60 curated rows reach no negative count with or without the range: there the range must lose none of the run without it
                for (String b : p == Profile.SMOKE ? behavioursFree : List.of("index", "negative", "zero", "positive")) {
                    if (!behaviours.containsKey(b)) {
                        problem("sizeFromElem " + p.name() + ": no row takes the behaviour '" + b + "'");
                    }
                }
                if (maxCount > 1_000_000) {
                    problem("sizeFromElem " + p.name() + ": a count of " + maxCount);
                }
            }
        }
        return judged;
    }

    private static void values(Datum d, List<Long> out) {
        if (d instanceof Datum.Arr a) {
            for (Datum x : a.elements()) {
                values(x, out);
            }
        } else if (d instanceof Value.Int i) {
            out.add((long) i.value());
        } else if (d instanceof Value.Long l) {
            out.add(l.value());
        } else if (d instanceof Value.Bool b) {
            out.add(b.value() ? 1L : 0L);
        }
    }

    /** Which of sizeFromElem's behaviours a row takes: the index check fails before the count is read, or the count is negative, zero or positive. */
    private static String behaviour(List<Datum> row) {
        int[] a = ints(row.get(0));
        int i = ((Value.Int) row.get(1)).value();
        if (i < 0 || i >= a.length) {
            return "index";
        }
        return a[i] < 0 ? "negative" : a[i] == 0 ? "zero" : "positive";
    }

    private static int[] ints(Datum d) {
        List<Datum> e = ((Datum.Arr) d).elements();
        int[] out = new int[e.size()];
        for (int i = 0; i < out.length; i++) {
            out[i] = ((Value.Int) e.get(i)).value();
        }
        return out;
    }
}
