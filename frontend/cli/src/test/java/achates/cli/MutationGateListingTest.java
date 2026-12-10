package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** P37/P44's rule cases on stand-ins; no gate script or fixture-tree read. */
@Tag("fast")
class MutationGateListingTest {
    @TempDir Path scratch;
    URLClassLoader loader;
    Class<?> api,line,listing;
    @BeforeEach void compile() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path cp=Files.createDirectory(scratch.resolve("classes")),empty=Files.createDirectory(scratch.resolve("empty"));
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,
            "--release","21","--class-path",empty.toString(),"--source-path",empty.toString(),"-d",cp.toString(),
            repo.resolve("mutation/GateListing.java").toString(),repo.resolve("mutation/TraceRecord.java").toString(),repo.resolve("mutation/RouteComparison.java").toString()));
        loader=new URLClassLoader(new URL[]{cp.toUri().toURL()},ClassLoader.getPlatformClassLoader());
        api=loader.loadClass("GateListing"); line=loader.loadClass("GateListing$Line"); listing=loader.loadClass("GateListing$Listing");
    }
    @AfterEach void close() throws Exception { if(loader!=null) loader.close(); }
    @Test void aStandInGateWithAnotherProcessRunnerStopsBeforeItsRoute() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path tree=Files.createDirectory(scratch.resolve("stand-in")); Files.createDirectory(tree.resolve("scripts"));
        Files.writeString(tree.resolve("scripts/gate.sh"),"step() { /usr/bin/timeout 1 true; }\nbg_begin() { /usr/bin/timeout 1 true; }\ndeep_modules() { /usr/bin/timeout 1 true; }\ntier_t0() { echo route-ran; }\n");
        Path out=scratch.resolve("out"),err=scratch.resolve("err");
        var process=new ProcessBuilder("/usr/bin/bash",repo.resolve("mutation/gate-listing.sh").toString(),"t0","1700000000").directory(tree.toFile());
        process.environment().clear(); process.environment().putAll(Map.of("PATH","/usr/bin:/bin","HOME",scratch.toString(),"TMPDIR",scratch.toString(),"K0CONTROL",scratch.resolve("control").toString(),"K0LOG",scratch.resolve("log").toString(),"ACHATES_CACHE",Files.createDirectory(scratch.resolve("store")).toString()));
        process.redirectInput(new File("/dev/null")); process.redirectOutput(out.toFile()); process.redirectError(err.toFile());
        assertEquals(2,process.start().waitFor());
        assertTrue(Files.readString(err).contains("process runners differ"));
        assertFalse(Files.readString(out).contains("route-ran"));
    }
    @Test void storeRuleDrainsAMegabyteBodyWhoseFirstLineMatches() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path tree=Files.createDirectory(scratch.resolve("large-gate")); Files.createDirectory(tree.resolve("scripts"));
        StringBuilder gate=new StringBuilder("set -uo pipefail\nbg_begin() { /usr/bin/timeout 1 true; memo_path x; }\nstep() { /usr/bin/timeout 1 true; }\n");
        for(String name:List.of("cost_file","cost_record","install_cli","memo_entry","memo_path","memo_step","reads_loaded_state","step_cost"))
            gate.append(name).append("() { : memo_dir; }\n");
        gate.append("self_test() {\n : memo_dir\n");
        while(gate.length()<1024*1024) gate.append(" : filler to make an early reader kill the writer\n");
        gate.append("}\n"); Files.writeString(tree.resolve("scripts/gate.sh"),gate);
        String source=Files.readString(repo.resolve("mutation/gate-listing.sh"));
        Path rule=Files.writeString(scratch.resolve("rule.sh"),source.substring(0,source.indexOf("printf 'runners"))+"printf 'rule ok\\n'\nexit 0\n");
        Path out=scratch.resolve("rule.out"),err=scratch.resolve("rule.err");
        var process=new ProcessBuilder("/usr/bin/bash",rule.toString(),"t0","1700000000").directory(tree.toFile());
        process.environment().clear(); process.environment().putAll(Map.of("PATH","/usr/bin:/bin","HOME",scratch.toString(),"TMPDIR",scratch.toString(),"K0CONTROL",scratch.resolve("control").toString(),"K0LOG",scratch.resolve("log").toString(),"ACHATES_CACHE",Files.createDirectory(scratch.resolve("store")).toString()));
        process.redirectInput(new File("/dev/null")); process.redirectOutput(out.toFile()); process.redirectError(err.toFile());
        assertEquals(0,process.start().waitFor(),()->{ try { return Files.readString(err); } catch(IOException e) { return e.toString(); } });
        assertEquals("rule ok\n",Files.readString(out)); assertEquals("",Files.readString(err));
    }
    Object line(String name,String... words) throws Exception { return line.getConstructor(String.class,String.class,List.class).newInstance(name,"",List.of(words)); }
    Object listing(Object... lines) throws Exception { return listing.getConstructor(List.class,SortedMap.class,List.class).newInstance(List.of(lines),new TreeMap<String,String>(),List.of("hash of tree   ok  1.2  none")); }
    @Test void p37RouteRowsComeFromTheirOwnTableAndOnlyAccountingLeavesIt() throws Exception {
        Class<?> route=loader.loadClass("RouteComparison");
        String longName="a step whose name extends beyond the printed name column";
        Path log=scratch.resolve("tier.log");
        Files.writeString(log,"an earlier status line\ntier t0: step                              result          seconds    limit      cpu\n"+longName+" ok (memoized) 0.0 - -\nextra step FAILED (2) 1.0 10.0 1.5\ngradle daemons accounting - - 0.1\nQ sources: recorded\ntotal failed\n");
        @SuppressWarnings("unchecked") var rows=(List<Object>)route.getMethod("rows",String.class,Path.class).invoke(null,"t0",log);
        assertEquals(3,rows.size());
        Object listed=this.listing.getConstructor(List.class,SortedMap.class,List.class).newInstance(List.of(line(longName,"bin/achates","coverage")),new TreeMap<String,String>(),List.of("hash of tree ok 1.2 none -"));
        assertEquals(Set.of("extra step"),route.getMethod("missing",this.listing,List.class).invoke(null,listed,rows));
        Files.writeString(log,"Q sources: no table\n");
        assertThrows(InvocationTargetException.class,()->route.getMethod("rows",String.class,Path.class).invoke(null,"t0",log));
    }
    @Test void listingComparesNamesAndOccurrencesInsteadOfOrderAndFindsAPlantedRow() throws Exception {
        Object a=line("one","bin/achates","coverage"),b=line("two","bin/achates","fixtures","lint");
        var same=api.getMethod("same",listing,listing);
        same.invoke(null,listing(a,b,a),listing(b,a,a));
        var error=assertThrows(InvocationTargetException.class,()->same.invoke(null,listing(a,b,a),listing(a,b)));
        assertInstanceOf(IOException.class,error.getCause());
    }
    @Test void twoDatesNameTheFreshLineAndAnUnknownFamilyStops() throws Exception {
        Object a=line("fixed","bin/achates","coverage");
        Object first=line("fresh","bin/achates","near-miss","--seed","1"),second=line("fresh","bin/achates","near-miss","--seed","2");
        assertEquals(Set.of("fresh"),api.getMethod("freshNames",listing,listing,String.class,String.class).invoke(null,listing(a,first),listing(second,a),"1","2"));
        var family=api.getMethod("family",line,boolean.class);
        assertEquals("Fr",family.invoke(null,first,true));
        assertEquals("W",family.invoke(null,a,false));
        var error=assertThrows(InvocationTargetException.class,()->family.invoke(null,line("plant","bash","scripts/fetch-sv-benchmarks.sh"),false));
        assertTrue(error.getCause().getMessage().contains("line in no family"));
    }
    @Test void aDifferentSeedThatIsNotTheListingsDateStops() throws Exception {
        Object first=line("fresh","bin/achates","near-miss","--seed","1"),other=line("fresh","bin/achates","near-miss","--seed","3");
        var error=assertThrows(InvocationTargetException.class,()->api.getMethod("freshNames",listing,listing,String.class,String.class).invoke(null,listing(first),listing(other),"1","2"));
        assertTrue(error.getCause().getMessage().contains("other than the date: fresh"));
    }
    @Test void streamingReaderKeepsEveryRowAndStillStopsOnAnIncompleteRecord() throws Exception {
        Class<?> trace=loader.loadClass("TraceRecord"); Field header=trace.getDeclaredField("HEADER"); header.setAccessible(true);
        Path record=scratch.resolve("record"); String path=scratch.resolve("input").toUri().toString();
        String command=Base64.getEncoder().encodeToString("stand-in".getBytes(StandardCharsets.UTF_8));
        String row="20\t0\topenat\t0\t3\t"+path+"\t"+path+"\t"+command+"\t\tregular-file\n";
        String text=header.get(null)+"\nhelper\t20\n"+row+row;
        Files.writeString(record,text+"end\t20\t0\n");
        var rows=new ArrayList<Object>(); java.util.function.Consumer<Object> receive=rows::add;
        var scan=trace.getMethod("scan",Path.class,java.util.function.Consumer.class);
        scan.invoke(null,record,receive);
        var again=new ArrayList<Object>(); scan.invoke(null,record,(java.util.function.Consumer<Object>)again::add);
        assertEquals(again,rows);
        assertEquals(2,rows.size());
        Files.writeString(record,text);
        var error=assertThrows(InvocationTargetException.class,()->scan.invoke(null,record,receive));
        assertEquals("trace has no end row",error.getCause().getMessage());
    }
}
