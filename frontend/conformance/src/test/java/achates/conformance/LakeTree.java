package achates.conformance;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.StandardCopyOption;
import java.util.List;

/**
 * A scratch root that the Lake route admits (M8-T5s): the checkout's {@code scripts/lake.sh} and the three configuration files of {@code lean/} with their
 * copies under {@code lean/AchatesProof/BuildConfig/}, which the script compares before it starts Lake. The identity of a harness over such a root is what
 * {@code lake --version} says, as it was when the root held {@code lean/lean-toolchain} alone.
 */
final class LakeTree {
  private LakeTree() {}

  static void plant(Path checkout, Path root) throws IOException {
    Files.createDirectories(root.resolve("scripts"));
    Files.copy(checkout.resolve("scripts/lake.sh"), root.resolve("scripts/lake.sh"), StandardCopyOption.REPLACE_EXISTING, StandardCopyOption.COPY_ATTRIBUTES);
    Files.createDirectories(root.resolve("lean/AchatesProof/BuildConfig"));
    for (String name : List.of("lakefile.toml", "lake-manifest.json", "lean-toolchain")) {
      Files.copy(checkout.resolve("lean").resolve(name), root.resolve("lean").resolve(name), StandardCopyOption.REPLACE_EXISTING);
      Files.copy(checkout.resolve("lean").resolve(name), root.resolve("lean/AchatesProof/BuildConfig").resolve(name), StandardCopyOption.REPLACE_EXISTING);
    }
  }
}
