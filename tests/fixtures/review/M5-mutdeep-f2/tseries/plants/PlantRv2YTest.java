package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** Reviewer step 2 (M5-mutdeep-f2), written by the reviewer's helper x-u-y: Y's T plant (eighth note; (y13) as the sixteenth note reads it). A fast test outside MutationNativeTraceTest, run in its
 *  own T series and removed after. Its seven children make the calls of (y10) to (y16) and print each as the row Z3
 *  expects (Z3-EXPECTED lines in this test's JUnit stdout, drawn from the children's own numbers, never from the trace).
 *  Compile and starts by Θ1/Θ2: explicit absolute --class-path/--source-path naming one new empty directory, -d and the
 *  source beneath this test's scratch; each child names its own scratch directory. */
@Tag("fast")
class PlantRv2YTest {
    @TempDir Path scratch;
    static final String SOURCE = """
import java.lang.foreign.*;
import java.lang.invoke.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

/** Y's T plant stand-in (eighth note, as the sixteenth note reads (y13)): one process per member (y10)..(y16).
 *  Each call it makes is printed before the next as the row Z3 expects: red-unnamed, call, flags, opened|refused, real URI,
 *  drawn from this process's own numbers (its tid for a descriptor or a relative-cwd literal, its tgid for /proc/self). */
public final class YCalls {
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
    static final Arena MEMORY = Arena.ofConfined();
    static long sys(long n, long... a) throws Throwable {
        return switch (a.length) {
            case 0 -> (long) CALL[0].invokeExact(n);
            case 1 -> (long) CALL[1].invokeExact(n, a[0]);
            case 2 -> (long) CALL[2].invokeExact(n, a[0], a[1]);
            case 3 -> (long) CALL[3].invokeExact(n, a[0], a[1], a[2]);
            case 4 -> (long) CALL[4].invokeExact(n, a[0], a[1], a[2], a[3]);
            case 5 -> (long) CALL[5].invokeExact(n, a[0], a[1], a[2], a[3], a[4]);
            default -> throw new IllegalArgumentException();
        };
    }
    static long result(long value) throws Throwable {
        return value >= 0 ? value : -((MemorySegment) ERRNO.invokeExact()).reinterpret(4).get(ValueLayout.JAVA_INT, 0);
    }
    static long str(String s) { return MEMORY.allocateUtf8String(s).address(); }
    static long vector(List<String> values) {
        var v = MEMORY.allocate(8L * (values.size() + 1), 8);
        for (int i = 0; i < values.size(); i++) v.setAtIndex(ValueLayout.ADDRESS, i, MEMORY.allocateUtf8String(values.get(i)));
        v.setAtIndex(ValueLayout.ADDRESS, values.size(), MemorySegment.NULL); return v.address();
    }
    static long tid, tgid;
    static String uri(String path) {
        StringBuilder out = new StringBuilder("file://");
        for (byte b : path.getBytes(StandardCharsets.UTF_8)) {
            int c = b & 255;
            if (c == '/' || c >= 'a' && c <= 'z' || c >= 'A' && c <= 'Z' || c >= '0' && c <= '9' || c == '-' || c == '_' || c == '.' || c == '~') out.append((char) c);
            else out.append('%').append(Character.forDigit(c >> 4, 16)).append(Character.forDigit(c & 15, 16));
        }
        return out.toString();
    }
    /** Print the row Z3 expects; a descriptor's literal uses this thread's id. */
    static long row(String call, long flags, long value, String real) {
        System.out.println("Z3-EXPECTED\\tred-unnamed\\t" + call + "\\t" + flags + "\\t" + (value < 0 ? "refused" : "opened") + "\\t" + uri(real));
        System.out.flush();
        return value;
    }
    static String fd(long n) { return "/proc/" + tid + "/fd/" + n; }
    static long open(String path, long flags) throws Throwable { return result(sys(2, str(path), flags, 0600)); }
    static void close(long fd) throws Throwable { if (sys(3, fd) < 0) throw new IllegalStateException("close " + fd); }
    static void ok(long value, String what) { if (value < 0) throw new IllegalStateException(what + " errno " + -value); }
    public static void main(String[] args) throws Throwable {
        String mode = args[0]; Path dir = Path.of(args[1]).toAbsolutePath();
        tid = sys(186); tgid = sys(39);
        System.out.println("Y-plant\\t" + mode + "\\ttgid " + tgid + "\\ttid " + tid); System.out.flush();
        switch (mode) {
            case "y10" -> { long n = open("/proc/self/ns/net", 0); row("open", 0, n, fd(n)); close(n); }
            case "y11" -> {
                long m = result(sys(319, str("y-plant"), 0)); ok(m, "memfd_create");
                byte[] image = Files.readAllBytes(Path.of("/usr/bin/true")); var bytes = MEMORY.allocate(image.length, 1);
                MemorySegment.copy(image, 0, bytes, ValueLayout.JAVA_BYTE, 0, image.length);
                if (sys(1, m, bytes.address(), image.length) != image.length) throw new IllegalStateException("memfd write");
                for (String prefix : List.of("/dev/fd/", "/proc/self/fd/")) { long n = open(prefix + m, 0); row("open", 0, n, fd(n)); ok(n, "reopen"); close(n); }
                List<String> env = new ArrayList<>(); System.getenv().forEach((k, v) -> env.add(k + "=" + v));
                row("execveat", -1, 0, fd(m));
                long r = sys(322, m, str(""), vector(List.of("/usr/bin/true")), vector(env), 4096);
                throw new IllegalStateException("fexecve returned " + result(r));
            }
            case "y12" -> {
                Path file = Files.writeString(dir.resolve("gone"), "original"), gone = Files.createDirectory(dir.resolve("gone-dir"));
                long f = open(file.toString(), 0), d = open(gone.toString(), 65536); ok(f, "file"); ok(d, "dir");
                Files.delete(file); Files.writeString(dir.resolve("gone (deleted)"), "decoy");
                for (String prefix : List.of("/dev/fd/", "/proc/self/fd/")) { long n = open(prefix + f, 0); row("open", 0, n, fd(n)); ok(n, "reopen"); close(n); }
                Files.delete(gone); Files.createDirectory(dir.resolve("gone-dir (deleted)"));
                long x = result(sys(257, d, str("x"), 0, 0)); row("openat", 0, x, fd(d) + "/x");
                if (x != -2) throw new IllegalStateException("openat x " + x);
                close(f); close(d);
            }
            case "y13" -> { long n = open(dir.toString(), 4194304 | 65536 | 2); row("open", 4194304 | 65536 | 2, n, dir.toString()); ok(n, "O_TMPFILE"); close(n); }
            case "y14" -> {
                ok(result(sys(80, str(dir.toString()))), "chdir");
                String component = "d".repeat(200);
                for (int i = 0; i < 22; i++) { ok(result(sys(83, str(component), 0700)), "mkdir"); ok(result(sys(80, str(component))), "chdir deep"); }
                long x = open("x", 66); row("open", 66, x, fd(x)); ok(x, "x"); close(x);
                long d = open(".", 65536); row("open", 65536, d, fd(d)); ok(d, ".");
                var buffer = MEMORY.allocate(4096, 8); long g = result(sys(217, d, buffer.address(), 4096)); row("getdents64", 65536, g, fd(d)); ok(g, "getdents64");
                close(d); ok(result(sys(87, str("x"))), "unlink");
                for (int i = 0; i < 22; i++) { ok(result(sys(80, str(".."))), "chdir out"); ok(result(sys(84, str(component))), "rmdir"); }
            }
            case "y15" -> {
                Path gone = Files.createDirectory(dir.resolve("gone-cwd")); ok(result(sys(80, str(gone.toString()))), "chdir");
                Files.delete(gone); Path decoy = Files.createDirectory(dir.resolve("gone-cwd (deleted)")); Files.writeString(decoy.resolve("x"), "decoy");
                long a = open("x", 0); row("open", 0, a, "/proc/" + tid + "/cwd/x");
                long b = open("/proc/self/cwd/../x", 0); row("open", 0, b, "/proc/" + tgid + "/cwd/../x");
                if (a != -2 || b != -2) throw new IllegalStateException("deleted cwd opens " + a + " " + b);
            }
            case "y16" -> {
                long r = open(dir.toString(), 65536); ok(r, "r"); var how = MEMORY.allocate(24, 8); how.set(ValueLayout.JAVA_LONG, 16, 16);
                long n = result(sys(437, r, str("/missing-in-r"), how.address(), 24)); row("openat2", 0, n, "/missing-in-r");
                if (n != -2) throw new IllegalStateException("openat2 " + n);
                close(r);
            }
            default -> throw new IllegalArgumentException(mode);
        }
    }
}
""";
    @Test void yCallsAreEachRedUnnamedUnderT() throws Exception {
        Path empty = Files.createDirectory(scratch.resolve("empty")), classes = Files.createDirectory(scratch.resolve("classes"));
        Path source = Files.writeString(Files.createDirectory(scratch.resolve("src")).resolve("YCalls.java"), SOURCE);
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "--enable-preview", "--release", "21",
                "--class-path", empty.toString(), "--source-path", empty.toString(), "-d", classes.toString(), source.toString()));
        for (String mode : List.of("y10", "y11", "y12", "y13", "y14", "y15", "y16")) {
            Path dir = Files.createDirectory(scratch.resolve(mode));
            var process = new ProcessBuilder(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--enable-preview",
                    "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData", "--class-path", classes.toString(), "YCalls", mode, dir.toString())
                    .directory(dir.toFile()).redirectErrorStream(true).start();
            String output = new String(process.getInputStream().readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
            assertEquals(0, process.waitFor(), output);
            output.lines().filter(line -> line.startsWith("Y-plant\t") || line.startsWith("Z3-EXPECTED\t")).forEach(System.out::println);
            assertTrue(output.contains("Z3-EXPECTED\t"), output);
        }
    }
}
