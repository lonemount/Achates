package achates.cli;

import achates.ir.JsonTree;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Set;

/** The Lake route of a generated package, including an existing lock if there is one. */
record GeneratedTvCoverLake(Path dependency, byte[] lock) {
    private static final String LOCK = "lake-manifest.json";
    private static final List<String> MODULES = List.of("Types.lean", "Consts.lean", "Funs.lean", "Ir.lean", "Tv.lean", "Bridge.lean");

    static GeneratedTvCoverLake read(Path pkg, Path library, Map<String, byte[]> inputs) throws IOException {
        Path lean = library.toRealPath();
        if (!Arrays.equals(LeanPackage.lakefile(lean, MODULES).getBytes(StandardCharsets.UTF_8), inputs.get("lakefile.toml"))
                || !Arrays.equals(Files.readAllBytes(lean.resolve("lean-toolchain")), inputs.get("lean-toolchain"))
                || inputs.containsKey("lakefile.lean")) {
            throw new IOException("package Lake configuration does not use the prepared library: " + pkg);
        }
        Path file = pkg.resolve(LOCK);
        if (Files.notExists(file, java.nio.file.LinkOption.NOFOLLOW_LINKS)) return new GeneratedTvCoverLake(lean, null);
        byte[] bytes = Files.readAllBytes(file);
        try {
            var top = object(JsonTree.parse(bytes));
            if (!top.keySet().equals(Set.of("version", "packagesDir", "packages", "name", "lakeDir", "fixedToolchain"))
                    || !string(top, "version").equals("1.2.0") || !string(top, "name").equals(LeanPackage.NAME)
                    || !string(top, "lakeDir").equals(".lake") || !string(top, "packagesDir").equals(".lake/packages")
                    || !new JsonTree.Bool(false).equals(top.get("fixedToolchain"))
                    || !(top.get("packages") instanceof JsonTree.Arr packages) || packages.items().size() != 1) {
                throw new IllegalArgumentException("unexpected generated lock layout");
            }
            var dep = object(packages.items().getFirst());
            if (!dep.keySet().equals(Set.of("type", "scope", "name", "manifestFile", "inherited", "dir", "configFile"))
                    || !string(dep, "type").equals("path") || !string(dep, "scope").isEmpty() || !string(dep, "name").equals("Achates")
                    || !string(dep, "manifestFile").equals(LOCK) || !string(dep, "configFile").equals("lakefile.toml")
                    || !new JsonTree.Bool(false).equals(dep.get("inherited"))) {
                throw new IllegalArgumentException("unexpected Achates dependency");
            }
            Path resolved = pkg.resolve(string(dep, "dir")).toRealPath();
            if (!resolved.equals(lean)) throw new IllegalArgumentException("Achates resolves to " + resolved + ", expected " + lean);
            return new GeneratedTvCoverLake(resolved, bytes);
        } catch (JsonTree.SyntaxException | IllegalArgumentException | IOException e) {
            throw new IOException("invalid package Lake resolution: " + file + " (" + e.getMessage() + ")", e);
        }
    }

    GeneratedTvCoverLake advanceTo(GeneratedTvCoverLake current, Path pkg) throws IOException {
        // The first lock may pin the same prepared dependency. After that, its bytes must agree.
        if (!dependency.equals(current.dependency) || (lock != null && !Arrays.equals(lock, current.lock))) {
            throw new IOException("package Lake resolution changed: " + pkg);
        }
        return current;
    }

    // Stock lakefiles require the library at its real absolute path. Recreate the lock from
    // that configuration in the isolated package, so a relative lock never relocates a dependency.
    String key() {
        return dependency.toString();
    }

    private static Map<String, JsonTree.Node> object(JsonTree.Node node) {
        if (node instanceof JsonTree.Obj object) return object.members();
        throw new IllegalArgumentException("expected Lake lock object");
    }

    private static String string(Map<String, JsonTree.Node> object, String field) {
        if (object.get(field) instanceof JsonTree.Str str) return str.value();
        throw new IllegalArgumentException("missing Lake lock field " + field);
    }
}
