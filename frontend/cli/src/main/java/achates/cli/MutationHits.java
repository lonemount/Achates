package achates.cli;

import achates.verify.MemoCache;
import java.io.PrintWriter;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.*;
import java.util.concurrent.atomic.AtomicLong;

/** Result provenance only. Neither a key nor a keep decision is made here. */
final class MutationHits {
    private MutationHits() {}
    private static final AtomicLong NEXT = new AtomicLong();
    private static final InheritableThreadLocal<Bracket> CURRENT = new InheritableThreadLocal<>();

    static final class Bracket {
        final long id = NEXT.incrementAndGet();
        final Trace trace;
        final Bracket parent;
        volatile boolean open = true;
        Bracket(Trace trace, Bracket parent) { this.trace = trace; this.parent = parent; }
    }

    /** One CLI invocation, attached to the overlay so out-of-bracket reads are recorded too. */
    static final class Trace {
        final PrintWriter out;
        private final Map<Object, String> ids = new IdentityHashMap<>();
        private final List<Read> reads = new ArrayList<>();
        private final List<Result> results = new ArrayList<>();
        private final List<Unit> units = new ArrayList<>();
        Trace(PrintWriter out) { this.out = Objects.requireNonNull(out); }

        synchronized String result(Bracket bracket, Object value, String sub, String name, boolean flag, byte[] bytes) {
            String id = "r" + (results.size() + 1);
            Result result = new Result(id, bracket.id, sub, name, flag, sha(bytes));
            results.add(result);
            ids.put(value, id);
            emit("mutation-hit", id, bracket.id, sub, name, flag, result.sha);
            return id;
        }

        synchronized String id(Object result) { return ids.get(result); }

        synchronized void unit(String suite, String name, String status, List<String> used) {
            // A missing association must stay visible and fail the check, never turn into "no result".
            List<String> refs = used.stream().map(x -> x == null ? "missing" : x).toList();
            units.add(new Unit(suite, name, status, refs));
            emit("mutation-unit", suite, name, status, String.join(",", refs));
        }

        synchronized void read(Bracket bracket, boolean open, String path, String layer, String hash) {
            Read read = new Read(bracket == null ? 0 : bracket.id, open, path, layer, hash);
            reads.add(read);
            emit("mutation-read", read.bracket, open, path, layer, hash);
        }

        synchronized void emit(Object... fields) {
            out.println(String.join("\t", Arrays.stream(fields).map(String::valueOf).map(MutationHits::escape).toList()));
            out.flush();
        }

        synchronized Check check(String suite, long count) { return judge(reads, results, units, suite, count); }
    }

    record Read(long bracket, boolean open, String path, String layer, String sha) {
        String sub() {
            int last = path.lastIndexOf('/');
            int before = last < 0 ? -1 : path.lastIndexOf('/', last - 1);
            return before < 0 ? "" : path.substring(0, before);
        }
    }
    record Result(String id, long bracket, String sub, String name, boolean flag, String sha) {}
    record Unit(String suite, String name, String status, List<String> results) {}
    record Check(long results, long read, long units, long unitsRead, long noResult, List<String> errors) {
        boolean passed() { return errors.isEmpty(); }
    }

    static Trace trace(MemoCache store, PrintWriter out) {
        if (out == null) return null;
        Trace trace = new Trace(out);
        if (store.root() instanceof LayeredStore.LPath p) p.fs.trace = trace;
        return trace;
    }

    static Bracket open(Trace trace) {
        Bracket bracket = new Bracket(trace, CURRENT.get());
        CURRENT.set(bracket);
        return bracket;
    }

    static void close(Bracket bracket) {
        bracket.open = false;
        if (CURRENT.get() != bracket) throw new IllegalStateException("bracket closed out of order");
        if (bracket.parent == null) CURRENT.remove(); else CURRENT.set(bracket.parent);
    }

    static Bracket current() { return CURRENT.get(); }
    static MessageDigest digest() {
        try { return MessageDigest.getInstance("SHA-256"); }
        catch (NoSuchAlgorithmException e) { throw new IllegalStateException(e); }
    }
    static String sha(byte[] bytes) { return HexFormat.of().formatHex(digest().digest(bytes)); }
    private static String escape(String text) {
        return text.replace("\\", "\\\\").replace("\t", "\\t").replace("\n", "\\n").replace("\r", "\\r");
    }

    /** Each read carries at most one result; a shared result may carry several units. */
    static Check judge(List<Read> reads, List<Result> results, List<Unit> units, String suite, long expected) {
        List<String> errors = new ArrayList<>();
        Set<Integer> consumed = new HashSet<>();
        Map<String, Boolean> shown = new HashMap<>();
        for (Read read : reads) if (read.layer.equals("below") && Set.of("conformance", "diff", "evidence").contains(read.sub())
                && (read.bracket == 0 || !read.open)) errors.add("read outside an open bracket: " + read.path);
        for (Result result : results) {
            boolean matched = false;
            if (result.flag || result.sub.equals("evidence")) for (int i = 0; i < reads.size(); i++) {
                Read read = reads.get(i);
                if (read.bracket == result.bracket && read.open && read.layer.equals("below") && read.sub().equals(result.sub)
                        && read.sha.equals(result.sha) && consumed.add(i)) { matched = true; break; }
            }
            if (shown.putIfAbsent(result.id, matched) != null) errors.add("duplicate result: " + result.id);
            if (!matched) errors.add("result not shown read: " + result.id + " " + result.name);
        }
        long count = 0, read = 0, noResult = 0;
        Set<String> names = new HashSet<>();
        for (Unit unit : units) {
            if (!unit.suite.equals(suite)) { errors.add("unit of another suite: " + unit.suite); continue; }
            count++;
            if (!names.add(unit.name)) errors.add("duplicate unit: " + unit.name);
            if (unit.status.equals("error")) errors.add("harness error unit: " + unit.name);
            if (unit.results.isEmpty()) noResult++;
            else {
                boolean all = true;
                for (String id : unit.results) {
                    if (!shown.containsKey(id)) errors.add("unit names missing result: " + unit.name + " " + id);
                    all &= Boolean.TRUE.equals(shown.get(id));
                }
                if (all) read++;
            }
        }
        if (count != expected) errors.add("unit count: " + count + " != " + expected);
        return new Check(results.size(), shown.values().stream().filter(Boolean::booleanValue).count(), count, read, noResult, List.copyOf(errors));
    }
}
