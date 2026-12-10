import java.lang.foreign.*;
import java.lang.invoke.MethodHandle;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.io.FileDescriptor;
import java.io.FileOutputStream;
import java.io.PrintStream;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.time.Duration;
import java.util.*;
import static java.lang.foreign.ValueLayout.*;

/** Linux child subreaper for the verification tiers. Java 21's preview FFM calls libc;
 * no JNI build, Python, environment-selected program, or process-name exemption. */
class GateSupervisor {
    // Rendering a completed library tier needs no native process controller.
    // Keep FFM initialization off that path; real supervision uses these exact
    // same handles before its timer starts.
    static class Native {
    static final Linker LIBC = Linker.nativeLinker();
    static MethodHandle function(String name, FunctionDescriptor signature) {
        return LIBC.downcallHandle(LIBC.defaultLookup().find(name).orElseThrow(), signature);
    }
    static final MethodHandle PRCTL = LIBC.downcallHandle(LIBC.defaultLookup().find("prctl").orElseThrow(),
        FunctionDescriptor.of(JAVA_INT, JAVA_INT, JAVA_LONG, JAVA_LONG, JAVA_LONG, JAVA_LONG),
        Linker.Option.firstVariadicArg(1));
    static final MethodHandle WAITPID = function("waitpid",
        FunctionDescriptor.of(JAVA_INT, JAVA_INT, ADDRESS, JAVA_INT));
    static final MethodHandle KILL = function("kill", FunctionDescriptor.of(JAVA_INT, JAVA_INT, JAVA_INT));
    static final MethodHandle SYSCONF = function("sysconf", FunctionDescriptor.of(JAVA_LONG, JAVA_INT));
    }
    static final long K = Duration.ofSeconds(5).toNanos(), G = Duration.ofSeconds(15).toNanos();
    static final ProcessHandle SELF = ProcessHandle.current();
    static final Map<String, Long> DAEMON_TICKS = new HashMap<>();
    static final Map<String, Long> DAEMON_PIDS = new HashMap<>();
    static final Map<String, Long> STEP_CPU = new HashMap<>();
    static final Map<String, Long> STEP_DAEMON_TICKS = new HashMap<>();
    static final Map<String, Map<String, Long>> STEP_DAEMON_LAST = new HashMap<>();
    static final Map<String, ArrayDeque<CpuSample>> STEP_SAMPLES = new HashMap<>();
    static final Set<String> STEP_DUMPS = new HashSet<>();
    static final long STALL_CPU_US = 1_000_000L;
    record CpuSample(long at, long cpu) { }

    static long stallWindow(String tier) {
        // The literal test tier makes the 120-second condition observable in the
        // script self-test without exposing a production override.
        return tier.equals("--supervisor-test") ? Duration.ofSeconds(1).toNanos()
            : tier.equals("gate") ? Duration.ofSeconds(120).toNanos() : Long.MAX_VALUE;
    }
    static void stepSample(Path control, String tier, long now) throws Throwable {
        var events = records(control.resolve("records"));
        var reported = new HashSet<String>();
        for (var event : events) if (event.getFirst().equals("ROW")) reported.add(event.get(1));
        for (var event : events) if (event.getFirst().equals("START") && !reported.contains(event.get(1))
            && !Files.exists(Path.of(event.get(3) + ".result"))) {
            long cpu = Table.processCpu(Path.of(event.get(3)));
            if (cpu < 0) continue;
            cpu += stepDaemonCpu(Path.of(event.get(3)));
            cpu = STEP_CPU.merge(event.get(3), cpu, Math::max);
            long window = stallWindow(tier);
            if (window == Long.MAX_VALUE) continue;
            var samples = STEP_SAMPLES.computeIfAbsent(event.get(3), ignored -> new ArrayDeque<>());
            samples.addLast(new CpuSample(now, cpu));
            long cutoff = now - window;
            while (samples.size() > 1) {
                Iterator<CpuSample> iterator = samples.iterator();
                iterator.next();
                if (iterator.next().at() > cutoff) break;
                samples.removeFirst();
            }
            CpuSample first = samples.getFirst();
            if (first.at() <= cutoff && cpu - first.cpu() < STALL_CPU_US)
                dumpStep(control, event.get(1), Path.of(event.get(3)),
                    "under 1 CPU second in " + Duration.ofNanos(window).toSeconds() + " seconds");
        }
    }

