import java.io.*;
import java.lang.foreign.*;
import java.lang.invoke.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;

/**
 * M6-flake-f1 review probe (docs/reviews/M6-flake-f1.md): mutation/NativeDomain.java's errno is the calling thread's own,
 * captured at each syscall downcall before control returns to Java; errno() reads only that saved state. Default package,
 * compiled beside the trace units as MutationNativeTraceTest compiles them. Usage: Errno <scratch directory>.
 */
public final class Errno {
    static int failures = 0;
    static void check(boolean ok, String what) { System.out.println((ok ? "   ok   " : "   FAIL ") + what); if (!ok) failures++; }

    // This probe's own clobbers of libc's errno, each between a NativeDomain.call and the NativeDomain.errno() that reads it.
    static final Linker L = Linker.nativeLinker();
    static final MethodHandle CLOSE = L.downcallHandle(L.defaultLookup().find("close").orElseThrow(),
            FunctionDescriptor.of(ValueLayout.JAVA_INT, ValueLayout.JAVA_INT));
    static final MethodHandle ERRNO_LOCATION = L.downcallHandle(L.defaultLookup().find("__errno_location").orElseThrow(),
            FunctionDescriptor.of(ValueLayout.ADDRESS));
    static MemorySegment libcErrno() throws Throwable { return ((MemorySegment) ERRNO_LOCATION.invokeExact()).reinterpret(4); }
    static Path missing;
    static final String[] CLOBBERS = {"a close(-1) downcall (libc errno EBADF 9)", "the JVM's own stat of a missing path (ENOENT 2)",
            "a write of 77 into *__errno_location()"};
    static void clobber(int which) throws Throwable {
        switch (which) {
            case 0 -> { if ((int) CLOSE.invokeExact(-1) != -1) throw new AssertionError("close(-1) succeeded"); }
            case 1 -> { if (Files.exists(missing) || Files.isDirectory(missing)) throw new AssertionError("missing path exists"); }
            case 2 -> libcErrno().set(ValueLayout.JAVA_INT, 0, 77);
            default -> throw new IllegalArgumentException();
        }
    }

    // One failing syscall per arity, each with its own errno (Linux x86-64); none of the values is a clobber's (9, 2, 77).
    static long root;   // "/" in a shared arena: any thread may pass it
    static final int[] EXPECT = {38, 16, 3, 97, 21, 22, 38};
    static final String[] NAME = {"syscall(-1): ENOSYS", "rmdir(\"/\"): EBUSY", "kill(2147483647, 0): ESRCH", "socket(-1, 0, 0): EAFNOSUPPORT",
            "openat(AT_FDCWD, \"/\", O_WRONLY, 0): EISDIR", "prctl(-1, 0, 0, 0, 0): EINVAL", "futex(0, 0xffff, 0, 0, 0, 0): ENOSYS"};
    static long fail(int arity) throws Throwable {
        return switch (arity) {
            case 0 -> NativeDomain.call(-1);
            case 1 -> NativeDomain.call(84, root);
            case 2 -> NativeDomain.call(62, 2147483647L, 0);
            case 3 -> NativeDomain.call(41, -1, 0, 0);
            case 4 -> NativeDomain.call(257, -100, root, 1, 0);
            case 5 -> NativeDomain.call(157, -1, 0, 0, 0, 0);
            case 6 -> NativeDomain.call(202, 0, 0xffff, 0, 0, 0, 0);
            default -> throw new IllegalArgumentException("arity " + arity);
        };
    }

    public static void main(String[] args) throws Throwable {
        Path scratch = Path.of(args[0]).toAbsolutePath();
        missing = scratch.resolve("no-such-entry");
        root = Arena.ofShared().allocateUtf8String("/").address();
        System.out.println("== 1. every arity's downcall takes a capture segment first");
        shapes();
        System.out.println("== 2. each arity's own errno survives a clobber of libc's errno before errno() and require");
        arities();
        System.out.println("== 3. each Java thread owns its state");
        interleaved();
        freshThread();
        concurrent();
        System.out.println("== 4. the state survives collections and finished threads");
        survivesCollection();
        System.out.println("== 5. the failing site's call: readlinkat of a cwd deeper than PATH_MAX");
        deepCwd(scratch);
        System.out.println("== 6. NativeTrace.unreadable keeps the primary error across its diagnostic stat");
        unreadable(scratch);
        System.out.println(failures == 0 ? "Errno: all ok" : "Errno: " + failures + " FAIL");
        System.exit(failures == 0 ? 0 : 1);
    }

