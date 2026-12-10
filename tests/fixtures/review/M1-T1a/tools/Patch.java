import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;

/** Rewrites the one CONSTANT_Utf8 entry `from` of a class file to `to` (same length). Usage: Patch <class> <from> <to>. */
public class Patch {
    public static void main(String[] a) throws Exception {
        Path f = Path.of(a[0]);
        byte[] b = Files.readAllBytes(f);
        byte[] from = a[1].getBytes(StandardCharsets.UTF_8), to = a[2].getBytes(StandardCharsets.UTF_8);
        if (from.length != to.length) throw new IllegalArgumentException("lengths differ");
        int n = 0;
        for (int i = 0; i + from.length + 3 <= b.length; i++) {
            if (b[i] != 1 || b[i + 1] != 0 || (b[i + 2] & 0xff) != from.length) continue;
            boolean m = true;
            for (int j = 0; j < from.length; j++) if (b[i + 3 + j] != from[j]) { m = false; break; }
            if (!m) continue;
            System.arraycopy(to, 0, b, i + 3, to.length);
            n++;
        }
        if (n != 1) throw new IllegalStateException("expected exactly one CONSTANT_Utf8 " + a[1] + ", found " + n);
        Files.write(f, b);
    }
}
