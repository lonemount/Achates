package review;

import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Crash injection without touching the product's code: {@link Child} puts {@code Hooks.hit("<class>.<method>")} at the entry of
 * the methods it is told to, and a check arms a key with a throwable. The armed throwable is thrown once, at the first hit after
 * {@code skip} hits, as the callee itself would throw it (a checked one too); then the key is disarmed. Loaded by the application
 * loader, so every child loader's classes share it.
 */
public final class Hooks {
    private Hooks() {}

    private record Armed(Throwable thrown, int skip, java.util.concurrent.CountDownLatch gate, Thread holder) {}

    /** Forced order (M8-T8e; tools/forced/forced.sh only, never the gate): a structurer worker started under a hold that is late at its hook. */
    private static volatile Thread late;
    static void nap() { try { Thread.sleep(1); } catch (InterruptedException e) { Thread.currentThread().interrupt(); } }

    private static final Map<String, Armed> ARMED = new ConcurrentHashMap<>();
    private static final Map<String, AtomicInteger> HITS = new ConcurrentHashMap<>();

    public static void arm(String key, Throwable thrown) { arm(key, thrown, 0); }

    public static void arm(String key, Throwable thrown, int skip) {
        if (!Child.hooked(key)) { throw new IllegalArgumentException("no hook at " + key + " (Child.HOOKS)"); }
        HITS.remove(key);
        ARMED.put(key, new Armed(thrown, skip, null, null));
    }

    /**
     * The callee waits at its entry until {@code gate} opens (once), then runs on: a worker kept alive while its caller's wait is
     * interrupted, so the interruption is met whatever the threads' timing.
     */
    public static void hold(String key, java.util.concurrent.CountDownLatch gate) {
        if (!Child.hooked(key)) { throw new IllegalArgumentException("no hook at " + key + " (Child.HOOKS)"); }
        HITS.remove(key);
        ARMED.put(key, new Armed(null, 0, gate, Thread.currentThread()));
    }

    /** Disarms every key and forgets the counts. */
    public static void reset() { ARMED.clear(); HITS.clear(); }

    public static int hits(String key) {
        AtomicInteger n = HITS.get(key);
        return n == null ? 0 : n.get();
    }

    /** Whether an armed key has thrown (it is disarmed when it throws). */
    public static boolean fired(String key) { return !ARMED.containsKey(key) && HITS.containsKey(key); }

    public static void hit(String key) {
        Armed at = ARMED.get(key);
        boolean forced = at != null && at.gate() != null && Thread.currentThread() != at.holder()
                && Thread.currentThread().getName().equals("achates-structure");
        if (forced) {
            // The worker reaches its hook only after the check that started it has ended, and then only when the key is armed
            // again by a later check (or after 3 s): the order a loaded host can give.
            late = Thread.currentThread();
            boolean intr = false;
            while (true) { try { at.holder().join(); break; } catch (InterruptedException e) { intr = true; } }
            long end = System.nanoTime() + 3_000_000_000L;
            while (System.nanoTime() < end) { Armed now = ARMED.get(key); if (now != null && now != at) { break; } nap(); }
            System.err.println("forced: a late worker at " + key + " meets " + describe(ARMED.get(key), at));
            if (intr) { Thread.currentThread().interrupt(); }
        } else {
            while (late != null && late != Thread.currentThread()) { nap(); }
        }
        try {
            hitNow(key);
        } finally {
            if (forced) { late = null; }
        }
    }

    static String describe(Armed now, Armed at) {
        return now == null ? "nothing armed" : now == at ? "its own hold" : now.gate() != null ? "another hold" : "the armed " + now.thrown();
    }

    static void hitNow(String key) {
        int n = HITS.computeIfAbsent(key, k -> new AtomicInteger()).incrementAndGet();
        Armed a = ARMED.get(key);
        if (a != null && n > a.skip() && ARMED.remove(key, a)) {
            if (a.gate() != null) {
                boolean interrupted = false;
                while (true) {
                    try { a.gate().await(); break; } catch (InterruptedException e) { interrupted = true; }
                }
                if (interrupted) { Thread.currentThread().interrupt(); }
                return;
            }
            Hooks.<RuntimeException>sneaky(a.thrown());
        }
    }

    @SuppressWarnings("unchecked")
    public static <T extends Throwable> void sneaky(Throwable t) throws T { throw (T) t; }
}
