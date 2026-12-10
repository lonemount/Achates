package achates.lift;

import java.util.Collections;
import java.util.IdentityHashMap;
import java.util.Set;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.Analyzer;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.Frame;
import org.objectweb.asm.tree.analysis.Interpreter;
import org.objectweb.asm.tree.analysis.Value;

/**
 * J7 of M5-T2-f1 ({@code docs/ir-spec.md} L41): the work and memory of a method's analyses are a function of its bytes, under limits
 * the text states. Before the first analysis of a method that steps 1 and 2 let through, its size V(m) = (N + 1)(L + 1) is at most
 * V_L, where N counts the nodes of its instruction list and L is max_locals + max_stack. From then on two counts are shared by its
 * analyses (L1's analysis with L36's question in it, its check against the StackMapTable, the type rows with their exception walk,
 * and L38's flow) and the passes of step 3 whose work is superlinear in N or L (L19(d)'s ranges, the structurer's dominators and
 * climbs): A, one per value that a frame makes, copies or merges, one per instruction an analysis executes and one per unit of such
 * a pass, at most M_A;
 * and H, one per class that a walk over the class path visits for them, at most M_H, counted as the walk is written (a memo makes
 * the work smaller, never the count). Past a limit the method is a failure of the tool, with its id and the limit's name: never a
 * reason. The meter of a method is the analysis thread's (J1) while its analyses run, and no other method's.
 */
final class Meter {
    /** V_L = 2^25: the values of frames that one analysis of a method may keep. */
    static final long V_LIMIT = 1L << 25;
    /** M_A = 2^30. */
    static final long A_LIMIT = 1L << 30;
    /** M_H = 2^24. */
    static final long H_LIMIT = 1L << 24;

    private static final ThreadLocal<Meter> CURRENT = new ThreadLocal<>();
    /** What an analysis counts into outside step 3 (a module test that asks one directly): nothing, with no limit. */
    private static final Meter NONE = new Meter(null);

    private final String id;
    private long a;
    private long h;

    private Meter(String id) {
        this.id = id;
    }

    /** V(m) = (N + 1)(L + 1), from the method's code as the reader holds it. */
    static long size(MethodNode mn) {
        return (mn.instructions.size() + 1L) * ((long) mn.maxLocals + mn.maxStack + 1L);
    }

    /**
     * The meter of the method {@code id} for its analyses, on this thread, after V(m) is checked: before any analysis makes a frame.
     * {@link #stop} ends it.
     */
    static Meter start(String id, MethodNode mn) throws LiftFailure {
        long v = size(mn);
        if (v > V_LIMIT) {
            throw new LiftFailure(id, "J7: the method's size V(m) = (N + 1)(L + 1) = " + v + " passes V_L = 2^25 (N = "
                    + mn.instructions.size() + " nodes, L = " + mn.maxLocals + " + " + mn.maxStack + "), before any analysis");
        }
        if (CURRENT.get() != null) {
            throw new IllegalStateException("a method's meter is already running on this thread");
        }
        Meter meter = new Meter(id);
        CURRENT.set(meter);
        return meter;
    }

    void stop() {
        CURRENT.remove();
    }

    /**
     * This method's meter on this thread again, with its counts, for the part of its step 3 that runs after the lifter's own (the
     * structurer that {@code liftDocument} is given); {@link #stop} ends it. One meter at a time, as for {@link #start}.
     */
    void resume() {
        if (CURRENT.get() != null) {
            throw new IllegalStateException("a method's meter is already running on this thread");
        }
        CURRENT.set(this);
    }

    /** The meter of the method whose analyses run on this thread, or one that counts nothing. */
    static Meter current() {
        Meter m = CURRENT.get();
        return m == null ? NONE : m;
    }

    long values() {
        return a;
    }

    long walks() {
        return h;
    }

