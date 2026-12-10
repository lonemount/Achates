package achates.lift;

import java.io.IOException;
import java.util.Collection;
import java.util.Objects;

/**
 * J1 of M5-T2-f1 ({@code docs/ir-spec.md} L41): each public entry of the lifter runs its work on a new thread whose stack is S, and
 * waits for it with no time limit; an entry called on that thread runs there. The work starts at the base of a thread of a fixed
 * size, so the caller's depth, {@code -Xss} and the launcher are not inputs, and J2 and J3 bound how deep it goes. The thread
 * inherits no inheritable thread local. A {@link VirtualMachineError} that ends the work, and one in starting or waiting for the
 * thread, is the tool's (J4): a {@link LiftFailure#internal} with the entry's id, never retried. An interrupted wait is the tool's
 * too: the caller's interrupt status is kept, and no document is given.
 */
final class AnalysisThread {
    private AnalysisThread() {}

    /** S = 256 MiB (J3): address space reserved for the thread; only the pages its work touches are committed. */
    static final long STACK_BYTES = 256L << 20;

    /** An entry's work, with the exceptions of the entry: {@code E} is what {@link Lifter#liftDocument}'s structurer throws. */
    @FunctionalInterface
    interface Work<T, E extends Exception> {
        T run() throws EntryException, LiftFailure, IOException, E;
    }

    private static final class Worker extends Thread {
        private final Work<?, ?> work;
        private Object result;
        private Throwable failure;

        Worker(Work<?, ?> work, long stackBytes) {
            super(null, null, "achates-lift", stackBytes, false);
            this.work = work;
        }

        @Override
        public void run() {
            try {
                result = work.run();
            } catch (Throwable thrown) {
                failure = thrown; // the caller reads it after join, which publishes it
            }
        }
    }

    /** True on an analysis thread: an entry called there runs where it is. */
    static boolean onAnalysisThread() {
        return Thread.currentThread() instanceof Worker;
    }

    /** The id that names a run of {@code entries} in a failure of its own thread: the least entry, by 2.2's order. */
    static String label(Collection<String> entries) {
        return entries.stream().filter(Objects::nonNull).min(MethodIds::compareUtf8).orElse("(no entry)");
    }

    /** {@code work} on a new analysis thread, or here when this is one already. {@code id} names the run in a failure of the thread. */
    static <T, E extends Exception> T run(String id, Work<T, E> work) throws EntryException, LiftFailure, IOException, E {
        return run(id, STACK_BYTES, work);
    }

    /**
     * {@link #run(String, Work)} on a thread of {@code stackBytes}: for J3's measurement of the stack an input needs and the tests that
     * a walk needs none ({@code docs/notes/m5-t2-f1.md}); every entry of the lifter runs on S.
     */
    @SuppressWarnings("unchecked")
    static <T, E extends Exception> T run(String id, long stackBytes, Work<T, E> work) throws EntryException, LiftFailure, IOException, E {
        if (onAnalysisThread()) {
            return work.run();
        }
        Worker worker = new Worker(work, stackBytes);
        try {
            if (Thread.currentThread().isInterrupted()) {
                throw new InterruptedException("interrupted before the analysis thread started");
            }
            worker.start();
            worker.join();
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw LiftFailure.internal(id, "interrupted while waiting for the analysis thread", e);
        } catch (VirtualMachineError e) {
            throw LiftFailure.internal(id, "VM failure starting or waiting for the analysis thread: " + e, e);
        }
        Throwable thrown = worker.failure;
        if (thrown == null) {
            return (T) worker.result;
        }
        if (thrown instanceof VirtualMachineError e) {
            throw LiftFailure.internal(id, "internal error: " + e, e);
        }
        if (thrown instanceof EntryException e) { throw e; }
        if (thrown instanceof LiftFailure e) { throw e; }
        if (thrown instanceof IOException e) { throw e; }
        if (thrown instanceof RuntimeException e) { throw e; }
        if (thrown instanceof Error e) { throw e; }
        throw (E) thrown; // the work's own checked exception: the only other kind Work.run declares
    }
}