    static String printable(byte[] bytes) {
        StringBuilder result = new StringBuilder();
        for (char c : new String(bytes, StandardCharsets.UTF_8).toCharArray()) {
            if (c == 0) result.append(' ');
            else if (c == '\n' || c == '\r' || c == '\t') result.append(' ');
            else if (c < 32 || c == 127) result.append(String.format(Locale.ROOT, "\\x%02x", c));
            else result.append(c);
        }
        return result.toString().strip();
    }
    static String ioReason(Throwable error) {
        if (error instanceof UncheckedIOException unchecked) error = unchecked.getCause();
        if (error instanceof AccessDeniedException) return "permission denied";
        if (error instanceof NoSuchFileException) return "no such file or directory";
        if (error instanceof FileSystemLoopException) return "too many symbolic links";
        if (error instanceof FileSystemException file && file.getReason() != null && !file.getReason().isBlank())
            return file.getReason().toLowerCase(Locale.ROOT);
        String message = error.getMessage();
        if (message != null && !message.isBlank()) {
            int separator = message.lastIndexOf(": ");
            if (separator >= 0) message = message.substring(separator + 2);
            if (!message.contains("/") && !message.contains("\\")) return message.toLowerCase(Locale.ROOT);
        }
        return "input/output error";
    }
    static String procText(Path path) {
        try { return Files.readString(path); }
        catch (IOException | UncheckedIOException e) { return "<unreadable: " + ioReason(e) + ">\n"; }
    }
    static String command(long pid) {
        try {
            byte[] bytes = Files.readAllBytes(proc(pid).resolve("cmdline"));
            String command = printable(bytes);
            return command.isEmpty() ? read(proc(pid).resolve("comm")) : command;
        } catch (IOException e) { return "<unreadable: " + ioReason(e) + ">"; }
        catch (RuntimeException e) { return "<unreadable: invalid process data>"; }
    }
    static List<Long> stepProcesses(Path slot) {
        var result = new TreeSet<Long>();
        String[] identity = read(Path.of(slot + ".identity")).split(" ");
        if (identity.length < 2) return new ArrayList<>();
        try {
            long pid = number(identity[0]);
            String value = stat(pid);
            String[] fields = value.substring(value.lastIndexOf(')') + 2).split(" ");
            if (!fields[19].equals(identity[1])) return new ArrayList<>();
            result.add(pid);
            ProcessHandle.of(pid).ifPresent(process -> process.descendants().forEach(child -> result.add(child.pid())));
        } catch (IOException | NumberFormatException | IndexOutOfBoundsException ignored) { }
        return new ArrayList<>(result);
    }
    static String diagnostic(String step, Path slot, String reason) {
        StringBuilder out = new StringBuilder();
        out.append("\n===== ACHATES STEP STALL DIAGNOSTIC =====\n")
            .append("step: ").append(step).append("\nreason: ").append(reason)
            .append("\nepoch-ms: ").append(System.currentTimeMillis()).append("\n")
            .append("process tree:\n")
            .append("pid ppid pgid sid state ticks wchan command\n");
        List<Long> processes = stepProcesses(slot);
        if (processes.isEmpty()) out.append("<step root no longer readable>\n");
        for (long pid : processes) {
            try {
                String value = stat(pid);
                String[] fields = value.substring(value.lastIndexOf(')') + 2).split(" ");
                String wchan = procText(proc(pid).resolve("wchan")).strip();
                out.append(pid).append(' ').append(fields[1]).append(' ').append(fields[2]).append(' ')
                    .append(fields[3]).append(' ').append(fields[0]).append(' ')
                    .append(number(fields[11]) + number(fields[12]) + number(fields[13]) + number(fields[14]))
                    .append(' ').append(wchan.isEmpty() ? "-" : wchan).append(' ').append(command(pid)).append('\n');
            } catch (IOException e) {
                out.append(pid).append(" <unreadable: ").append(ioReason(e)).append(">\n");
            } catch (RuntimeException e) {
                out.append(pid).append(" <unreadable: invalid process data>\n");
            }
        }
        out.append("wait channels and kernel stacks:\n");
        for (long pid : processes) {
            out.append("-- pid ").append(pid).append(' ').append(command(pid)).append(" --\n");
            try (var threads = Files.list(proc(pid).resolve("task"))) {
                for (Path thread : threads.sorted(Comparator.comparingLong(p -> number(p.getFileName().toString()))).toList()) {
                    out.append("tid ").append(thread.getFileName()).append(" wchan: ")
                        .append(procText(thread.resolve("wchan")).strip()).append("\nstack:\n")
                        .append(procText(thread.resolve("stack")));
                    if (out.charAt(out.length() - 1) != '\n') out.append('\n');
                }
            } catch (IOException e) {
                out.append("<threads unreadable: ").append(ioReason(e)).append(">\n");
            } catch (RuntimeException e) {
                out.append("<threads unreadable: invalid process data>\n");
            }
        }
        out.append("fd targets:\n");
        for (long pid : processes) {
            out.append("-- pid ").append(pid).append(" --\n");
            try (var fds = Files.list(proc(pid).resolve("fd"))) {
                for (Path fd : fds.sorted(Comparator.comparingLong(p -> number(p.getFileName().toString()))).toList()) {
                    try { out.append(fd.getFileName()).append(" -> ").append(Files.readSymbolicLink(fd)).append('\n'); }
                    catch (IOException e) {
                        out.append(fd.getFileName()).append(" -> <unreadable: ").append(ioReason(e)).append(">\n");
                    }
                }
            } catch (IOException e) {
                out.append("<fds unreadable: ").append(ioReason(e)).append(">\n");
            } catch (RuntimeException e) {
                out.append("<fds unreadable: invalid process data>\n");
            }
        }
        out.append("/proc/locks:\n").append(procText(Path.of("/proc/locks")));
        if (out.charAt(out.length() - 1) != '\n') out.append('\n');
        out.append("===== END ACHATES STEP STALL DIAGNOSTIC =====\n");
        return out.toString();
    }
    static void dumpStep(Path control, String step, Path slot, String reason) {
        String key = slot + "\n" + reason;
        if (!STEP_DUMPS.add(key)) return;
        String report;
        try { report = diagnostic(step, slot, reason); }
        catch (RuntimeException e) {
            report = "\n===== ACHATES STEP STALL DIAGNOSTIC =====\nstep: " + step + "\nreason: " + reason
                + "\ndiagnostic unavailable: invalid process data\n===== END ACHATES STEP STALL DIAGNOSTIC =====\n";
        }
        try {
            Files.writeString(Path.of(slot + ".diagnostic"), report, StandardOpenOption.CREATE, StandardOpenOption.APPEND);
            Path output = Path.of(slot + ".out");
            if (Files.exists(output)) Files.writeString(output, report, StandardOpenOption.APPEND);
            else {
                System.err.print(report);
                Files.writeString(Path.of(slot + ".diagnostic-printed"), "yes\n",
                    StandardOpenOption.CREATE, StandardOpenOption.TRUNCATE_EXISTING);
            }
        } catch (IOException e) {
            System.err.println("gate: could not write the stall diagnostic for " + step + ": " + ioReason(e));
        }
    }
    static void dumpPending(Path control, String reason) {
        try {
            var events = records(control.resolve("records"));
            var reported = new HashSet<String>();
            for (var event : events) if (event.getFirst().equals("ROW")) reported.add(event.get(1));
            for (var event : events) if (event.getFirst().equals("START") && !reported.contains(event.get(1))) {
                Path slot = Path.of(event.get(3));
                var ended = records(Path.of(slot + ".result"));
                // A completed step can still be waiting for bg_end when the tier
                // reaches its limit. It did not end at the limit and needs no dump.
                if (ended.isEmpty() || ended.getLast().get(1).equals("124"))
                    dumpStep(control, event.get(1), slot, reason);
            }
        } catch (IOException e) {
            System.err.println("gate: could not enumerate steps for a stall diagnostic: " + ioReason(e));
        }
    }

