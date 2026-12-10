package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.verify.LakeRoute;
import java.io.IOException;
import java.lang.reflect.InvocationTargetException;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * The mutation runner cannot name {@code achates.verify.LakeRoute}: {@code mutation/} is compiled without a class path by {@code key-check.sh} and by the
 * tests that load it. So {@code RunCatalog.lakeRoute} carries the line's shape itself, and this pins the two equal (M8-T5s).
 */
@Tag("fast")
class MutationLakeRouteTest {
    @TempDir Path tmp;

    @Test void theRunnersRouteLineIsTheSharedRoutesLineAndItsRefusalIsBeforeAnyProcess() throws Exception {
        Path classes = Files.createDirectory(tmp.resolve("classes"));
        Path empty = Files.createDirectory(tmp.resolve("empty"));
        Path source = Path.of(System.getProperty("achates.lean.dir")).getParent().resolve("mutation/RunCatalog.java");
        var compiler = ToolProvider.getSystemJavaCompiler();
        try (var manager = compiler.getStandardFileManager(null, null, null)) {
            assertTrue(compiler.getTask(null, manager, null, List.of("--release", "21", "-proc:none", "-classpath", empty.toString(), "-d", classes.toString()),
                    null, manager.getJavaFileObjects(source)).call());
        }
        Path root = Files.createDirectories(tmp.resolve("a checkout/scripts")).getParent();
        Files.writeString(root.resolve("scripts/lake.sh"), "#!/usr/bin/env bash\n");
        Path pkg = Files.createDirectories(tmp.resolve("pkg"));
        try (var loader = new URLClassLoader(new java.net.URL[] {classes.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
            var route = loader.loadClass("RunCatalog").getDeclaredMethod("lakeRoute", Path.class, Path.class, String[].class);
            route.setAccessible(true);
            for (String[] args : new String[][] {{"--version"}, {"build"}, {"build", "AchatesExec", "AchatesExec:static.export"}, {"env", "lean", "x.lean"}}) {
                assertEquals(LakeRoute.command(root, root.resolve("lean"), args), route.invoke(null, root, root.resolve("lean"), args), String.join(" ", args));
                assertEquals(LakeRoute.command(root, pkg, args), route.invoke(null, root, pkg, args), String.join(" ", args));
            }
            Path none = Files.createDirectories(tmp.resolve("none"));
            assertThrows(IOException.class, () -> LakeRoute.command(none, none.resolve("lean"), "build"));
            var refused = assertThrows(InvocationTargetException.class, () -> route.invoke(null, none, none.resolve("lean"), new String[] {"build"}));
            assertInstanceOf(IOException.class, refused.getCause());
            assertTrue(refused.getCause().getMessage().contains(none.resolve("scripts/lake.sh").toString()), refused.getCause().getMessage());
        }
    }
}