    /** A frame operation of {@code n} values, or {@code n} instructions executed. */
    void work(long n) {
        if (id == null) {
            return;
        }
        a += n;
        if (a > A_LIMIT) {
            throw new Exceeded(new LiftFailure(id, "J7: the method's analyses pass M_A = 2^30 (" + a
                    + "): each value that a frame makes, copies or merges, each instruction executed and each unit of a superlinear pass counts one"));
        }
    }

    /**
     * {@code n} units of a pass of step 3 whose work is superlinear in N or L (J2's audit: L19(d)'s ranges, the structurer's
     * dominators and climbs), in A of the method whose meter runs on this thread, if any.
     */
    static void counted(long n) {
        Meter m = CURRENT.get();
        if (m != null) {
            m.work(n);
        }
    }

    /** {@code n} classes that a walk over the class path visits for the analyses of the method on this thread, if any. */
    static void visited(long n) {
        Meter m = CURRENT.get();
        if (m == null) {
            return;
        }
        m.h += n;
        if (m.h > H_LIMIT) {
            throw new Exceeded(new LiftFailure(m.id, "J7: the walks of the method's analyses visit more than M_H = 2^24 classes ("
                    + m.h + ")"));
        }
    }

    /** A count past its limit, thrown from inside an analysis (ASM's callbacks declare no checked exception) and unwrapped by {@link #failure}. */
    static final class Exceeded extends RuntimeException {
        @java.io.Serial private static final long serialVersionUID = 1L;
        final transient LiftFailure failure;

        Exceeded(LiftFailure failure) {
            super(failure.getMessage());
            this.failure = failure;
        }
    }

    /** The limit's failure in {@code thrown}'s causes, or null: an analysis wraps what its interpreter throws. */
    static LiftFailure failure(Throwable thrown) {
        Set<Throwable> seen = Collections.newSetFromMap(new IdentityHashMap<>());
        for (Throwable t = thrown; t != null && seen.add(t); t = t.getCause()) {
            if (t instanceof Exceeded e) {
                return e.failure;
            }
        }
        return null;
    }

    /** ASM's analyzer with frames that count into {@code meter}. */
    static final class MeteredAnalyzer<V extends Value> extends Analyzer<V> {
        private final Meter meter;

        MeteredAnalyzer(Interpreter<V> interpreter, Meter meter) {
            super(interpreter);
            this.meter = meter;
        }

        @Override
        protected Frame<V> newFrame(int numLocals, int numStack) {
            return new MeteredFrame<>(meter, numLocals, numStack);
        }

        @Override
        protected Frame<V> newFrame(Frame<? extends V> frame) {
            return new MeteredFrame<>(meter, frame);
        }
    }

    /**
     * A frame of ASM's that counts each operation: making it (its size), {@code init}'s copy (its size), each {@code merge} (its size)
     * and each {@code execute} (one). The copy constructor calls {@code init} before this class's fields are set, so that call is
     * counted once, by the constructor.
     */
    static final class MeteredFrame<V extends Value> extends Frame<V> {
        private final Meter meter;

        MeteredFrame(Meter meter, int numLocals, int numStack) {
            super(numLocals, numStack);
            this.meter = meter;
            meter.work((long) numLocals + numStack);
        }

        MeteredFrame(Meter meter, Frame<? extends V> frame) {
            super(frame);
            this.meter = meter;
            meter.work(size());
        }

        private long size() {
            return (long) getLocals() + getMaxStackSize();
        }

        @Override
        public Frame<V> init(Frame<? extends V> frame) {
            if (meter != null) {
                meter.work(size());
            }
            return super.init(frame);
        }

        @Override
        public boolean merge(Frame<? extends V> frame, Interpreter<V> interpreter) throws AnalyzerException {
            meter.work(size());
            return super.merge(frame, interpreter);
        }

        @Override
        public boolean merge(Frame<? extends V> frame, boolean[] localsUsed) {
            meter.work(size());
            return super.merge(frame, localsUsed);
        }

        @Override
        public void execute(AbstractInsnNode insn, Interpreter<V> interpreter) throws AnalyzerException {
            meter.work(1);
            super.execute(insn, interpreter);
        }
    }
}
