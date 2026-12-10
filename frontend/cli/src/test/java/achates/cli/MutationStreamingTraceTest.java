package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** Φ4/(φ5): a fixed-size stand-in record larger than the child's heap, including delegated rows. */
@Tag("fast")
class MutationStreamingTraceTest {
    @TempDir Path scratch;
    @Test void phi5JudgesVerificationAndAcknowledgementStreamBeyondTheHeap() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath()),classes=Files.createDirectory(scratch.resolve("classes")),empty=Files.createDirectory(scratch.resolve("empty"));
        Path source=Files.writeString(scratch.resolve("StreamingCase.java"),"""
            import java.io.*;
            import java.nio.file.*;
            import java.util.*;
            public class StreamingCase {
                public static void main(String[] args) throws Exception {
                    if(args[0].equals("emit")) {
                        for(int i=0;i<1024;i++) try(var input=Files.newInputStream(Path.of(args[1]).resolve("data"))) { input.read(); }
                        return;
                    }
                    Path root=Path.of(args[0]),record=root.resolve("copy.tsv"),data=root.resolve("data"),co=root.resolve("checkout");
                    TraceRecord.verifyDelegations(root.resolve("owner.tsv"));
                    TraceRecord.verifyNested(root.resolve("nested.tsv"));
                    if(TraceRecord.copies(root.resolve("owner.tsv")).size()!=1 || TraceRecord.delegations(root.resolve("owner.tsv")).size()!=1) throw new IOException("markers differ");
                    if(!NativeTrace.acknowledged(record,20,0)) throw new IOException("large record not acknowledged");
                    var model=new TestReads.Model(Map.of("test",Set.of(data)),Map.of("test",Set.of()),Map.of());
                    var t=TestReads.judge(record,model,co,root.resolve("git"),root.resolve("common"),root.resolve("jdk"),root.resolve("toolchain"),root.resolve("gradle"),List.of(root.resolve("store")),root.resolve("T"),row -> { throw new IllegalStateException("unexpected T red"); });
                    if(t.red()!=0 || !t.counts().equals(Map.of("bound",1025L))) throw new IOException("T counts differ: "+t);
                    var config=new TraceKinds.Config(co,root,root.resolve("traces"),root.resolve("shared"),root.resolve("jdk"),null,List.of(),List.of(),List.of(),Set.of(data),List.of(),List.of(),Set.of("declared"),"absent");
                    var kinds=TraceKinds.judge(record,config,row -> { throw new IllegalStateException("unexpected kind red"); });
                    if(kinds.red()!=0 || kinds.trace().rows()!=1025 || kinds.trace().lines()!=1028 || !kinds.trace().end().equals("end\\t20\\t0")) throw new IOException("kind summary differs: "+kinds);
                    // Red commands are emitted to a bounded sink, never accumulated by either judge.
                    try(var sink=new PrintWriter(Writer.nullWriter())) {
                        var redModel=new TestReads.Model(Map.of(),Map.of(),Map.of());
                        t=TestReads.judge(record,redModel,root,root.resolve("git"),root.resolve("common"),root.resolve("jdk"),root.resolve("toolchain"),root.resolve("gradle"),List.of(root.resolve("store")),root.resolve("T"),sink::println);
                        if(t.red()!=1025) throw new IOException("T red count differs");
                        var redConfig=new TraceKinds.Config(root,root,root.resolve("traces"),root.resolve("shared"),root.resolve("jdk"),null,List.of(),List.of(),List.of(),Set.of(),List.of(),List.of(),Set.of(),"absent");
                        kinds=TraceKinds.judge(record,redConfig,sink::println);
                        if(kinds.red()!=1025) throw new IOException("kind red count differs");
                    }
                    // Exercise NativeTrace.delegate itself on an oversized record, including its real acknowledgement poll.
                    Files.writeString(data,"bytes");
                    String image=Path.of(System.getProperty("java.home"),"bin/java").toString(),cp=System.getProperty("java.class.path");
                    var javaWords=List.of(image,"--enable-preview","--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","-Xmx24m","--class-path",cp);
                    var command=new ArrayList<String>(javaWords);
                    Path outer=root.resolve("large-owner.tsv"),inner=root.resolve("large-inner.tsv");
                    command.addAll(List.of("NativeTrace","--record",outer.toString(),"--")); command.addAll(javaWords);
                    command.addAll(List.of("NativeTrace","--record",inner.toString(),"--")); command.addAll(javaWords);
                    command.addAll(List.of("StreamingCase","emit",root.toString(),"x".repeat(49152)));
                    var process=new ProcessBuilder(command).directory(root.toFile()).redirectErrorStream(true).redirectOutput(root.resolve("delegation.log").toFile()).start();
                    if(process.waitFor()!=0) throw new IOException("large delegation failed: "+Files.readString(root.resolve("delegation.log")));
                    if(Files.size(inner)<=24*1024*1024) throw new IOException("delegated record did not exceed heap");
                    TraceRecord.scan(inner,row -> {});
                    if(NativeTrace.tracerPid()==0) TraceRecord.verifyDelegations(outer); else TraceRecord.verifyNested(outer);
                    System.out.println("phi5: both judges, red sinks, copies, nested verification and acknowledgement complete");
                }
            }
            """);
        var compile=new ArrayList<>(List.of("--release","21","--enable-preview","--class-path",empty.toString(),"--source-path",empty.toString(),"-d",classes.toString(),source.toString()));
        for(String name:List.of("NativeDomain","NativeTrace","TraceRecord","TraceKinds","TestReads","CodeCacheReading","GradleReading")) compile.add(repo.resolve("mutation/"+name+".java").toString());
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,compile.toArray(String[]::new)));
        String header="trace/6\tpid\tworker\tcall\tflags\tresult\tabs-uri\treal-uri\tcommand-b64\texec-argv-b64\ttype";
        String command=Base64.getEncoder().encodeToString("x".repeat(49152).getBytes(StandardCharsets.UTF_8)),path=scratch.resolve("data").toUri().toASCIIString();
        String first="20\t20\texecve\t-1\t0\t"+path+"\t"+path+"\t"+command+"\t\tregular-file\n";
        String row="20\t20\topenat\t0\t3\t"+path+"\t"+path+"\t"+command+"\t\tregular-file\n";
        Path copy=scratch.resolve("copy.tsv"),owner=scratch.resolve("owner.tsv"),nested=scratch.resolve("nested.tsv");
        try(var out=Files.newBufferedWriter(copy)) { out.write(header+"\nhelper\t20\n"+first); for(int i=0;i<1024;i++) out.write(row); out.write("end\t20\t0\n"); }
        MessageDigest digest=MessageDigest.getInstance("SHA-256");
        try(var input=Files.newInputStream(copy)) { byte[] bytes=new byte[65536]; for(int n;(n=input.read(bytes))!=-1;) digest.update(bytes,0,n); }
        String marker="delegate\t20\t"+copy.toUri()+"\ndelegate-member\t20\t20\ndelegate-start\t20\t20\n";
        String end="delegate-remove\t20\t20\n";
        for(Path record:List.of(owner,nested)) try(var out=Files.newBufferedWriter(record)) {
            out.write(header+"\nhelper\t10\n10\t0\texecve\t-1\t0\t"+path+"\t"+path+"\tc3RhbmQtaW4=\t\tregular-file\n"+marker+first);
            for(int i=0;i<1024;i++) out.write(row);
            out.write(end);
            if(record.equals(owner)) out.write("delegate-copy\t20\t"+copy.toUri()+"\t"+Files.size(copy)+"\t"+HexFormat.of().formatHex(digest.digest())+"\n");
            out.write("end\t10\t0\n");
        }
        assertTrue(Files.size(copy)>24*1024*1024);
        Path output=scratch.resolve("child.log");
        Process child=new ProcessBuilder(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview","--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","-Xmx24m","--class-path",classes.toString(),"StreamingCase",scratch.toString())
                .directory(scratch.toFile()).redirectErrorStream(true).redirectOutput(output.toFile()).start();
        assertEquals(0,child.waitFor(),Files.readString(output));
        assertTrue(Files.readString(output).contains("phi5: both judges"));
    }
}
