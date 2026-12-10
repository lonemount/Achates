package achates.lift;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;

/** Compiles one source with ECJ (the pinned batch compiler), as the fixture build does. */
final class Ecj {
    static Path compile(String className, String source) throws IOException {
        Path dir = Files.createTempDirectory("m3ecj");
        Path src = dir.resolve("src").resolve(className.replace('.', '/') + ".java");
        Files.createDirectories(src.getParent());
        Files.writeString(src, source);
        Path out = dir.resolve("classes");
        Files.createDirectories(out);
        StringWriter sw = new StringWriter();
        boolean ok;
        try {
            Class<?> bc = Class.forName("org.eclipse.jdt.core.compiler.batch.BatchCompiler");
            Class<?> progress = Class.forName("org.eclipse.jdt.core.compiler.CompilationProgress");
            ok = (Boolean) bc.getMethod("compile", String[].class, PrintWriter.class, PrintWriter.class, progress).invoke(null,
                    new String[] {"-21", "-g", "-proc:none", "-nowarn", "-d", out.toString(), src.toString()}, new PrintWriter(sw), new PrintWriter(sw), null);
        } catch (ReflectiveOperationException e) {
            throw new IOException("ECJ is not on the class path (the jar of org.eclipse.jdt:ecj 3.46.100): " + e, e);
        }
        if (!ok) {
            throw new IOException("ecj failed:\n" + sw + "\n" + source);
        }
        return out;
    }
}
