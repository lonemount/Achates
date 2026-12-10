package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

@Tag("fast")
@Tag("solo")
class MutationChangedPathsTest {
    @TempDir Path scratch;
    Path cp, listing, base, branch;
    URLClassLoader loader;
    Method check;
    String r0, r1;
    @BeforeEach void compile() throws Exception {
        Path repo = FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        cp = Files.createDirectory(scratch.resolve("checks"));
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "--release", "21", "-d", cp.toString(),
                repo.resolve("mutation/ChangedPaths.java").toString()));
        loader = new URLClassLoader(new URL[]{cp.toUri().toURL()}, ClassLoader.getPlatformClassLoader());
        Class<?> type = loader.loadClass("ChangedPaths");
        check = type.getMethod("check", Path.class, Path.class, Path.class);
        r0 = (String)type.getField("R0").get(null); r1 = (String)type.getField("R2").get(null);
        listing = scratch.resolve("paths"); base = scratch.resolve("base.kts"); branch = scratch.resolve("branch.kts");
        Files.writeString(listing, "frontend/cli/build.gradle.kts\n");
        Files.writeString(base, "// prefix\n" + r0 + "// suffix\n");
        Files.writeString(branch, "// prefix\n" + r1 + "// suffix\n");
    }
    @AfterEach void close() throws Exception { if (loader != null) loader.close(); }
    List<?> judged() throws Exception { return (List<?>)check.invoke(null, listing, base, branch); }
    void stop(Path listing, Path base, Path branch) {
        var error = assertThrows(InvocationTargetException.class, () -> check.invoke(null, listing, base, branch));
        assertInstanceOf(IOException.class, error.getCause());
    }
    @Test void branchAndEveryApprovedPathPassAndOtherPathsAreNamedRed() throws Exception {
        Files.writeString(listing, Files.readString(listing) + "mutation/check.java\nfrontend/cli/src/main/java/Example.java\ndocs/note.md\nplan/M5-tasks.md\nSTATUS.md\ntests/fixtures/review/M5-mutdeep-f2/case.java\n");
        assertEquals(List.of(), judged());
        List<String> outside = List.of("frontend/ir/build.gradle.kts", "build.gradle.kts", "settings.gradle.kts", "build-logic/src/Example.java", "gradle.properties",
                "versions.toml", "frontend/ir/src/Example.java", "scripts/gate.sh", "mutation-other/check.java");
        Files.writeString(listing, "frontend/cli/build.gradle.kts\n" + String.join("\n", outside) + "\n");
        assertEquals(outside, judged());
    }
    @Test void everyExtraLineDeclarationNarrowingWideningAndRetainedR0IsRed() throws Exception {
        String good = Files.readString(branch);
        for (String changed : List.of("// extra\n" + good, good + "// extra\n", good.replace("// suffix", "// extra\n// suffix"),
                good.replace("    inputs.files", "    inputs.dir(rootProject.layout.projectDirectory.dir(\"bin\")).withPathSensitivity(PathSensitivity.RELATIVE)\n    inputs.files"),
                good.replace("dir(\"mutation\")", "dir(\"mutation/patches\")"), good.replace("dir(\"mutation\")", "dir(\".\")"), good + r0)) {
            Files.writeString(branch, changed);
            assertEquals(List.of("frontend/cli/build.gradle.kts: not the declared change"), judged());
        }
    }
    @Test void movedMissingOrDuplicatedR0AndAnUnlistedDifferenceStop() throws Exception {
        String original = Files.readString(base);
        Files.writeString(base, original + r0); stop(listing, base, branch);
        Files.writeString(base, original.replace(r0, "")); stop(listing, base, branch);
        Files.writeString(base, original); Files.writeString(listing, "mutation/check.java\n"); stop(listing, base, branch);
    }
    @Test void eachMissingFileOrArgumentStopsWithExitTwo() throws Exception {
        Path missing = scratch.resolve("missing");
        stop(missing, base, branch); stop(listing, missing, branch); stop(listing, base, missing);
        for (int omitted = 0; omitted < 3; omitted++) {
            List<String> files = new ArrayList<>(List.of(listing.toString(), base.toString(), branch.toString())); files.remove(omitted);
            var args = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(), "--class-path", cp.toString(), "ChangedPaths")); args.addAll(files);
            Process process = new ProcessBuilder(args).directory(scratch.toFile()).redirectErrorStream(true).start();
            String text = new String(process.getInputStream().readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
            assertTrue(process.waitFor(10, TimeUnit.SECONDS)); assertEquals(2, process.exitValue(), text); assertTrue(text.startsWith("STOP: K(b):"), text);
        }
    }
    @Test void alreadyR2BaseAcceptsOnlyEqualBytesAndApprovedPaths() throws Exception {
        Files.copy(branch,base,StandardCopyOption.REPLACE_EXISTING);
        Files.writeString(listing,"frontend/cli/build.gradle.kts\nmutation/check.java\nfrontend/cli/src/main/java/Example.java\ndocs/note.md\nplan/C1-tasks.md\nSTATUS.md\ntests/fixtures/review/C1-S5-f1/case.java\n");
        assertEquals(List.of(),judged());
        List<String> outside=List.of("frontend/ir/build.gradle.kts","build.gradle.kts","settings.gradle.kts","build-logic/src/Example.java","gradle.properties",
                "versions.toml","frontend/ir/src/Example.java","scripts/gate.sh","mutation-other/check.java");
        Files.writeString(listing,"frontend/cli/build.gradle.kts\n"+String.join("\n",outside)+"\n");
        assertEquals(outside,judged());
    }
    @Test void alreadyR2BaseRejectsEveryBuildFileChange() throws Exception {
        Files.copy(branch,base,StandardCopyOption.REPLACE_EXISTING);
        String good=Files.readString(base);
        for(String changed:List.of(good+"x",good.replace("    val privateStore","    // extra\n    val privateStore"),
                good.replace("dir(\"mutation\")","dir(\"mutation/patches\")"),good+r0)) {
            Files.writeString(branch,changed);
            assertEquals(List.of("frontend/cli/build.gradle.kts: not the declared change"),judged());
        }
    }
    @Test void alreadyR2BaseStopsOnAnUnlistedBuildDifference() throws Exception {
        Files.copy(branch,base,StandardCopyOption.REPLACE_EXISTING);
        Files.writeString(branch,Files.readString(base)+"x");
        Files.writeString(listing,"mutation/check.java\n");
        var error=assertThrows(InvocationTargetException.class,() -> check.invoke(null,listing,base,branch));
        assertEquals("build files differ but the path is absent from the listing",error.getCause().getMessage());
    }
    @Test void duplicatedR2AndNeitherAnchorStopNamingBothAnchors() throws Exception {
        for(String bytes:List.of(r1+r1,"// neither anchor\n")) {
            Files.writeString(base,bytes);
            var error=assertThrows(InvocationTargetException.class,() -> check.invoke(null,listing,base,branch));
            assertInstanceOf(IOException.class,error.getCause());
            String message=error.getCause().getMessage();
            assertTrue(message.contains("R0")); assertTrue(message.contains("R2")); assertTrue(message.endsWith("to the architect"));
            var args=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--class-path",cp.toString(),"ChangedPaths",listing.toString(),base.toString(),branch.toString()));
            Process process=new ProcessBuilder(args).redirectErrorStream(true).start();
            String text=new String(process.getInputStream().readAllBytes(),java.nio.charset.StandardCharsets.UTF_8);
            assertTrue(process.waitFor(10,TimeUnit.SECONDS)); assertEquals(2,process.exitValue(),text); assertTrue(text.startsWith("STOP: K(b):"),text);
        }
    }
}