    record TcpConnection(String local, String remote) { }
    static Map<String, TcpConnection> tcpConnections() {
        var result = new HashMap<String, TcpConnection>();
        for (Path table : List.of(Path.of("/proc/net/tcp"), Path.of("/proc/net/tcp6"))) {
            try {
                for (String line : Files.readAllLines(table)) {
                    String[] fields = line.strip().split("\\s+");
                    // Only a connected endpoint can identify which daemon a client
                    // is using. Field 9 is the socket inode in Linux's tcp tables.
                    if (fields.length > 9 && fields[3].equals("01") && fields[9].matches("[1-9][0-9]*"))
                        result.put(fields[9], new TcpConnection(fields[1], fields[2]));
                }
            } catch (IOException | RuntimeException ignored) { /* A missed sample only delays a diagnostic. */ }
        }
        return result;
    }
    static Set<String> socketInodes(Collection<Long> processes) {
        var result = new HashSet<String>();
        for (long pid : processes) try (var fds = Files.list(proc(pid).resolve("fd"))) {
            for (Path fd : fds.toList()) try {
                String target = Files.readSymbolicLink(fd).toString();
                if (target.startsWith("socket:[") && target.endsWith("]"))
                    result.add(target.substring(8, target.length() - 1));
            } catch (IOException | RuntimeException ignored) { /* An fd can close during the walk. */ }
        } catch (IOException | RuntimeException ignored) { /* A process can exit during the walk. */ }
        return result;
    }
    static Set<String> connectedDaemons(Path slot) {
        var connections = tcpConnections();
        var stepInodes = socketInodes(stepProcesses(slot));
        var stepEndpoints = new HashSet<String>();
        for (String inode : stepInodes) {
            TcpConnection connection = connections.get(inode);
            if (connection != null) stepEndpoints.add(connection.local() + "\n" + connection.remote());
        }
        var result = new HashSet<String>();
        for (var daemon : DAEMON_PIDS.entrySet()) {
            long pid = daemon.getValue();
            try {
                String value = stat(pid);
                String[] fields = value.substring(value.lastIndexOf(')') + 2).split(" ");
                if (!daemon.getKey().equals(pid + ":" + fields[19])) continue;
            } catch (IOException | RuntimeException gone) { continue; }
            for (String inode : socketInodes(List.of(pid))) {
                TcpConnection connection = connections.get(inode);
                if (connection != null && stepEndpoints.contains(connection.remote() + "\n" + connection.local())) {
                    result.add(daemon.getKey());
                    break;
                }
            }
        }
        return result;
    }
    static long stepDaemonCpu(Path slot) {
        String step = slot.toString();
        try {
            Set<String> connected = connectedDaemons(slot);
            Map<String, Long> last = STEP_DAEMON_LAST.computeIfAbsent(step, ignored -> new HashMap<>());
            long added = 0;
            for (var daemon : DAEMON_TICKS.entrySet()) {
                Long previous = last.put(daemon.getKey(), daemon.getValue());
                if (connected.contains(daemon.getKey()) && previous != null && daemon.getValue() > previous)
                    added += daemon.getValue() - previous;
            }
            long ticks = STEP_DAEMON_TICKS.merge(step, added, Long::sum);
            long hz = (long) Native.SYSCONF.invokeExact(2); // Linux _SC_CLK_TCK
            return hz > 0 ? ticks * 1_000_000L / hz : 0;
        } catch (Throwable ignored) {
            // Stall sampling is diagnostic only. A missed daemon reading cannot
            // change the step's result, its limit, or the tier's CPU judgement.
            return 0;
        }
    }

