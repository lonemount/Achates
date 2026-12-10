package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** Z1–Z4's named (z1)–(z7), using only declared source and private stand-in inputs. */
@Tag("fast")
class MutationCompareTestReadsTest {
    static URLClassLoader loader;
    static Class<?> comparison;
    static Path cp;
    @TempDir Path scratch;
    Path root, bs, be, ps, pe, base, plant, expected;
    @BeforeAll static void compile(@TempDir Path directory) throws Exception {
        cp=Files.createDirectory(directory.resolve("classes"));
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        var errors=new ByteArrayOutputStream();
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,errors,errors,"--release","21","--class-path",cp.toString(),"--source-path",cp.toString(),"-d",cp.toString(),
                repo.resolve("mutation/CompareTestReads.java").toString(),repo.resolve("mutation/CodeCacheReading.java").toString()),errors.toString());
        loader=new URLClassLoader(new URL[]{cp.toUri().toURL()},ClassLoader.getPlatformClassLoader());
        comparison=loader.loadClass("CompareTestReads");
    }
    @AfterAll static void close() throws IOException { if(loader!=null) loader.close(); }
    @BeforeEach void inputs() throws IOException {
        root=Files.createDirectory(scratch.resolve("store"));
        bs=scratch.resolve("base.start"); be=scratch.resolve("base.end"); ps=scratch.resolve("plant.start"); pe=scratch.resolve("plant.end");
        base=scratch.resolve("base.result"); plant=scratch.resolve("plant.result"); expected=Files.writeString(scratch.resolve("expected"),"");
        for(Path listing:List.of(bs,be,ps,pe)) listing(listing);
        result(base); result(plant);
    }
    String uri(Path path) { return path.toUri().toASCIIString().replaceAll("/$", ""); }
    void listing(Path file,String... rows) throws IOException { Files.writeString(file,"store-listing/1\t"+uri(root)+"\n"+String.join("\n",rows)+(rows.length==0 ? "" : "\n")); }
    String row(Path path,long result) { return row(path,result,10); }
    String row(Path path,long result,long pid) {
        return "RED\tred-store\t"+pid+"\t10\topenat\t0\t"+result+"\t"+uri(path)+"\t"+uri(path)+"\t[stand-in]";
    }
    String key(Path path) { return "red-store\topenat\t0\topened\t"+uri(path); }
    void result(Path file,String... rows) throws IOException {
        Files.writeString(file,"models: test-only 0, gate-only 0\n"+String.join("\n",rows)+(rows.length==0 ? "" : "\n")+"T: 1 worker roots; "+rows.length+" red opens\n");
    }
    Object invoke(String method,Class<?>[] types,Object... args) throws Exception { return comparison.getMethod(method,types).invoke(null,args); }
    List<?> check() throws Exception {
        return (List<?>)invoke("check",new Class<?>[]{Path.class,Path.class,Path.class,Path.class,Path.class,Path.class,Path.class},base,bs,be,plant,ps,pe,expected);
    }
    void stop() { assertInstanceOf(IOException.class,assertThrows(InvocationTargetException.class,this::check).getCause()); }
    @Test void z1TwoColdRunsProjectOnlyTheirOwnRemovedNames() throws Exception {
        for(Path end:List.of(be,pe)) listing(end,"directory\tcompile","directory\tcompile/ab");
        result(base,row(root.resolve("compile/ab/drawn-A/result"),3),row(root.resolve("never-made"),-2));
        result(plant,row(root.resolve("compile/ab/drawn-B/result"),4),row(root.resolve("never-made"),-2));
        assertEquals(List.of(),check());
    }
    @Test void z2ADrawnNameHeldAtOneEndIsKeptAndRed() throws Exception {
        result(base,row(root.resolve("drawn-A"),3)); result(plant,row(root.resolve("drawn-B"),4)); listing(pe,"file\tdrawn-B");
        var errors=check(); assertEquals(2,errors.size()); assertTrue(errors.toString().contains("drawn-B"));
    }
    @Test void z3AKeyedEntryRefusedThenOpenedIsNeverProjected() throws Exception {
        String name="ab/ab"+"0".repeat(62);
        for(Path end:List.of(be,pe)) listing(end,"directory\tab","file\t"+name);
        result(base,row(root.resolve(name),-2)); result(plant,row(root.resolve(name),3));
        assertEquals(2,check().size()); assertTrue(check().toString().contains(name));
    }
    @Test void z4OnlyTheOutermostTemporaryComponentChanges() throws Exception {
        result(base,row(root.resolve("outer-A/inner-A/file"),3)); result(plant,row(root.resolve("outer-B/inner-A/file"),4));
        assertEquals(List.of(),check());
        result(plant,row(root.resolve("outer-B/inner-B/file"),4));
        var errors=check(); assertEquals(2,errors.size()); assertTrue(errors.toString().contains("inner-A")); assertTrue(errors.toString().contains("inner-B"));
    }
    @Test void z5ANonemptyStartStopsAndTheCliReturnsTwo() throws Exception {
        listing(bs,"file\tleft-over"); stop();
        var command=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--class-path",cp.toString(),"CompareTestReads"));
        for(Path file:List.of(base,bs,be,plant,ps,pe,expected)) command.add(file.toString());
        Process process=new ProcessBuilder(command).directory(scratch.toFile()).redirectErrorStream(true).start();
        String output=new String(process.getInputStream().readAllBytes(),java.nio.charset.StandardCharsets.UTF_8);
        assertEquals(2,process.waitFor(),output); assertTrue(output.contains("start listing is not empty"),output);
    }
    @Test void z6ExactExpectedRowsPassAndMissingExtraAndRemovedEachFail() throws Exception {
        Path held=root.resolve("held"), added=scratch.resolve("plant-file"), extra=scratch.resolve("extra");
        for(Path end:List.of(be,pe)) listing(end,"file\theld");
        result(base,row(held,3)); result(plant,row(held,3),row(added,4).replace("red-store","red-checkout"));
        Files.writeString(expected,key(added).replace("red-store","red-checkout")+"\n"); assertEquals(List.of(),check());
        result(plant,row(held,3)); assertTrue(check().getFirst().toString().startsWith("MISSING\t"));
        result(plant,row(held,3),row(added,4).replace("red-store","red-checkout"),row(extra,5).replace("red-store","red-other"));
        assertTrue(check().getFirst().toString().startsWith("UNEXPECTED\t"));
        result(plant,row(added,4).replace("red-store","red-checkout")); assertTrue(check().getFirst().toString().startsWith("REMOVED\t"));
    }
    @Test void z7ALiteralMatchesThePrintedProcessAndNoOther() throws Exception {
        Path literal=Path.of("/proc/123/fd/7"); result(plant,row(literal,7,123).replace("red-store","red-unnamed"));
        Files.writeString(expected,key(literal).replace("red-store","red-unnamed")+"\n"); assertEquals(List.of(),check());
        Files.writeString(expected,key(Path.of("/proc/124/fd/7")).replace("red-store","red-unnamed")+"\n"); assertEquals(2,check().size());
        Files.writeString(expected,"process\t123\tred-unnamed\n"); assertEquals(List.of(),check());
        Files.writeString(expected,"process\t123\tred-other\n"); assertEquals(2,check().size());
    }
}
