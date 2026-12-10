package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** The text of a generated package's lakefile and what a unit's key holds of it (M4-T11d). */
@Tag("fast")
class LeanPackageTest {
    @TempDir Path tmp;

    /** The modules of a small emitted package: whatever the emitter that the CLI calls writes. */
    private static Map<String, String> modules() throws Exception {
        return EmittedPackage.small().files();
    }

    @Test
    void theLakefileHoldsTheTwoBuildSettingsBesideAutoImplicit() throws Exception {
        Path lean = Files.createDirectories(tmp.resolve("lean"));
        Map<String, String> modules = modules();
        String text = LeanPackage.lakefile(lean, modules.keySet());
        // the roots are the modules the emitter wrote, in its order, without Main (the executable's root) and the template
        String roots = EmittedPackage.modules(EmittedPackage.small()).stream().filter(f -> !f.equals("Main.lean")).map(f -> "\"" + f.replace(".lean", "") + "\"")
                .collect(java.util.stream.Collectors.joining(", "));
        assertEquals(
                """
                name = "gen"
                defaultTargets = ["main"]
                leanOptions = { autoImplicit = false, compiler.reuse = false }
                moreLeancArgs = ["-fno-inline-functions"]

                [[require]]
                name = "Achates"
                path = "%s"

                [[lean_lib]]
                name = "Gen"
                roots = [%s]

                [[lean_exe]]
                name = "main"
                root = "Main"
                """.formatted(lean.toRealPath(), roots),
                text);
        assertTrue(text.contains(LeanPackage.BUILD_SETTINGS), text);
        assertTrue(roots.startsWith("\"Types\", \"Consts\", \"Funs\", "), roots);
        assertEquals(modules.containsKey("Ir.lean"), roots.contains("\"Ir\"") && roots.contains("\"Tv\""), "Ir and Tv are roots when the package has them: " + roots);
    }

    /** The roots of the library are the modules of the emitted file map, in its order: a map of five modules gives four roots, the seven of {@code emit} add Ir and Tv. */
    @Test
    void theRootsAreTheModulesOfTheFileMapInItsOrder() throws IOException {
        List<String> five = List.of("Types.lean", "Consts.lean", "Funs.lean", "Bridge.lean", "Main.lean");
        assertEquals(List.of("Types", "Consts", "Funs", "Bridge"), LeanPackage.roots(five));
        List<String> seven = List.of("Types.lean", "Consts.lean", "Funs.lean", "Ir.lean", "Tv.lean", "Bridge.lean", "Main.lean");
        assertEquals(List.of("Types", "Consts", "Funs", "Ir", "Tv", "Bridge"), LeanPackage.roots(seven));
        List<String> withTemplate = new java.util.ArrayList<>(seven);
        withTemplate.add("JdkExternal_Template.lean");
        assertEquals(LeanPackage.roots(seven), LeanPackage.roots(withTemplate), "the template of the external functions is not a module of the library");
        assertEquals(List.of("Funs"), LeanPackage.roots(List.of("Funs.lean", "Funs.olean", "notes.txt", "lakefile.toml")), "only .lean files are modules");
        assertEquals(List.of(), LeanPackage.roots(List.of("Funs.lean\n", "Funs.lean.bak", "Main.lean", "JdkExternal_Template.lean")), "a name that does not end in .lean is no module");
        Path lean = Files.createDirectories(tmp.resolve("lean"));
        assertTrue(LeanPackage.lakefile(lean, seven).contains("roots = [\"Types\", \"Consts\", \"Funs\", \"Ir\", \"Tv\", \"Bridge\"]\n"));
        for (String bad : List.of("a\"b.lean", "sub/Funs.lean", "Fu ns.lean", ".lean", "1Funs.lean", "Fun\\s.lean", "Fun\ns.lean")) {
            IOException refused = assertThrows(IOException.class, () -> LeanPackage.roots(List.of("Types.lean", bad)), bad);
            assertTrue(refused.getMessage().contains("not a module with a plain name"), refused.getMessage());
            assertThrows(IOException.class, () -> LeanPackage.lakefile(lean, List.of(bad)), bad);
        }
    }

