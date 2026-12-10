package achates.emit;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;

/**
 * review/M8-T5t: a stand-in for the emitter's {@code Emitted}, so that the branch's {@code LeanScratch.java} compiles with the JDK
 * alone. {@code LeanScratch} uses only {@link #writeTo}; the files are the package's modules, written as the real record writes them.
 */
record Emitted(Map<String, String> files) {
    void writeTo(Path dir) throws IOException {
        for (Map.Entry<String, String> f : files.entrySet()) {
            Files.writeString(dir.resolve(f.getKey()), f.getValue(), StandardCharsets.UTF_8);
        }
    }
}
