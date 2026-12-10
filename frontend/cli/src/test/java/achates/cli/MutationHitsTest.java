package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.diff.*;
import achates.verify.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class MutationHitsTest {
    @TempDir Path scratch;

    private static MutationHits.Result result(String id, long bracket, boolean flag) {
        return new MutationHits.Result(id, bracket, "diff", id, flag, MutationHits.sha(new byte[]{1, 2}));
    }
    private static MutationHits.Read read(long bracket, boolean open) {
        return new MutationHits.Read(bracket, open, "diff/ab/" + "ab".repeat(32), "below", MutationHits.sha(new byte[]{1, 2}));
    }
    private static MutationHits.Unit unit(String name, String... results) {
        return new MutationHits.Unit("evidence", name, "pass", List.of(results));
    }

    @Test void oneReadCannotCarryTwoResultsEvenWhenTheirBytesAreEqual() {
        var check = MutationHits.judge(List.of(read(1, true)), List.of(result("r1", 1, true), result("r2", 1, true)),
                List.of(unit("one", "r1"), unit("two", "r2")), "evidence", 2);
        assertFalse(check.passed());
        assertEquals(1, check.read());
        assertEquals(1, check.unitsRead());
    }

    @Test void flagsBracketsLayersAndOwnBytesAllHaveToMatch() {
        var r = result("r1", 1, true);
        for (var reads : List.of(List.<MutationHits.Read>of(), List.of(read(2, true)), List.of(read(1, false)),
                List.of(new MutationHits.Read(1, true, "evidence/ab/k", "below", r.sha())),
                List.of(new MutationHits.Read(1, true, "diff/ab/k", "above", r.sha())),
                List.of(new MutationHits.Read(1, true, "diff/ab/k", "below", "other bytes")))) {
            assertFalse(MutationHits.judge(reads, List.of(r), List.of(unit("one", "r1")), "evidence", 1).passed());
        }
        assertFalse(MutationHits.judge(List.of(read(1, true)), List.of(result("r1", 1, false)),
                List.of(unit("one", "r1")), "evidence", 1).passed());
        assertFalse(MutationHits.judge(List.of(read(0, false)), List.of(), List.of(unit("one")), "evidence", 1).passed());
        var witness = new MutationHits.Result("w", 1, "evidence", "witness", false, r.sha());
        assertTrue(MutationHits.judge(List.of(new MutationHits.Read(1, true, "evidence/ab/k", "below", r.sha())),
                List.of(witness), List.of(unit("one", "w")), "evidence", 1).passed());
    }

    @Test void sharedSeveralMissingAndUnusedResultsAndNoResultUnits() {
        var shared = MutationHits.judge(List.of(read(1, true)), List.of(result("r1", 1, true)),
                List.of(unit("one", "r1"), unit("two", "r1"), unit("three", "r1"), unit("none")), "evidence", 4);
        assertTrue(shared.passed(), shared.errors().toString());
        assertEquals(1, shared.read());
        assertEquals(3, shared.unitsRead());
        assertEquals(1, shared.noResult());
        assertFalse(MutationHits.judge(List.of(read(1, true)), List.of(result("r1", 1, true), result("r2", 2, false)),
                List.of(unit("shared-vs-copied", "r1", "r2")), "evidence", 1).passed());
        assertFalse(MutationHits.judge(List.of(read(1, true)), List.of(result("r1", 1, true)),
                List.of(unit("missing", "r2")), "evidence", 1).passed());
        assertFalse(MutationHits.judge(List.of(read(1, true)), List.of(result("r1", 1, true)),
                List.of(), "evidence", 1).passed());
        assertFalse(MutationHits.judge(List.of(), List.of(result("unused", 1, false)),
                List.of(unit("none")), "evidence", 1).passed());
        assertFalse(MutationHits.judge(List.of(), List.of(), List.of(new MutationHits.Unit("evidence", "missing differential", "error", List.of())),
                "evidence", 1).passed());
    }

    @Test void overlayRecordsActualBytesAndConcurrentAndLateThreads() throws Exception {
        Path lower = Files.createDirectory(scratch.resolve("below"));
        Path upper = Files.createDirectory(scratch.resolve("above"));
        var key = new CacheKey().string("key", "result");
        byte[] bytes = {1, 2};
        new MemoCache(lower.resolve("diff")).put(key, bytes);
        var store = new MemoCache(LayeredStore.root(upper, lower));
        StringWriter output = new StringWriter();
        var trace = MutationHits.trace(store, new PrintWriter(output));
        var cache = new MemoCache(store.root().resolve("diff"));
        try (var pool = Executors.newFixedThreadPool(2)) {
            List<Callable<Void>> calls = new ArrayList<>();
            for (int i = 0; i < 2; i++) {
                int number = i;
                calls.add(() -> {
                    var bracket = MutationHits.open(trace);
                    try {
                        byte[] served = cache.get(key).orElseThrow();
                        String id = trace.result(bracket, served, "diff", "method" + number, true, served);
                        trace.unit("diff", "method" + number, "pass", List.of(id));
                    } finally { MutationHits.close(bracket); }
                    return null;
                });
            }
            for (var future : pool.invokeAll(calls)) future.get();
        }
        assertTrue(trace.check("diff", 2).passed(), output.toString());
        assertEquals(2, trace.check("diff", 2).read());
        CountDownLatch closed = new CountDownLatch(1);
        var bracket = MutationHits.open(trace);
        Thread late = Thread.ofPlatform().unstarted(() -> {
            try { closed.await(); cache.get(key); }
            catch (Exception e) { throw new AssertionError(e); }
        });
        late.start();
        MutationHits.close(bracket);
        closed.countDown();
        late.join();
        assertFalse(trace.check("diff", 2).passed());
        assertTrue(output.toString().contains("\tfalse\tdiff/"));
        var fresh = new CacheKey().string("key", "absent");
        assertTrue(cache.get(fresh).isEmpty());
        assertTrue(output.toString().contains("\tnone\t"));
        new MemoCache(upper.resolve("diff")).put(key, new byte[]{3});
        assertArrayEquals(new byte[]{3}, cache.get(key).orElseThrow());
        assertTrue(output.toString().contains("\tabove\t"));
    }

    private static final class EqualSides implements Sides {
        private Answers answers(List<String> input) {
            String line = achates.value.ValueCodec.encodeOutcome(new achates.value.Outcome.Ok(new achates.value.Value.Int(0), List.of()));
            return new Answers(Collections.nCopies(input.size(), line), 1, 0, "");
        }
        public Answers jvm(List<Path> cp, String method, List<Integer> writes, List<String> input, long timeout) { return answers(input); }
        public Answers model(Path exe, String method, List<String> input, long timeout, long startup) { return answers(input); }
        public void endUnit() {}
        public void close() {}
    }

    @Test void differentialOwnPoolInheritsItsCallBracketAndRecordsEveryReturnedMethod() throws Exception {
        Path classes = Files.createDirectory(scratch.resolve("classes"));
        Path source = scratch.resolve("Probe.java");
        Files.writeString(source, "public final class Probe { public static int add(int a, int b) { return a+b; } }");
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-d", classes.toString(), source.toString()));
        var unit = new Unit("probe", List.of(classes), "lean", List.of("Probe#add(II)I"),
                () -> new Unit.Prepared(Path.of("/unused"), Set.of("Probe#add(II)I")));
        Path lower = Files.createDirectory(scratch.resolve("lower"));
        var fill = new MemoCache(lower);
        var filled = MutationCalls.differential(diff(fill, "runtime"), List.of(unit), null).getFirst();
        assertTrue(filled.passed(), filled.toString());
        var store = new MemoCache(LayeredStore.root(Files.createDirectory(scratch.resolve("upper")), lower));
        var trace = MutationHits.trace(store, new PrintWriter(new StringWriter()));
        var hit = MutationCalls.differential(diff(store, "runtime"), List.of(unit), trace).getFirst();
        trace.unit("diff", hit.unit() + "|" + hit.method(), "pass", List.of(trace.id(hit)));
        assertTrue(hit.cached());
        assertTrue(trace.check("diff", 1).passed(), trace.check("diff", 1).errors().toString());
        var noKey = MutationCalls.differential(diff(store, null), List.of(unit), trace).getFirst();
        assertFalse(noKey.cached());
        assertFalse(trace.check("diff", 1).passed());
    }

    @Test @Tag("gate") void conformanceOperationAndVectorBracketsUseTheHashedResultsOwnBytes() throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path lower = Files.createDirectory(scratch.resolve("conformance-lower"));
        var fill = harness(repo, new MemoCache(lower));
        assertTrue(MutationCalls.operation(fill, "iadd", null).passed());
        assertTrue(MutationCalls.vectors(fill, null).passed());
        Path upper = Files.createDirectory(scratch.resolve("conformance-upper"));
        var store = new MemoCache(LayeredStore.root(upper, lower));
        var trace = MutationHits.trace(store, new PrintWriter(new StringWriter()));
        var harness = harness(repo, store);
        for (var result : List.of(MutationCalls.operation(harness, "iadd", trace), MutationCalls.vectors(harness, trace))) {
            assertTrue(result.cached());
            trace.unit("conformance", result.op(), "pass", List.of(trace.id(result)));
        }
        assertTrue(trace.check("conformance", 2).passed(), trace.check("conformance", 2).errors().toString());
        var missing = MutationCalls.operation(harness, "not-an-operation", trace);
        assertFalse(missing.cached());
        assertFalse(trace.check("conformance", 2).passed());
        try (var files = Files.list(upper)) { assertEquals(0, files.count()); }
    }

    private static achates.conformance.Harness harness(Path repo, MemoCache store) {
        return new achates.conformance.Harness(new achates.conformance.Harness.Config(repo, repo.resolve("conformance/cases"),
                Path.of(System.getProperty("java.home")), Profile.SMOKE, achates.conformance.Rows.DEFAULT_SEED,
                new MemoCache(store.root().resolve("conformance")), 2000, 10_000, 1, null, List.of()));
    }

    private static Diff diff(MemoCache store, String runtime) {
        return new Diff(new Diff.Config(Profile.SMOKE, 1, new MemoCache(store.root().resolve("diff")), null, runtime,
                "lean", "jdk", 1000, 1000, 1), new EqualSides());
    }
}
