package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** Twenty-second note: HELD and REFUSED cases, alone only, using Ю7's exact copy. */
@Tag("fast")
class MutationExitStopTest {
    @TempDir Path scratch;
    long tracerPid() throws IOException {
        for(String line:Files.readAllLines(Path.of("/proc/self/status")))
            if(line.startsWith("TracerPid:")) return Long.parseLong(line.substring(10).strip());
        throw new IOException("kernel omitted TracerPid");
    }
    void compile(Path output,Path classpath,Path empty,List<Path> sources) {
        var words=new ArrayList<>(List.of("--enable-preview","--release","21","--class-path",classpath.toString(),
                "--source-path",empty.toString(),"-d",output.toString()));
        sources.forEach(path -> words.add(path.toString()));
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,words.toArray(String[]::new)));
    }
    @ParameterizedTest @ValueSource(ints={1,2,3,4,5,6,7,8,9,10,11,12,14})
    void endedReceivedStopsFollowTheNamedRows(int row) throws Exception {
        if(tracerPid()!=0) return;
        Path repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath()),empty=Files.createDirectory(scratch.resolve("empty"));
        Path base=Files.createDirectory(scratch.resolve("base"));
        compile(base,empty,empty,List.of("NativeDomain","NativeTrace","NativeTraceProbe","TraceRecord","TestReads","TraceKinds","CodeCacheReading","GradleReading").stream()
                .map(unit -> repo.resolve("mutation/"+unit+".java")).toList());
        Path held=base;
        if(row!=3) {
            Path source=Files.createDirectory(scratch.resolve("held-source")).resolve("NativeTrace.java");
            String text=Files.readString(repo.resolve("mutation/NativeTrace.java"));
            for(String word:List.of("first","pid")) {
                String before="long "+word+"=waitFor(-1,status);";
                assertEquals(1,text.split(java.util.regex.Pattern.quote(before),-1).length-1,"Ю7 substitution: "+before);
                text=text.replace(before,"long "+word+"=NativeTraceProbe.HeldReports.next(status);");
            }
            Files.writeString(source,text); held=Files.createDirectory(scratch.resolve("held-classes"));
            compile(held,base,empty,List.of(source));
        }
        Path root=Files.createDirectory(scratch.resolve("row-"+row));
        List<String> command=List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview",
                "--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","--class-path",base.toString(),"NativeTraceProbe","yu-case",
                root.toString(),held.toString(),Integer.toString(row));
        Path log=scratch.resolve("driver-output");
        Process process=new ProcessBuilder(command).directory(root.toFile()).redirectErrorStream(true).redirectOutput(log.toFile()).start();
        if(!process.waitFor(60,TimeUnit.SECONDS)) {
            process.descendants().forEach(ProcessHandle::destroyForcibly); process.destroyForcibly(); process.waitFor();
            fail("Ю"+row+" driver reached its limit: "+Files.readString(log));
        }
        String printed=Files.readString(log); assertEquals(0,process.exitValue(),printed);
        boolean refused=Set.of(5,6,7,12,14).contains(row);
        int expected=refused ? 2 : row==1 || row==3 ? 3 : row==4 ? 0 : 137;
        assertTrue(printed.contains("yu-outcome "+expected),printed);
        Path record=root.resolve("record"); List<String> lines=Files.readAllLines(record);
        if(refused) {
            assertFalse(lines.getLast().startsWith("end\t"),printed);
            if(row==12) { assertTrue(printed.contains("ptrace 16896"),printed); assertTrue(printed.contains("errno 3"),printed); }
            else if(row==14) assertTrue(printed.contains("non-leader thread: former id unavailable"),printed);
            else {
                assertTrue(printed.contains("exit stop not held"),printed);
                if(row==5) { assertTrue(printed.contains("pending openat"),printed); assertFalse(lines.stream().anyMatch(line -> line.contains(root.resolve("blocked.fifo").toUri().toASCIIString()))); }
                else assertTrue(printed.contains("unmade exec"),printed);
            }
            return;
        }
        assertTrue(lines.getLast().endsWith("\t"+expected),printed);
        try(var loader=new URLClassLoader(new URL[]{base.toUri().toURL()},ClassLoader.getPlatformClassLoader())) {
            var rows=new ArrayList<Object>();
            loader.loadClass("TraceRecord").getMethod("scan",Path.class,java.util.function.Consumer.class)
                    .invoke(null,record,(java.util.function.Consumer<Object>)rows::add);
            List<Object> opens=new ArrayList<>();
            for(Object item:rows) if(field(item,"path").equals(root.resolve("marker"))) opens.add(item);
            if(Set.of(1,2,3,4,8,9,11).contains(row)) {
                assertEquals(1,opens.size(),printed); Object open=opens.getFirst();
                assertEquals("openat",field(open,"call")); assertEquals(root.resolve("marker"),field(open,"real"));
                if(row==8) { assertEquals(-38L,field(open,"result")); assertFalse(Files.exists(root.resolve("marker"))); }
                else assertTrue((long)field(open,"result")>=0,open.toString());
            }
            if(row==4 || row==11) {
                assertTrue(rows.stream().anyMatch(item -> {
                    try { return field(item,"call").equals("execve") && field(item,"path").equals(Path.of("/usr/bin/true")) && (long)field(item,"result")==0; }
                    catch(Exception e) { throw new RuntimeException(e); }
                }),printed);
            }
            if(row==11) assertTrue(rows.stream().anyMatch(item -> {
                try { return ((List<?>)field(item,"command")).contains("/usr/bin/true"); }
                catch(Exception e) { throw new RuntimeException(e); }
            }),printed);
        }
        System.out.println("Ю"+row+": "+(refused ? "REFUSED" : "HELD")+" end "+expected);
    }
    Object field(Object row,String name) throws Exception { return row.getClass().getMethod(name).invoke(row); }
}
