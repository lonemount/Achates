package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import achates.conformance.*;
import achates.diff.*;
import achates.evidence.MonitorRun;
import achates.verify.*;
import java.io.*;
import java.nio.file.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** Item 16/P44: actual keep paths over module stand-ins; never an existing fixture's bytes. */
@Tag("fast")
class MutationKeepOutcomesTest {
    @TempDir Path scratch;
    Path classes() throws Exception {
        Path classes=Files.createDirectory(scratch.resolve("classes")),empty=Files.createDirectory(scratch.resolve("empty")),source=scratch.resolve("Witness.java");
        Files.writeString(source,"public class Witness { public static int add(int a,int b) { return a+b; } public static void target() {} public static void run() { throw new IllegalStateException(\"P44 witness\"); } }");
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,"--release","21","--class-path",empty.toString(),"--source-path",empty.toString(),"-d",classes.toString(),source.toString()));
        return classes;
    }
    static void copy(Path from,Path to) throws IOException {
        try(var files=Files.walk(from)) { for(Path file:files.sorted().toList()) {
            Path out=to.resolve(from.relativize(file));
            assertFalse(Files.isSymbolicLink(file));
            if(Files.isDirectory(file)) Files.createDirectories(out); else Files.copy(file,out);
        } }
    }
    static long results(Path root,String header) throws IOException {
        long found=0;
        try(var files=Files.walk(root)) { for(Path file:files.filter(Files::isRegularFile).toList()) {
            try(var in=Files.newInputStream(file)) { if(new String(in.readNBytes(64),java.nio.charset.StandardCharsets.UTF_8).startsWith(header)) found++; }
        } }
        return found;
    }
    static final String ZERO="{\"v\":\"achates-value/0.1\",\"ok\":0,\"post\":[]}";
    static final class PlantSides implements Sides {
        final String mode;
        PlantSides(String mode) { this.mode=mode; }
        public Answers jvm(List<Path> cp,String method,List<Integer> writes,List<String> input,long timeout) { return new Answers(Collections.nCopies(input.size(),ZERO),1,0,""); }
        public Answers model(Path exe,String method,List<String> input,long timeout,long startup) {
            return switch(mode) {
                case "error" -> throw new IllegalStateException("P44 model error");
                case "crash" -> new Answers(Collections.nCopies(input.size(),"{\"fail\":\"crash\"}"),1,input.size(),"P44 crash");
                case "limit" -> new Answers(Collections.nCopies(input.size(),Sides.TIMEOUT_LINE),1,0,"");
                case "pass" -> new Answers(Collections.nCopies(input.size(),ZERO),1,0,"");
                default -> throw new IllegalArgumentException(mode);
            };
        }
        public void close() {}
    }
    static MethodResult diff(MemoCache store,Unit unit,String mode,String runtime,MutationHits.Trace trace) throws Exception {
        try(var sides=new PlantSides(mode)) {
            return MutationCalls.differential(new Diff(new Diff.Config(Profile.SMOKE,Rows.DEFAULT_SEED,new MemoCache(store.root().resolve("diff")),null,runtime,"lean","jdk",2_000,10_000,1),sides),List.of(unit),trace).getFirst();
        }
    }
    @Test void p44DifferentialErrorCrashAndLimitAreNotKeptAndNoKeyLeavesK4Different() throws Exception {
        Path classes=classes();
        var unit=new Unit("stand-in",List.of(classes),"lean",List.of("Witness#add(II)I"),()->new Unit.Prepared(Path.of("/unused"),Set.of("Witness#add(II)I")));
        for(String mode:List.of("error","crash","limit")) {
            Path a=Files.createDirectory(scratch.resolve(mode+"-A")),below=scratch.resolve(mode+"-copy"),upper=Files.createDirectory(scratch.resolve(mode+"-upper"));
            MethodResult first=diff(new MemoCache(a),unit,mode,"runtime",null);
            assertEquals(mode.equals("error") ? MethodResult.Status.ERROR : MethodResult.Status.FAIL,first.status());
            assertEquals(0,results(a,"achates-diff-result/")); copy(a,below);
            var store=new MemoCache(LayeredStore.root(upper,below)); var trace=MutationHits.trace(store,new PrintWriter(new StringWriter()));
            MethodResult second=diff(store,unit,mode,"runtime",trace);
            assertFalse(second.cached()); assertEquals(first.status(),second.status());
            assertFalse(trace.check("diff",0).passed());
            assertEquals(0,results(upper,"achates-diff-result/"));
        }
        Path a=Files.createDirectory(scratch.resolve("key-A")),b=Files.createDirectory(scratch.resolve("no-key-B"));
        assertTrue(diff(new MemoCache(a),unit,"pass","runtime",null).passed());
        assertTrue(diff(new MemoCache(b),unit,"pass",null,null).passed());
        assertEquals(1,results(a,"achates-diff-result/")); assertEquals(0,results(b,"achates-diff-result/"),"K4's whole walks differ despite two passing rows");
    }
    static OpResult conformance(Path repo,MemoCache store,Path runner,String mode,MutationHits.Trace trace) throws Exception {
        long startupMillis=mode.equals("limit") ? 2_000 : 10_000;
        var harness=new Harness(new Harness.Config(repo,repo.resolve("conformance/cases"),Path.of(System.getProperty("java.home")),Profile.SMOKE,Rows.DEFAULT_SEED,
                new MemoCache(store.root().resolve("conformance")),2_000,startupMillis,1,runner,List.of()));
        return MutationCalls.operation(harness,"iadd",trace);
    }
    @Test @Tag("gate") void p44ConformanceFailureIsKeptAndCrashAndLimitAreNotKept() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath());
        String wrong=achates.value.ValueCodec.encodeOutcome(new achates.value.Outcome.Ok(new achates.value.Value.Int(-424242),List.of()));
        for(String mode:List.of("fail","limit","crash")) {
            Path runner=scratch.resolve("runner-"+mode);
            String body=switch(mode) { case "fail" -> "while IFS= read -r line; do printf '%s\\n' '"+wrong+"'; done"; case "limit" -> "exec /bin/sleep infinity"; default -> "exit 3"; };
            Files.writeString(runner,"#!/bin/sh\n"+body+"\n"); assertTrue(runner.toFile().setExecutable(true));
            Path a=Files.createDirectory(scratch.resolve(mode+"-A")),below=scratch.resolve(mode+"-copy"),upper=Files.createDirectory(scratch.resolve(mode+"-upper"));
            OpResult first=conformance(repo,new MemoCache(a),runner,mode,null);
            assertFalse(first.passed()); if(mode.equals("limit")) assertTrue(first.modelTimeouts()>0); if(mode.equals("crash")) assertTrue(first.crashes()>0);
            assertEquals(mode.equals("fail") ? 1 : 0,results(a,"achates-conformance-result/")); copy(a,below);
            var store=new MemoCache(LayeredStore.root(upper,below)); var trace=MutationHits.trace(store,new PrintWriter(new StringWriter()));
            OpResult second=conformance(repo,store,runner,mode,trace);
            assertEquals(mode.equals("fail"),second.cached());
            assertEquals(mode.equals("fail"),trace.check("conformance",0).passed());
            assertEquals(0,results(upper,"achates-conformance-result/"));
        }
    }
    static MonitorRun.Result witness(EvidenceJudge judge,Path classes,String name) throws Exception {
        var method=EvidenceJudge.class.getDeclaredMethod("bracketRun",List.class,String.class,String.class,List.class,MonitorRun.Options.class); method.setAccessible(true);
        return (MonitorRun.Result)method.invoke(judge,List.of(classes),name,"run",List.of(new MonitorRun.Target("Witness","target","()V",List.of())),new MonitorRun.Options(MonitorRun.Mode.MONITOR,name,List.of(name,"Witness"),Set.of(),Set.of()));
    }
    @Test void p44ThrowerAndAClassThatCannotRunAreKeptAndRead() throws Exception {
        Path classes=classes();
        for(String name:List.of("Witness","NoSuchWitness")) {
            Path a=Files.createDirectory(scratch.resolve(name+"-A")),below=scratch.resolve(name+"-copy"),upper=Files.createDirectory(scratch.resolve(name+"-upper"));
            var first=witness(new EvidenceJudge(new MemoCache(a),Map.of()),classes,name);
            assertNotNull(first.failure()); assertTrue(first.failure().contains(name.equals("Witness") ? "threw" : "could not run"),first.failure());
            assertEquals(1,results(a,"achates-evidence-witness/")); copy(a,below);
            var store=new MemoCache(LayeredStore.root(upper,below)); var trace=MutationHits.trace(store,new PrintWriter(new StringWriter()));
            var second=witness(new EvidenceJudge(store,Map.of()).trace(trace),classes,name);
            assertEquals(first,second); assertTrue(trace.check("evidence",0).passed());
            assertEquals(0,results(upper,"achates-evidence-witness/"));
        }
    }
}
