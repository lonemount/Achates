package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** Reviewer step 2, round 2 (M5-mutdeep-f2), Б3's T plant: a refused read beneath the tracee's own literal, reached through
 *  /proc/thread-self (F42's way, which the head before Б3 read as the tracee's own state and stopped T on). A fast test outside
 *  MutationNativeTraceTest, run in its own T series and removed after. Its one child makes a working directory deeper than PATH_MAX
 *  (its cwd link a literal, Y1), a mode-000 directory in it, and opens /proc/thread-self/cwd/denied/x from the leader and from a second
 *  platform thread; each open is refused (EACCES) and printed as the row Z3 expects (red-unnamed, openat, refused, the path beneath
 *  the literal as the walk names it: /proc/<tgid>/task/<tid>/cwd/denied/x), drawn from the child's own numbers, never from the trace.
 *  Under the head before Б3, T stops instead (X3's stop beneath task/<tid>): the series then has no rows to compare.
 *  Compile and starts by Θ1/Θ2: explicit absolute --class-path/--source-path naming one new empty directory, -d and the source beneath
 *  this test's scratch; the child names its own scratch directory and cleans its deep path itself. */
@Tag("fast")
class PlantRv2LTest {
    @TempDir Path scratch;
    static final String SOURCE = """
import java.lang.foreign.*;
import java.lang.invoke.*;
import java.nio.charset.StandardCharsets;
import java.util.*;

/** Б3's T plant stand-in: two refused opens beneath a long-cwd literal through /proc/thread-self, one per thread. */
public final class LCalls {
    static final Linker LINKER = Linker.nativeLinker();
    static final MethodHandle[] CALL = new MethodHandle[7];
    static final MethodHandle ERRNO;
    static {
        var symbols = LINKER.defaultLookup(); var syscall = symbols.find("syscall").orElseThrow();
        for (int n = 0; n <= 6; n++) {
            MemoryLayout[] args = new MemoryLayout[n + 1]; Arrays.fill(args, ValueLayout.JAVA_LONG);
            CALL[n] = LINKER.downcallHandle(syscall, FunctionDescriptor.of(ValueLayout.JAVA_LONG, args), Linker.Option.firstVariadicArg(1));
        }
        ERRNO = LINKER.downcallHandle(symbols.find("__errno_location").orElseThrow(), FunctionDescriptor.of(ValueLayout.ADDRESS));
    }
    static final Arena MEMORY = Arena.ofShared();
    static long sys(long n, long... a) throws Throwable {
        return switch (a.length) {
            case 0 -> (long) CALL[0].invokeExact(n);
            case 1 -> (long) CALL[1].invokeExact(n, a[0]);
            case 2 -> (long) CALL[2].invokeExact(n, a[0], a[1]);
            case 3 -> (long) CALL[3].invokeExact(n, a[0], a[1], a[2]);
            case 4 -> (long) CALL[4].invokeExact(n, a[0], a[1], a[2], a[3]);
            default -> throw new IllegalArgumentException();
        };
    }
    static long result(long value) throws Throwable {
        return value >= 0 ? value : -((MemorySegment) ERRNO.invokeExact()).reinterpret(4).get(ValueLayout.JAVA_INT, 0);
    }
    static long str(String s) { return MEMORY.allocateUtf8String(s).address(); }
    static String uri(String path) {
        StringBuilder out = new StringBuilder("file://");
        for (byte b : path.getBytes(StandardCharsets.UTF_8)) {
            int c = b & 255;
            if (c == '/' || c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z' || c >= '0' && c <= '9' || c == '-' || c == '_' || c == '.' || c == '~') out.append((char) c);
            else out.append('%').append(Character.forDigit(c >> 4, 16)).append(Character.forDigit(c & 15, 16));
        }
        return out.toString();
    }
    static void ok(long value, String what) { if (value < 0) throw new IllegalStateException(what + " errno " + -value); }
    /** One refused open of /proc/thread-self/cwd/denied/x from the calling thread; prints the row Z3 expects from this thread's tid. */
    static void attempt(long tgid, String who) throws Throwable {
        long tid = sys(186);
        long r = result(sys(257, -100L, str("/proc/thread-self/cwd/denied/x"), 0L, 0L));
        System.out.println("Z3-EXPECTED\\tred-unnamed\\topenat\\t0\\t" + (r < 0 ? "refused" : "opened") + "\\t" + uri("/proc/" + tgid + "/task/" + tid + "/cwd/denied/x"));
        System.out.println("L-plant\\t" + who + "\\ttid " + tid + "\\tresult " + r); System.out.flush();
        if (r != -13) throw new IllegalStateException(who + ": open gave " + r + ", not EACCES");
    }
    public static void main(String[] args) throws Throwable {
        String dir = args[0]; long tgid = sys(39);
        ok(result(sys(80, str(dir))), "chdir");
        String component = "d".repeat(200);
        for (int i = 0; i < 22; i++) { ok(result(sys(83, str(component), 0700L)), "mkdir"); ok(result(sys(80, str(component))), "chdir deep"); }
        ok(result(sys(83, str("denied"), 0L)), "mkdir denied");
        try {
            attempt(tgid, "leader");
            var failure = new java.util.concurrent.atomic.AtomicReference<Throwable>();
            Thread t = new Thread(() -> { try { attempt(tgid, "thread"); } catch (Throwable e) { failure.set(e); } });
            t.start(); t.join(); if (failure.get() != null) throw failure.get();
        } finally {
            ok(result(sys(90, str("denied"), 0700L)), "chmod denied"); ok(result(sys(84, str("denied"))), "rmdir denied");
            for (int i = 0; i < 22; i++) { ok(result(sys(80, str(".."))), "chdir out"); ok(result(sys(84, str(component))), "rmdir"); }
        }
    }
}
""";
    @Test void aRefusedReadBeneathAThreadSelfLiteralIsRedUnnamedUnderT() throws Exception {
        Path empty = Files.createDirectory(scratch.resolve("empty")), classes = Files.createDirectory(scratch.resolve("classes"));
        Path source = Files.writeString(Files.createDirectory(scratch.resolve("src")).resolve("LCalls.java"), SOURCE);
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "--enable-preview", "--release", "21",
                "--class-path", empty.toString(), "--source-path", empty.toString(), "-d", classes.toString(), source.toString()));
        Path dir = Files.createDirectory(scratch.resolve("deep"));
        var process = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--enable-preview",
                "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData", "--class-path", classes.toString(), "LCalls", dir.toString())
                .directory(dir.toFile()).redirectErrorStream(true).start();
        String output = new String(process.getInputStream().readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
        assertEquals(0, process.waitFor(), output);
        output.lines().filter(line -> line.startsWith("L-plant\t") || line.startsWith("Z3-EXPECTED\t")).forEach(System.out::println);
        assertEquals(2, output.lines().filter(line -> line.startsWith("Z3-EXPECTED\t")).count(), output);
    }
}
