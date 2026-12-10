package achates.fixture;

import java.nio.file.*;
import achates.cli.DomainCacheCosts;

/** Package-local CompileCache access for the domain cost measurement, outside every installed jar. */
public final class DomainCompileCosts {
    static final String KEY = "ab" + "0".repeat(62);
    static Path source(Path store) throws Exception {
        Path source = Files.createDirectories(store.resolve("classes"));
        Files.write(source.resolve("Cost.class"), new byte[]{(byte)0xca,(byte)0xfe,(byte)0xba,(byte)0xbe});
        return source;
    }
    public static void fill(Path store) throws Exception { new CompileCache(store.resolve("compiled")).store(KEY, source(store)); }
    public static void read(Path store, String label) throws Exception {
        CompileCache cache = new CompileCache(store.resolve("compiled"));
        Path out = Files.createTempDirectory(Path.of(System.getProperty("java.io.tmpdir")), "m5-domain-cost-out-");
        try {
            System.out.println(label + "\tcompile\tread=" + DomainCacheCosts.outcome(() -> cache.restore(KEY, out))
                    + "\tkeep=" + DomainCacheCosts.outcome(() -> { cache.store(KEY, out); return "returned"; })
                    + "\tnext-read=" + DomainCacheCosts.outcome(() -> cache.restore(KEY, out)));
        } finally { CompileCache.deleteTree(out); }
    }
    public static void measure(Path store, String change) throws Exception {
        fill(store);
        Path file = store.resolve("compiled/compile/ab").resolve(KEY).resolve("Cost.class");
        try { DomainCacheCosts.change(file, change); read(store, change); }
        finally { DomainCacheCosts.undo(file); }
    }
}
