import java.io.*;
import java.nio.file.*;
import java.util.*;

/** The extra P38/P44 permission paths; no result-store or verdict logic. */
public final class DomainLines {
    interface Attempt { void run() throws IOException; }
    static int refused, allowed;
    static void attempt(String label, Attempt action) {
        try { action.run(); allowed++; System.out.println(label + "\tok"); }
        catch (IOException e) { refused++; System.out.println(label + "\trefused\t" + e.getClass().getSimpleName()); }
    }
    static void fifo(Path path) throws IOException {
        try { NativeDomain.require(NativeDomain.call(259, -100, NativeDomain.path(path).address(), 0010000 | 0600, 0), "mknodat"); }
        catch (Throwable e) { if (e instanceof IOException io) throw io; throw new IllegalStateException(e); }
    }
    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "read" -> {
                int reads = 0;
                for (String name : Arrays.asList(args).subList(1, args.length)) {
                    try { Files.readAllBytes(Path.of(name)); reads++; System.out.println("read\t" + name); }
                    catch (IOException e) { System.out.println("refused\t" + name); }
                }
                if (reads != 0) System.exit(1);
            }
            case "tmp" -> {
                try { Path file = Files.createTempFile("m5-domain-tmp-", ".txt"); Files.delete(file); System.out.println("made"); }
                catch (IOException e) { System.out.println("refused"); }
            }
            case "transfer" -> {
                Path scratch = Path.of(args[1]), readonly = Path.of(args[2]), denied = Path.of(args[3]);
                Path entry = denied.resolve("ab/ab" + "0".repeat(62));
                Files.writeString(scratch.resolve("mine"), "mine");
                attempt("denied create", () -> Files.writeString(denied.resolve("ab/new"), "bytes"));
                attempt("denied mkdir", () -> Files.createDirectory(denied.resolve("ab/directory")));
                attempt("denied symlink", () -> Files.createSymbolicLink(denied.resolve("ab/link"), Path.of("/etc/hostname")));
                attempt("denied fifo", () -> fifo(denied.resolve("ab/fifo")));
                attempt("denied rename within", () -> Files.move(entry, denied.resolve("ab/moved")));
                attempt("denied rename in", () -> Files.move(scratch.resolve("mine"), denied.resolve("ab/mine")));
                attempt("denied rename out", () -> Files.move(entry, scratch.resolve("out")));
                attempt("denied remove", () -> Files.delete(entry));
                attempt("denied truncate", () -> { try (var channel = Files.newByteChannel(entry, StandardOpenOption.WRITE)) { channel.truncate(0); } });
                attempt("denied rmdir", () -> Files.delete(denied.resolve("ab")));
                attempt("readonly write", () -> Files.writeString(readonly.resolve("f"), "other"));
                attempt("readonly hardlink", () -> Files.createLink(scratch.resolve("alias"), readonly.resolve("f")));
                if (Files.exists(scratch.resolve("alias"))) attempt("readonly alias write", () -> Files.writeString(scratch.resolve("alias"), "other"));
                attempt("readonly rename", () -> Files.move(readonly.resolve("f"), scratch.resolve("moved")));
                attempt("readonly truncate", () -> { try (var channel = Files.newByteChannel(readonly.resolve("f"), StandardOpenOption.WRITE)) { channel.truncate(0); } });
                System.out.println("transfer: " + refused + " refused, " + allowed + " allowed");
                if (allowed != 0) System.exit(1);
            }
            default -> throw new IOException("tmp|transfer");
        }
    }
}
