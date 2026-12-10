package achates.cli;

import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.concurrent.Future;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.function.Function;

/**
 * Runs the independent units of a command side by side on the cores the container has (the extraction of a fixture under a compiler, the emission of a pack).
 * The results come back in the order of the items, so the output of a command is the one a single thread would have written.
 */
final class Parallel {
    private Parallel() {}

    /** The most threads one command starts: what {@link Runtime#availableProcessors} says (the container's quota, not the host's cores), at most eight. */
    static int threads() {
        return Math.max(1, Math.min(8, Runtime.getRuntime().availableProcessors()));
    }

    /** {@code f} of each item, in the order of {@code items}; a runtime exception or an error of {@code f} is rethrown as it is. */
    static <T, R> List<R> map(List<T> items, Function<T, R> f) {
        return map(items, f, threads());
    }

    static <T, R> List<R> map(List<T> items, Function<T, R> f, int threads) {
        List<R> out = new ArrayList<>(items.size());
        if (threads <= 1 || items.size() <= 1) {
            for (T item : items) {
                out.add(f.apply(item));
            }
            return out;
        }
        AtomicInteger n = new AtomicInteger();
        ExecutorService pool = Executors.newFixedThreadPool(Math.min(threads, items.size()), r -> {
            Thread t = new Thread(r, "achates-parallel-" + n.incrementAndGet());
            t.setDaemon(true);
            return t;
        });
        try {
            List<Future<R>> futures = new ArrayList<>(items.size());
            for (T item : items) {
                futures.add(pool.submit(() -> f.apply(item)));
            }
            for (Future<R> future : futures) {
                out.add(future.get());
            }
            return out;
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new IllegalStateException("interrupted", e);
        } catch (ExecutionException e) {
            if (e.getCause() instanceof RuntimeException re) {
                throw re;
            }
            if (e.getCause() instanceof Error err) {
                throw err;
            }
            throw new IllegalStateException(e.getCause());
        } finally {
            pool.shutdownNow();
        }
    }
}