    // Accounting only: adopted Gradle daemons are outside the waited-for CPU of
    // the step clients. Keep their last reading even after they exit or are reaped.
    static void daemonReading(long pid, String[] fields) {
        try {
            if (Long.parseLong(fields[1]) != SELF.pid()) return;
            String identity = pid + ":" + fields[19]; // /proc starttime prevents PID reuse
            boolean known = DAEMON_TICKS.containsKey(identity);
            if (!known) {
                byte[] command = Files.readAllBytes(proc(pid).resolve("cmdline"));
                known = daemonCommand(command);
                // A zombie leader has no mm/cmdline, but a surviving task still
                // exposes the shared process arguments. This also identifies a
                // daemon whose leader had already exited before its first sample.
                if (command.length == 0 && fields[0].equals("Z")) {
                    try (var threads = Files.newDirectoryStream(proc(pid).resolve("task"))) {
                        for (var thread : threads) {
                            if (thread.getFileName().toString().equals("" + pid)) continue;
                            try {
                                known = daemonCommand(Files.readAllBytes(thread.resolve("cmdline")));
                                if (known) break;
                            } catch (IOException ignored) { /* A task can exit during the walk; try the others. */ }
                        }
                    }
                }
            }
            if (known) {
                DAEMON_PIDS.put(identity, pid);
                DAEMON_TICKS.merge(identity, Long.parseLong(fields[11]) + Long.parseLong(fields[12])
                    + Long.parseLong(fields[13]) + Long.parseLong(fields[14]), Math::max);
            }
        } catch (IOException | RuntimeException ignored) { /* Accounting cannot change a verdict. */ }
    }
    static boolean daemonCommand(byte[] command) {
        return Arrays.asList(new String(command, StandardCharsets.UTF_8).split("\u0000"))
            .contains("org.gradle.launcher.daemon.bootstrap.GradleDaemon");
    }
    static void daemonSample(long tierPid) throws Throwable {
        try {
            for (var process : SELF.children().toList()) {
                if (process.pid() == tierPid) continue;
                try {
                    String value = stat(process.pid());
                    String[] fields = value.substring(value.lastIndexOf(')') + 2).split(" ");
                    daemonReading(process.pid(), fields);
                    // Preserve the final reading before freeing this identity. Java
                    // owns the tier's exit status; a zombie leader may still have workers.
                    if (fields[0].equals("Z") && tasks(process.pid()) == 1
                        && Long.parseLong(fields[1]) == SELF.pid()) {
                        int ignored = (int) Native.WAITPID.invokeExact((int) process.pid(), MemorySegment.NULL, 1);
                    }
                } catch (IOException ignored) { }
            }
        } catch (RuntimeException ignored) { /* A missing accounting reading is harmless. */ }
    }
    static void daemonTable(Path control) {
        try {
            long hz = (long) Native.SYSCONF.invokeExact(2); // Linux _SC_CLK_TCK
            if (hz <= 0) return;
            long ticks = DAEMON_TICKS.values().stream().mapToLong(Long::longValue).sum();
            Files.writeString(control.resolve("daemon-cpu-us"), "" + ticks * 1_000_000L / hz + "\n");
        } catch (Throwable ignored) { /* Missing accounting never changes cleanup or a verdict. */ }
    }

