package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.diff.Diff;
import achates.diff.MethodResult;
import achates.diff.Sides;
import achates.diff.Unit;
import achates.verify.Profile;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
class DiffPreparationTest {
    @TempDir Path tmp;

    static final Sides NO_SIDES = new Sides() {
        @Override public Answers jvm(List<Path> cp, String id, List<Integer> writes, List<String> inputs, long timeout) {
            throw new AssertionError("preparation failed before JVM rows");
        }
        @Override public Answers model(Path exe, String id, List<String> inputs, long timeout, long startup) {
            throw new AssertionError("preparation failed before model rows");
        }
        @Override public void close() {}
    };

    static Diff.Config config() {
        return new Diff.Config(Profile.SMOKE, 1, null, null, "runtime", "lean", "jdk", 2000, 10_000, 2);
    }

    static LeanBuild.Failure failure(Path pkg, boolean l1) {
        return new LeanBuild.Failure(pkg, l1 ? 1 : 137,
                "✖ [1/1] Building Main\nerror: Main.lean:1:1: type mismatch\n", null, "build");
    }

    static String close(List<MethodResult> results, DiffUnits.PreparationFailures recorder, boolean rows, int exit) {
        var command = new DiffCommand();
        command.mutationRows = rows;
        var out = new StringWriter();
        assertEquals(exit, command.report(results, Profile.SMOKE, recorder, new PrintWriter(out, true), new PrintWriter(new StringWriter(), true)));
        return out.toString().lines().filter(line -> line.startsWith("mutation-close\t")).findFirst().orElse("");
    }

    /** A root the Lake route cannot check (no script around its lean/) gets no key, not a crash: every result is a miss and none is stored (M8-T5s). */
    @Test void aRootTheLakeRouteRefusesHasNoKeyAndItsUnitsFailAtTheirBuild() throws Exception {
        Path root = Files.createDirectories(tmp.resolve("root"));
        Files.createDirectories(root.resolve("lean"));
        Files.writeString(root.resolve("lean/lean-toolchain"), "leanprover/lean4:v4.0.0\n");
        Diff.Config c = DiffUnits.config(root, new achates.verify.MemoCache(tmp.resolve("store")), Profile.SMOKE, 1, 2000, 1, "jdk");
        assertNull(c.execHash(), "no runtime key: nothing is stored");
        assertEquals("unavailable", c.leanId());
        IOException refused = assertThrows(IOException.class, () -> LeanBuild.library(root.resolve("lean")), "the build is refused by the same route");
        assertTrue(refused.getMessage().startsWith("L2: `lake build"), refused.getMessage());
    }

    @Test void originalFailureIdentitySurvivesUnitCachingAndUnrelatedErrorsStayErrors() throws Exception {
        Path cp = Files.createDirectory(tmp.resolve("cp"));
        var recorder = new DiffUnits.PreparationFailures();
        var refused = failure(tmp.resolve("pack"), true);
        var calls = new AtomicInteger();
        var prepare = recorder.record(() -> { calls.incrementAndGet(); throw refused; });
        var a = new Unit("a", List.of(cp), "a", List.of("p.A#f(I)I", "p.A#bad id", "p.A#g([I)V", "p.A#h(I)I"), prepare);
        var b = new Unit("b", List.of(cp), "b", List.of("p.B#k(I)I"), prepare);
        var lookalike = new IOException(new String(refused.getMessage()));
        var c = new Unit("c", List.of(cp), "c", List.of("p.C#m(I)I"), recorder.record(() -> { throw lookalike; }));
        var results = new Diff(config(), NO_SIDES).run(List.of(a, b, c));
        assertEquals(6, results.size());
        assertEquals(2, calls.get()); // Unit keeps the first failure for its later methods.
        for (int i : List.of(0, 3, 4)) {
            assertSame(refused.getMessage(), results.get(i).note());
            assertEquals(LeanBuild.FailureKind.L1, recorder.kind(results.get(i)));
        }
        for (int i : List.of(1, 2, 5)) assertNull(recorder.kind(results.get(i)));
        assertEquals(refused.getMessage(), results.get(5).note());
        assertNotSame(refused.getMessage(), results.get(5).note());
        assertEquals("mutation-close\tdiff\terror\t1\t6\t0\t3\t3\t", close(results, recorder, true, 1));
        assertEquals("mutation-close\tdiff\tfail\t1\t3\t0\t3\t0\t",
                close(List.of(results.get(0), results.get(3), results.get(4)), recorder, true, 1));
        assertEquals("", close(results, recorder, false, 1));
        assertEquals(LeanBuild.FailureKind.L1, recorder.kind(results.get(0))); // Reporting did not consume provenance.
    }

    @Test void l2ChangesOnlyThePackExitAndEveryStatusHasAnIndependentCount() throws Exception {
        var recorder = new DiffUnits.PreparationFailures();
        var l2 = failure(tmp, false);
        assertSame(l2, assertThrows(LeanBuild.Failure.class, () -> recorder.record(() -> { throw l2; }).call()));
        var error = MethodResult.error("u", "p.A#f(I)I", l2.getMessage());
        assertEquals(LeanBuild.FailureKind.L2, recorder.kind(error));
        assertEquals("mutation-close\tdiff\terror\t2\t1\t0\t0\t1\t", close(List.of(error), recorder, true, 2));
        assertEquals("", close(List.of(error), recorder, false, 2));
        var pass = new MethodResult("u", "p.A#p(I)I", MethodResult.Status.PASS, 1, 0, 0, List.of(), 0, 0, 0, 0, 0, true, "");
        var mismatch = new MethodResult("u", "p.A#m(I)I", MethodResult.Status.FAIL, 1, 1, 0, List.of(), 1, 0, 0, 0, 0, false, "");
        var absent = MethodResult.notModeled("u", "p.A#n(I)I", "refused");
        assertEquals("mutation-close\tdiff\tpass\t0\t1\t1\t0\t0\t", close(List.of(pass), recorder, true, 0));
        assertEquals("mutation-close\tdiff\tfail\t1\t3\t1\t2\t0\t", close(List.of(pass, mismatch, absent), recorder, true, 1));
        assertNull(recorder.kind(MethodResult.error("u", "p.A#x(I)I", new String(l2.getMessage()))));
        assertNull(recorder.kind(MethodResult.notModeled("u", "p.A#x(I)I", l2.getMessage())));
        assertEquals("mutation-close\tdiff\terror\t0\t0\t0\t0\t0\t", close(List.of(), recorder, true, 0));
        var prepared = new Unit.Prepared(tmp, Set.of("p.A#p(I)I"));
        assertSame(prepared, recorder.record(() -> prepared).call());
        var interrupted = new InterruptedException("interrupted");
        assertSame(interrupted, assertThrows(InterruptedException.class, () -> recorder.record(() -> { throw interrupted; }).call()));
    }
}
