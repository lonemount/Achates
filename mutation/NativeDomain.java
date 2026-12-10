import java.io.*;
import java.lang.foreign.*;
import java.lang.invoke.*;
import java.nio.file.*;
import java.util.*;

/** Item 9's Linux helper, using Java 21's preview foreign API; never installed in the CLI jar. */
public final class NativeDomain {
    static final Linker LINKER = Linker.nativeLinker();
    static final MethodHandle[] CALL = new MethodHandle[7];
    static final StructLayout CALL_STATE = Linker.Option.captureStateLayout();
    static final VarHandle ERRNO = CALL_STATE.varHandle(MemoryLayout.PathElement.groupElement("errno"));
    // Each thread keeps its last syscall's state; reading errno never makes another downcall.
    static final ThreadLocal<MemorySegment> STATE = ThreadLocal.withInitial(() -> Arena.ofAuto().allocate(CALL_STATE));
    static {
        var symbols = LINKER.defaultLookup();
        var syscall = symbols.find("syscall").orElseThrow();
        for (int n = 0; n <= 6; n++) {
            MemoryLayout[] args = new MemoryLayout[n + 1]; Arrays.fill(args, ValueLayout.JAVA_LONG);
            CALL[n] = LINKER.downcallHandle(syscall, FunctionDescriptor.of(ValueLayout.JAVA_LONG, args),
                    Linker.Option.firstVariadicArg(1), Linker.Option.captureCallState("errno"));
        }
    }
    static long call(long number, long... args) throws Throwable {
        MemorySegment state = STATE.get();
        return switch (args.length) {
            case 0 -> (long)CALL[0].invokeExact(state, number);
            case 1 -> (long)CALL[1].invokeExact(state, number, args[0]);
            case 2 -> (long)CALL[2].invokeExact(state, number, args[0], args[1]);
            case 3 -> (long)CALL[3].invokeExact(state, number, args[0], args[1], args[2]);
            case 4 -> (long)CALL[4].invokeExact(state, number, args[0], args[1], args[2], args[3]);
            case 5 -> (long)CALL[5].invokeExact(state, number, args[0], args[1], args[2], args[3], args[4]);
            case 6 -> (long)CALL[6].invokeExact(state, number, args[0], args[1], args[2], args[3], args[4], args[5]);
            default -> throw new IllegalArgumentException("syscall argument count");
        };
    }
    static int errno() throws Throwable { return (int)ERRNO.get(STATE.get()); }
    static long require(long result, String operation) throws Throwable {
        if (result < 0) throw new IOException(operation + ": errno " + errno()); return result;
    }
    static final long READ = 1 | 4 | 8, WRITE = 0x7fff & ~READ, IOCTL = 1L << 15, FILE = 1 | 2 | 4 | (1L << 14) | IOCTL;
    static final Arena MEMORY = Arena.ofConfined();
    static Path real(Path path) throws IOException {
        Path absolute = path.toAbsolutePath(), existing = absolute;
        Deque<Path> missing = new ArrayDeque<>();
        while (!Files.exists(existing, LinkOption.NOFOLLOW_LINKS)) {
            if (existing.getParent() == null) throw new IOException("no existing path ancestor: " + path);
            missing.addFirst(existing.getFileName()); existing = existing.getParent();
        }
        Path result = existing.toRealPath();
        for (Path part : missing) result = result.resolve(part);
        return result;
    }
    static boolean beneath(Path path, List<Path> roots) { return roots.stream().anyMatch(path::startsWith); }
    static MemorySegment string(String value) { return MEMORY.allocateUtf8String(value); }
    static MemorySegment path(Path path) {
        String uri = path.toAbsolutePath().toUri().getRawPath();
        var bytes = new ByteArrayOutputStream();
        for (int i = 0; i < uri.length(); i++) {
            char c = uri.charAt(i);
            if (c == '%') { bytes.write(Integer.parseInt(uri.substring(i+1, i+3), 16)); i += 2; }
            else bytes.write(c);
        }
        byte[] value = bytes.toByteArray();
        var pointer = MEMORY.allocate(value.length + 1L); pointer.asSlice(0,value.length).copyFrom(MemorySegment.ofArray(value));
        return pointer;
    }
    static long open(Path path) throws Throwable { return call(257, -100, path(path).address(), 0x200000 | 0x80000, 0); }
    static void close(long fd) throws Throwable { require(call(3, fd), "close descriptor"); }
    static final Map<String, Integer> COUNTS = new TreeMap<>();
    static void grant(long rules, Path path, long access, String kind) throws Throwable {
        long fd = open(path); if (fd < 0) return;
        try {
            if (!Files.isDirectory(path)) access &= FILE;
            var rule = MEMORY.allocate(12, 8); rule.set(ValueLayout.JAVA_LONG, 0, access); rule.set(ValueLayout.JAVA_INT, 8, (int)fd);
            require(call(445, rules, 1, rule.address(), 0), "add rule for " + path);
            COUNTS.merge(kind, 1, Integer::sum);
        } finally { close(fd); }
    }
    static void reads(long rules, Path directory, List<Path> denied, Set<Path> visited) throws Throwable {
        Path canonical = real(directory); if (!visited.add(canonical)) return;
        List<Path> paths;
        try (var entries = Files.list(directory)) { paths = entries.sorted().toList(); }
        for (Path path : paths) {
            Path target;
            try { target = path.toRealPath(); }
            catch (IOException e) { COUNTS.merge("unresolved", 1, Integer::sum); continue; }
            if (beneath(target, denied)) { COUNTS.merge("withheld", 1, Integer::sum); continue; }
            if (denied.stream().anyMatch(d -> d.startsWith(target))) {
                if (Files.isDirectory(target)) reads(rules, target, denied, visited);
            } else grant(rules, path, READ, "read");
        }
    }
    static void descriptors(Path scratch, boolean tmp) throws IOException {
        long nullDevice = (long)Files.getAttribute(Path.of("/dev/null"), "unix:rdev");
        for (int fd = 0; fd <= 2; fd++) {
            Path descriptor = Path.of("/proc/thread-self/fd/" + fd);
            int mode = (int)Files.getAttribute(descriptor, "unix:mode"), type = mode & 0170000;
            boolean allowed = type == 0010000 || type == 0140000;
            if (type == 0020000) allowed = (long)Files.getAttribute(descriptor, "unix:rdev") == nullDevice;
            if (type == 0100000) {
                Path target = descriptor.toRealPath();
                allowed = target.startsWith(scratch) || tmp && target.startsWith(Path.of("/tmp"));
            }
            if (!allowed) throw new IOException("descriptor " + fd + " is outside the allowed pipe/socket/null/write grants: " + Files.readSymbolicLink(descriptor));
        }
    }
    static MemorySegment vector(List<String> values) {
        var array = MEMORY.allocate((values.size()+1L) * 8, 8);
        for (int i = 0; i < values.size(); i++) array.set(ValueLayout.ADDRESS, i*8L, string(values.get(i)));
        array.set(ValueLayout.ADDRESS, values.size()*8L, MemorySegment.NULL); return array;
    }
    static Path executable(String command) throws IOException {
        if (command.contains("/")) return Path.of(command).toAbsolutePath().normalize();
        String[] directories = System.getenv("PATH").split(":", -1);
        for (String directory : directories)
            if (directory.isEmpty() || !Path.of(directory).isAbsolute())
                throw new IOException("PATH entry is empty or relative: <" + directory + ">");
        for (String directory : directories) {
            Path path = Path.of(directory).resolve(command); if (Files.isExecutable(path) && Files.isRegularFile(path)) return path.toAbsolutePath().normalize();
        }
        throw new IOException("command not on the declared PATH: " + command);
    }
    /** One argv builder for K0, K1--K5 and the overlay pass. Environment and cwd remain the caller's explicit inputs. */
    static List<String> command(Path classes, Path scratch, Path store, List<Path> denied, boolean tmp, List<String> target) {
        var words = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "--enable-preview", "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData", "--class-path", classes.toString(),
                "NativeDomain", "--scratch", scratch.toString(), "--store", store.toString()));
        for (Path path : denied) words.addAll(List.of("--deny-read", path.toString()));
        if (tmp) words.add("--tmp");
        words.add("--"); words.addAll(target); return List.copyOf(words);
    }
    static void execute(List<String> command, Path scratch, boolean tmp) throws Throwable {
        MemorySegment path = path(executable(command.getFirst())), argv = vector(command);
        List<String> variables = new ArrayList<>(); new TreeMap<>(System.getenv()).forEach((k,v) -> variables.add(k + "=" + v));
        MemorySegment env = vector(variables);
        System.out.flush(); System.err.flush();
        require(call(436, 3, 0xffffffffL, 2 | 4), "close inherited descriptors");
        descriptors(scratch, tmp);
        require(call(436, 3, 0xffffffffL, 2 | 4), "close before execve");
        require(call(59, path.address(), argv.address(), env.address()), "execve");
        throw new IOException("execve returned without replacing the process");
    }
    static void run(String[] args) throws Throwable {
        if (!System.getProperty("os.arch").equals("amd64") || !System.getProperty("os.name").equals("Linux")) throw new IOException("Linux x86-64 required");
        Map<String, String> options = new LinkedHashMap<>(); List<Path> denied = new ArrayList<>(); boolean tmp = false; int i = 0;
        while (i < args.length && !args[i].equals("--")) {
            String option = args[i++];
            if (option.equals("--tmp") && !tmp) { tmp = true; continue; }
            if (option.equals("--deny-read") && i < args.length) {
                if (args[i].isEmpty()) throw new IOException("empty denied path");
                denied.add(real(Path.of(args[i++]))); continue;
            }
            if (!Set.of("--scratch", "--store").contains(option) || i >= args.length || options.putIfAbsent(option, args[i++]) != null)
                throw new IOException("bad domain argument: " + option);
        }
        if (i == args.length || ++i == args.length || !options.keySet().containsAll(Set.of("--scratch", "--store")))
            throw new IOException("--scratch DIR --store S2 [--deny-read PATH]... [--tmp] -- COMMAND...");
        Path scratch = real(Path.of(options.get("--scratch"))), store = real(Path.of(options.get("--store")));
        if (!Files.isDirectory(scratch) || scratch.startsWith(Path.of("/tmp")) || scratch.startsWith(store)) throw new IOException("scratch beneath /tmp or S2, or not a directory: " + scratch);
        if (store.startsWith(scratch)) throw new IOException("S2 beneath the scratch write grant");
        for (Path deniedPath : denied) if (scratch.startsWith(deniedPath) || deniedPath.startsWith(scratch)
                || tmp && deniedPath.startsWith(Path.of("/tmp"))) throw new IOException("read denial overlaps a directory write grant: " + deniedPath);
        if (tmp && store.startsWith(Path.of("/tmp"))) throw new IOException("S2 beneath /tmp's write grant");
        descriptors(scratch, tmp);
        long abi = require(call(444, 0, 0, 1), "read Landlock ABI");
        if (abi < 6) throw new IOException("Landlock ABI " + abi + ", 6 or later required");
        var attr = MEMORY.allocate(24, 8); attr.set(ValueLayout.JAVA_LONG, 0, READ | WRITE | IOCTL);
        attr.set(ValueLayout.JAVA_LONG, 8, 3); attr.set(ValueLayout.JAVA_LONG, 16, 3);
        long rules = require(call(444, attr.address(), 24, 0), "create ruleset");
        try {
            reads(rules, Path.of("/"), denied, new HashSet<>());
            grant(rules, scratch, READ | WRITE, "write");
            if (tmp) grant(rules, Path.of("/tmp"), READ | WRITE, "write");
            grant(rules, Path.of("/dev/null"), 2 | 4 | (1L << 14) | IOCTL, "write-file");
            System.err.println("domain: abi " + abi + ", " + COUNTS + "; no TCP; abstract UNIX/signal scopes");
            require(call(157, 38, 1, 0, 0, 0), "no_new_privs");
            require(call(446, rules, 0), "restrict self");
        } finally { close(rules); }
        execute(Arrays.asList(args).subList(i, args.length), scratch, tmp);
    }
    public static void main(String[] args) {
        try { run(args); }
        catch (Throwable e) { System.err.println("STOP: domain helper failed: " + e); System.exit(2); }
    }
}
