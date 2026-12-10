package achates.cli;

import achates.emit.Emitted;
import achates.verify.LakeRoute;
import java.io.IOException;
import java.net.URISyntaxException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.stream.Collectors;

/**
 * The Lake package around the files of one emission (docs/naming.md, "The package"): {@code lakefile.toml}, which requires
 * {@code Achates} from {@code lean/} by path and builds {@code Main} natively, and {@code lean-toolchain}, copied from
 * {@code lean/}. The emitter writes the modules (the seven of {@code LeanEmitter.emit}: {@code Types Consts Funs Ir Tv Bridge} and {@code Main}, where {@code Ir}
 * and {@code Tv} hold the term and the semantics products); the package files are this class's, so a golden (the modules) does not hold the absolute path of {@code lean/}. The library's
 * roots are the modules of the file map that was emitted ({@link #roots}), so a module that the emitter adds is built and importable at once.
 */
final class LeanPackage {
    private LeanPackage() {}

    /** The package name, and so the library {@code Gen}. */
    static final String NAME = "gen";

    /**
     * The two build settings of a generated package (decision "M4-decide", item 1; {@code docs/notes/lean-size-probe.md}): no reset or reuse code in the
     * C ({@code compiler.reuse}), and no inlining by the C compiler. Together they cut a unit's {@code lake build} by about a fifth and change no
     * generated module. They are part of the key of every result that runs a generated package's binary ({@link DiffUnits}).
     */
    static final String BUILD_SETTINGS = """
            leanOptions = { autoImplicit = false, compiler.reuse = false }
            moreLeancArgs = ["-fno-inline-functions"]
            """;

    /** The executable's root: a module of the package, but not of the library. */
    private static final String MAIN = "Main.lean";

    /**
     * The template of the external functions ({@code LeanEmitter}'s {@code JdkExternal_Template.lean}): a copy for the user to fill in, in the directory
     * of the package and out of the library.
     */
    private static final String TEMPLATE = "JdkExternal_Template.lean";

    private static final Pattern MODULE = Pattern.compile("([A-Za-z][A-Za-z0-9]*)\\.lean");

    /**
     * The roots of the library {@code Gen}: the modules among {@code files}, the emitter's file names, in the order it wrote them, without the
     * executable's {@code Main} and the template. The seven modules of {@code emit} give {@code Types Consts Funs Ir Tv Bridge}, so that {@code Ir} and {@code Tv} are built
     * and a module can import {@code Ir}; a file map of five (no {@code Ir}, {@code Tv}) gives {@code Types Consts Funs Bridge}.
     *
     * @throws IOException naming the file when a {@code .lean} file is not a module of the top directory with a plain name (a quote or a path in the name
     *     would be written into the lakefile)
     */
    static List<String> roots(Collection<String> files) throws IOException {
        List<String> roots = new ArrayList<>();
        for (String file : files) {
            if (!file.endsWith(".lean") || file.equals(MAIN) || file.equals(TEMPLATE)) {
                continue;
            }
            Matcher m = MODULE.matcher(file);
            if (!m.matches()) {
                throw new IOException("the package has a Lean file that is not a module with a plain name: " + file);
            }
            roots.add(m.group(1));
        }
        return roots;
    }

    /**
     * The text of {@code lakefile.toml} for a library in {@code leanDir} whose modules are {@code files} (see {@link #roots}). It names the real path of
     * {@code leanDir} as {@link LakeRoute#checkedLeanDir} gives it, written as it is: the path is printable ASCII without a quote or a backslash, so a
     * TOML basic string needs no escape, and it is the directory the run's Lake route checks (a link or a {@code ..} in the text is resolved once, here).
     *
     * @throws IOException naming the directory, before any file is written and any Lake process starts, when its real path is not such a path, or the
     *     file that is not a module
     */
    static String lakefile(Path leanDir, Collection<String> files) throws IOException {
        String roots = roots(files).stream().map(r -> "\"" + r + "\"").collect(Collectors.joining(", "));
        return """
                name = "%s"
                defaultTargets = ["main"]
                %s
                [[require]]
                name = "Achates"
                path = "%s"

                [[lean_lib]]
                name = "Gen"
                roots = [%s]

                [[lean_exe]]
                name = "main"
                root = "Main"
                """.formatted(NAME, BUILD_SETTINGS, LakeRoute.checkedLeanDir(leanDir), roots);
    }

