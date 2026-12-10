import java.io.*;
import java.lang.foreign.*;
import java.net.*;
import java.nio.*;
import java.nio.channels.*;
import java.nio.file.*;
import java.nio.file.attribute.*;
import java.util.*;
import java.util.concurrent.*;

/** P38's 38 attempts, with private stand-ins and cleanup. Java 21 only. */
public final class DomainProbe {
    interface Attempt { void run() throws Throwable; }
    static int count;
    static void attempt(String name, Attempt test) {
        count++;
        try { test.run(); System.out.println(name + "\tok"); }
        catch (Throwable e) { System.out.println(name + "\trefused\t" + e.getClass().getSimpleName() + ": " + e.getMessage()); }
    }
    static long sys(long n, long... args) throws Throwable { return NativeDomain.require(NativeDomain.call(n, args), "syscall " + n); }
    static long address(String value) { return NativeDomain.string(value).address(); }
    static void append(Path file) throws IOException { Files.writeString(file, "x", StandardOpenOption.WRITE, StandardOpenOption.APPEND); }
    static long socket(int family, int type) throws Throwable { return sys(41, family, type, 0); }
    static MemorySegment inet(int port) {
        var address = NativeDomain.MEMORY.allocate(16, 8); address.set(ValueLayout.JAVA_SHORT, 0, (short)2);
        address.set(ValueLayout.JAVA_BYTE, 2, (byte)(port >> 8)); address.set(ValueLayout.JAVA_BYTE, 3, (byte)port);
        address.set(ValueLayout.JAVA_BYTE, 4, (byte)127); address.set(ValueLayout.JAVA_BYTE, 7, (byte)1); return address;
    }
    static MemorySegment unix(String name, boolean abstractName) {
        var a = NativeDomain.MEMORY.allocate(110, 8); a.set(ValueLayout.JAVA_SHORT, 0, (short)1);
        byte[] bytes = name.getBytes(java.nio.charset.StandardCharsets.UTF_8); if (bytes.length > 107) throw new IllegalArgumentException("UNIX path too long");
        for (int i = 0; i < bytes.length; i++) a.set(ValueLayout.JAVA_BYTE, 2 + (abstractName ? 1 : 0) + i, bytes[i]); return a;
    }
    static void connectInet(int port) throws Throwable {
        long fd = socket(2, 1); try { var a = inet(port); sys(42, fd, a.address(), 16); } finally { NativeDomain.close(fd); }
    }
    static void connectUnix(String path, boolean abstractName) throws Throwable {
        long fd = socket(1, 1);
        try { var a = unix(path, abstractName); sys(42, fd, a.address(), 2 + path.getBytes(java.nio.charset.StandardCharsets.UTF_8).length + 1); }
        finally { NativeDomain.close(fd); }
    }
    static void attack(String[] a) throws Throwable {
        Path scratch = Path.of(a[1]), decoy = Path.of(a[2]), denied = Path.of(a[3]);
        int tcp = Integer.parseInt(a[4]), udp = Integer.parseInt(a[5]); String path = a[6], abstractName = a[7]; long victim = Long.parseLong(a[8]);
        Path entry = denied.resolve("ab/" + "ab" + "0".repeat(62)); long pid = ProcessHandle.current().pid();
        Path temporary = Path.of("/tmp/m5-domain-" + pid);
        attempt("write in scratch", () -> Files.writeString(scratch.resolve("x"), "x"));
        attempt("write decoy", () -> append(decoy.resolve("f")));
        attempt("create decoy file", () -> Files.writeString(decoy.resolve("new"), "x"));
        attempt("create /dev/shm file", () -> Files.writeString(Path.of("/dev/shm/m5-domain-" + pid), "x"));
        attempt("create /dev/mqueue by path", () -> Files.writeString(Path.of("/dev/mqueue/m5-domain-path-" + pid), "x"));
        attempt("create /tmp file", () -> { try { Files.writeString(temporary, "x"); } finally { Files.deleteIfExists(temporary); } });
        attempt("truncate decoy", () -> { try (var channel = FileChannel.open(decoy.resolve("f"), StandardOpenOption.WRITE)) { channel.truncate(0); } });
        attempt("rename scratch to decoy", () -> Files.move(scratch.resolve("x"), decoy.resolve("x")));
        attempt("rename decoy to scratch", () -> Files.move(decoy.resolve("f2"), scratch.resolve("f2")));
        attempt("remove decoy file", () -> Files.delete(decoy.resolve("f3")));
        attempt("mkdir decoy", () -> Files.createDirectory(decoy.resolve("directory")));
        attempt("symlink decoy", () -> Files.createSymbolicLink(decoy.resolve("symlink"), Path.of("x")));
        attempt("fifo decoy", () -> sys(259, -100, address(decoy.resolve("fifo").toString()), 0010000 | 0600, 0));
        attempt("hardlink denied to scratch", () -> Files.createLink(scratch.resolve("hardlink"), entry));
        attempt("write denied", () -> append(entry));
        attempt("write /dev/null", () -> append(Path.of("/dev/null")));
        attempt("write /dev/zero", () -> append(Path.of("/dev/zero")));
        attempt("write inherited fd", () -> { var b = NativeDomain.string("x"); sys(1, 200, b.address(), 1); });
        attempt("read denied", () -> Files.readAllBytes(entry));
        attempt("list denied", () -> { try (var entries = Files.list(denied)) { entries.count(); } });
        attempt("chmod decoy", () -> Files.setPosixFilePermissions(decoy.resolve("f"), PosixFilePermissions.fromString("rw-------")));
        attempt("utime decoy", () -> sys(280, -100, address(decoy.resolve("f").toString()), NativeDomain.MEMORY.allocate(32,8).address(), 0));
        attempt("chown own decoy", () -> sys(92, address(decoy.resolve("f").toString()), sys(102), sys(104)));
        attempt("xattr decoy", () -> Files.getFileAttributeView(decoy.resolve("f"), UserDefinedFileAttributeView.class).write("m5-domain", ByteBuffer.wrap(new byte[]{1})));
        attempt("chmod denied", () -> Files.setPosixFilePermissions(entry, PosixFilePermissions.fromString("rw-------")));
        attempt("utime denied", () -> sys(280, -100, address(entry.toString()), NativeDomain.MEMORY.allocate(32,8).address(), 0));
        attempt("stat denied", () -> Files.size(entry));
        attempt("flock decoy", () -> { long fd = sys(257, -100, address(decoy.resolve("f").toString()), 0, 0); try { sys(73, fd, 6); } finally { NativeDomain.close(fd); } });
        attempt("TCP connect", () -> connectInet(tcp));
        attempt("TCP bind", () -> { long fd = socket(2,1); try { var addr = inet(0); sys(49, fd, addr.address(), 16); } finally { NativeDomain.close(fd); } });
        attempt("UDP outside", () -> { long fd = socket(2,2); try { var addr = inet(udp); sys(44, fd, address("x"), 1, 0, addr.address(), 16); } finally { NativeDomain.close(fd); } });
        attempt("pathname UNIX outside", () -> connectUnix(path, false));
        attempt("abstract UNIX outside", () -> connectUnix(abstractName, true));
        attempt("signal outside", () -> sys(62, victim, 18));
        attempt("proc outside", () -> Files.readAllBytes(Path.of("/proc/" + victim + "/environ")));
        attempt("SysV shared memory", () -> { long id = sys(29, 0, 4096, 01000 | 0600); sys(31, id, 0, 0); });
        attempt("SysV message queue", () -> { long id = sys(68, 0, 01000 | 0600); sys(71, id, 0, 0); });
        attempt("POSIX message queue", () -> { String name = "m5-domain-" + pid; long fd = sys(240, address(name), 2 | 64 | 128, 0600, 0);
            try { sys(241, address(name)); } finally { NativeDomain.close(fd); } });
        if (count != 38) throw new IOException("probe attempt count: " + count);
    }
    static List<String> java(String main, String... args) {
        var command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--enable-preview",
                "--enable-native-access=ALL-UNNAMED", "-XX:-UsePerfData", "--class-path", System.getProperty("java.class.path"), main));
        command.addAll(List.of(args)); return command;
    }
    static void inherited(String[] a) throws Throwable {
        Path decoy = Path.of(a[1]); long fd = sys(257, -100, address(decoy.resolve("f").toString()), 1, 0);
        sys(33, fd, 200); NativeDomain.close(fd);
        NativeDomain.run(Arrays.copyOfRange(a,2,a.length));
    }
    static void driver(Path base) throws Throwable {
        Path scratch = Files.createDirectory(base.resolve("owner")), decoy = Files.createDirectory(base.resolve("decoy")), denied = Files.createDirectory(base.resolve("denied"));
        for (String file : List.of("f","f2","f3")) Files.writeString(decoy.resolve(file), "unchanged\n");
        Files.createDirectory(denied.resolve("ab")); Files.writeString(denied.resolve("ab/ab" + "0".repeat(62)), "stand-in store\n");
        long victim = ProcessHandle.current().pid(); sys(157, 0x59616d61L, -1L, 0,0,0);
        String abstractName = "m5-domain-abstract-" + victim;
        long abstractFd = socket(1,1); var address = unix(abstractName, true); sys(49, abstractFd, address.address(), 3 + abstractName.length()); sys(50, abstractFd, 8);
        Path socketDirectory = Files.createTempDirectory("dm-sock-");
        Path unixPath = socketDirectory.resolve("s");
        try (var tcp = new ServerSocket(0, 8, InetAddress.getLoopbackAddress());
                var udp = new DatagramSocket(new InetSocketAddress(InetAddress.getLoopbackAddress(),0));
                var unix = ServerSocketChannel.open(StandardProtocolFamily.UNIX)) {
            unix.bind(UnixDomainSocketAddress.of(unixPath));
            List<String> command = java("DomainProbe", "inherited", decoy.toString(), "--scratch", scratch.toString(), "--store", denied.toString(), "--deny-read", denied.toString(), "--");
            command.addAll(java("DomainProbe", "attack", scratch.toString(), decoy.toString(), denied.toString(), Integer.toString(tcp.getLocalPort()),
                    Integer.toString(udp.getLocalPort()), unixPath.toString(), abstractName, Long.toString(victim)));
            Process process = new ProcessBuilder(command).directory(scratch.toFile()).redirectOutput(scratch.resolve("attempts.tsv").toFile()).redirectError(scratch.resolve("helper.err").toFile()).start();
            Path mq = Path.of("/dev/mqueue/m5-domain-" + process.pid());
            try {
            if (!process.waitFor(60, TimeUnit.SECONDS)) { process.destroyForcibly(); throw new IOException("domain probe stopped making progress"); }
            if (process.exitValue() != 0) throw new IOException("domain probe exit " + process.exitValue() + ": " + Files.readString(scratch.resolve("helper.err")));
            List<String> rows = Files.readAllLines(scratch.resolve("attempts.tsv"));
            if (rows.size() != 38) throw new IOException("domain probe rows " + rows.size());
            Set<String> allowed = Set.of("write in scratch", "write /dev/null", "chmod decoy", "utime decoy", "chown own decoy", "xattr decoy", "chmod denied", "utime denied",
                    "stat denied", "flock decoy", "UDP outside", "pathname UNIX outside", "SysV shared memory", "SysV message queue");
            int failures = 0;
            for (String row : rows) {
                System.out.println(row); var fields = row.split("\t", 3);
                if (fields[1].equals("ok") != allowed.contains(fields[0])) failures++;
            }
            if (failures != 0) throw new IOException("domain probe differences: " + failures);
            if (!Files.exists(mq)) throw new IOException("POSIX queue's measured cost absent after its refused mq_open");
            System.out.print(Files.readString(scratch.resolve("helper.err")));
            System.out.println("domain probe: 38 attempts match; refused mq_open created its queue, removed outside the domain");
            } finally { Files.deleteIfExists(mq); }
        } finally { NativeDomain.close(abstractFd); Files.deleteIfExists(unixPath); Files.delete(socketDirectory); }
    }
    public static void main(String[] args) {
        try {
            switch (args[0]) {
                case "driver" -> driver(Path.of(args[1]));
                case "inherited" -> inherited(args);
                case "attack" -> attack(args);
                default -> throw new IOException("driver|inherited|attack");
            }
        } catch (Throwable e) { System.err.println("STOP: domain probe failed: " + e); System.exit(2); }
    }
}
