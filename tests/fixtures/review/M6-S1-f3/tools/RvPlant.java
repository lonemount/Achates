import java.lang.foreign.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.CountDownLatch;

/**
 * The reviewer's plants for M6-S1-f3 (docs/reviews/M6-S1-f3.md), compiled beside a copy of the helper that Table.java makes
 * by inserting RvPlant.init() before run and RvPlant.at(point) at the helper's label strings: "restrict" after "restrict self",
 * "step1" after "close inherited descriptors", "before3" before and "step3" after "close before execve" (on a helper with one
 * step, main's, "before3" is before its close and "step3" after it). RV_MODE picks the plant at run time; RV_FILE names the file
 * the plant opens. A planted thread is held by latches the exec'ing thread releases at a point and waits for: no timer.
 * Every buffer a planted thread touches is in the global arena (the helper's own MEMORY is confined to its main thread), and
 * every call site a thread uses after a step runs once before the helper's run (init), so it links nothing in the window.
 */
final class RvPlant {
    static final Arena SHARED = Arena.global();
    static String mode = "";
    static MemorySegment file, outside, denied, pair, filter, program, notification, addfd, response;
    static final CountDownLatch go1 = new CountDownLatch(1), done1 = new CountDownLatch(1);
    static final CountDownLatch go2 = new CountDownLatch(1), done2 = new CountDownLatch(1);
    static volatile Throwable failure;
    static volatile boolean flipping;
    static volatile long iterations;
    static long high = -1, saved = -1, outsideFd = -1;

    static long sys(long number, long... args) throws Throwable { return NativeDomain.require(NativeDomain.call(number, args), "rv syscall " + number); }
    static long open(MemorySegment path, long flags) throws Throwable { return sys(257, -100, path.address(), flags, 0); }
    static void dupTo(long fd, long target) throws Throwable { sys(33, fd, target); NativeDomain.close(fd); }
    static MemorySegment cstring(String value) { return SHARED.allocateUtf8String(value); }

    static void init() throws Throwable {
        mode = System.getenv().getOrDefault("RV_MODE", "");
        if (System.getenv("RV_FILE") != null) file = cstring(System.getenv("RV_FILE"));
        if (System.getenv("RV_OUTSIDE") != null) outside = cstring(System.getenv("RV_OUTSIDE"));
        if (System.getenv("RV_DENIED") != null) denied = cstring(System.getenv("RV_DENIED"));
        switch (mode) {
            case "restore1", "dup1", "before200", "high", "closed1", "after3-200" -> {
                if (mode.equals("high")) high = softLimit() - 1;
                thread("rv-outside", RvPlant::outsideAct);
            }
            case "churn" -> churnStart();
            case "p4", "p4-before" -> notifyStart();
            default -> {}
        }
    }
    static long softLimit() throws Exception {
        for (String line : Files.readAllLines(Path.of("/proc/self/limits")))
            if (line.startsWith("Max open files")) return Long.parseLong(line.substring(26).trim().split("\\s+")[0]);
        throw new IllegalStateException("no open-files limit");
    }
    interface Body { void run() throws Throwable; }
    static void thread(String name, Body body) {
        Thread thread = new Thread(() -> {
            try { body.run(); } catch (Throwable e) { failure = e; done1.countDown(); done2.countDown(); }
        }, name);
        thread.setDaemon(true); thread.start();
    }
    static void release(CountDownLatch go, CountDownLatch done, String what) throws Throwable {
        go.countDown(); done.await();
        if (failure != null) throw failure;
        System.err.println("rv: acted " + mode + " " + what);
    }

    /** The outside-domain thread: started before run, so it is outside the domain; each step waits for the exec'ing thread. */
    static void outsideAct() throws Throwable {
        go1.await();
        switch (mode) {
            case "restore1" -> {                       // 1 outside onto 1 before step 1; 2 after step 1, the old 1 put back
                saved = sys(32, 1); dupTo(open(file, 1), 1); done1.countDown();
                go2.await(); dupTo(saved, 1); done2.countDown(); return;
            }
            case "dup1" -> dupTo(open(file, 1), 1);    // RV_FILE onto 1, before step 1
            case "before200", "after3-200" -> dupTo(open(file, 0), 200);
            case "high" -> dupTo(open(file, 0), high);
            case "closed1" -> NativeDomain.close(1);
            default -> throw new IllegalStateException(mode);
        }
        done1.countDown();
    }

    /** The exec'ing thread's own open (inside the domain), and a thread it starts after step 1. */
    static void ownOpen(long target) throws Throwable { dupTo(open(file, 0), target); }