    /** A package written from the emitted modules names them as its roots, and a second write of a package with more modules names the added ones. */
    @Test
    void aWrittenPackageNamesTheModulesOfItsEmission() throws Exception {
        Path lean = Files.createDirectories(tmp.resolve("lean"));
        Files.writeString(lean.resolve("lean-toolchain"), "leanprover/lean4:v4.19.0\n");
        achates.emit.Emitted emitted = EmittedPackage.small();
        Path viaModules = tmp.resolve("via-modules");
        Path viaEmitted = tmp.resolve("via-emitted");
        LeanPackage.write(viaModules, emitted.files(), lean);
        LeanPackage.write(viaEmitted, emitted, lean);
        assertEquals(Files.readString(viaModules.resolve("lakefile.toml")), Files.readString(viaEmitted.resolve("lakefile.toml")), "the same roots by either write");
        assertEquals(LeanPackage.lakefile(lean, emitted.files().keySet()), Files.readString(viaEmitted.resolve("lakefile.toml")));
        for (String module : emitted.files().keySet()) {
            assertEquals(emitted.files().get(module), Files.readString(viaEmitted.resolve(module)), module);
        }
    }

    /** The Lean directory a lakefile names is its real path, written as it is (M8-T5s; the person's rule of 2026-10-27, as `LeanScratch` applies it). */
    @Test
    void theLakefileNamesTheRealPathOfTheLeanDirectoryNotTheTextOfALinkOrADotDot() throws Exception {
        Path real = Files.createDirectories(tmp.resolve("checkout/lean"));
        Path other = Files.createDirectories(tmp.resolve("other/sub"));
        Files.createSymbolicLink(tmp.resolve("link"), other);
        Files.createSymbolicLink(tmp.resolve("lean-link"), real);
        for (Path named : List.of(tmp.resolve("lean-link"), tmp.resolve("checkout/../checkout/lean"), tmp.resolve("link/../../checkout/lean"))) {
            assertTrue(LeanPackage.lakefile(named, modules().keySet()).contains("path = \"" + real.toRealPath() + "\"\n"), named.toString());
        }
    }

    /** A real path with a character outside U+0020 to U+007E, a quote or a backslash is refused, naming it, before the first file is written. */
    @Test
    void aLeanDirectoryWhoseRealPathIsNotPlainAsciiIsRefusedBeforeAnyFileIsWritten() throws Exception {
        Map<String, String> modules = modules();
        for (String bad : List.of("q\"uote", "back\\slash", "new\nline", "tab\tstop", "del\u007fete")) {
            Path lean = Files.createDirectories(tmp.resolve(bad).resolve("lean"));
            Files.writeString(lean.resolve("lean-toolchain"), "leanprover/lean4:v4.19.0\n");
            Path out = tmp.resolve("out-" + Math.abs(bad.hashCode()));
            IOException refused = assertThrows(IOException.class, () -> LeanPackage.lakefile(lean, modules.keySet()), bad);
            assertTrue(refused.getMessage().contains("printable ASCII"), refused.getMessage());
            assertThrows(IOException.class, () -> LeanPackage.write(out, modules, lean), bad);
            assertThrows(IOException.class, () -> LeanPackage.write(out, new achates.emit.Emitted(modules, List.of(), List.of()), lean), bad);
            assertFalse(Files.exists(out), bad + ": the refusal comes before the first file");
        }
        // a link whose name holds a quote, to a plain directory, is no refusal: the real path is what is written
        Path plain = Files.createDirectories(tmp.resolve("plain/lean"));
        Path quoted = tmp.resolve("q\"link");
        Files.createSymbolicLink(quoted, plain);
        assertTrue(LeanPackage.lakefile(quoted, modules.keySet()).contains("path = \"" + plain.toRealPath() + "\"\n"));
    }

    @Test
    void aChangedSettingIsAnotherKeyAndTheSameSettingsTheSameKey() throws Exception {
        Map<String, String> modules = modules();
        String base = DiffUnits.hash(DiffUnits.withManifest(modules, "{}"));
        assertEquals(base, DiffUnits.hash(DiffUnits.withManifest(modules, "{}", LeanPackage.BUILD_SETTINGS)));
        String older = "leanOptions = { autoImplicit = false }\n";
        assertNotEquals(base, DiffUnits.hash(DiffUnits.withManifest(modules, "{}", older)));
        assertNotEquals(base, DiffUnits.hash(DiffUnits.withManifest(modules, "{}", LeanPackage.BUILD_SETTINGS + "moreLeancArgs = [\"-O0\"]\n")));
    }

    @Test
    void toolOwnedGeneratedOutputStillRegeneratesItsTemplate() throws IOException {
        Path lean = tmp.resolve("lean");
        Files.createDirectories(lean);
        Files.writeString(lean.resolve("lean-toolchain"), "leanprover/lean4:v4.19.0\n");
        Path out = tmp.resolve("out");
        String name = "JdkExternal_Template.lean";
        LeanPackage.write(out, Map.of(name, "-- earlier generated template\n"), lean);
        LeanPackage.write(out, Map.of(name, "-- current generated template\n"), lean);
        assertEquals("-- current generated template\n", Files.readString(out.resolve(name)));
    }
}