    static void shapes() {
        for (int n = 0; n <= 6; n++) {
            MethodType want = MethodType.methodType(long.class, MemorySegment.class);
            for (int i = 0; i <= n; i++) want = want.appendParameterTypes(long.class);
            MethodType got = NativeDomain.CALL[n].type();
            check(want.equals(got), "arity " + n + ": " + got);
        }
    }

    static void arities() throws Throwable {
        for (int n = 0; n <= 6; n++) {
            for (int c = 0; c < CLOBBERS.length; c++) {
                long result = fail(n);
                check(result == -1, "arity " + n + " " + NAME[n] + " fails: " + result);
                clobber(c);
                int libc = libcErrno().get(ValueLayout.JAVA_INT, 0);
                int saved = NativeDomain.errno();
                check(libc != EXPECT[n], "arity " + n + ": " + CLOBBERS[c] + " changed libc's errno to " + libc);
                check(saved == EXPECT[n], "arity " + n + ": errno() is the call's own " + EXPECT[n] + ": " + saved);
                String message;
                try { NativeDomain.require(-1, "review-op"); message = "<accepted -1>"; }
                catch (IOException stop) { message = stop.getMessage(); }
                check(message.equals("review-op: errno " + EXPECT[n]), "arity " + n + ": require's message: " + message);
            }
        }
    }

    static void interleaved() throws Throwable {
        var step = new CountDownLatch[]{new CountDownLatch(1), new CountDownLatch(1), new CountDownLatch(1)};
        var workerSaw = new AtomicInteger(-1);
        var failure = new AtomicReference<Throwable>();
        Thread worker = new Thread(() -> {
            try {
                step[0].await();
                if (NativeDomain.call(3, -1) != -1) throw new AssertionError("close(-1) succeeded");
                step[1].countDown();
                step[2].await();
                workerSaw.set(NativeDomain.errno());
            } catch (Throwable problem) { failure.set(problem); step[1].countDown(); }
        });
        worker.start();
        check(NativeDomain.call(-1) == -1, "main: syscall(-1) fails");
        step[0].countDown(); step[1].await();
        int mainSaw = NativeDomain.errno();
        step[2].countDown(); worker.join();
        if (failure.get() != null) throw failure.get();
        check(mainSaw == 38, "main's errno() with the worker's close(-1) between its call and its read: " + mainSaw);
        check(workerSaw.get() == 9, "worker's errno() with main's read between its call and its read: " + workerSaw.get());
    }

    static void freshThread() throws Throwable {
        check(NativeDomain.call(-1) == -1, "main: syscall(-1) fails");
        var saw = new AtomicInteger(-1);
        var failure = new AtomicReference<Throwable>();
        Thread fresh = new Thread(() -> { try { saw.set(NativeDomain.errno()); } catch (Throwable problem) { failure.set(problem); } });
        fresh.start(); fresh.join();
        if (failure.get() != null) throw failure.get();
        check(saw.get() != 38 && saw.get() != 9, "a thread that made no call does not read another thread's errno: " + saw.get());
        check(NativeDomain.errno() == 38, "main's errno() after the fresh thread's read: " + NativeDomain.errno());
    }

