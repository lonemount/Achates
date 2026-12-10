package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.*;
import java.util.List;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
@Tag("solo")
class MutationNativeDomainTest {
    @TempDir Path scratch;

    @Test void errnoSurvivesAnInterveningDowncallAndAnotherThreadsSyscall() throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path classes = Files.createDirectory(scratch.resolve("classes"));
        Path probe = scratch.resolve("NativeErrnoPlant.java");
        Files.writeString(probe, """
                import java.io.IOException;
                import java.lang.foreign.*;
                import java.lang.invoke.*;
                import java.util.concurrent.atomic.AtomicReference;

                public class NativeErrnoPlant {
                    static void check(boolean condition, String message) {
                        if (!condition) throw new AssertionError(message);
                    }
                    public static void main(String[] args) throws Throwable {
                        var linker = Linker.nativeLinker();
                        var layout = Linker.Option.captureStateLayout();
                        var errno = layout.varHandle(MemoryLayout.PathElement.groupElement("errno"));
                        var close = linker.downcallHandle(linker.defaultLookup().find("close").orElseThrow(),
                                FunctionDescriptor.of(ValueLayout.JAVA_INT, ValueLayout.JAVA_INT),
                                Linker.Option.captureCallState("errno"));
                        try (var arena = Arena.ofConfined()) {
                            var state = arena.allocate(layout);
                            for (int arity = 0; arity <= 6; arity++) {
                                // Linux x86-64: an invalid syscall number always fails with ENOSYS (38).
                                check(NativeDomain.call(-1, new long[arity]) == -1, "invalid syscall succeeded");
                                // A separate downcall changes libc errno to EBADF (9), not the saved state.
                                check((int) close.invokeExact(state, -1) == -1, "close(-1) succeeded");
                                int clobber = (int) errno.get(state);
                                int saved = NativeDomain.errno();
                                System.out.println("arity=" + arity + " close-errno=" + clobber + " saved-errno=" + saved);
                                check(clobber == 9, "close(-1) did not report EBADF: " + clobber);
                                check(saved == 38, "syscall errno was overwritten: " + saved);
                                try {
                                    NativeDomain.require(-1, "failed-syscall");
                                    throw new AssertionError("failed syscall was accepted");
                                } catch (IOException stop) {
                                    check(stop.getMessage().equals("failed-syscall: errno 38"), stop.toString());
                                }
                            }
                        }
                        check(NativeDomain.call(-1) == -1, "invalid syscall succeeded");
                        var failure = new AtomicReference<Throwable>();
                        Thread other = new Thread(() -> {
                            try {
                                check(NativeDomain.call(3, -1) == -1, "close(-1) succeeded");
                                check(NativeDomain.errno() == 9, "other thread lost EBADF");
                            } catch (Throwable problem) { failure.set(problem); }
                        });
                        other.start(); other.join();
                        if (failure.get() != null) throw failure.get();
                        check(NativeDomain.errno() == 38, "another thread overwrote ENOSYS");
                        System.out.println("thread-isolation=ok stop-errno=38");
                    }
                }
                """);
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null,
                "--enable-preview", "--release", "21", "--source-path", classes.toString(),
                "-d", classes.toString(), repo.resolve("mutation/NativeDomain.java").toString(), probe.toString()));
        Path output = scratch.resolve("plant.log");
        var process = new ProcessBuilder(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "--enable-preview", "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData",
                "--class-path", classes.toString(), "NativeErrnoPlant"))
                .redirectErrorStream(true).redirectOutput(output.toFile()).start();
        try {
            assertTrue(process.waitFor(30, TimeUnit.SECONDS), "errno plant stalled");
            String text = Files.readString(output);
            System.out.print(text);
            assertEquals(0, process.exitValue(), text);
            for (int arity = 0; arity <= 6; arity++)
                assertTrue(text.contains("arity=" + arity + " close-errno=9 saved-errno=38"), text);
            assertTrue(text.contains("thread-isolation=ok stop-errno=38"), text);
        } finally {
            process.destroyForcibly();
            process.waitFor();
        }
    }
}
