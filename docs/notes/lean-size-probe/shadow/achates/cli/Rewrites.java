package achates.cli;

import achates.ir.Ir;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Path;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * A stand-in for the product's {@code achates.cli.Rewrites}, for the probe of M4-T11a only (docs/notes/lean-size-probe.md). It has the product's
 * API and is put before the product's jar on the class path, so the unchanged {@code achates diff} writes the Lean of every generated chunk in
 * the form named by the system property {@code probe.form} ({@code forms.py} in this directory's parent). Nothing under {@code frontend/} is edited.
 */
final class Rewrites {
    static final Rewrites NONE = new Rewrites(null, null);

    Rewrites(String ir, String lean) {}

    boolean active() {
        return false;
    }

    Ir.Document ir(Ir.Document doc) {
        return doc;
    }

    Map<String, String> lean(Map<String, String> files) {
        return leanUncounted(files);
    }

    Map<String, String> leanUncounted(Map<String, String> files) {
        String form = System.getProperty("probe.form", "base");
        String script = System.getProperty("probe.forms");
        if (form.equals("base") || script == null || !files.containsKey("Funs.lean")) {
            return files;
        }
        try {
            Process p = new ProcessBuilder("python3", script, form).start();
            Thread feeder = new Thread(() -> {
                try (var out = p.getOutputStream()) {
                    out.write(files.get("Funs.lean").getBytes(StandardCharsets.UTF_8));
                } catch (IOException ignored) {
                    // the exit code below says it
                }
            });
            feeder.start();
            String text = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            feeder.join();
            if (p.waitFor() != 0) {
                throw new IllegalStateException("forms.py " + form + " failed");
            }
            Map<String, String> out = new LinkedHashMap<>(files);
            out.put("Funs.lean", text);
            return out;
        } catch (IOException | InterruptedException e) {
            throw new IllegalStateException(e);
        }
    }

    String report() {
        return "rewrite=none places=0 units=0 changed=0 skipped=0";
    }

    void write(Path file) throws IOException {}
}