    static void concurrent() throws Throwable {
        int threads = 8, rounds = 200;
        var barrier = new CyclicBarrier(threads);
        var wrong = new ConcurrentLinkedQueue<String>();
        List<Thread> all = new ArrayList<>();
        for (int t = 0; t < threads; t++) {
            int kind = t % EXPECT.length;
            Thread thread = new Thread(() -> {
                try {
                    for (int r = 0; r < rounds; r++) {
                        if (fail(kind) != -1) wrong.add("kind " + kind + " round " + r + ": the call succeeded");
                        barrier.await();
                        int saw = NativeDomain.errno();
                        if (saw != EXPECT[kind]) wrong.add("kind " + kind + " round " + r + ": errno() " + saw + ", not " + EXPECT[kind]);
                        barrier.await();
                    }
                } catch (Throwable problem) { wrong.add("kind " + kind + ": " + problem); }
            });
            all.add(thread); thread.start();
        }
        for (Thread thread : all) thread.join();
        check(wrong.isEmpty(), threads + " threads x " + rounds + " rounds, every call before every read: " + wrong.size() + " wrong"
                + (wrong.isEmpty() ? "" : "; first: " + wrong.peek()));
    }

    static void survivesCollection() throws Throwable {
        check(NativeDomain.call(-1) == -1, "main: syscall(-1) fails");
        for (int i = 0; i < 3; i++) {
            byte[][] garbage = new byte[64][];
            for (int j = 0; j < garbage.length; j++) garbage[j] = new byte[1 << 20];
            System.gc();
        }
        check(NativeDomain.errno() == 38, "after 192 MB of garbage and three collections: " + NativeDomain.errno());
        var failure = new AtomicReference<Throwable>();
        for (int i = 0; i < 300; i++) {
            Thread brief = new Thread(() -> {
                try { if (NativeDomain.call(3, -1) != -1 || NativeDomain.errno() != 9) failure.set(new AssertionError("brief thread's close(-1)")); }
                catch (Throwable problem) { failure.set(problem); }
            });
            brief.start(); brief.join();
        }
        if (failure.get() != null) throw failure.get();
        System.gc(); System.runFinalization(); System.gc();
        check(NativeDomain.errno() == 38, "after 300 finished threads, each with its own state, and more collections: " + NativeDomain.errno());
    }

    static void deepCwd(Path scratch) throws Throwable {
        // The T-self-cwd tracee's cwd was 22 directories of 200 bytes: readlink of /proc/<pid>/cwd gives ENAMETOOLONG (36), the
        // tolerated errno at NativeTrace.link. Here 23 components, below the scratch, made and entered one at a time (the whole
        // path is longer than any single mkdir accepts).
        MemorySegment back = NativeDomain.path(scratch);
        try (var arena = Arena.ofConfined()) {
            MemorySegment component = arena.allocateUtf8String("d".repeat(200));
            NativeDomain.require(NativeDomain.call(80, back.address()), "chdir scratch");
            for (int i = 0; i < 23; i++) {
                NativeDomain.require(NativeDomain.call(83, component.address(), 0700), "mkdir component " + i);
                NativeDomain.require(NativeDomain.call(80, component.address()), "chdir component " + i);
            }
            MemorySegment link = arena.allocateUtf8String("/proc/self/cwd"), buffer = arena.allocate(65536, 1);
            for (int c = 0; c < CLOBBERS.length; c++) {
                long count = NativeDomain.call(267, -100, link.address(), buffer.address(), buffer.byteSize());
                check(count == -1, "readlinkat(AT_FDCWD, /proc/self/cwd) of a cwd deeper than PATH_MAX fails: " + count);
                clobber(c);
                int saved = NativeDomain.errno();
                check(saved == 36, "ENAMETOOLONG kept after " + CLOBBERS[c] + ": " + saved);
            }
        } finally { NativeDomain.require(NativeDomain.call(80, back.address()), "chdir back"); }
    }

    static void unreadable(Path scratch) throws Throwable {
        var trace = new NativeTrace(new BufferedWriter(new StringWriter()), scratch.resolve("record"));
        long pid = 4194305L;   // above the kernel's pid ceiling (4194304): /proc/<pid>/fd cannot exist, so the diagnostic stat fails on its own
        check(NativeDomain.call(-1) == -1, "main: syscall(-1) fails (the thread's saved errno is 38, not the stop's 36)");
        IOException stop = trace.unreadable(pid, "readlink /proc/" + pid + "/cwd", 36);
        String want = "pid=" + pid + " command=<unattributed> read=readlink /proc/" + pid + "/cwd errno=36 fd-owner=unreadable(errno 2)";
        check(stop.getMessage().equals(want), "the stop's message: " + stop.getMessage());
    }
}