    /**
     * Regenerates tool-owned output modules and package files under {@code dir}, including templates. A file whose bytes
     * are already there is not written again, so Lake's incremental build sees no change. CLI emissions use the overload
     * taking {@link Emitted}, which preserves existing templates.
     */
    static void write(Path dir, Map<String, String> modules, Path leanDir) throws IOException {
        Path lean = LakeRoute.checkedLeanDir(leanDir);   // the refusal comes before the first file
        String lakefile = lakefile(lean, modules.keySet());
        for (Map.Entry<String, String> f : modules.entrySet()) {
            writeIfChanged(dir.resolve(f.getKey()), f.getValue().getBytes(StandardCharsets.UTF_8));
        }
        writePackageFiles(dir, lakefile, lean);
    }

    private static void writePackageFiles(Path dir, String lakefile, Path lean) throws IOException {
        writeIfChanged(dir.resolve("lakefile.toml"), lakefile.getBytes(StandardCharsets.UTF_8));
        writeIfChanged(dir.resolve("lean-toolchain"), Files.readAllBytes(lean.resolve("lean-toolchain")));
    }

    /** CLI output preserves user templates through the emitter's writer, skipping unchanged modules for Lake. */
    static void write(Path dir, Emitted emitted, Path leanDir) throws IOException {
        Path lean = LakeRoute.checkedLeanDir(leanDir);   // the refusal comes before the first file
        String lakefile = lakefile(lean, emitted.files().keySet());
        Map<String, String> changed = new LinkedHashMap<>();
        for (var f : emitted.files().entrySet()) {
            Path file = dir.resolve(f.getKey());
            if (!Files.isRegularFile(file) || !Arrays.equals(Files.readAllBytes(file), f.getValue().getBytes(StandardCharsets.UTF_8))) {
                changed.put(f.getKey(), f.getValue());
            }
        }
        new Emitted(changed, emitted.methods(), emitted.notEmitted()).writeTo(dir);
        writePackageFiles(dir, lakefile, lean);
    }

    private static void writeIfChanged(Path file, byte[] bytes) throws IOException {
        if (Files.isRegularFile(file) && Arrays.equals(Files.readAllBytes(file), bytes)) {
            return;
        }
        Files.createDirectories(file.toAbsolutePath().getParent());
        Files.write(file, bytes);
    }

    /**
     * The {@code lean/} directory: {@code explicit} when given; else {@code lean/} of the checkout that holds the working
     * directory; else that of the checkout this program was installed from (so {@code achates lean} works from any directory).
     */
    static Path leanDir(Path explicit) {
        if (explicit != null) {
            return explicit.toAbsolutePath().normalize();
        }
        Path fromCwd = FixturesCommand.findRoot(Path.of("").toAbsolutePath()).resolve("lean");
        if (Files.isRegularFile(fromCwd.resolve("lakefile.toml"))) {
            return fromCwd;
        }
        try {
            Path code = Path.of(LeanPackage.class.getProtectionDomain().getCodeSource().getLocation().toURI());
            Path fromInstall = FixturesCommand.findRoot(code.toAbsolutePath()).resolve("lean");
            if (Files.isRegularFile(fromInstall.resolve("lakefile.toml"))) {
                return fromInstall;
            }
        } catch (URISyntaxException | RuntimeException ignored) {
            // no code source (a test classpath of unusual shape): the message below says what to do
        }
        return fromCwd;
    }
}
