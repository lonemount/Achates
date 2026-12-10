package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import java.io.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.*;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

@Tag("fast")
class MutationNativeTraceTest {
    @TempDir Path scratch;
    Path repo,cp;
    URLClassLoader reader;
    boolean nested;
    @BeforeEach void compile() throws Exception {
        repo=FixturesCommand.findRoot(Path.of("").toAbsolutePath()); cp=Files.createDirectory(scratch.resolve("checks"));
        var args=new ArrayList<>(List.of("--enable-preview","--release","21","--class-path",cp.toString(),"--source-path",cp.toString(),"-d",cp.toString()));
        for (String unit:List.of("NativeDomain","NativeTrace","NativeTraceProbe","TraceRecord","TraceKinds","TestReads","CodeCacheReading","GradleReading")) args.add(repo.resolve("mutation/"+unit+".java").toString());
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,args.toArray(String[]::new)));
        reader=new URLClassLoader(new URL[]{cp.toUri().toURL()},ClassLoader.getPlatformClassLoader());
    }
    @AfterEach void close() throws Exception { if(reader!=null) reader.close(); }
    List<String> java(String main,String... args) {
        var words=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview","--enable-native-access=ALL-UNNAMED",
                "-XX:-UsePerfData","--class-path",cp.toString(),main)); words.addAll(List.of(args)); return words;
    }
    record Result(int exit,String text) {}
    static String procValue(Path path) {
        try { return Files.readString(path).strip(); }
        catch(IOException e) { return "unavailable ("+e+")"; }
    }
    static String stallReport(List<ProcessHandle> processes,ByteArrayOutputStream bytes) {
        StringBuilder report=new StringBuilder("trace probe stalled at 60 s\noutput so far:\n");
        String output=bytes.toString(java.nio.charset.StandardCharsets.UTF_8);
        report.append(output.isEmpty() ? "<empty>" : output).append('\n');
        var pending=new LinkedHashSet<String>();
        for(String line:output.split("\n")) {
            if(line.startsWith("held-wait begin ")) pending.add(line.substring("held-wait begin ".length()));
            if(line.startsWith("held-wait end ")) pending.remove(line.substring("held-wait end ".length()));
        }
        if(!pending.isEmpty()) report.append("pending held waits at guard:\n").append(String.join("\n",pending)).append('\n');
        report.append("process tasks before cleanup:\n");
        for(ProcessHandle process:processes) {
            Path proc=Path.of("/proc/"+process.pid());
            List<Path> tasks;
            try(var entries=Files.list(proc.resolve("task"))) {
                tasks=entries.sorted(Comparator.comparingLong(path -> Long.parseLong(path.getFileName().toString()))).toList();
            } catch(IOException e) {
                report.append("pid=").append(process.pid()).append(" task listing unavailable (").append(e).append(")\n");
                tasks=List.of(proc);
            }
            for(Path task:tasks) {
                String stat=procValue(task.resolve("stat"));
                String state=stat.startsWith("unavailable") ? stat : stat.substring(stat.lastIndexOf(')')+2,stat.lastIndexOf(')')+3);
                report.append("pid=").append(process.pid()).append(" tid=").append(task.getFileName())
                        .append(" state=").append(state).append(" syscall=").append(procValue(task.resolve("syscall"))).append('\n');
            }
        }
        return report.toString();
    }
    Result run(List<String> args) throws Exception {
        var process=new ProcessBuilder(args).directory(scratch.toFile()).redirectErrorStream(true).start();
        var bytes=new ByteArrayOutputStream();
        var readFailure=new java.util.concurrent.atomic.AtomicReference<IOException>();
        Thread output=Thread.startVirtualThread(() -> { try {process.getInputStream().transferTo(bytes);} catch(IOException e){readFailure.set(e);} });
        if(!process.waitFor(60,TimeUnit.SECONDS)) {
            var processes=new ArrayList<ProcessHandle>(); processes.add(process.toHandle());
            process.descendants().filter(ProcessHandle::isAlive).sorted(Comparator.comparingLong(ProcessHandle::pid)).forEach(processes::add);
            // Capture the evidence while the processes still occupy their waiting states.
            String report=stallReport(processes,bytes);
            // Include children created while the report was being read as well.
            process.descendants().filter(ProcessHandle::isAlive).filter(p -> !processes.contains(p)).forEach(processes::add);
            for(ProcessHandle descendant:processes.reversed()) descendant.destroyForcibly();
            process.waitFor(2,TimeUnit.SECONDS); output.join(2000);
            throw new IOException(report);
        }
        output.join(); if(readFailure.get()!=null) throw readFailure.get();
        return new Result(process.exitValue(),bytes.toString(java.nio.charset.StandardCharsets.UTF_8));
    }
    @Test void stallReportKeepsPartialOutputAndEveryTask() throws Exception {
        var bytes=new ByteArrayOutputStream(); bytes.write("partial output without newline".getBytes(java.nio.charset.StandardCharsets.UTF_8));
        String report=stallReport(List.of(ProcessHandle.current()),bytes);
        assertTrue(report.contains("output so far:\npartial output without newline\n"),report);
        assertTrue(report.contains("pid="+ProcessHandle.current().pid()+" tid="),report);
        assertTrue(report.contains(" state=") && report.contains(" syscall="),report);
        assertTrue(report.lines().filter(line -> line.startsWith("pid=")).count()>1,report);
        assertTrue(procValue(scratch.resolve("absent")).startsWith("unavailable ("));
        bytes.reset();
        bytes.write(("held-wait begin pid=1 thread=1 observer ready\n"
                +"held-wait begin pid=2 thread=7 trace-ready line\n"
                +"held-wait end pid=1 thread=1 observer ready\n"
                +"held-wait begin pid=1 thread=8 observer finding FIFO descriptor /fifo\n").getBytes(java.nio.charset.StandardCharsets.UTF_8));
        report=stallReport(List.of(),bytes);
        assertTrue(report.contains("pending held waits at guard:\npid=2 thread=7 trace-ready line\n"
                +"pid=1 thread=8 observer finding FIFO descriptor /fifo\nprocess tasks before cleanup:\n"),report);
    }
    @Test @Tag("gate") void stdinPlantReportsEmptyOutputAndLiveDescendantAtTheUnchangedGuard() throws Exception {
        Path identities=scratch.resolve("stdin-pids");
        long start=System.nanoTime();
        IOException stopped=assertThrows(IOException.class,() -> run(java("NativeTraceProbe","guard-stdin",identities.toString())));
        String report=stopped.getMessage();
        assertTrue(System.nanoTime()-start>=TimeUnit.SECONDS.toNanos(60));
        assertTrue(report.startsWith("trace probe stalled at 60 s\noutput so far:\n<empty>\n"),report);
        String[] pids=Files.readString(identities).split(" ");
        assertEquals(2,pids.length);
        for(String pid:pids) assertTrue(report.matches("(?s).*pid="+pid+" tid="+pid+" state=[A-Za-z] syscall=[0-9]+ .*"),report);
        assertTrue(report.contains("pid="+pids[1]+" tid="+pids[1]+" state=S syscall=0 "),report);
        for(String pid:pids) {
            var process=ProcessHandle.of(Long.parseLong(pid));
            if(process.isPresent()) process.get().onExit().get(5,TimeUnit.SECONDS);
        }
    }
    @Test @Tag("gate") void heldProtocolNamesTheMissingReadyEventAtTheUnchangedGuard() throws Exception {
        long start=System.nanoTime();
        IOException stopped=assertThrows(IOException.class,() -> run(java("NativeTraceProbe","held-trace",
                scratch.resolve("missing-ready.trace").toString(),"exit","/usr/bin/cat")));
        String report=stopped.getMessage();
        assertTrue(System.nanoTime()-start>=TimeUnit.SECONDS.toNanos(60));
        assertTrue(report.startsWith("trace probe stalled at 60 s\n"),report);
        assertTrue(report.contains("pending held waits at guard:\n"),report);
        assertTrue(report.matches("(?s).*pending held waits at guard:\npid=[0-9]+ thread=[0-9]+ trace-ready line\n.*"),report);
        assertTrue(report.contains("state=S syscall=0 "),report);
    }
    Result trace(Path record,List<String> command) throws Exception {
        var args=traceCommand(record,command);
        if(nested) args=traceCommand(record.resolveSibling(record.getFileName()+".owner"),args);
        return run(args);
    }
    List<?> rows(Path record) throws Exception {
        var rows=new ArrayList<Object>();
        reader.loadClass("TraceRecord").getMethod("scan",Path.class,java.util.function.Consumer.class).invoke(null,record,(java.util.function.Consumer<Object>)rows::add);
        return List.copyOf(rows);
    }
    @ParameterizedTest @ValueSource(strings={"gone","file","pipe"})
    void psi1AndPsi2ClosedOrReusedDescriptorsKeepTheCallsOwnRow(String mode) throws Exception {
        if(!mode.equals("gone") && tracerPid()!=0) return;
        Path root=Files.createDirectory(scratch.resolve("psi-"+mode)), record=scratch.resolve("psi-"+mode+".trace");
        var command=java("NativeTraceProbe","psi-race",root.toString(),mode); command.add(1,"-Xint");
        Result result=trace(record,command); assertEquals(0,result.exit(),result.text()); delegationChecked(record,false);
        String prefix="psi-race "+mode+" open ";
        var opens=result.text().lines().filter(line -> line.startsWith(prefix)).toList();
        assertEquals(200,opens.size());
        var recorded=rows(record); Path table=null;
        for(Object row:recorded) if(field(row,"call").equals("open") && field(row,"path").equals(Path.of("/proc/self/fd"))) {
            assertNull(table,"one table opened before the race"); table=(Path)field(row,"real");
        }
        assertNotNull(table,"the probe opened its own descriptor table");
        String exceptional=mode.equals("gone") ? "unknown" : "unnamed"; int count=0,changed=0,scans=0;
        for(Object row:recorded) {
            if(field(row,"call").equals("getdents64") && field(row,"real").equals(table)) {
                assertEquals("directory",field(row,"type")); assertTrue((long)field(row,"result")>0); scans++;
            }
            if(!field(row,"call").equals("open") || !field(row,"path").equals(root.resolve("marker"))) continue;
            String[] ownOpen=opens.get(count).substring(prefix.length()).split(" ");
            assertEquals(count,Integer.parseInt(ownOpen[0])); assertEquals("descriptor",ownOpen[1]);
            assertEquals(root.resolve("marker"),field(row,"real")); assertEquals(Long.parseLong(ownOpen[2]),field(row,"result"));
            assertTrue(Set.of("regular-file",exceptional).contains(field(row,"type")),row.toString());
            count++; if(field(row,"type").equals(exceptional)) changed++;
        }
        assertEquals(200,count);
        assertEquals(0,scans,"the compatibility getdents64 reads must not stop on the x86-64 tracer");
        // Ξ1: a measurement over the same 200 opens, never a condition of passing.
        System.out.println("psi-race "+mode+" changed "+changed);
        String summary=result.text().lines().filter(line -> line.startsWith("psi-race "+mode+" opens 200 taker ")).findFirst().orElseThrow();
        long taker=Long.parseLong(summary.substring(summary.lastIndexOf(' ')+1));
        assertNotEquals(taker,Long.parseLong(opens.get(100).substring(prefix.length()).split(" ")[2]));
    }
    @ParameterizedTest @ValueSource(strings={"gone","gone-nested","file","pipe"})
    void psi1hAndPsi2hHeldDescriptorsKeepExactlyTheCallsOwnRow(String form) throws Exception {
        if(tracerPid()!=0) return;
        String mode=form.equals("gone-nested") ? "gone" : form;
        Path root=Files.createDirectory(scratch.resolve("psi-held-"+form)),marker=root.resolve("fifo"),record=scratch.resolve("psi-held-"+form+".trace");
        fifo(marker);
        var command=java("NativeTraceProbe","held-trace",record.toString(),"psi-"+form);
        var target=java("NativeTraceProbe","psi-held-open",marker.toString(),mode); target.add(1,"-Xint"); command.addAll(target);
        Result result=run(command); assertEquals(0,result.exit(),result.text()); delegationChecked(record,false);
        for(String event:List.of("observer ready","observer finding FIFO descriptor "+marker,"go byte on stdin","FIFO openat","observer completion")) {
            assertTrue(result.text().matches("(?s).*held-wait begin pid=[0-9]+ thread=[0-9]+ "+java.util.regex.Pattern.quote(event)+"\n.*"),result.text());
            assertTrue(result.text().matches("(?s).*held-wait end pid=[0-9]+ thread=[0-9]+ "+java.util.regex.Pattern.quote(event)+"\n.*"),result.text());
        }
        String printed=result.text().lines().filter(line -> line.startsWith("psi-held-open "+mode+" descriptor ")).findFirst().orElseThrow();
        long descriptor=Long.parseLong(printed.split(" ")[3]);
        assertNotEquals(Long.parseLong(printed.split(" ")[5]),descriptor);
        var selected=rows(record).stream().filter(row -> {try{return field(row,"path").equals(marker);}catch(Exception e){throw new RuntimeException(e);}}).toList();
        assertEquals(1,selected.size()); Object row=selected.getFirst();
        assertEquals("openat",field(row,"call")); assertEquals(65L,field(row,"flags")); assertEquals(descriptor,field(row,"result"));
        assertEquals(marker,field(row,"path")); assertEquals(marker,field(row,"real"));
        assertEquals(mode.equals("gone") ? "unknown" : "unnamed",field(row,"type"));
        assertTrue(Files.readAllLines(record).getLast().endsWith("\t0"));
        if(form.equals("gone-nested")) {
            Path owner=Path.of(record+".owner"); delegationChecked(owner,true);
            assertTrue(Files.readAllLines(owner).getLast().endsWith("\t0"));
            assertTrue(rows(owner).contains(row));
        }
    }
    @Test void psi3StableSuccessfulOpensKeepTheirPathsAndTypes() throws Exception {
        Path root=Files.createDirectory(scratch.resolve("psi-stable")), record=scratch.resolve("psi-stable.trace");
        Result result=trace(record,java("NativeTraceProbe","psi-stable",root.toString()));
        assertEquals(0,result.exit(),result.text()); delegationChecked(record,false);
        var found=new HashSet<String>();
        for(Object row:rows(record)) {
            assertNotEquals("unknown",field(row,"type"),row.toString());
            if(!field(row,"call").equals("open")) continue;
            Path path=(Path)field(row,"path"), real=(Path)field(row,"real"); String type=(String)field(row,"type");
            if(path.equals(root.resolve("created"))) { assertEquals(path,real); assertEquals("regular-file",type); found.add("create"); }
            if(path.startsWith(Path.of("/dev/fd"))) { assertEquals(Path.of("/proc/"+field(row,"pid")+"/fd/"+field(row,"result")),real); assertEquals("endpoint",type); found.add("pipe"); }
            if(path.equals(Path.of("/proc/self/stat"))) { assertTrue(real.toString().matches("/proc/[0-9]+/stat")); assertEquals("regular-file",type); found.add("proc"); }
            if(path.equals(root)) { assertEquals(root,real); assertEquals("directory",type); found.add("directory"); }
            if(path.equals(Path.of("/dev/ptmx"))) { assertEquals(Path.of("/dev/pts/ptmx"),real); assertEquals("other",type); found.add("ptmx"); }
            if(path.equals(root.resolve("link"))) { assertEquals(path,real); assertEquals("other",type); found.add("link"); }
        }
        assertEquals(Set.of("create","pipe","proc","directory","ptmx","link"),found);
    }
    @Test void psi5Openat2ResolveUsesTheObjectAtTheWalksPath() throws Exception {
        if(tracerPid()!=0) return;
        Path root=Files.createDirectory(scratch.resolve("psi-resolve")), record=scratch.resolve("psi-resolve.trace");
        Result result=trace(record,java("NativeTraceProbe","psi-resolve",root.toString()));
        assertEquals(0,result.exit(),result.text()); delegationChecked(record,false); int found=0;
        for(Object row:rows(record)) if(field(row,"call").equals("openat2")) {
            assertTrue((long)field(row,"result")>=0); Path path=(Path)field(row,"path");
            assertEquals(path,field(row,"real"));
            assertEquals(path.equals(root.resolve("file")) ? "regular-file" : "unnamed",field(row,"type"));
            assertTrue(Set.of(root.resolve("file"),Path.of("/file")).contains(path)); found++;
        }
        assertEquals(2,found);
    }
    @Test void phi3EachReadThroughAHandleNamesItsObjectAndExecDoesToo() throws Exception {
        Path root=Files.createDirectory(scratch.resolve("handles")), record=scratch.resolve("handles.trace");
        Result result=trace(record,java("NativeTraceProbe","handles",root.toString())); assertEquals(0,result.exit(),result.text());
        var reads=new HashMap<Path,Integer>(); var handlePaths=new HashSet<Path>(); boolean exec=false,relative=false;
        Class<?> config=reader.loadClass("TraceKinds$Config");
        Object values=config.getConstructors()[0].newInstance(root,scratch,root.resolve("traces"),root.resolve("shared"),Path.of(System.getProperty("java.home")),null,
                List.of(),List.of(),List.of(),Set.of(),List.of(root.resolve("copy")),List.of(),Set.of("directories"),"absent");
        for(Object row:rows(record)) {
            Path path=(Path)field(row,"path"), real=(Path)field(row,"real"); String call=(String)field(row,"call");
            if(Set.of("open","openat").contains(call) && ((long)field(row,"flags")&2097152)!=0 && real.startsWith(root)) handlePaths.add(real);
            if(path.toString().startsWith("/proc/self/fd/") && call.equals("open")) {
                assertTrue(real.startsWith(root)); assertEquals("regular-file",field(row,"type")); reads.merge(real,1,Integer::sum);
                Object judgment=reader.loadClass("TraceKinds").getMethod("judge",List.class,config).invoke(null,List.of(row),values);
                assertEquals(1L,field(judgment,"red"));
            }
            if(call.equals("openat") && path.equals(root.resolve("copy/bytes"))) {
                assertEquals(root.resolve("copy/bytes"),real); assertEquals("regular-file",field(row,"type"));
                relative=true;
            }
            if(call.equals("execveat")) { assertEquals(Path.of("/usr/bin/true").toRealPath(),real); assertEquals("regular-file",field(row,"type")); exec=true; }
        }
        assertEquals(6,reads.size()); assertTrue(reads.values().stream().allMatch(n -> n==1)); assertTrue(handlePaths.containsAll(reads.keySet())); assertTrue(exec); assertTrue(relative);
    }
    Object field(Object row,String name) throws Exception { return row.getClass().getMethod(name).invoke(row); }
    long tracerPid() throws IOException {
        for (String line:Files.readAllLines(Path.of("/proc/self/status"))) if(line.startsWith("TracerPid:")) return Long.parseLong(line.substring(10).strip());
        throw new IOException("TracerPid missing");
    }
    List<String> traceCommand(Path record,List<String> command) {
        var args=java("NativeTrace","--record",record.toString(),"--"); args.addAll(command); return args;
    }
    void delegationChecked(Path record,boolean owner) throws Exception {
        reader.loadClass("TraceRecord").getMethod(owner ? "verifyDelegations" : "verifyNested",Path.class).invoke(null,record);
        for(Object copy:owner ? (List<?>)reader.loadClass("TraceRecord").getMethod("copies",Path.class).invoke(null,record) : List.of()) {
            long helper=(long)field(copy,"helper"); Path kept=(Path)field(copy,"path");
            for(Object marker:(List<?>)reader.loadClass("TraceRecord").getMethod("delegations",Path.class).invoke(null,record))
                if((long)field(marker,"helper")==helper) assertEquals(-1L,Files.mismatch((Path)field(marker,"path"),kept));
        }
        assertTrue(Files.readAllLines(record).getLast().startsWith("end\t"));
    }
    @Test void killedOpenAndExecLoopsKeepCompleteRecordsAtFiveDelays() throws Exception {
        Path root=Files.createDirectory(scratch.resolve("kill-loops")), record=scratch.resolve("kill-loops.trace");
        Path marker=Files.writeString(root.resolve("marker"),"marker\n");
        Result result=trace(record,java("NativeTraceProbe","kill-loops",root.toString()));
        assertEquals(0,result.exit(),result.text()); int found=0;
        for(Object row:rows(record)) if(field(row,"path").equals(marker) && (long)field(row,"result")>=0) {
            assertEquals(marker,field(row,"real")); assertEquals("regular-file",field(row,"type")); found++;
        }
        assertTrue(found>0); assertTrue(Files.readAllLines(record).getLast().endsWith("\t0"));
    }
    @ParameterizedTest @org.junit.jupiter.params.provider.CsvSource({"immediate,137","delay,137","exit-group,3"})
    void killingAnOpeningThreadKeepsItsOneWholeRow(String how,int exit) throws Exception {
        Path marker=scratch.resolve("marker"), record=scratch.resolve("kill.trace");
        Files.writeString(marker,"one open");
        Result result=trace(record,java("NativeTraceProbe","killed-open",marker.toString(),how));
        assertEquals(exit,result.exit(),result.text());
        List<?> selected=rows(record).stream().filter(row -> {try{return field(row,"path").equals(marker);}catch(Exception e){throw new RuntimeException(e);}}).toList();
        assertEquals(1,selected.size()); Object row=selected.getFirst();
        assertEquals(Files.exists(marker),(long)field(row,"result")>=0);
        if((long)field(row,"result")>=0) { assertEquals(marker,field(row,"real")); assertEquals("regular-file",field(row,"type")); }
        assertTrue(Files.readAllLines(record).getLast().endsWith("\t"+exit));
    }
    void fifo(Path marker) throws Exception {
        Result made=run(List.of("/usr/bin/mkfifo",marker.toString())); assertEquals(0,made.exit(),made.text());
    }
    Object oneOpen(Path record,Path marker) throws Exception {
        List<?> selected=rows(record).stream().filter(row -> {try{return field(row,"path").equals(marker);}catch(Exception e){throw new RuntimeException(e);}}).toList();
        assertEquals(1,selected.size()); Object row=selected.getFirst();
        assertEquals("openat",field(row,"call")); assertEquals(65L,field(row,"flags"));
        assertTrue(Files.readAllLines(record).getLast().endsWith("\t137")); return row;
    }
    @Test void unreceivedSeccompStopKeepsItsRefusedRowAlone() throws Exception {
        if(tracerPid()!=0) return;
        Path marker=scratch.resolve("marker"), record=scratch.resolve("seccomp.trace");
        var command=java("NativeTraceProbe","held-trace",record.toString(),"seccomp"); command.addAll(java("NativeTraceProbe","held-open",marker.toString()));
        Result result=run(command); assertEquals(0,result.exit(),result.text());
        Object row=oneOpen(record,marker); assertEquals(-38L,field(row,"result")); assertFalse(Files.exists(marker));
    }
    @Test void killInsideTheFifoOpenKeepsExactlyOneRow() throws Exception {
        Path marker=scratch.resolve("fifo"), record=scratch.resolve("fifo.trace"); fifo(marker);
        Result result=trace(record,java("NativeTraceProbe","killed-open",marker.toString(),"fifo")); assertEquals(137,result.exit(),result.text());
        Object row=oneOpen(record,marker);
        assertTrue(Set.of(-38L,-512L).contains(field(row,"result")),row.toString()); assertEquals("other",field(row,"type"));
    }
    @Test void unreceivedSyscallExitKeepsItsDescriptorRowAlone() throws Exception {
        if(tracerPid()!=0) return;
        Path marker=scratch.resolve("fifo"), record=scratch.resolve("exit.trace"); fifo(marker);
        var command=java("NativeTraceProbe","held-trace",record.toString(),"exit"); command.addAll(java("NativeTraceProbe","held-open",marker.toString()));
        Result result=run(command); assertEquals(0,result.exit(),result.text());
        Object row=oneOpen(record,marker); assertTrue((long)field(row,"result")>=0); assertEquals(marker,field(row,"real")); assertEquals("other",field(row,"type"));
    }
    @Test void unreceivedForkAttributesAndReleasesTheChildAlone() throws Exception {
        if(tracerPid()!=0) return;
        Path record=scratch.resolve("fork.trace");
        var command=java("NativeTraceProbe","held-trace",record.toString(),"fork");
        command.addAll(List.of("/bin/sh","-c","echo trace-ready $$ $$; read -r x; /usr/bin/true; :"));
        Result result=run(command); assertEquals(0,result.exit(),result.text());
        assertTrue(Files.readAllLines(record).getLast().endsWith("\t137"));
        assertTrue(rows(record).stream().anyMatch(row -> {try{return field(row,"call").equals("execve") && field(row,"path").equals(Path.of("/usr/bin/true"));}catch(Exception e){throw new RuntimeException(e);}}));
    }
    @Test void bothForkRecoveryPathsLeaveEndedTasksUnknown() throws Exception {
        Result result=run(java("NativeTraceProbe","ended-fork",scratch.resolve("unit.trace").toString()));
        assertEquals(0,result.exit(),result.text()); assertTrue(result.text().contains("U3 and X2: ended tid stays unknown"),result.text());
    }
    @Test void nondumpableTraceesStopWithTheReadErrnoAndFdOwnerAlone() throws Exception {
        if(tracerPid()!=0) return;
        Path marker=Files.writeString(scratch.resolve("marker"),"private"), record=scratch.resolve("dumpable.trace");
        Result result=trace(record,java("NativeTraceProbe","not-dumpable",marker.toString()));
        assertEquals(2,result.exit(),result.text());
        for(String detail:List.of("pid=","command=","read=","EACCES","fd-owner=0")) assertTrue(result.text().contains(detail),result.text());
        assertFalse(Files.readAllLines(record).stream().anyMatch(line -> line.contains(marker.toUri().toASCIIString())));
        Path binary=Files.copy(Path.of("/usr/bin/true"),scratch.resolve("execute-only"));
        Files.setPosixFilePermissions(binary,java.nio.file.attribute.PosixFilePermissions.fromString("--x--x--x"));
        Path executableRecord=scratch.resolve("execute-only.trace"); Result exec=trace(executableRecord,List.of(binary.toString()));
        assertEquals(2,exec.exit(),exec.text());
        for(String detail:List.of("pid=","command=","read=","EACCES","fd-owner=0")) assertTrue(exec.text().contains(detail),exec.text());
        assertFalse(Files.readAllLines(executableRecord).getLast().startsWith("end\t"));
    }
    @Test void refusedPathWalksRecordUnknownOrAbsentWithoutStopping() throws Exception {
        Path root=Files.createDirectory(scratch.resolve("failed-walks")), record=scratch.resolve("walks.trace");
        Path denied=Files.createDirectory(root.resolve("denied")); Files.writeString(root.resolve("file"),"file");
        Files.createSymbolicLink(root.resolve("loop"),Path.of("loop"));
        Files.setPosixFilePermissions(denied,Set.of());
        try {
            Result result=trace(record,java("NativeTraceProbe","failed-walks",root.toString())); assertEquals(0,result.exit(),result.text());
            Map<Path,String> expected=Map.of(root.resolve("denied/x"),"unknown",root.resolve("file/x"),"absent",root.resolve("loop"),"unknown",root.resolve("x".repeat(5000)),"unknown");
            Set<Path> found=new HashSet<>();
            for(Object row:rows(record)) if(expected.containsKey(field(row,"path"))) {
                assertTrue((long)field(row,"result")<0); assertEquals(expected.get(field(row,"path")),field(row,"type")); found.add((Path)field(row,"path"));
            }
            assertEquals(expected.keySet(),found);
        } finally { Files.setPosixFilePermissions(denied,java.nio.file.attribute.PosixFilePermissions.fromString("rwx------")); }
    }
    @Test void b3RefusalBeneathEachLiteralWayIsUnnamedAndTheLinkItselfStaysStrict() throws Exception {
        if(tracerPid()!=0) return;
        Path empty=Files.createDirectory(scratch.resolve("literal-empty"));
        assertEquals(0,javax.tools.ToolProvider.getSystemJavaCompiler().run(null,null,null,"--enable-preview","--release","21",
                "--class-path",cp.toString(),"--source-path",empty.toString(),"-d",cp.toString(),repo.resolve("mutation/LiteralRefusalProbe.java").toString()));
        var modes=List.of("self-cwd","self-fd","pid-cwd","relative","dirfd","thread-self-cwd","thread-self-fd","task-cwd","task-fd","tid-task-cwd","exe-beneath",
            "T-self-cwd","T-tid-cwd","T-relative","T-dirfd","T-thread-self-cwd","T-thread-self-fd","T-task-cwd","T-task-fd","T-leader-task-cwd","T-tid-task-cwd",
            "nodump-relative","nodump-thread-self-cwd");
        for(String mode:modes) Files.createDirectory(scratch.resolve("literal-"+mode));
        var driver=java("LiteralRefusalProbe","driver",scratch.toString());
        driver.addAll(modes.stream().filter(mode -> !mode.startsWith("nodump-")).toList());
        Result batch=run(driver);
        if(batch.exit()!=0) for(String mode:modes) {
            Path root=scratch.resolve("literal-"+mode);
            if(Files.exists(root.resolve("d".repeat(200)))) {
                var cleanup=java("LiteralRefusalProbe",root.toString()); cleanup.add(1,"-Xint"); run(cleanup);
            }
        }
        assertEquals(0,batch.exit(),batch.text());
        for(String mode:modes) {
        Path root=scratch.resolve("literal-"+mode),record=scratch.resolve("literal-"+mode+".trace");
        try {
            var target=java("LiteralRefusalProbe",root.toString(),mode); target.add(1,"-Xint");
            Result result=mode.startsWith("nodump-") ? trace(record,target) : batch;
            if(mode.startsWith("nodump-")) {
                assertEquals(2,result.exit(),result.text());
                assertTrue(result.text().contains("read=stat /proc/") && result.text().contains("/root errno=13") && result.text().contains("fd-owner=0"),result.text());
            } else {
                assertEquals(0,result.exit(),result.text());
                assertTrue(result.text().contains("literal-refused "+mode.replaceFirst("^T-","")),result.text());
                List<?> refused=rows(record).stream().filter(row -> {
                    try { return field(row,"call").equals("openat") && (long)field(row,"result")<0 && (((Path)field(row,"path")).endsWith("denied/x") || ((Path)field(row,"path")).endsWith("exe/x")); }
                    catch(Exception e) { throw new RuntimeException(e); }
                }).toList();
                assertEquals(1,refused.size(),result.text());
                assertEquals(mode.equals("exe-beneath") ? -20L : -13L,field(refused.getFirst(),"result"));
                assertEquals(mode.equals("exe-beneath") ? "absent" : "unnamed",field(refused.getFirst(),"type"));
            }
        } finally {
            if(Files.exists(root.resolve("d".repeat(200)))) {
                var target=java("LiteralRefusalProbe",root.toString()); target.add(1,"-Xint");
                Result cleanup=run(target);
                assertEquals(0,cleanup.exit(),cleanup.text());
            }
        }
        System.out.println("Б3 "+mode+" PASS");
        }
    }
    @Test void closedAndPipeDescriptorsProduceLiteralRefusedPaths() throws Exception {
        Path record=scratch.resolve("descriptors.trace"); Result result=trace(record,java("NativeTraceProbe","descriptor-arguments",scratch.toString()));
        assertEquals(0,result.exit(),result.text()); int count=0;
        for(Object row:rows(record)) {
            Path path=(Path)field(row,"path");
            if(path.toString().startsWith("/proc/"+field(row,"pid")+"/fd/") && (path.endsWith("relative") || field(row,"call").equals("getdents64"))) {
                assertTrue((long)field(row,"result")<0); count++;
            }
        }
        assertEquals(3,count);
    }
    @Test void cloexecDescriptorExecKeepsTheEntryWalkAndKernelFileType() throws Exception {
        Path record=scratch.resolve("cloexec.trace"); Result result=trace(record,java("NativeTraceProbe","cloexec-exec",scratch.toString()));
        assertEquals(0,result.exit(),result.text()); boolean found=false;
        for(Object row:rows(record)) if(field(row,"call").equals("execve") && ((Path)field(row,"path")).startsWith(Path.of("/proc/self/fd"))) {
            assertEquals(Path.of("/usr/bin/true").toRealPath(),field(row,"real")); assertEquals("regular-file",field(row,"type")); found=true;
        }
        assertTrue(found);
    }
    @Test void typesAreRecordedBeforeRemovalAndReplacementAndBothJudgesUseThoseTypes() throws Exception {
        Path root=Files.createDirectory(scratch.resolve("types")), record=scratch.resolve("types.trace");
        Result result=trace(record,java("NativeTraceProbe","removed-types",root.toString(),"worker.org.gradle.process.internal.worker.GradleWorkerMain"));
        assertEquals(0,result.exit(),result.text());
        List<Object> selected=new ArrayList<>();
        for(Object row:rows(record)) if(field(row,"call").equals("open") && ((long)field(row,"flags")&3)==0
                && (field(row,"real").equals(root.resolve("removed-directory")) || field(row,"real").equals(root.resolve("replaced-file")))) selected.add(row);
        assertEquals(2,selected.size()); assertFalse(Files.exists(root.resolve("removed-directory"))); assertTrue(Files.isDirectory(root.resolve("replaced-file")));
        for(Object row:selected) assertEquals(field(row,"real").equals(root.resolve("removed-directory")) ? "directory" : "regular-file",field(row,"type"));
        Class<?> model=reader.loadClass("TestReads$Model"); Object inputs=model.getConstructors()[0].newInstance(Map.of(),Map.of(),Map.of());
        Object judgment=reader.loadClass("TestReads").getMethod("judge",List.class,model,Path.class,Path.class,Path.class,Path.class,Path.class,Path.class,List.class,Path.class)
                .invoke(null,selected,inputs,root,scratch.resolve("git-dir"),scratch.resolve("git-common-dir"),scratch.resolve("jdk"),scratch.resolve("toolchain"),scratch.resolve("gradle"),List.of(scratch.resolve("store")),scratch.resolve("T"));
        assertEquals(1L,((Map<?,?>)field(judgment,"counts")).get("N2-unlisted-directory")); assertEquals(1L,field(judgment,"red"));
        Class<?> config=reader.loadClass("TraceKinds$Config"); Object kinds=config.getConstructors()[0].newInstance(root,scratch,scratch.resolve("traces"),scratch.resolve("store"),
                Path.of(System.getProperty("java.home")),null,List.of(),List.of(),List.of(),Set.of(),List.of(),List.of(),Set.of("directories"),"absent");
        Object classified=reader.loadClass("TraceKinds").getMethod("judge",List.class,config).invoke(null,selected,kinds);
        assertTrue(((Map<?,?>)field(classified,"opened")).containsKey("directories")); assertEquals(1L,field(classified,"red"));
    }
    @Test void threeLevelsDelegateTheSameRowsAndWaitForTheLastGrandchild() throws Exception {
        long mode=tracerPid();
        Path root=Files.createDirectory(scratch.resolve("outlive")); Files.writeString(root.resolve("input"),"grandchild bytes");
        Path inner=scratch.resolve("inner.trace"), middle=scratch.resolve("middle.trace"), outer=scratch.resolve("outer.trace");
        Path top=scratch.resolve("top.trace");
        var command=traceCommand(top,traceCommand(outer,traceCommand(middle,traceCommand(inner,java("NativeTraceProbe","outlive",root.toString())))));
        Result result=run(command); assertEquals(0,result.exit(),result.text());
        for(Path record:List.of(inner,middle,outer,top)) delegationChecked(record,mode==0 && record.equals(top));
        assertTrue(rows(inner).stream().anyMatch(row -> {try{return field(row,"real").equals(root.resolve("input")) && ((List<?>)field(row,"command")).contains("/usr/bin/cat");}catch(Exception e){throw new RuntimeException(e);}}));
        assertTrue(rows(outer).containsAll(rows(middle))); assertTrue(rows(middle).containsAll(rows(inner)));
        assertEquals(mode,tracerPid());
    }
    @Test void anUnacknowledgingTracerStopsOrTheKernelRefusesItAndTheOwnerAcknowledges() throws Exception {
        long mode=tracerPid(); Path record=scratch.resolve("unack.trace");
        var command=java("NativeTraceProbe","nonack"); command.addAll(traceCommand(record,List.of("/usr/bin/true")));
        Result result=run(command); assertEquals(2,result.exit(),result.text()); assertTrue(result.text().contains("STOP:"),result.text());
        if(mode==0) { assertTrue(result.text().contains("acknowledge") || result.text().contains("delegated trace child"),result.text()); assertFalse(Files.exists(record)); }
        else {
            assertTrue(result.text().contains("PTRACE_TRACEME") && result.text().contains("errno 1"),result.text());
            Path acknowledged=scratch.resolve("acknowledged.trace"); Result ack=trace(acknowledged,List.of("/usr/bin/true"));
            assertEquals(0,ack.exit(),ack.text()); delegationChecked(acknowledged,false);
        }
    }
    @Test void bothDirectoryListingCallsAreRecordedAndAnUnlistedWalkHasNone() throws Exception {
        long mode=tracerPid();
        Path root=Files.createDirectory(scratch.resolve("listing")); Files.writeString(root.resolve("input"),"declared stand-in");
        Path record=scratch.resolve("listing.trace"); Result result=trace(record,java("NativeTraceProbe","listing",root.toString()));
        assertEquals(0,result.exit(),result.text()); Set<String> calls=new HashSet<>();
        for(Object row:rows(record)) if(field(row,"real").equals(root)) calls.add((String)field(row,"call"));
        assertTrue(calls.containsAll(Set.of("getdents","getdents64")),calls.toString());
        Path walk=scratch.resolve("walk.trace"); Result walked=trace(walk,java("NativeTraceProbe","alias",root.toString(),root.resolve("input").toString()));
        assertEquals(0,walked.exit(),walked.text());
        assertFalse(rows(walk).stream().anyMatch(row -> {try{return field(row,"real").equals(root) && field(row,"call").toString().startsWith("getdents");}catch(Exception e){throw new RuntimeException(e);}}));
        assertEquals(mode,tracerPid());
    }
    @ParameterizedTest @ValueSource(booleans={false,true})
    void allSixSyscallsThreadsExecDescendantsRefusalsAndWorkerAttributionAreMeasured(boolean underOwner) throws Exception {
        long mode=tracerPid();
        nested=underOwner;
        Path root=Files.createDirectory(scratch.resolve("probe")); Files.writeString(root.resolve("input"),"private bytes");
        Path record=scratch.resolve("opens.trace");
        Result result=trace(record,java("NativeTraceProbe","opens",root.toString(),"worker.org.gradle.process.internal.worker.GradleWorkerMain"));
        assertEquals(0,result.exit(),result.text()); List<?> rows=rows(record); Set<String> calls=new HashSet<>(); Set<Long> readers=new HashSet<>();
        boolean refused=false,descendant=false;
        for(Object row:rows) {
            calls.add((String)field(row,"call")); Path real=(Path)field(row,"real");
            if(real.equals(root.resolve("input"))) { assertTrue((long)field(row,"worker")>0); readers.add((long)field(row,"pid")); }
            if(((Path)field(row,"path")).equals(root.resolve("missing"))) { assertEquals(-2L,field(row,"result")); refused=true; }
            if(((List<?>)field(row,"command")).contains("/usr/bin/cat")) { assertTrue((long)field(row,"worker")>0); descendant=true; }
        }
        assertTrue(calls.containsAll(Set.of("open","openat","openat2","creat","execve")),calls.toString());
        assertTrue(readers.size()>=3,readers.toString()); assertTrue(refused); assertTrue(descendant);
        Path at=scratch.resolve("execveat.trace"); Result exec=trace(at,java("NativeTraceProbe","execveat",root.toString()));
        assertEquals(0,exec.exit(),exec.text());
        assertTrue(rows(at).stream().anyMatch(row -> {try{return field(row,"call").equals("execveat");}catch(Exception e){throw new RuntimeException(e);}}));
        Result missing=run(java("NativeTrace","--record",scratch.resolve("missing/record").toString(),"--","/usr/bin/true"));
        assertEquals(2,missing.exit()); assertTrue(missing.text().contains("STOP:"));
        assertEquals(mode,tracerPid());
    }
    @ParameterizedTest @ValueSource(booleans={false,true})
    void procContextAndSymlinkBeforeDotDotResolveActualBytesAndAnAliasedStoreStops(boolean underOwner) throws Exception {
        long mode=tracerPid();
        nested=underOwner;
        Path protectedRoot=Files.createDirectory(scratch.resolve("protected")); Files.createDirectory(protectedRoot.resolve("inside"));
        Files.writeString(protectedRoot.resolve("input"),"protected private stand-in");
        Path links=Files.createDirectory(scratch.resolve("links")); Files.createSymbolicLink(links.resolve("hop"),protectedRoot.resolve("inside"));
        Path alias=scratch.resolve("alias.trace"); Result opened=trace(alias,java("NativeTraceProbe","alias",protectedRoot.toString(),links.resolve("hop/../input").toString()));
        assertEquals(0,opened.exit(),opened.text());
        assertTrue(rows(alias).stream().anyMatch(row -> {try{return field(row,"real").equals(protectedRoot.resolve("input"));}catch(Exception e){throw new RuntimeException(e);}}));
        Result judged=run(java("TraceKinds","--record",alias.toString(),"--co",repo.toString(),"--scratch",scratch.toString(),"--traces",scratch.resolve("traces").toString(),"--shared",protectedRoot.toString(),
                "--jdk",System.getProperty("java.home"),"--own",cp.toString(),"--allowed","own-code,jdk,system,directories,scratch","--reader","absent"));
        assertEquals(2,judged.exit(),judged.text()); assertTrue(judged.text().contains("STOP: trace row shared-cache"),judged.text());
        Path cwd=scratch.resolve("cwd.trace"); Result changed=trace(cwd,java("NativeTraceProbe","cwd",protectedRoot.toString()));
        assertEquals(0,changed.exit(),changed.text()); boolean read=false,missing=false;
        for(Object row:rows(cwd)) {
            if(((Path)field(row,"path")).toString().equals("/proc/self/cwd/input")) { assertEquals(protectedRoot.resolve("input"),field(row,"real")); read=true; }
            if(((Path)field(row,"path")).toString().equals("/proc/thread-self/cwd/missing")) { assertEquals(protectedRoot.resolve("missing"),field(row,"real")); assertEquals(-2L,field(row,"result")); missing=true; }
        }
        assertTrue(read); assertTrue(missing);
        assertEquals(mode,tracerPid());
    }
    @ParameterizedTest @ValueSource(strings={"y1","y2","y3","y4","y5","y6","y7","y10","y11","y12","y13","y14","y15","y16"})
    void kernelPathsKeepTheObjectAndItsResolution(String how) throws Exception {
        if(Integer.parseInt(how.substring(1))>=10 && tracerPid()!=0) return;
        Path root=Files.createDirectory(scratch.resolve(how)), record=scratch.resolve(how+".trace");
        Result result=trace(record,java("NativeTraceProbe",how,root.toString()));
        assertEquals(0,result.exit(),result.text()); List<?> rows=rows(record);
        String[] identity=result.text().lines().filter(line -> line.startsWith("Y-identity\t")).findFirst().orElseThrow().split("\t");
        long tgid=Long.parseLong(identity[1]), entryTid=Long.parseLong(identity[2]);
        assertTrue(Files.readAllLines(record).getLast().endsWith("\t0"));
        int found=0;
        for(Object row:rows) {
            Path path=(Path)field(row,"path"), real=(Path)field(row,"real");
            String type=(String)field(row,"type"), call=(String)field(row,"call"); long value=(long)field(row,"result");
            if(how.equals("y1") || how.equals("y2")) {
                if(path.startsWith(Path.of("/dev/fd")) || path.startsWith(Path.of("/proc/self/fd"))) {
                    assertEquals("endpoint",type);
                    assertEquals(Path.of("/proc/"+(how.equals("y1") ? field(row,"pid") : tgid)+"/fd/"+(how.equals("y1") ? value : path.getFileName())),real);
                    assertEquals(how.equals("y1"),value>=0); found++;
                }
            } else if(how.equals("y3") && path.endsWith("missing")) {
                assertTrue(Set.of(root.resolve("held/missing"),root.resolve("missing")).contains(real),row.toString());
                assertEquals(-2L,value); assertEquals("absent",type); found++;
            } else if(how.equals("y4") && path.endsWith("missing")) {
                assertTrue(Set.of(root.resolve("missing"),root.resolve("other/missing")).contains(real),row.toString());
                assertEquals(-2L,value); assertEquals("absent",type); found++;
            } else if(how.equals("y5") && real.startsWith(root) && real.getFileName().toString().startsWith("n")) {
                assertEquals("regular-file",type); assertTrue(value>=0);
                assertTrue(real.toUri().getRawPath().endsWith("/n%0Ax") || real.toUri().getRawPath().endsWith("/n%FFx")); found++;
            } else if(how.equals("y6") && (path.equals(root) || call.equals("execveat"))) {
                if(value<0) { assertEquals("absent",type); assertEquals(path,real); assertTrue(Set.of(-14L,-2L).contains(value)); }
                else { assertEquals(Path.of("/usr/bin/true"),real); assertEquals("regular-file",type); }
                found++;
            } else if(how.equals("y7") && path.equals(root.resolve("link"))) {
                assertEquals(path,real); assertEquals("other",type); found++;
            } else if(how.equals("y13") && call.equals("open") && path.equals(root)) {
                assertEquals(root,real); assertEquals("unnamed",type); assertTrue(value>=0); found++;
            } else if(Integer.parseInt(how.substring(1))>=10 && type.equals("unnamed")) {
                if(call.equals("open") && value>=0 && Set.of("y10","y11","y12","y14").contains(how))
                    assertEquals(Path.of("/proc/"+field(row,"pid")+"/fd/"+value),real,row.toString());
                else if(how.equals("y11")) assertTrue(real.startsWith(Path.of("/proc/"+entryTid+"/fd")),row.toString());
                else if(how.equals("y15")) assertEquals(Path.of("/proc/"+(path.startsWith(Path.of("/proc/self")) ? tgid : entryTid)+"/cwd/"+(path.startsWith(Path.of("/proc/self")) ? "../x" : "x")),real);
                else if(!how.equals("y16")) assertTrue(real.startsWith(Path.of("/proc/"+field(row,"pid"))),row.toString());
                assertFalse(real.toString().contains("(deleted)"));
                if(how.equals("y16")) { assertEquals("openat2",call); assertEquals(-2L,value); }
                found++;
            }
        }
        int expected=switch(how) { case "y1","y3" -> 4; case "y2" -> 12; case "y4","y7","y15" -> 2; case "y5" -> 6; case "y6" -> 5; case "y11","y12","y14" -> 3; default -> 1; };
        assertEquals(expected,found,how);
        if(how.equals("y13")) assertTrue(Files.readAllLines(record).getLast().startsWith("end\t"));
        if(how.equals("y3")) assertTrue(rows.stream().anyMatch(row -> {try{return field(row,"call").equals("execve") && field(row,"real").equals(Path.of("/usr/bin/true")) && ((Path)field(row,"path")).startsWith(Path.of("/proc"));}catch(Exception e){throw new RuntimeException(e);}}));
    }
    @ParameterizedTest @ValueSource(strings={"dots","link"})
    void execThroughEachProcIdentityRouteNamesTheStandIn(String variant) throws Exception {
        Path root=Files.createDirectory(scratch.resolve(variant)), record=scratch.resolve(variant+".trace");
        Result result=trace(record,java("NativeTraceProbe","y3",root.toString(),variant)); assertEquals(0,result.exit(),result.text());
        assertTrue(rows(record).stream().anyMatch(row -> {try{return field(row,"call").equals("execve") && field(row,"real").equals(Path.of("/usr/bin/true")) && !field(row,"path").equals(Path.of("/usr/bin/true"));}catch(Exception e){throw new RuntimeException(e);}}));
    }
    @Test void bashProcessSubstitutionReopensBothPipesAsEndpoints() throws Exception {
        Path record=scratch.resolve("comm.trace"); Result result=trace(record,List.of("/bin/bash","-c","comm -23 <(printf 'a\\nb\\n') <(printf 'b\\n')"));
        assertEquals(0,result.exit(),result.text()); assertEquals("a\n",result.text()); int found=0;
        for(Object row:rows(record)) if(((Path)field(row,"path")).startsWith(Path.of("/dev/fd"))) { assertEquals("endpoint",field(row,"type")); assertTrue((long)field(row,"result")>=0); found++; }
        assertEquals(2,found);
    }
    @ParameterizedTest @ValueSource(strings={"y8","y9"})
    void pathAndJudgeUnitCases(String how) throws Exception {
        Path root=Files.createDirectory(scratch.resolve(how)); Result result=run(java("NativeTraceProbe",how,root.toString()));
        assertEquals(0,result.exit(),result.text()); assertTrue(result.text().contains("pass"));
    }
    @ParameterizedTest @ValueSource(strings={"p1","p2","p3","p4","p5","p6"})
    void otherTaskProcEntriesKeepTheirNamesAndKinds(String how) throws Exception {
        if(Set.of("p3","p4","p6").contains(how) && tracerPid()!=0) return;
        Path root=Files.createDirectory(scratch.resolve(how)), record=scratch.resolve(how+".trace"); Files.writeString(root.resolve("input"),"private bytes");
        Result result=trace(record,java("NativeTraceProbe",how,root.toString())); assertEquals(0,result.exit(),result.text());
        var actual=new ArrayList<>(rows(record)); int checked=0;
        for(String line:result.text().lines().filter(value -> value.startsWith("P-row\t")).toList()) {
            String[] expected=line.split("\t"); Object found=null;
            for(Object row:actual) if(field(row,"call").equals(expected[1]) && (long)field(row,"flags")==Long.parseLong(expected[2])
                    && (long)field(row,"result")==Long.parseLong(expected[3]) && field(row,"path").equals(Path.of(expected[4]))) { found=row; break; }
            assertNotNull(found,line); assertEquals(Path.of(expected[5]),field(found,"real"),line); assertEquals(expected[6],field(found,"type"),line);
            actual.remove(found); checked++;
        }
        assertEquals(switch(how) { case "p1" -> 3; case "p2" -> 4; case "p3" -> 2; case "p4" -> 3; case "p5" -> 11; case "p6" -> 5; default -> throw new IllegalArgumentException(how); },checked);
        assertTrue(Files.readAllLines(record).getLast().endsWith("\t0"));
    }
    @ParameterizedTest @ValueSource(strings={"p7","p8"})
    void processReferenceNumbersAndJudges(String how) throws Exception {
        Path root=Files.createDirectory(scratch.resolve(how)); Result result=run(java("NativeTraceProbe",how,root.toString()));
        assertEquals(0,result.exit(),result.text()); assertTrue(result.text().contains("pass"));
    }
}
