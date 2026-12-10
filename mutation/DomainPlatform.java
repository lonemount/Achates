import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;

/** Item 9's platform observations. Only private files are changed; no result store is read. */
public final class DomainPlatform {
    static void remove(Path root) throws IOException {
        try (var files = Files.walk(root)) {
            for (Path file : files.sorted(Comparator.reverseOrder()).toList()) Files.delete(file);
        }
    }
    static void filesystem(Path parent) throws IOException {
        Path directory = Files.createTempDirectory(parent, "m5-domain-fs-");
        try {
            Path first = directory.resolve("first"), next = directory.resolve("next"), entry = directory.resolve("entry");
            Files.writeString(first, "whole-first"); Files.writeString(next, "whole-next");
            Files.createLink(entry, first);
            boolean refused = false;
            try { Files.createLink(entry, next); } catch (FileAlreadyExistsException e) { refused = true; }
            Files.delete(first);
            if (!refused || !Files.readString(entry).equals("whole-first")) throw new IOException("first-writer link differs");
            long before = (long)Files.getAttribute(entry, "unix:ino");
            Files.delete(entry); Files.writeString(entry, "whole-again");
            long after = (long)Files.getAttribute(entry, "unix:ino");
            Path from = Files.createDirectory(directory.resolve("from")); Files.writeString(from.resolve("class"), "complete");
            Path to = directory.resolve("to"); Files.move(from, to, StandardCopyOption.ATOMIC_MOVE);
            if (!Files.readString(to.resolve("class")).equals("complete")) throw new IOException("directory rename differs");
            System.out.println("filesystem\t" + parent + "\t" + Files.getFileStore(directory).type()
                    + "\tlink first writer held; atomic complete-directory rename held; inode " + before + " -> " + after
                    + "; inode identity is not claimed");
        } finally { remove(directory); }
    }
    static List<String> child(Path classes, Path owner, Path store) {
        return NativeDomain.command(classes, owner, store, List.of(store), true,
                List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--class-path", classes.toString(), "DomainPlatform", "perf-child"));
    }
    record Child(Process process, Path perf, BufferedReader output) {}
    static Child start(Path classes, Path owner, Path store) throws IOException {
        Process process = new ProcessBuilder(child(classes, owner, store)).directory(owner.toFile()).redirectErrorStream(true).start();
        var output = process.inputReader();
        String line;
        while ((line = output.readLine()) != null) {
            System.out.println(line);
            if (line.startsWith("perf-child\t")) return new Child(process, Path.of(line.substring("perf-child\t".length())), output);
        }
        throw new IOException("perf child ended before its readiness line");
    }
    static void finish(Child child, boolean kill) throws Exception {
        if (kill) child.process().destroyForcibly();
        else { child.process().getOutputStream().write(10); child.process().getOutputStream().close(); }
        if (!child.process().waitFor(30, TimeUnit.SECONDS)) { child.process().destroyForcibly(); throw new IOException("perf child stalled"); }
        child.output().close();
        if (!kill && child.process().exitValue() != 0) throw new IOException("perf child exit " + child.process().exitValue());
    }
    static void perf(Path classes, Path owner, Path store) throws Exception {
        Path perfRoot = Path.of("/tmp/hsperfdata_" + System.getProperty("user.name"));
        Files.createDirectories(perfRoot);
        // An unused numeric pid, owned by this probe; do not overwrite an existing entry.
        int candidate = 2_147_483_000;
        while (ProcessHandle.of(candidate).isPresent() || Files.exists(perfRoot.resolve(Integer.toString(candidate)))) candidate--;
        Path stale = perfRoot.resolve(Integer.toString(candidate));
        Files.writeString(stale, "private stale perf entry", StandardOpenOption.CREATE_NEW);
        Child normal = null, killed = null, cleaner = null;
        try {
            normal = start(classes, owner, store);
            boolean made = Files.exists(normal.perf()), staleRemoved = !Files.exists(stale);
            finish(normal, false);
            boolean normalRemoved = !Files.exists(normal.perf());
            killed = start(classes, owner, store); boolean beforeKill = Files.exists(killed.perf());
            finish(killed, true); boolean left = Files.exists(killed.perf());
            cleaner = start(classes, owner, store); boolean cleaned = !Files.exists(killed.perf()); finish(cleaner, false);
            System.out.println("hsperfdata\tmade=" + made + "\tstale-removed=" + staleRemoved + "\tnormal-exit-removed=" + normalRemoved
                    + "\tbefore-kill=" + beforeKill + "\tkill-left=" + left + "\tnext-start-cleaned=" + cleaned);
        } finally {
            for (Child child : new Child[]{normal, killed, cleaner}) if (child != null) {
                if (child.process().isAlive()) { child.process().destroyForcibly(); child.process().waitFor(); }
                Files.deleteIfExists(child.perf());
            }
            Files.deleteIfExists(stale);
        }
    }
    public static void main(String[] args) {
        try {
            switch (args[0]) {
                case "perf-child" -> {
                    System.out.println("perf-child\t/tmp/hsperfdata_" + System.getProperty("user.name") + "/" + ProcessHandle.current().pid());
                    System.out.flush(); System.in.read();
                }
                case "filesystem" -> filesystem(Path.of(args[1]));
                case "perf" -> perf(Path.of(args[1]), Path.of(args[2]), Path.of(args[3]));
                default -> throw new IOException("filesystem PARENT | perf CLASSES OWNER DENIED-STORE");
            }
        } catch (Throwable e) { System.err.println("STOP: domain platform probe: " + e); System.exit(2); }
    }
}
