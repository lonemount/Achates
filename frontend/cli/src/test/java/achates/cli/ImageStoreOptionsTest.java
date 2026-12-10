package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

@Tag("fast")
class ImageStoreOptionsTest {
    @Test void selectedStoreNoCacheAndArgumentFile() throws Exception {
        Path root = Files.createTempDirectory(Files.createDirectories(Path.of("build/image-store-options")), "case-").toAbsolutePath();
        Path store = root.resolve("store");
        for (String[] args : new String[][] {
                {"diff", "--cache", store.toString(), "--root", root.toString()},
                {"fixtures", "build", "--cache=" + store, "--milestone", "M1"},
                {"fixtures", "ir", "--cache", store.toString(), "--no-cache=false"}})
            assertEquals(store, ImageStoreOptions.store(args).root());
        assertNull(ImageStoreOptions.store(new String[] {"jvm-run", "--no-cache"}));
        assertNull(ImageStoreOptions.store(new String[] {"fixtures", "ir", "--cache", store.toString(), "--no-cache"}));
        Path argfile = Files.writeString(root.resolve("args"), "fixtures build --cache " + store + " --no-cache\n");
        assertNull(ImageStoreOptions.store(new String[] {"@" + argfile}));
        assertEquals(achates.verify.MemoCache.fromEnvironment(System.getenv(), root).root(),
                ImageStoreOptions.store(new String[] {"gen", "--root", root.toString()}).root());
        assertFalse(Files.exists(store), "selection opens no store before the image rule");
    }
}
