package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Optional;

/** Package-private loader seam for the tool's pinned Kotlin library. */
final class KotlinPin {
    private KotlinPin() {}

    static Optional<Path> pinnedKotlinStdlib(ClassLoader loader) {
        try {
            Class<?> unit = Class.forName("kotlin.Unit", false, loader);
            java.security.CodeSource source = unit.getProtectionDomain().getCodeSource();
            if (source == null || source.getLocation() == null) {
                throw new IllegalStateException("kotlin.Unit has no code source or location");
            }
            Path pin = Path.of(source.getLocation().toURI()).toAbsolutePath().normalize();
            if (!Files.isRegularFile(pin)) {
                throw new IllegalStateException("kotlin.Unit's code source is not an existing regular file: " + pin);
            }
            return Optional.of(pin);
        } catch (Throwable e) {
            throw new IllegalStateException("cannot locate kotlin-stdlib: " + e, e);
        }
    }
}
