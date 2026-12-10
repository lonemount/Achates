package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** Item 16/P35 module stand-ins. The domain class needs a preview-enabled helper JVM. */
@Tag("fast")
class MutationKDriverTest {
    @TempDir static Path scratch;
    static Path repo,cp;
    @BeforeAll static void compile() throws Exception {
        repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        cp=Files.createDirectory(scratch.resolve("classes")); Path empty=Files.createDirectory(scratch.resolve("empty"));
        var args=new ArrayList<>(List.of("--release","21","--enable-preview","--class-path",empty.toString(),"--source-path",empty.toString(),"-d",cp.toString()));
        for(String name:List.of("B2Cases","CodeCacheCases","CodeCacheReading","GradleReading","CompareTestReads","KRuleCases","KPass","MutationAcceptance","KSteps","KPlants","K5","K0","K0Cases","KLines","RunCatalog","GateListing","FixtureSelection","CliModel","StoreWalk","KRows","KReads","KStores","NativeDomain","NativeTrace","TraceRecord","TraceKinds")) args.add(repo.resolve("mutation/"+name+".java").toString());
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,args.toArray(String[]::new)));
        String jars;
        try(var files=Files.list(repo.resolve("frontend/cli/build/install/achates/lib"))) {
            jars=files.filter(file -> file.toString().endsWith(".jar")).sorted().map(Path::toString).collect(java.util.stream.Collectors.joining(java.io.File.pathSeparator));
        }
        assertFalse(jars.isEmpty(),"the declared install has no jars");
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,"--release","21","--class-path",jars,"--source-path",empty.toString(),"-d",cp.toString(),repo.resolve("mutation/KeyPrecheck.java").toString()));
    }
    void run(String kind) throws Exception {
        Path root=Files.createTempDirectory(Path.of("/var/tmp"),"domain-module-K-driver-");
        try {
            Path out=root.resolve("stdout"),err=root.resolve("stderr");
            var command=List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview","--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","--class-path",cp.toString(),"KRuleCases",repo.toString(),root.toString(),cp.toString(),kind);
            int exit=new ProcessBuilder(command).directory(root.toFile()).redirectOutput(out.toFile()).redirectError(err.toFile()).start().waitFor();
            assertEquals(0,exit,()-> { try { return Files.readString(out)+Files.readString(err); } catch(Exception e) { return e.toString(); } });
            assertTrue(Files.readString(out).contains(kind+": PASS"));
        } finally { try(var files=Files.walk(root)) { for(Path file:files.sorted(Comparator.reverseOrder()).toList()) Files.delete(file); } }
    }
    @Test void p35EachFailingResultMustBeReadAndEachLimitEndedResultMustNotBeRead() throws Exception { run("p35"); }
    @Test void sigma1HasNoDifferentialStopAndK3sBuilderStillHasIt() throws Exception { run("sigma1"); }
    @Test void shaPreparationAndNonResultReadingsRejectEachNamedPlant() throws Exception { run("sha"); }
    @Test void n55FailingPlantsOwnLimitIsInconclusiveOnceAndRedOnRerun() throws Exception { run("n55"); }
    @Test void theRunWideKeyPrecheckStopsOnItsOwnThrow() throws Exception { run("precheck"); }
    @Test void theOverlayPassRequiresItsReadsAndTheRerunCannotBeInconclusive() throws Exception { run("pass"); }
    @Test void ch1ToCh29ReadOnlyTheExactBlockAndJudgeEveryFilledOutcome() throws Exception { run("ch"); }
    @Test void b2HostStateKeepsTheDomainAndEachComparisonStrict() throws Exception { run("b2"); }
}
