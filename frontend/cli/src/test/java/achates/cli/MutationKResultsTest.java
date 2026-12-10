package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** C12 and items 4/16: module stand-ins of report rows and the per-call hit records. */
@Tag("fast")
class MutationKResultsTest {
    @TempDir Path scratch;
    URLClassLoader loader;
    @BeforeEach void compile() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        Path cp=Files.createDirectory(scratch.resolve("classes")),empty=Files.createDirectory(scratch.resolve("empty"));
        var args=new ArrayList<>(List.of("--release","21","--class-path",empty.toString(),"--source-path",empty.toString(),"-d",cp.toString()));
        for(String name:List.of("KRows","KReads","KStores","StoreWalk")) args.add(repo.resolve("mutation/"+name+".java").toString());
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,args.toArray(String[]::new)));
        loader=new URLClassLoader(new URL[]{cp.toUri().toURL()},ClassLoader.getPlatformClassLoader());
    }
    @AfterEach void close() throws Exception { if(loader!=null) loader.close(); }
    Object rows(String kind,String text) throws Exception { return loader.loadClass("KRows").getMethod("read",String.class,String.class).invoke(null,kind,text); }
    Object reads(String text,String suite,long expected) throws Exception { return loader.loadClass("KReads").getMethod("read",String.class,String.class,long.class).invoke(null,text,suite,expected); }
    Object field(Object value,String name) throws Exception { return value.getClass().getMethod(name).invoke(value); }
    static final String METHOD="diff, profile smoke\nresult rows mismatch timeouts not run stop fail jvm ms model ms method (unit)\npass 3 0 0 0 0 12 24 F#f(I)I (spec/F)\n1 method(s) in 1 unit(s): 1 pass, 0 fail, 0 not modeled, 0 error(s); 3 row(s), 0 mismatch(es); 0 memoized\n0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches\n";
    @Test void c12OnlyTheNamedTimesAndMemoMarksLeaveTheComparison() throws Exception {
        Object a=rows("diff",METHOD),b=rows("diff",METHOD.replace("12 24 F", "99 88 F").replace("(spec/F)\n","(spec/F) (memoized)\n").replace("; 0 memoized","; 1 memoized"));
        assertEquals(a,b); assertEquals(true,field(a,"passed"));
        Object changed=rows("diff",METHOD.replace("pass 3 0 0 0 0","pass 3 0 0 1 0"));
        assertNotEquals(field(a,"rows"),field(changed,"rows"));
        assertNotEquals(field(a,"rows"),field(rows("diff",METHOD.replace("F#f(I)I", "F#f  name(I)I")),"rows"));
        assertThrows(InvocationTargetException.class,()->rows("diff",METHOD.replace("stop fail","new column")));
        assertThrows(InvocationTargetException.class,()->rows("diff",METHOD+"unrecognised report line\n"));
        assertThrows(InvocationTargetException.class,()->rows("diff",METHOD.replace("1 method(s)","2 method(s)")));
    }
    @Test void c12PerUnitRowsAndTotalsKeepEveryCountButTheNamedTimes() throws Exception {
        String unit="diff, profile quick\nmethods pass rows mismatch timeouts not run stop fail jvm ms model ms unit\n2 2 6 0 0 0 0 12 24 spec/F\n2 method(s) in 1 unit(s): 2 pass, 0 fail, 0 not modeled, 0 error(s); 6 row(s), 0 mismatch(es); 0 memoized\n0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches\n";
        Object a=rows("diff",unit),b=rows("diff",unit.replace("12 24 spec/F","99 88 spec/F").replace("; 0 memoized","; 2 memoized"));
        assertEquals(a,b); assertEquals(true,field(a,"passed"));
        assertEquals(1,((Map<?,?>)field(a,"rows")).size());
        Object failed=rows("diff",unit.replace("2 2 6 0 0", "2 1 6 1 0").replace("2 pass, 0 fail","1 pass, 1 fail"));
        assertEquals(false,field(failed,"passed"));
        assertThrows(InvocationTargetException.class,()->rows("diff",unit.replace("in 1 unit(s)","in 2 unit(s)")));
    }
    @Test void c12ConformanceAndEvidenceUseTheirOwnDeclaredForms() throws Exception {
        String conf="conformance, profile smoke\noperation result rows mismatch timeouts not run stop fail jvm ms model ms\niadd pass 3 0 0 0 0 12 24\n1 operation(s) run, 0 failed\n0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 JVM row(s) not run, 0 model row(s) not run; 0 JVM failure(s), 0 model failure(s) stopped batches\n";
        assertEquals(true,field(rows("conformance",conf),"passed"));
        Object limited=rows("conformance",conf.replace("iadd pass 3 0 0","iadd error 3 0 1").replace("0 model timeout(s)","1 model timeout(s)").replace("run, 0 failed","run, 1 failed"));
        assertEquals(false,field(limited,"passed")); assertEquals(1L,field(limited,"limits"));
        String evidence="evidence results: 1 equal to tests/fixtures/expected/evidence, 0 differ or are stale or missing, 1 missing (a fixture of M5, listed)\nevidence: 2 method(s) judged, 1 pass, 1 pending, 0 fail, milestone M5, 2 differential result(s) read\n";
        assertEquals(true,field(rows("evidence",evidence),"passed"));
        assertEquals(false,field(rows("evidence",evidence.replace("0 differ","1 differ")),"passed"));
        assertThrows(InvocationTargetException.class,()->rows("evidence",evidence.replace("evidence results:","unknown results:")));
    }
    static final String SHA="a".repeat(64);
    static String read(long bracket,String sub,String layer,boolean open,String sha) { return "mutation-read\t"+bracket+"\t"+open+"\t"+sub+"/aa/"+SHA+"\t"+layer+"\t"+sha+"\n"; }
    static String result(String id,long bracket,String sub,boolean flag) { return "mutation-hit\t"+id+"\t"+bracket+"\t"+sub+"\tname\t"+flag+"\t"+SHA+"\n"; }
    static String unit(String suite,String name,String status,String refs) { return "mutation-unit\t"+suite+"\t"+name+"\t"+status+"\t"+refs+"\n"; }
    @Test void p34TheFlagBracketSubStoreBytesAndOneUseEachAreAllRequired() throws Exception {
        String tail=result("r1",1,"diff",true)+unit("diff","method","pass","r1");
        assertEquals(true,field(reads(read(1,"diff","below",true,SHA)+tail,"diff",1),"allRead"));
        for(String wrong:List.of(read(2,"diff","below",true,SHA),read(1,"conformance","below",true,SHA),read(1,"diff","above",true,SHA),read(1,"diff","below",true,"b".repeat(64))))
            assertEquals(false,field(reads(wrong+tail,"diff",1),"allRead"));
        assertEquals(false,field(reads(read(1,"diff","below",true,SHA)+tail.replace("\ttrue\t"+SHA,"\tfalse\t"+SHA),"diff",1),"allRead"));
        String two=read(1,"diff","below",true,SHA)+result("r1",1,"diff",true)+result("r2",1,"diff",true)+unit("diff","method","pass","r1,r2");
        assertEquals(1L,field(reads(two,"diff",1),"readCount"));
        assertFalse(((List<?>)field(reads(read(1,"diff","below",false,SHA)+tail,"diff",1),"errors")).isEmpty());
    }
    @Test void p34SharedRunsNoResultUnitsAndTheFailingVersusLimitReadBack() throws Exception {
        String shared=read(1,"evidence","below",true,SHA)+result("r1",1,"evidence",false)+unit("evidence","first","fail","r1")+unit("evidence","second","pass","r1");
        Object value=reads(shared,"evidence",2);
        assertEquals(true,field(value,"allRead")); assertEquals(Map.of("first",true,"second",true),field(value,"unitsRead"));
        String none=read(1,"extract","none",true,"")+unit("diff","unsupported","not-modeled","");
        assertEquals(true,field(reads(none,"diff",1),"allRead")); assertEquals(1L,field(reads(none,"diff",1),"noResult"));
        String pair=read(1,"diff","below",true,SHA)+result("r1",1,"diff",true)+result("r2",2,"diff",false)+unit("diff","wrong","fail","r1")+unit("diff","slow","error","r2");
        assertEquals(Map.of("wrong",true,"slow",false),field(reads(pair,"diff",2),"unitsRead"));
        assertFalse(((List<?>)field(reads(pair.replace(unit("diff","slow","error","r2"),""),"diff",2),"errors")).isEmpty());
    }
    Path store(String name,String value) throws Exception {
        Path root=Files.createDirectory(scratch.resolve(name)); Files.writeString(root.resolve("entry"),value); return root;
    }
    @SuppressWarnings("unchecked") Map<String,Object> differences(Path a,Path b) throws Exception {
        return (Map<String,Object>)loader.loadClass("KStores").getMethod("differences",Path.class,Path.class).invoke(null,a,b);
    }
    boolean nondeterminism(Map<String,Object> actual,Map<String,Object> own) throws Exception {
        return (boolean)loader.loadClass("KStores").getMethod("sameNondeterminism",Map.class,Map.class).invoke(null,actual,own);
    }
    @Test void k4TheFallbackNeedsTheSameEntryAndExactlyTheSameChangedLines() throws Exception {
        Path a=store("a","fixed\na\nfixed\n"),b=store("b","fixed\nb\nfixed\n"),again=store("again","fixed\nc\nfixed\n");
        Map<String,Object> actual=differences(a,b),own=differences(a,again);
        assertFalse(actual.isEmpty()); assertTrue(nondeterminism(actual,own));
        Files.writeString(b.resolve("entry"),"fixed\nb\nchanged\n");
        assertFalse(nondeterminism(differences(a,b),own));
        Files.writeString(b.resolve("stray"),"entry"); Files.writeString(again.resolve("stray"),"entry");
        assertFalse(nondeterminism(differences(a,b),differences(a,again)));
    }
    @Test void k4OnlyTheDeclaredTimeLinesAreExcludedFromTheWholeStore() throws Exception {
        Path a=Files.createDirectory(scratch.resolve("a")),b=Files.createDirectory(scratch.resolve("b"));
        for(Path root:List.of(a,b)) Files.createDirectories(root.resolve("diff/aa"));
        Files.writeString(a.resolve("diff/aa/entry"),"achates-diff-result/2\nmillis\t12\nvalue\tkept\n");
        Files.writeString(b.resolve("diff/aa/entry"),"achates-diff-result/2\nmillis\t99\nvalue\tkept\n");
        assertTrue(differences(a,b).isEmpty());
        Files.writeString(b.resolve("diff/aa/entry"),"achates-diff-result/2\nmillis\t99\nvalue\tchanged\n");
        assertEquals(Set.of("diff/aa/entry"),differences(a,b).keySet());
    }
}
