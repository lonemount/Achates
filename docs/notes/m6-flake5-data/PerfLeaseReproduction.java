import java.io.*;
import java.nio.file.*;
import java.time.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;

public class PerfLeaseReproduction {
    static void require(boolean value, String message) { if (!value) throw new IllegalStateException(message); }
    static String state(long pid) throws IOException {
        return Files.readAllLines(Path.of("/proc/"+pid+"/status")).stream().filter(s -> s.startsWith("State:")).findFirst().orElseThrow();
    }
    interface Ready { boolean get() throws Exception; }
    static void await(String name, Ready ready) throws Exception {
        long limit = System.nanoTime() + TimeUnit.SECONDS.toNanos(60);
        while (!ready.get()) {
            if (System.nanoTime() >= limit) throw new IOException("guard: " + name);
            Thread.sleep(1);
        }
    }
    public static void main(String[] args) throws Throwable {
        if (args[0].equals("child")) {
            System.out.println(ProcessHandle.current().pid()); System.out.flush(); System.in.read(); return;
        }
        Path root = Path.of(args[0]).toAbsolutePath();
        String java = Path.of(System.getProperty("java.home"), "bin/java").toString();
        Process owner = new ProcessBuilder(java, "--class-path", System.getProperty("java.class.path"),
                "PerfLeaseReproduction", "child").redirectError(ProcessBuilder.Redirect.INHERIT).start();
        long fd = -1, tracer = -1;
        Process test = null;
        boolean leased = false, held = false;
        Path perf = Path.of("/tmp/hsperfdata_" + System.getProperty("user.name"), Long.toString(owner.pid()));
        AtomicBoolean broken = new AtomicBoolean();
        sun.misc.Signal.handle(new sun.misc.Signal("IO"), signal -> broken.set(true));
        try {
            try (var input = owner.inputReader()) { require(input.readLine().equals(Long.toString(owner.pid())), "owner ready"); }
            require(Files.isRegularFile(perf), "owner did not create " + perf);
            fd = NativeDomain.require(NativeDomain.call(257, -100, NativeDomain.path(perf).address(), 2|524288, 0), "open own JVM perf file");
            Instant start = Instant.now();
            test = new ProcessBuilder("./gradlew", "--no-daemon", "-q", "-Pachates.t0=true", ":frontend:cli:test", "--rerun", "--tests",
                    "achates.cli.MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate").directory(root.toFile()).inheritIO().start();
            AtomicLong found = new AtomicLong(-1);
            await("first self-test tracer", () -> {
                for (ProcessHandle p : ProcessHandle.allProcesses().toList()) {
                    var info = p.info();
                    if (info.startInstant().orElse(Instant.MIN).isBefore(start)) continue;
                    var words = List.of(info.arguments().orElse(new String[0]));
                    if (words.contains("NativeTrace") && words.stream().anyMatch(s -> s.startsWith("/tmp/catalog-structure-"))) {
                        found.set(p.pid()); return true;
                    }
                }
                return false;
            });
            tracer = found.get();
            owner.destroyForcibly(); owner.waitFor();
            require(Files.isRegularFile(perf), "SIGKILL did not retain owner's perf file");
            NativeDomain.require(NativeDomain.call(72, fd, 1024, 1), "F_SETLEASE write"); leased = true;
            System.out.println("lease owner=" + owner.pid() + " file=" + perf + " tracer=" + tracer); System.out.flush();
            await("perf file lease break", broken::get);
            long traceId = tracer;
            var children = ProcessHandle.of(tracer).orElseThrow().descendants().toList();
            require(!children.isEmpty(), "tracer has no tracee");
            NativeDomain.require(NativeDomain.call(62, tracer, 19), "stop own tracer"); held = true;
            await("all tracer threads stopped", () -> {
                try (var tasks = Files.list(Path.of("/proc/"+traceId+"/task"))) {
                    for (Path task : tasks.toList()) {
                        String line = Files.readAllLines(task.resolve("status")).stream().filter(s -> s.startsWith("State:")).findFirst().orElseThrow();
                        if (!line.contains("T (stopped)")) return false;
                    }
                }
                return true;
            });
            AtomicLong openingTask = new AtomicLong(-1);
            await("lease opener sleeping in openat", () -> {
                for (ProcessHandle child : children) {
                    try (var tasks = Files.list(Path.of("/proc/"+child.pid()+"/task"))) {
                        for (Path task : tasks.toList()) {
                            long tid = Long.parseLong(task.getFileName().toString());
                            if (Files.readString(task.resolve("syscall")).startsWith("257 ") && state(tid).contains("S (sleeping)")) {
                                openingTask.set(tid); return true;
                            }
                        }
                    }
                }
                return false;
            });
            long opening = openingTask.get();
            System.out.println("held opener="+opening+" "+state(opening)+" syscall="+Files.readString(Path.of("/proc/"+opening+"/syscall")).strip());
            Files.delete(perf);
            NativeDomain.require(NativeDomain.call(72, fd, 1024, 2), "F_SETLEASE unlock"); leased = false;
            await("opener exit stop", () -> state(opening).contains("t (tracing stop)"));
            System.out.println("removed file; opener="+opening+" "+state(opening)+" syscall="+Files.readString(Path.of("/proc/"+opening+"/syscall")).strip()); System.out.flush();
            NativeDomain.require(NativeDomain.call(62, tracer, 18), "continue own tracer"); held = false;
            int exit = test.waitFor();
            System.out.println("test exit="+exit);
            System.exit(exit);
        } finally {
            if (leased) NativeDomain.call(72, fd, 1024, 2);
            if (held) NativeDomain.call(62, tracer, 18);
            if (fd >= 0) NativeDomain.close(fd);
            if (owner.isAlive()) { owner.destroyForcibly(); owner.waitFor(); }
            if (test != null && test.isAlive()) { test.descendants().forEach(ProcessHandle::destroyForcibly); test.destroyForcibly(); test.waitFor(); }
            Files.deleteIfExists(perf);
        }
    }
}
