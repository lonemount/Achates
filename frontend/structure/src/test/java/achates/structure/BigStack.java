package achates.structure;

import java.util.concurrent.atomic.AtomicReference;

/** Runs a test body on a thread with a stack for a nest of thousands of levels (the tests' own recursions, as the structurer's, the validator's and the interpreters'). */
final class BigStack {
    private BigStack() {}

    interface Body {
        void run() throws Exception;
    }

    static void run(Body body) throws Exception {
        AtomicReference<Throwable> failure = new AtomicReference<>();
        Thread t = new Thread(null, () -> {
            try {
                body.run();
            } catch (Throwable e) {
                failure.set(e);
            }
        }, "big-stack-test", 512L << 20);
        t.start();
        t.join();
        Throwable f = failure.get();
        if (f instanceof Exception e) {
            throw e;
        } else if (f instanceof Error e) {
            throw e;
        }
    }
}
