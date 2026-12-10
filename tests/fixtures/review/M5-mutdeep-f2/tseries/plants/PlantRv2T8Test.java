package achates.cli;   // Reviewer step 2 (M5-mutdeep-f2) T plant: copied into frontend/cli/src/test/java/achates/cli/ for one run of tseries.sh, then removed

import static org.junit.jupiter.api.Assertions.*;

import java.nio.file.*;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** T8: an O_PATH handle of docs/testing.md (counted apart, N2), then a read of it through /proc/self/fd: red. python3, its own process. */
@Tag("fast")
class PlantRv2T8Test {
    /** The checkout, found by walking up from the working directory (J8 (c): a stat per ancestor, N2). */
    static Path checkout() {
        Path p = Path.of("").toAbsolutePath();
        while (!Files.isRegularFile(p.resolve("versions.toml"))) p = p.getParent();
        return p;
    }

    @Test void readsThroughAHandle() throws Exception {
        Path f = checkout().resolve("docs/testing.md");
        Process p = new ProcessBuilder("/usr/bin/python3", "-I", "-S", "-c",
                "import os,sys; fd=os.open(sys.argv[1], os.O_PATH); r=os.open('/proc/self/fd/%d' % fd, os.O_RDONLY); os.read(r, 16); os.close(r); os.close(fd)", f.toString())
                .directory(Path.of("").toAbsolutePath().toFile()).redirectErrorStream(true).start();
        String output = new String(p.getInputStream().readAllBytes());
        assertEquals(0, p.waitFor(), output);
        System.out.println("EXPECTED\tred-checkout\topenat\t524288\topened\t" + f.toUri().toASCIIString());
    }
}