    static Path proc(long pid) { return Path.of("/proc", "" + pid); }
    static String stat(long pid) throws IOException {
        // comm is arbitrary bytes, including a multibyte name cut at byte 15.
        // Only the ASCII fields after its closing parenthesis are interpreted.
        return new String(Files.readAllBytes(proc(pid).resolve("stat")), StandardCharsets.ISO_8859_1);
    }
    static boolean possiblyPresent(long pid) {
        // notExists is false when absence cannot be determined. A read error
        // must retain the process for signalling and bounded cleanup in that case.
        return !Files.notExists(proc(pid));
    }

    // Only reap adopted zombies. The Java Process reaper owns the tier's immediate child.
    static List<ProcessHandle> descendants(long tierPid) throws Throwable {
        var result = new ArrayList<ProcessHandle>();
        for (var process : SELF.descendants().toList()) {
            try {
                String stat = stat(process.pid());
                String[] fields = stat.substring(stat.lastIndexOf(')') + 2).split(" ");
                daemonReading(process.pid(), fields);
                // stat describes the thread-group leader. A zombie leader can still
                // have running workers after pthread_exit; keep the whole group.
                boolean running = !fields[0].equals("Z") || tasks(process.pid()) > 1;
                if (!running && process.pid() != tierPid
                    && Long.parseLong(fields[1]) == SELF.pid()) {
                    int ignored = (int) Native.WAITPID.invokeExact((int) process.pid(), MemorySegment.NULL, 1);
                } else if (running) result.add(process);
            } catch (IOException ignored) {
                // ESRCH/ENOENT can race with reaping, but other errors do not
                // establish exit. Keep an unreadable process until it is gone.
                if (possiblyPresent(process.pid())) result.add(process);
            }
        }
        return result;
    }
    static long tasks(long pid) {
        try (var entries = Files.list(Path.of("/proc", "" + pid, "task"))) {
            return entries.limit(2).count();
        } catch (IOException | UncheckedIOException ignored) {
            // An unreadable task directory cannot prove that all workers ended.
            return possiblyPresent(pid) ? 2 : 0;
        }
    }
    static void signal(List<ProcessHandle> processes, int signal, long except) throws Throwable {
        for (var process : processes) if (process.pid() != except) {
            // ProcessHandle checks process identity and supplies TERM/KILL without a helper child.
            if (signal == 9) process.destroyForcibly(); else process.destroy();
        }
    }
    // Records are length-counted NUL fields. A signal can leave an incomplete
    // final record; consume only complete records, never shell source or text.
    static List<List<String>> records(Path file) throws IOException {
        if (!Files.exists(file)) return List.of();
        byte[] bytes = Files.readAllBytes(file);
        var terminated = new ArrayList<String>();
        int begin = 0;
        for (int i = 0; i < bytes.length; i++) if (bytes[i] == 0) {
            terminated.add(new String(bytes, begin, i - begin, StandardCharsets.UTF_8));
            begin = i + 1;
        }
        // Do not decode an unterminated final field: even a UTF-8 character
        // interrupted between bytes cannot discard preceding complete records.
        String[] fields = terminated.toArray(String[]::new);
        var result = new ArrayList<List<String>>();
        for (int i = 0; i < fields.length;) {
            int count;
            try { count = Integer.parseInt(fields[i++]); }
            catch (NumberFormatException e) { break; }
            if (count < 1 || count > fields.length - i) break;
            result.add(List.of(Arrays.copyOfRange(fields, i, i + count)));
            i += count;
        }
        return result;
    }
    static long number(String value) { return Long.parseLong(value); }
    static String seconds(long us) { return us / 1_000_000 + "." + us % 1_000_000 / 100_000; }
    static String factor(long milli) { return String.format(Locale.ROOT, "%d.%02d", milli / 1000, milli % 1000 / 10); }
    static long clockUs() { return System.currentTimeMillis() * 1000; }
    static String read(Path file) {
        try { return Files.readString(file).strip(); } catch (IOException e) { return ""; }
    }
    static String usage(Path directory) {
        for (String line : read(directory.resolve("cpu.stat")).split("\n"))
            if (line.startsWith("usage_usec ")) return line.substring(11).strip();
        return "";
    }
    static void row(List<String> fields) {
        // Bash printf pads bytes, including UTF-8 names, rather than UTF-16 units.
        for (int i = 0; i < 5; i++) {
            if (i > 0) System.out.print(" ");
            String value = fields.size() > i ? fields.get(i) : "-";
            int width = i == 0 ? 44 : i == 1 ? 14 : 8;
            String padding = " ".repeat(Math.max(0, width - value.getBytes(StandardCharsets.UTF_8).length));
            System.out.print(i < 2 ? value + padding : padding + value);
        }
        if (fields.size() >= 7) System.out.printf(" %8s %8s", fields.get(5), fields.get(6));
        if (fields.size() >= 8) System.out.printf(" %13s", fields.get(7));
        System.out.println();
    }
    static class Table {
        final List<List<String>> events;
        final Map<String, List<String>> starts = new LinkedHashMap<>();
        final Map<String, List<String>> ends = new HashMap<>();
        final Map<String, Long> liveCpu = new HashMap<>();
        final List<long[]> readings = new ArrayList<>();
        List<String> meta = List.of();
        final long at;
        String load = "unavailable";
        Table(Path control) throws Throwable {
            at = clockUs();
            events = records(control.resolve("records"));
            for (var event : events) {
                if (event.getFirst().equals("META")) meta = event;
                if (event.getFirst().equals("START")) starts.put(event.get(1), event);
            }
            var reported = new HashSet<String>();
            for (var event : events) if (event.getFirst().equals("ROW")) reported.add(event.get(1));
            for (var entry : starts.entrySet()) {
                if (reported.contains(entry.getKey())) continue;
                Path slot = Path.of(entry.getValue().get(3));
                var done = records(Path.of(slot + ".result"));
                if (!done.isEmpty()) ends.put(entry.getKey(), done.getLast());
                else liveCpu.put(entry.getKey(), Math.max(processCpu(slot), STEP_CPU.getOrDefault(slot.toString(), -1L)));
            }
            for (String line : read(control.resolve("readings")).split("\n")) {
                String[] parts = line.split(" ");
                if (parts.length != 5) continue;
                try { readings.add(Arrays.stream(parts).mapToLong(GateSupervisor::number).toArray()); }
                catch (NumberFormatException ignored) { }
            }
            String[] loads = read(Path.of("/proc/loadavg")).split(" ");
            if (loads.length > 0 && !loads[0].isEmpty()) load = loads[0];
        }
        // A wrapper records its identity before starting work. Sum each living
        // descendant's own and waited-for ticks: waited-for children no longer
        // exist, so none of their CPU is counted twice. Detached daemons remain
        // the separate accounting row and whole-container C includes them.
        static long processCpu(Path slot) throws Throwable {
            String[] identity = read(Path.of(slot + ".identity")).split(" ");
            if (identity.length < 2 || identity.length > 3) return -1;
            try {
                long pid = number(identity[0]);
                String value = stat(pid);
                String[] root = value.substring(value.lastIndexOf(')') + 2).split(" ");
                if (!root[19].equals(identity[1])) return -1;
                var processes = new ArrayList<ProcessHandle>();
                ProcessHandle.of(pid).ifPresent(p -> { processes.add(p); processes.addAll(p.descendants().toList()); });
                long ticks = 0;
                for (var process : processes) {
                    try {
                        value = stat(process.pid());
                        String[] fields = value.substring(value.lastIndexOf(')') + 2).split(" ");
                        ticks += number(fields[11]) + number(fields[12]) + number(fields[13]) + number(fields[14]);
                    } catch (IOException ignored) { }
                }
                long hz = (long) Native.SYSCONF.invokeExact(2);
                long baseline = identity.length == 3 ? number(identity[2]) : 0;
                return hz > 0 ? Math.max(0, ticks - baseline) * 1_000_000 / hz : -1;
            } catch (IOException | NumberFormatException e) { return -1; }
        }
        void render(Path control, String tier, long start, int limit, String reason) {
            List<String> total = null;
            long quiet = 0;
            // META carries the raw costs-file field. Even a value accepted by
            // probe_check's digit pattern can overflow a long. Parse once with
            // the missing-value fallback for both capped rows and readings.
            if (!meta.isEmpty()) {
                try { quiet = number(meta.get(9)); }
                catch (NumberFormatException ignored) { }
            }
            System.out.println();
            String name = meta.isEmpty() ? tier : meta.get(1);
            System.out.printf("%-44s %-14s %8s %8s %8s %8s %8s %13s%n", "tier " + name + ": step",
                "result", "seconds", "limit", "cpu", "factor", "judged", "throttled");
            if (reason != null) for (var event : events) if (event.getFirst().equals("START")) {
                Path slot = Path.of(event.get(3));
                Path diagnostic = Path.of(slot + ".diagnostic");
                if (Files.exists(diagnostic) && !Files.exists(Path.of(slot + ".diagnostic-printed")))
                    System.out.print(procText(diagnostic));
            }
            var reported = new HashSet<String>();
            for (var event : events) {
                if (event.getFirst().equals("ROW")) { row(event.subList(1, event.size())); reported.add(event.get(1)); }
                if (event.getFirst().equals("TOTAL")) total = event;
            }
            // The ordinary table retains precisely the tier's historical row order.
            // Abnormal ends add unresolved declarations in their recorded order.
            if (reason != null) {
                var pending = new LinkedHashSet<String>();
                var hits = new HashSet<String>();
                for (var event : events) {
                    if (Set.of("QUEUE", "START", "HIT").contains(event.getFirst())) pending.add(event.get(1));
                    if (event.getFirst().equals("HIT")) hits.add(event.get(1));
                }
                for (String step : pending) {
                    if (reported.contains(step)) continue;
                    if (hits.contains(step)) { row(List.of(step, "ok (memoized)", "0.0", "-")); continue; }
                    var began = starts.get(step);
                    if (began == null) { row(List.of(step, "not started", "-", "-")); continue; }
                    var ended = ends.get(step);
                    if (ended != null) {
                        long rc = number(ended.get(1)), wall = number(ended.get(2)), cpu = number(ended.get(3));
                        String result = rc == 0 ? "ok" : rc == 124 ? "OVER LIMIT" : "FAILED (" + rc + ")";
                        String cap = began.get(5);
                        if (!cap.isEmpty()) {
                            long f = 1000; boolean first = true;
                            if (!began.get(6).equals("1")) for (long[] r : readings)
                                if (r[0] <= number(ended.get(4)) && r[1] >= number(began.get(2))) {
                                    long raw = quiet == 0 ? 1000 : Math.max(1000, r[2] * 1000 / quiet);
                                    if (first || raw < f) f = raw;
                                    first = false;
                                }
                            long judgedMs = cpu / f;
                            if (rc == 0 && judgedMs > number(cap)) result = "OVER CAP";
                            row(List.of(step, result, seconds(wall), began.get(4), seconds(cpu), first ? "none" : factor(f), seconds(judgedMs * 1000), "-"));
                        } else row(List.of(step, result, seconds(wall), began.get(4), seconds(cpu)));
                    } else {
                        long cpu = liveCpu.getOrDefault(step, -1L);
                        row(List.of(step, reason.equals("wall-clock limit") ? "OVER LIMIT" : "unfinished",
                            seconds(Math.max(0, at - number(began.get(2)))), began.get(4), cpu < 0 ? "-" : seconds(cpu)));
                    }
                }
            }
            if (!meta.isEmpty() && !meta.get(10).isEmpty()) System.out.println("Q sources: " + meta.get(10));
            long origin = meta.isEmpty() ? at : number(meta.get(2));
            if (!readings.isEmpty()) {
                System.out.println("probe readings (quiet CPU " + seconds(quiet * 1000) + "): at s, took s, CPU s, factor");
                for (long[] r : readings) System.out.printf("  at %8s  took %5s  cpu %5s  factor %s%n",
                    seconds(r[0] - origin), seconds(r[1] - r[0]), seconds(r[2] * 1000), factor(r[4]));
            }
            if (reason == null && total != null) {
                System.out.printf("total %s wall=%s budget=%s limit=%s C=%s f=%s judged=%s Q=%s/%s S=%s%s%n",
                    total.get(1), total.get(2), total.get(3), total.get(4), total.get(5), total.get(6), total.get(7),
                    total.get(8), total.get(9), total.get(10), total.get(11));
            } else {
                String cpu = "unavailable", f = "unavailable", judged = "unavailable", q = "unavailable", share = "unavailable";
                if (!meta.isEmpty()) {
                    long minimum = readings.stream().mapToLong(r -> r[4]).min().orElse(1000);
                    f = factor(minimum); q = meta.get(5) + "/" + meta.get(6);
                    long den = number(meta.get(6));
                    share = seconds(number(meta.get(7)) * number(meta.get(5)) / den);
                    String current = usage(Path.of(meta.get(4)));
                    if (!meta.get(3).isEmpty() && !current.isEmpty()) {
                        long p = readings.stream().filter(r -> r[1] <= clockUs()).mapToLong(r -> r[3]).sum();
                        long c = Math.max(0, number(current) - number(meta.get(3)) - p);
                        cpu = seconds(c); judged = seconds(c * 1000 / minimum);
                    }
                }
                // Older stand-in consumers declare a verdict without a TOTAL
                // record. Preserve that declaration rather than printing failure
                // alongside a successful child exit; missing numbers stay explicit.
                String declaration = reason == null ? read(control.resolve("verdict")) : "";
                if (declaration.isEmpty()) declaration = "FAILED, " + (reason == null ? "no verdict" : reason);
                System.out.printf("total %s wall=%.1f limit=%s C=%s f=%s judged=%s Q=%s S=%s tier=%s host-load=%s%n",
                    declaration, (System.nanoTime() - start) / 1e9,
                    limit == 0 ? "none" : "" + limit, cpu, f, judged, q, share, tier, load);
            }
        }
    }
    static void removeControl(Path control) throws IOException {
        try (var files = Files.walk(control)) {
            for (Path file : files.sorted(Comparator.reverseOrder()).toList()) Files.deleteIfExists(file);
        }
    }
    public static void main(String[] args) throws Throwable {
        // env -i / LC_ALL=C must not replace UTF-8 step names with question marks.
        System.setOut(new PrintStream(new FileOutputStream(FileDescriptor.out), true, StandardCharsets.UTF_8));
        if (args[0].equals("--render")) {
            Path control = Path.of(args[1]);
            new Table(control).render(control, "library", System.nanoTime(), 0, null);
            return;
        }
        if (args[0].equals("--proc-text-test")) {
            System.out.print(procText(Path.of(args[1])));
            return;
        }
        if ((int) Native.PRCTL.invokeExact(36, 1L, 0L, 0L, 0L) != 0)
            throw new IllegalStateException("PR_SET_CHILD_SUBREAPER failed");
        Path control = Path.of(args[0]);
        Files.createFile(control.resolve("supervisor"));
        String tier = args[2];
        // Self-tests invoke the same supervisor with small literal limits. Production limits
        // depend only on the tier argument; neither variables nor a caller file chooses them.
        int limit = switch (tier) { case "t0" -> 180; case "gate" -> 1800; case "deep" -> 0;
            case "--supervisor-test" -> 2; default -> throw new IllegalArgumentException(tier); };
        long start = System.nanoTime(), deadline = limit == 0 ? Long.MAX_VALUE : start + limit * 1_000_000_000L;
        var command = List.of("/usr/bin/bash", "--noprofile", "--norc", "-c",
            ". \"$1\"; exec /usr/bin/bash --noprofile --norc \"$2\" --supervised \"$3\" \"$4\"",
            "gate", control.resolve("environment").toString(), args[1], control.toString(), tier);
        Process child = new ProcessBuilder(command).inheritIO().start();
        long ending = 0;
        boolean limited = false, cleaning = false, acknowledged = false;
        boolean wallDumped = false;
        long nextAccounting = 0;
        Table interrupted = null;
        while (true) {
            long now = System.nanoTime();
            boolean alive = child.isAlive();
            if (now >= deadline) limited = true;
            boolean request = Files.exists(control.resolve("cleanup"));
            if (!cleaning && now >= nextAccounting) {
                // Read only adopted children; these are the detached daemons the
                // step CPU excludes. No process or memo verdict depends on it.
                daemonSample(child.pid());
                stepSample(control, tier, now);
                nextAccounting = now + 200_000_000L;
            }
            if (request && alive && !acknowledged) {
                try {
                    String stat = stat(child.pid());
                    // The bash stops itself with a builtin before asking us to finish cleanup.
                    // No polling helper of the bash can keep the descendants nonempty.
                    request = stat.charAt(stat.lastIndexOf(')') + 2) == 'T';
                } catch (IOException ignored) { request = false; }
            }
            if (limited || !alive || (request && !acknowledged)) {
                if (limited && !wallDumped) {
                    // The dump precedes TERM/KILL, while wait channels, fd targets
                    // and lock ownership still describe the stopped step.
                    dumpPending(control, "wall-clock limit");
                    wallDumped = true;
                }
                if (interrupted == null && (limited || !alive && !Files.exists(control.resolve("verdict"))))
                    interrupted = new Table(control); // freeze rows and live CPU BEFORE TERM
                if (ending == 0) { ending = now; cleaning = true; }
                long except = alive && !limited ? child.pid() : -1;
                var processes = descendants(child.pid());
                signal(processes, now - ending >= K ? 9 : 15, except);
                if (limited && alive) {
                    int ignored = (int) Native.KILL.invokeExact((int) child.pid(), 18); // deliver TERM to a stopped tier
                }
                boolean empty = processes.stream().noneMatch(p -> p.pid() != except);
                if (empty && alive && !limited && request && !acknowledged) {
                    daemonTable(control);
                    Files.createFile(control.resolve("clean"));
                    int ignored = (int) Native.KILL.invokeExact((int) child.pid(), 18); // SIGCONT
                    acknowledged = true; ending = 0; cleaning = false;
                } else if (empty && !alive) break;
                if (cleaning && now - ending >= G) {
                    limited = true; // D-state or other unkillable process: bounded strict failure.
                    signal(descendants(child.pid()), 9, -1);
                    break;
                }
            }
            Thread.sleep(20);
        }
        boolean verdict = Files.exists(control.resolve("verdict"));
        if (interrupted == null) interrupted = new Table(control);
        interrupted.render(control, tier, start, limit, limited ? "wall-clock limit" : !verdict ? "no verdict" : null);
        int rc = limited || !verdict ? 1 : child.exitValue();
        removeControl(control);
        System.exit(rc);
    }
}
