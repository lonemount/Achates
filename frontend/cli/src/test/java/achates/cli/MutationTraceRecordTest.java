package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.*;
import java.util.*;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;

/** V1/V2: exact retained-copy comparison and the single writer rule on private owner records. */
@Tag("fast")
class MutationTraceRecordTest {
    @TempDir Path scratch;
    URLClassLoader loader;
    String header;
    Path original,copy,owner;
    String first,second;
    @BeforeEach void compile() throws Exception {
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath()), cp=Files.createDirectory(scratch.resolve("classes"));
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,"-d",cp.toString(),repo.resolve("mutation/TraceRecord.java").toString()));
        loader=new URLClassLoader(new URL[]{cp.toUri().toURL()},ClassLoader.getPlatformClassLoader());
        Field field=loader.loadClass("TraceRecord").getDeclaredField("HEADER"); field.setAccessible(true); header=(String)field.get(null);
        original=scratch.resolve("original.tsv"); copy=scratch.resolve("copy.tsv"); owner=scratch.resolve("owner.tsv");
        first=row(20,"execve",-1,0,scratch.resolve("target")); second=row(20,"openat",0,3,scratch.resolve("input"));
        Files.writeString(copy,header+"\nhelper\t20\n"+first+"\n"+second+"\nend\t20\t0\n");
    }
    @AfterEach void close() throws Exception { if(loader!=null) loader.close(); }
    String row(long pid,String call,long flags,long result,Path path) {
        String command=Base64.getEncoder().encodeToString("stand-in".getBytes(StandardCharsets.UTF_8));
        return pid+"\t0\t"+call+"\t"+flags+"\t"+result+"\t"+path.toUri()+"\t"+path.toUri()+"\t"+command+"\t\tregular-file";
    }
    String copyRow() throws Exception {
        byte[] bytes=Files.readAllBytes(copy);
        return "delegate-copy\t20\t"+copy.toUri()+"\t"+bytes.length+"\t"+HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes));
    }
    void owner(String marker,String copyRow,String open) throws Exception {
        Files.writeString(owner,header+"\nhelper\t10\n"+row(10,"execve",-1,0,scratch.resolve("owner-target"))+"\n"
                +marker+(marker.isEmpty() ? "" : "delegate-member\t20\t20\ndelegate-start\t20\t20\n")+first+"\n"+second+"\n"
                +(marker.isEmpty() ? "" : "delegate-remove\t20\t20\n")+copyRow+open+"end\t10\t0\n");
    }
    String marker() { return "delegate\t20\t"+original.toUri()+"\n"; }
    void verify() throws Exception { loader.loadClass("TraceRecord").getMethod("verifyDelegations",Path.class).invoke(null,owner); }
    String stopped() {
        InvocationTargetException failure=assertThrows(InvocationTargetException.class,this::verify);
        assertInstanceOf(IOException.class,failure.getCause()); return failure.getCause().getMessage();
    }
    @Test void removedOriginalUsesItsMeasuredCopyAndReadOnlyOpenPasses() throws Exception {
        owner(marker(),copyRow()+"\n",row(10,"openat",0,3,original)+"\n"); assertFalse(Files.exists(original)); verify();
    }
    @Test void droppedRowWithRecomputedDigestNamesTheFirstDifference() throws Exception {
        Files.writeString(copy,header+"\nhelper\t20\n"+first+"\nend\t20\t0\n"); owner(marker(),copyRow()+"\n","");
        String message=stopped(); assertTrue(message.contains(original.toString()),message); assertTrue(message.contains("first differing position 2"),message);
        assertTrue(message.contains("owner: "+second),message); assertTrue(message.contains("copy: <end>"),message);
    }
    @Test void changedCopyByteStopsOnDigest() throws Exception {
        owner(marker(),copyRow()+"\n",""); Files.writeString(copy,Files.readString(copy).replace("stand", "stAnd")+" ");
        assertTrue(stopped().contains("copy byte count differs"));
        // Same byte count, different bytes must be stopped by the digest itself.
        compileCopy(); owner(marker(),copyRow()+"\n",""); byte[] bytes=Files.readAllBytes(copy); bytes[bytes.length-2]='1'; Files.write(copy,bytes);
        assertTrue(stopped().contains("copy digest differs"));
    }
    void compileCopy() throws Exception { Files.writeString(copy,header+"\nhelper\t20\n"+first+"\n"+second+"\nend\t20\t0\n"); }
    @Test void missingCopyOrOrphanCopyStops() throws Exception {
        owner(marker(),"",""); assertTrue(stopped().contains("missing or premature delegation copy"));
        owner("",copyRow()+"\n",""); assertTrue(stopped().contains("orphan or duplicate delegation copy"));
    }
    @Test void copyWithoutEndStops() throws Exception {
        Files.writeString(copy,header+"\nhelper\t20\n"+first+"\n"+second+"\n"); owner(marker(),copyRow()+"\n","");
        assertTrue(stopped().contains("trace has no end row"));
    }
    @Test void aWriteOpenAfterTheMarkerStopsAndNamesItsOpen() throws Exception {
        owner(marker(),copyRow()+"\n",row(10,"openat",1025,3,original)+"\n");
        String message=stopped(); assertTrue(message.contains("delegated record write open"),message);
        assertTrue(message.contains(original.toString()) && message.contains("openat\t1025"),message);
    }
    void nested() throws Exception { loader.loadClass("TraceRecord").getMethod("verifyNested",Path.class).invoke(null,owner); }
    String nestedStopped() {
        InvocationTargetException failure=assertThrows(InvocationTargetException.class,this::nested);
        assertInstanceOf(IOException.class,failure.getCause()); return failure.getCause().getMessage();
    }
    @Test void delegatedRecordsRejectCopyRowsAndAnOwnerChoiceRejectsMissingCopies() throws Exception {
        owner(marker(),copyRow()+"\n","");
        String message=nestedStopped(); assertTrue(message.contains("copy row in delegated record") && message.contains(owner.toString()),message);
        Files.copy(copy,original); owner(marker(),"",""); nested();
        assertTrue(stopped().contains("missing or premature delegation copy"));
    }
    @Test void aNestedRecordMissingOneRowNamesTheFirstDifference() throws Exception {
        Files.writeString(original,header+"\nhelper\t20\n"+first+"\nend\t20\t0\n"); owner(marker(),"","");
        String message=nestedStopped(); assertTrue(message.contains(original.toString()) && message.contains("first differing position 2"),message);
        assertTrue(message.contains("owner: "+second),message);
    }
    @Test void membershipRequiresAnEarlierMarkerInItsOwnRecord() throws Exception {
        for(String action:List.of("delegate-member","delegate-remove","delegate-start")) {
            owner(marker(),copyRow()+"\n",action+"\t30\t30\n");
            String message=stopped(); assertTrue(message.contains("membership of unmarked tree") && message.contains(owner.toString()) && message.contains(action+"\t30\t30"),message);
        }
    }
}
