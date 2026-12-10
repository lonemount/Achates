package achates.jdkclosure;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;

/** Exact byte comparison; no sorting, line normalization or digest-only comparison of the reviewed file. */
public final class ListingCheck {
    private ListingCheck() {}
    public static int mismatch(Path listing, byte[] fresh) throws IOException {
        return Arrays.mismatch(Files.readAllBytes(listing), fresh);
    }
}
