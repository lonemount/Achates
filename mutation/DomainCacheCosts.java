package achates.cli;

import achates.verify.*;
import java.nio.*;
import java.nio.file.*;
import java.nio.file.attribute.*;
import java.util.*;
import java.util.concurrent.Callable;

/** ABI 6's metadata costs measured through the installed cache readers, never installed itself. */
public final class DomainCacheCosts {
    public static final List<String> CHANGES = List.of("file-mode", "directory-mode", "time-back", "time-forward", "xattr");
    public static String outcome(Callable<?> action) {
        try { return String.valueOf(action.call()); }
        catch (Exception e) { return "error:" + e.getClass().getSimpleName(); }
    }
    public static void change(Path file, String change) throws Exception {
        switch (change) {
            case "file-mode" -> Files.setPosixFilePermissions(file, Set.of());
            case "directory-mode" -> Files.setPosixFilePermissions(file.getParent(), Set.of());
            case "time-back", "time-forward" -> Files.setLastModifiedTime(file,
                    FileTime.fromMillis(System.currentTimeMillis() + (change.equals("time-back") ? -1 : 1) * 20L * 86_400_000));
            case "xattr" -> Files.getFileAttributeView(file, UserDefinedFileAttributeView.class).write("m5-domain-cost", ByteBuffer.wrap(new byte[]{1}));
            default -> throw new IllegalArgumentException(change);
        }
    }
    public static void undo(Path file) throws Exception {
        Files.setPosixFilePermissions(file.getParent(), PosixFilePermissions.fromString("rwx------"));
        if (Files.exists(file)) Files.setPosixFilePermissions(file, PosixFilePermissions.fromString("rw-------"));
    }
    static final byte[] RESULT = "achates-diff-result/2\nprivate observation\n".getBytes(java.nio.charset.StandardCharsets.UTF_8);
    static final Map<String,byte[]> PARTS = Map.of("unit.lean", "def x := 1\n".getBytes(java.nio.charset.StandardCharsets.UTF_8));
    static CacheKey key() { return new CacheKey().string("kind", "domain-cost"); }
    static void fill(Path store) {
        new MemoCache(store.resolve("result")).put(key(), RESULT);
        new ExtractionMemo(new MemoCache(store.resolve("extract")), "domain-cost").write(key(), PARTS);
    }
    static void read(Path store, String label) {
        MemoCache result = new MemoCache(store.resolve("result"));
        ExtractionMemo extract = new ExtractionMemo(new MemoCache(store.resolve("extract")), "domain-cost");
        System.out.println(label + "\tresult\tread=" + outcome(() -> result.get(key()).map(b -> Arrays.equals(b, RESULT) ? "same-bytes" : "other-bytes").orElse("miss"))
                + "\tkeep=" + outcome(() -> result.put(key(), RESULT)) + "\tnext-read=" + outcome(() -> result.get(key()).isPresent()));
        System.out.println(label + "\textract\tread=" + outcome(() -> extract.read(key()).isPresent())
                + "\tkeep=" + outcome(() -> { extract.write(key(), PARTS); return "returned"; })
                + "\tnext-read=" + outcome(() -> extract.read(key()).isPresent()));
    }
    public static void main(String[] args) {
        try {
            Path store = Path.of(args[1]);
            switch (args[0]) {
                case "fill" -> { fill(store); achates.fixture.DomainCompileCosts.fill(store); }
                case "denied" -> { read(store, "denied"); achates.fixture.DomainCompileCosts.read(store, "denied"); }
                case "metadata" -> {
                    for (String change : CHANGES) {
                        Path own = store.resolve(change); fill(own);
                        Path result = new MemoCache(own.resolve("result")).entry(key());
                        Path extraction = new MemoCache(own.resolve("extract/extract")).entry(key());
                        try { change(result, change); change(extraction, change); read(own, change); }
                        finally { undo(result); undo(extraction); }
                        achates.fixture.DomainCompileCosts.measure(own, change);
                    }
                }
                default -> throw new java.io.IOException("fill|denied|metadata STORE");
            }
        } catch (Throwable e) { System.err.println("STOP: domain cache costs: " + e); System.exit(2); }
    }
}