    /** Another thread outside the domain that makes descriptors without close-on-exec, by every call it can, for the whole run. */
    static void churnStart() throws Throwable {
        pair = SHARED.allocate(8, 4);
        saved = sys(32, 1); outsideFd = open(outside, 1);
        long[] ring = new long[48]; Arrays.fill(ring, -1);
        churnStep(ring, 0); churnStep(ring, 1); churnStep(ring, 2); churnStep(ring, 3);   // link every call site before run
        thread("rv-churn", () -> { for (long i = 4; ; i++) churnStep(ring, i); });
    }
    static void churnStep(long[] ring, long i) throws Throwable {
        int slot = (int)(i % ring.length);
        if (ring[slot] >= 0) { NativeDomain.call(3, ring[slot]); ring[slot] = -1; }
        long fd = switch ((int)(i % 4)) {
            case 0 -> NativeDomain.call(257, -100, denied.address(), 0, 0);                 // open, no O_CLOEXEC
            case 1 -> NativeDomain.call(293, pair.address(), 0) < 0 ? -1 : pair.get(ValueLayout.JAVA_INT, 0);   // pipe2, no flags
            case 2 -> NativeDomain.call(53, 1, 1, 0, pair.address()) < 0 ? -1 : pair.get(ValueLayout.JAVA_INT, 0); // socketpair
            default -> NativeDomain.call(290, 0, 0);                                         // eventfd2, no flags
        };
        if ((i % 4 == 1 || i % 4 == 2) && fd >= 0) NativeDomain.call(3, pair.get(ValueLayout.JAVA_INT, 4));
        if (fd >= 0) {
            // Every other one moves to 1000-1015, above every JVM descriptor (dup2 replaces what was there); the rest stay where
            // the kernel put them, in the ring, until their slot comes round: only this thread's own numbers are ever closed.
            if (i % 2 == 0 && NativeDomain.call(33, fd, 1000 + (i / 2) % 16) >= 0) NativeDomain.call(3, fd);
            else ring[slot] = fd;
        }
        if (flipping) NativeDomain.call(33, i % 2 == 0 ? outsideFd : saved, 1);
        iterations = i;
    }

    /**
     * (p4), U5 (ii): a thread outside the domain sets its own no_new_privs, attaches a filter that notifies on execve to every
     * thread (TSYNC), and serves the exec'ing thread's execve: ADDFD of the denied file at 203 without close-on-exec, then
     * CONTINUE. The form's row is NOT CLAIMED; this measures its cost on both helpers.
     */
    static void notifyStart() throws Throwable {
        filter = SHARED.allocate(32, 8);
        short[] code = {0x20, 0x15, 0x06, 0x06}; byte[] jt = {0, 0, 0, 0}, jf = {0, 1, 0, 0};
        int[] k = {0, 59, 0x7fc00000, 0x7fff0000};
        for (int i = 0; i < 4; i++) {
            filter.set(ValueLayout.JAVA_SHORT, i * 8L, code[i]); filter.set(ValueLayout.JAVA_BYTE, i * 8L + 2, jt[i]);
            filter.set(ValueLayout.JAVA_BYTE, i * 8L + 3, jf[i]); filter.set(ValueLayout.JAVA_INT, i * 8L + 4, k[i]);
        }
        program = SHARED.allocate(16, 8); program.set(ValueLayout.JAVA_SHORT, 0, (short)4); program.set(ValueLayout.ADDRESS, 8, filter);
        notification = SHARED.allocate(80, 8); addfd = SHARED.allocate(24, 8); response = SHARED.allocate(24, 8);
        fill(0, -1); fill(0, -1);                                                            // link the window's call sites
        thread("rv-notify", RvPlant::notifyAct);
    }
    static void fill(long id, long source) {
        notification.fill((byte)0);
        addfd.set(ValueLayout.JAVA_LONG, 0, id); addfd.set(ValueLayout.JAVA_INT, 8, 1);      // SECCOMP_ADDFD_FLAG_SETFD
        addfd.set(ValueLayout.JAVA_INT, 12, (int)source); addfd.set(ValueLayout.JAVA_INT, 16, 203); addfd.set(ValueLayout.JAVA_INT, 20, 0);
        response.set(ValueLayout.JAVA_LONG, 0, id); response.set(ValueLayout.JAVA_LONG, 8, 0);
        response.set(ValueLayout.JAVA_INT, 16, 0); response.set(ValueLayout.JAVA_INT, 20, 1); // SECCOMP_USER_NOTIF_FLAG_CONTINUE
        if (notification.get(ValueLayout.JAVA_LONG, 0) != 0) throw new IllegalStateException();
    }
    static void notifyAct() throws Throwable {
        go1.await();
        sys(157, 38, 1, 0, 0, 0);
        long listener = sys(317, 1, 8 | 1 | 16, program.address());   // NEW_LISTENER | TSYNC | TSYNC_ESRCH
        long source = open(file, 0);
        done1.countDown();
        fill(0, source);
        sys(16, listener, 0xC0502100L, notification.address());        // SECCOMP_IOCTL_NOTIF_RECV
        long id = notification.get(ValueLayout.JAVA_LONG, 0);
        fill(id, source);
        sys(16, listener, 0x40182103L, addfd.address());                // SECCOMP_IOCTL_NOTIF_ADDFD
        sys(16, listener, 0xC0182101L, response.address());             // SECCOMP_IOCTL_NOTIF_SEND
    }

    static void at(String point) throws Throwable {
        switch (mode + "@" + point) {
            case "restore1@restrict", "dup1@restrict", "before200@restrict", "high@restrict", "closed1@restrict", "p4-before@restrict" ->
                    release(go1, done1, point);
            case "restore1@step1" -> release(go2, done2, point);
            case "after3-200@step3", "p4@step1" -> release(go1, done1, point);
            case "own-between@before3" -> { ownOpen(202); System.err.println("rv: acted " + mode + " " + point); }
            case "p8@step1" -> thread("rv-child", () -> { go1.await(); ownOpen(201); done1.countDown(); });
            case "p8@step3" -> release(go1, done1, point);
            case "churn@restrict" -> { flipping = true; System.err.println("rv: churn flips 1 from " + iterations); }
            case "churn@step3" -> System.err.println("rv: churn at step 3, " + iterations);
            default -> {}
        }
    }
}
