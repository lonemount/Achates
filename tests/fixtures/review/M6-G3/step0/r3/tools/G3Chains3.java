package achates.cli;

import achates.lift.LiftFailure;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Supplier;

/**
 * M6-G3 step 0, round 3, Q22 (reviewer): SF0's "What stands below the LinkageError" (the note, round 3; P9's new chains), through
 * round 2's G3Judge readings (the stop unit's unit2 and the real GoldenIr.unit), each chain beside the same chain without the Error.
 * Run once on the control and once with round 2's SF0 plant first on the class path.
 */
public final class G3Chains3 {
    static LiftFailure internalBottom(boolean oomAtBottom) {
        LiftFailure bottom = LiftFailure.internal("p.Other", "crash", new ArrayIndexOutOfBoundsException(1));
        if (oomAtBottom) bottom.addSuppressed(new OutOfMemoryError("oom"));
        return bottom;
    }

    static RuntimeException npe(boolean oomAtBottom) {
        NullPointerException n = new NullPointerException("npe");
        if (oomAtBottom) n.addSuppressed(new OutOfMemoryError("oom"));
        return n;
    }

    public static void main(String[] args) {
        String id = "p.Bad#f()I";
        Map<String, Supplier<Exception>> chains = new LinkedHashMap<>();
        chains.put("A  decided / NoClassDefFoundError / IllegalStateException / internal LiftFailure",
                () -> new LiftFailure(id, "x", new NoClassDefFoundError("n").initCause(new IllegalStateException("s", internalBottom(false)))));
        chains.put("A0 decided / IllegalStateException / internal LiftFailure (no Error)",
                () -> new LiftFailure(id, "x", new IllegalStateException("s", internalBottom(false))));
        chains.put("A+ decided / NoClassDefFoundError / IllegalStateException / internal LiftFailure + OOM suppressed at the bottom",
                () -> new LiftFailure(id, "x", new NoClassDefFoundError("n").initCause(new IllegalStateException("s", internalBottom(true)))));
        chains.put("A0+ decided / IllegalStateException / internal LiftFailure + OOM suppressed at the bottom (no LinkageError)",
                () -> new LiftFailure(id, "x", new IllegalStateException("s", internalBottom(true))));
        chains.put("B  decided / ExceptionInInitializerError / NullPointerException",
                () -> new LiftFailure(id, "x", new ExceptionInInitializerError(npe(false))));
        chains.put("B0 decided / NullPointerException (no Error)",
                () -> new LiftFailure(id, "x", npe(false)));
        chains.put("B+ decided / ExceptionInInitializerError / NullPointerException + OOM suppressed at the bottom",
                () -> new LiftFailure(id, "x", new ExceptionInInitializerError(npe(true))));
        chains.put("B0+ decided / NullPointerException + OOM suppressed at the bottom (no LinkageError)",
                () -> new LiftFailure(id, "x", npe(true)));
        chains.put("C  decided / VerifyError / StackOverflowError (an Error below the LinkageError)",
                () -> new LiftFailure(id, "x", new VerifyError("v").initCause(new StackOverflowError("so"))));
        chains.put("D  decided / NoClassDefFoundError / ThreadDeath (an Error that is no LinkageError below one)",
                () -> new LiftFailure(id, "x", new NoClassDefFoundError("n").initCause(new ThreadDeath())));
        for (var e : chains.entrySet()) {
            GoldenIr.Outcome u = GoldenIr.Outcome.todo(null, "assembler", "tests/fixtures/review/chain", Path.of("."), List.of());
            Supplier<Exception> m = e.getValue();
            GoldenIr.UnitExtraction x = () -> { throw (LiftFailure) m.get(); };
            String stop = G3Judge.show(z -> G3Judge.unit2(u, x, G3Judge.stopReading(u, "p.Bad", "CF2", List.of(id))));
            String real = G3Judge.show(z -> GoldenIr.unit(u, x));
            System.out.printf("%-110s | stop %-15s | ordinary %-17s%n", e.getKey(), G3Judge.code(stop), G3Judge.code(real));
        }
    }
}
