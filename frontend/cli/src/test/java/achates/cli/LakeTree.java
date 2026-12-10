package achates.cli;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.List;

/**
 * A scratch root that the Lake route admits (M8-T5s): the checkout's {@code scripts/lake.sh} and the three configuration files of {@code lean/} with their
 * copies under {@code lean/AchatesProof/BuildConfig/}, which the script compares before it starts Lake. {@code lean-toolchain} may be given another text, in
 * both places, for a test that plants a pin of its own.
 */
final class LakeTree {
    private LakeTree() {}

    static void plant(Path root) throws IOException {
        plant(root, null);
    }

    static void plant(Path root, String toolchain) throws IOException {
        Path checkout = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Files.createDirectories(root.resolve("scripts"));
        Files.copy(checkout.resolve("scripts/lake.sh"), root.resolve("scripts/lake.sh"), StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.COPY_ATTRIBUTES);
        Files.createDirectories(root.resolve("lean/AchatesProof/BuildConfig"));
        for (String name : List.of("lakefile.toml", "lake-manifest.json", "lean-toolchain")) {
            for (Path to : List.of(root.resolve("lean").resolve(name), root.resolve("lean/AchatesProof/BuildConfig").resolve(name))) {
                if (toolchain != null && name.equals("lean-toolchain")) {
                    Files.writeString(to, toolchain);
                } else {
                    Files.copy(checkout.resolve("lean").resolve(name), to, StandardCopyOption.REPLACE_EXISTING);
                }
            }
        }
    }
}
