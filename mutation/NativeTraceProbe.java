import java.io.*;
import java.lang.foreign.*;
import java.lang.invoke.MethodHandle;
import java.nio.file.*;
import java.util.*;
import java.lang.foreign.ValueLayout;

/** The tracer's six syscalls, refusals, raw paths, clone threads and exec descendants, in private stand-ins. */
public final class NativeTraceProbe {
    static volatile boolean monitorReady, openingArmed;
    /** D1's deliberately non-acknowledging owner: follows the whole tree and resumes it, writing no record. */
    static class UnackChild {
        public static void main(String[] command) {
            try {
                var image=NativeDomain.path(NativeDomain.executable(command[0])); var argv=NativeDomain.vector(List.of(command));
                List<String> values=new ArrayList<>(); System.getenv().forEach((k,v) -> values.add(k+"="+v)); var env=NativeDomain.vector(values);
                for(int i=0;i<=6;i++) NativeDomain.call(39,new long[i]); NativeDomain.errno();
                NativeDomain.require(NativeDomain.call(101,0,0,0,0),"PTRACE_TRACEME");
                NativeDomain.require(NativeDomain.call(234,NativeDomain.call(39),NativeDomain.call(186),19),"unack stop");
                NativeDomain.require(NativeDomain.call(59,image.address(),argv.address(),env.address()),"unack exec");
            } catch (Throwable e) { System.err.println("STOP: non-acknowledging child: "+e); System.exit(2); }
        }
    }
    static void nonAcknowledging(List<String> command) throws Throwable {
        var child=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview","--enable-native-access=ALL-UNNAMED",
                "-XX:-UsePerfData","--class-path",System.getProperty("java.class.path"),"NativeTraceProbe$UnackChild")); child.addAll(command);
        long root=NativeTrace.spawn(child); var status=NativeDomain.MEMORY.allocate(4,4); var message=NativeDomain.MEMORY.allocate(8,8);
        long first=NativeTrace.waitFor(-1,status); int value=status.get(ValueLayout.JAVA_INT,0);
        if ((value&255)!=127) { System.exit((value>>8)&255); return; }
        NativeTrace.ptrace(0x4200,first,0,NativeTrace.OPTIONS); ownerRequest(7,first,0);
        Set<Long> known=new HashSet<>(Set.of(first)); int exit=2;
        while (!known.isEmpty()) {
            long pid=NativeTrace.waitFor(-1,status); value=status.get(ValueLayout.JAVA_INT,0);
            if ((value&255)!=127) { if (pid==root) exit=(value&127)==0 ? (value>>8)&255 : 128+(value&127); known.remove(pid); continue; }
            int event=value>>>16, signal=(value>>8)&255;
            known.add(pid);
            if (event>=1 && event<=4) {
                if(!ownerRequest(0x4201,pid,message.address())) continue;
                if(event==4) known.remove(message.get(ValueLayout.JAVA_LONG,0));
                else known.add(message.get(ValueLayout.JAVA_LONG,0));
                known.add(pid);
            }
            ownerRequest(7,pid,event!=0 || signal==19 ? 0 : signal);
        }
        System.exit(exit);
    }
    static boolean ownerRequest(long request,long pid,long data) throws Throwable {
        if(NativeDomain.call(101,request,pid,0,data)>=0) return true;
        int error=NativeDomain.errno();
        if(error==3) return false;
        throw new IOException("non-acknowledging owner ptrace "+request+" pid="+pid+" errno="+error);
    }
    /** Ю's stand-in. Its threads do no work after readiness except their named raw calls. */
    static void exitStand(Path root,String mode) throws Throwable {
        long[] controls=new long[3],buffers=new long[3],tids=new long[2];
        for(int i=0;i<3;i++) {
            controls[i]=open(root.resolve(List.of("t","e","m").get(i)+".fifo").toString(),2|0x80000);
            buffers[i]=NativeDomain.MEMORY.allocate(8,8).address();
        }
        long marker=NativeDomain.path(root.resolve("marker")).address(),fifo=NativeDomain.path(root.resolve("blocked.fifo")).address();
        var pipe=NativeDomain.MEMORY.allocate(8,4); NativeDomain.require(NativeDomain.call(22,pipe.address()),"Yu pipe");
        long read=pipe.get(ValueLayout.JAVA_INT,0),childBuffer=NativeDomain.MEMORY.allocate(8,8).address();
        List<String> words=mode.equals("leader") ? List.of("/usr/bin/env","/usr/bin/true") : List.of("/usr/bin/true");
        long image=NativeDomain.path(Path.of(words.getFirst())).address(),argv=NativeDomain.vector(words).address();
        var values=new ArrayList<String>(); new TreeMap<>(System.getenv()).forEach((k,v) -> values.add(k+"="+v));
        long env=NativeDomain.vector(values).address();
        var ready=new java.util.concurrent.CountDownLatch(2);
        var failure=new java.util.concurrent.atomic.AtomicReference<Throwable>();
        Thread child=Thread.ofPlatform().unstarted(() -> {
            try { NativeDomain.call(0,read,childBuffer,1); } catch(Throwable e) { failure.set(e); }
        });
        Thread t=Thread.ofPlatform().unstarted(() -> {
            try {
                for(int i=0;i<=6;i++) NativeDomain.call(39,new long[i]); NativeDomain.errno();
                tids[0]=NativeDomain.call(186);
                switch(mode) {
                    case "lone","exec","leader" -> {
                        closed(NativeDomain.call(257,-100,marker,65|0x80000,0600));
                        ready.countDown(); exitByte(controls[0],buffers[0]);
                    }
                    case "fifo" -> { ready.countDown(); NativeDomain.call(257,-100,fifo,0,0); }
                    case "read" -> { ready.countDown(); NativeDomain.call(0,read,buffers[0],1); }
                    case "open" -> {
                        ready.countDown(); exitByte(controls[0],buffers[0]);
                        NativeDomain.require(NativeDomain.call(257,-100,marker,65,0600),"Yu marker open");
                        exitByte(controls[0],buffers[0]);
                    }
                    case "clone" -> { ready.countDown(); exitByte(controls[0],buffers[0]); child.start(); exitByte(controls[0],buffers[0]); }
                    default -> throw new IOException("Yu stand-in mode "+mode);
                }
            } catch(Throwable e) { failure.set(e); ready.countDown(); }
        });
        Thread e=Thread.ofPlatform().unstarted(() -> {
            try {
                for(int i=0;i<=6;i++) NativeDomain.call(39,new long[i]); NativeDomain.errno();
                tids[1]=NativeDomain.call(186); ready.countDown(); exitByte(controls[1],buffers[1]);
                NativeDomain.require(NativeDomain.call(59,image,argv,env),"Yu execve");
            } catch(Throwable x) { failure.set(x); }
        });
        for(int i=0;i<=6;i++) NativeDomain.call(39,new long[i]); NativeDomain.errno();
        t.start(); e.start(); ready.await(); if(failure.get()!=null) throw failure.get();
        System.out.println("yu-ready "+NativeDomain.call(39)+" "+tids[0]+" "+tids[1]+" "+NativeDomain.call(186)); System.out.flush();
        exitByte(controls[2],buffers[2]); NativeDomain.call(231,3);
    }
    static void exitByte(long fd,long buffer) throws Throwable {
        for(;;) {
            long result=NativeDomain.call(0,fd,buffer,1);
            if(result==1) return;
            if(result<0 && NativeDomain.errno()==4) continue;
            throw new IOException("Yu control read "+result);
        }
    }
    /** Ю7's entire handshake. Only the case's two exact substitutions call it. */
    static final class HeldReports {
        static BufferedWriter lines; static InputStream answers;
        static long last,keptPid; static int keptStatus;
        static int ask(String line) throws IOException {
            if(lines==null) {
                Path root=Path.of(System.getProperty("achates.yu.hold"));
                lines=Files.newBufferedWriter(root.resolve("lines")); answers=Files.newInputStream(root.resolve("answers"));
            }
            lines.write(line); lines.newLine(); lines.flush();
            int answer=answers.read(); if(answer<0) throw new IOException("held copy: answers ended"); return answer;
        }
        static long next(MemorySegment status) throws Throwable {
            for(;;) {
                int answer=ask("wait "+last);
                if(answer=='r') {
                    if(keptPid==0) throw new IOException("held copy: nothing kept at release");
                    long pid=keptPid; keptPid=0; status.set(ValueLayout.JAVA_INT,0,keptStatus); last=pid; return pid;
                }
                if(answer!='c') throw new IOException("held copy: invalid wait answer "+answer);
                long pid=NativeTrace.waitFor(-1,status); int value=status.get(ValueLayout.JAVA_INT,0);
                if(pid==keptPid) throw new IOException("held copy: wait returned kept pid "+pid);
                answer=ask("report "+pid+" "+value);
                if(answer=='c') { last=pid; return pid; }
                if(answer=='d' && keptPid==0 && value>>>16==6) { keptPid=pid; keptStatus=value; continue; }
                throw new IOException("held copy: invalid report answer "+answer+" pid="+pid+" status="+value);
            }
        }
    }
    record HeldReport(String line,long pid,int status,boolean report) {
        static HeldReport parse(String line) throws IOException {
            String[] words=line.split(" ");
            if(words.length==2 && words[0].equals("wait")) return new HeldReport(line,Long.parseLong(words[1]),0,false);
            if(words.length==3 && words[0].equals("report")) return new HeldReport(line,Long.parseLong(words[1]),Integer.parseInt(words[2]),true);
            throw new IOException("Yu unexpected handshake: "+line);
        }
        boolean event(long task,int event) { return report && pid==task && (status&255)==127 && status>>>16==event; }
    }
    /** Outside driver for the named held cases; limits fail, and never order a passing observation. */
    static final class ExitCase implements AutoCloseable {
        final Path root,record,stdout,stderr; final boolean held;
        final long lines,answers; final long[] controls=new long[3];
        final MemorySegment buffer=NativeDomain.MEMORY.allocate(8192,1),one=NativeDomain.MEMORY.allocate(1,1);
        final StringBuilder incoming=new StringBuilder(); final Process tracer;
        long leader,t,e;
        ExitCase(Path root,Path classes,String mode,boolean held) throws Throwable {
            this.root=root; this.held=held; record=root.resolve("record"); stdout=root.resolve("stdout"); stderr=root.resolve("stderr");
            for(String name:List.of("lines","answers","t.fifo","e.fifo","m.fifo","blocked.fifo"))
                NativeDomain.require(NativeDomain.call(259,-100,NativeDomain.path(root.resolve(name)).address(),0010600,0),"Yu FIFO "+name);
            lines=held ? open(root.resolve("lines").toString(),2|2048) : -1;
            answers=held ? open(root.resolve("answers").toString(),2) : -1;
            for(int i=0;i<3;i++) controls[i]=open(root.resolve(List.of("t","e","m").get(i)+".fifo").toString(),2);
            String cp=classes+File.pathSeparator+System.getProperty("java.class.path");
            var command=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview",
                    "--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","-Dachates.yu.hold="+root,"--class-path",cp,"NativeTrace","--record",record.toString(),"--"));
            command.addAll(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview","--enable-native-access=ALL-UNNAMED",
                    "-XX:-UsePerfData","--class-path",System.getProperty("java.class.path"),"NativeTraceProbe","yu-stand",root.toString(),mode));
            tracer=new ProcessBuilder(command).directory(root.toFile()).redirectOutput(stdout.toFile()).redirectError(stderr.toFile()).start();
        }
        String line() throws Throwable {
            int end=incoming.indexOf("\n");
            if(end<0) {
                long count=NativeDomain.call(0,lines,buffer.address(),buffer.byteSize());
                if(count>0) incoming.append(new String(buffer.asSlice(0,count).toArray(ValueLayout.JAVA_BYTE),java.nio.charset.StandardCharsets.UTF_8));
                else if(count<0 && NativeDomain.errno()!=11 && NativeDomain.errno()!=4) throw new IOException("Yu handshake read errno="+NativeDomain.errno());
                end=incoming.indexOf("\n");
            }
            if(end<0) return null;
            String value=incoming.substring(0,end); incoming.delete(0,end+1); return value;
        }
        void answer(char value) throws Throwable { write(answers,value); }
        void send(int thread) throws Throwable { write(controls[thread],'c'); }
        void write(long fd,char value) throws Throwable {
            one.set(ValueLayout.JAVA_BYTE,0,(byte)value);
            if(NativeDomain.call(1,fd,one.address(),1)!=1) throw new IOException("Yu short control write");
        }
        interface Check { boolean get() throws Throwable; }
        interface Select { boolean get(HeldReport report) throws Throwable; }
        HeldReport pump(Select wanted,Check done,String name) throws Throwable {
            long limit=System.nanoTime()+java.util.concurrent.TimeUnit.SECONDS.toNanos(20);
            for(;;) {
                String line=held ? line() : null;
                if(line!=null) {
                    HeldReport report=HeldReport.parse(line);
                    if(wanted.get(report)) return report;
                    answer('c'); continue;
                }
                if(done.get()) return null;
                if(!tracer.isAlive()) throw new IOException("Yu tracer ended before "+name+": "+Files.readString(stderr));
                if(System.nanoTime()>limit) throw new IOException("Yu limit waiting for "+name);
                Thread.onSpinWait();
            }
        }
        void until(Check done,String name) throws Throwable {
            long limit=System.nanoTime()+java.util.concurrent.TimeUnit.SECONDS.toNanos(20);
            while(!done.get()) {
                if(System.nanoTime()>limit) throw new IOException("Yu limit waiting for "+name);
                Thread.onSpinWait();
            }
        }
        void ready() throws Throwable {
            pump(r -> false,() -> {
                if(!Files.exists(stdout)) return false;
                for(String line:Files.readString(stdout).split("\n")) if(line.startsWith("yu-ready ")) {
                    String[] words=line.split(" "); leader=Long.parseLong(words[1]); t=Long.parseLong(words[2]); e=Long.parseLong(words[3]); return true;
                }
                return false;
            },"stand-in's readiness");
        }
        HeldReport event(long pid,int event) throws Throwable { return pump(r -> r.event(pid,event),() -> false,"event "+event+" of "+pid); }
        boolean call(long tid,String nr) throws IOException { return syscall(tid).split("\\s+",2)[0].equals(nr); }
        void blocked(String nr) throws Throwable { pump(r -> false,() -> state(t)=='S' && call(t,nr),"T blocked in "+nr); }
        void afterExecEntry() throws Throwable {
            pump(r -> r.event(e,7) && call(e,"59"),() -> false,"E's execve entry"); answer('c');
            HeldReport next=pump(r -> true,() -> false,"wait E");
            if(next.report || next.pid!=e) throw new IOException("Yu expected wait E, got "+next.line);
        }
        void zombie() throws Throwable { until(() -> state(t)=='Z',"T Z"); }
        int finish() throws Throwable {
            long limit=System.nanoTime()+java.util.concurrent.TimeUnit.SECONDS.toNanos(20);
            while(tracer.isAlive()) {
                if(held && line()!=null) answer('c');
                if(System.nanoTime()>limit) throw new IOException("Yu limit waiting for tracer's end");
                Thread.onSpinWait();
            }
            int code=tracer.waitFor(); String error=Files.readString(stderr);
            if(error.contains("held copy")) throw new IOException("Yu copy's own stop: "+error);
            System.out.println(Files.readString(stdout)); System.out.println(error);
            System.out.println("yu-outcome "+code); return code;
        }
        public void close() throws Exception {
            try {
                if(tracer.isAlive()) { if(leader!=0) signal(leader,9); tracer.destroyForcibly(); tracer.waitFor(); }
            } catch(Throwable e) { throw new IOException("Yu cleanup",e); }
            finally {
                try {
                    if(lines>=0) NativeDomain.close(lines); if(answers>=0) NativeDomain.close(answers);
                    for(long fd:controls) NativeDomain.close(fd);
                } catch(Throwable e) { throw new IOException("Yu descriptor cleanup",e); }
            }
        }
    }
    static void exitCase(Path root,Path classes,int row) throws Throwable {
        String mode=switch(row) { case 5,6 -> "fifo"; case 7 -> "read"; case 8,9 -> "open"; case 10 -> "clone"; case 11 -> "leader"; case 14 -> "exec"; default -> "lone"; };
        try(var run=new ExitCase(root,classes,mode,row!=3)) {
            if(row==12) {
                HeldReport first=run.pump(r -> r.report,() -> false,"first report");
                if(first.status!=(19<<8|127)) throw new IOException("Yu first report is not SIGSTOP: "+first.line);
                signal(first.pid,9); run.answer('c');
            } else {
                run.ready(); System.out.println("yu-identity "+run.leader+" "+run.t+" "+run.e);
                switch(row) {
                    case 1,2 -> {
                        run.send(0); run.event(run.t,6);
                        if(row==1) run.send(2); else signal(run.leader,9);
                        run.zombie(); run.answer('c');
                    }
                    case 3 -> {
                        held(run.tracer.pid()); run.send(0);
                        run.until(() -> state(run.t)=='t' && run.call(run.t,"60"),"T's unreceived exit stop");
                        run.send(2); run.zombie(); signal(run.tracer.pid(),18);
                    }
                    case 4 -> {
                        run.send(0); run.event(run.t,6); run.answer('d'); run.send(1);
                        run.afterExecEntry(); run.zombie(); run.answer('r');
                    }
                    case 5,7 -> {
                        run.blocked(row==5 ? "257" : "0"); run.send(1); run.event(run.t,6);
                        signal(run.leader,9); run.zombie(); run.answer('c');
                    }
                    case 6 -> {
                        run.blocked("257"); run.send(1); run.afterExecEntry();
                        run.until(() -> state(run.t)=='t',"T's exit stop after its blocked open");
                        signal(run.leader,9); run.zombie(); run.answer('c');
                    }
                    case 8,9 -> {
                        run.send(0);
                        run.pump(r -> {
                            if(!r.event(run.t,7)) return false;
                            String[] call=syscall(run.t).split("\\s+");
                            return call.length>3 && call[0].equals("257") && (Long.parseUnsignedLong(call[3].substring(2),16)&64)!=0;
                        },() -> false,"T's O_CREAT entry");
                        if(row==9) { run.answer('c'); run.pump(r -> r.report && r.pid==run.t && r.status==(133<<8|127),() -> false,"T's open exit"); }
                        signal(run.leader,9); run.answer('c');
                    }
                    case 10 -> {
                        run.send(0); run.pump(r -> r.event(run.t,3) && forkCall(syscall(run.t)),() -> false,"T's clone event");
                        signal(run.leader,9); run.answer('c');
                    }
                    case 11,14 -> {
                        run.send(1);
                        run.pump(r -> r.event(run.leader,4) && Files.readString(Path.of("/proc/"+run.leader+"/comm")).strip().equals("true"),() -> false,"exec into true");
                        signal(run.leader,9); run.answer('c');
                    }
                    default -> throw new IOException("unknown Yu row "+row);
                }
            }
            run.finish();
        }
    }
    static void closed(long fd) throws Throwable { NativeDomain.require(fd,"probe open"); NativeDomain.close(fd); }
    /** ψ1/ψ2: act on the marker's descriptor while its opener is traced. */
    static void descriptorRace(Path root,String mode) throws Throwable {
        Path marker=Files.writeString(root.resolve("marker"),"marker"), other=Files.writeString(root.resolve("other"),"other");
        long replacement=-1,write=-1;
        if(mode.equals("file")) replacement=open(other.toString(),0);
        else if(mode.equals("pipe")) {
            var pair=NativeDomain.MEMORY.allocate(8,4); NativeDomain.require(NativeDomain.call(22,pair.address()),"race pipe");
            replacement=pair.get(ValueLayout.JAVA_INT,0); write=pair.get(ValueLayout.JAVA_INT,4);
        } else if(!mode.equals("gone")) throw new IOException("unknown descriptor race mode");
        var armed=new java.util.concurrent.Semaphore(0); var acted=new java.util.concurrent.Semaphore(0);
        var ready=new java.util.concurrent.CountDownLatch(1);
        var failure=new java.util.concurrent.atomic.AtomicReference<Throwable>();
        long fd=open("/dev/null",0), source=replacement, directory=open("/proc/self/fd",65536);
        long path=NativeDomain.path(marker).address();
        var located=new java.util.concurrent.atomic.AtomicLong(-1);
        var returned=new java.util.concurrent.atomic.AtomicLong(-1);
        byte[] expected=marker.toString().getBytes(java.nio.charset.StandardCharsets.UTF_8);
        Thread observer=Thread.ofPlatform().start(() -> {
            try(var arena=Arena.ofConfined()) {
                var buffer=arena.allocate(65536,1);
                var entries=RaceGetdents.entries();
                var initial=new HashSet<Long>();
                long size=raceTable(directory,entries);
                for(long offset=0;offset<size;offset+=raceEntrySize(entries,offset,size)) {
                    // The warmed /dev/null is closed before the window; it is not a retained entry.
                    if(!entries.getUtf8String(offset+19).equals(Long.toString(fd))) initial.add(entries.get(ValueLayout.JAVA_LONG,offset));
                }
                NativeDomain.call(267,directory,entries.address()+19,buffer.address(),buffer.byteSize());
                Arrays.equals(expected,buffer.asSlice(0,expected.length).toArray(ValueLayout.JAVA_BYTE));
                ready.countDown();
                for(int i=0;i<200;i++) {
                    armed.acquire();
                    int found=-1;
                    for(;;) {
                        size=raceTable(directory,entries); // Exactly one getdents64 per spin, no guessed descriptor range.
                        // The initial table is only a speed-up. After return, also inspect retained entries,
                        // so a lower descriptor closed and reused in the window cannot hide the marker.
                        boolean all=returned.get()>=0;
                        for(long offset=0;found<0 && offset<size;offset+=raceEntrySize(entries,offset,size)) {
                            if(!all && initial.contains(entries.get(ValueLayout.JAVA_LONG,offset))) continue;
                            long n=NativeDomain.call(267,directory,entries.address()+offset+19,buffer.address(),buffer.byteSize());
                            if(n==expected.length && Arrays.equals(expected,buffer.asSlice(0,n).toArray(ValueLayout.JAVA_BYTE))) {
                                found=Integer.parseInt(entries.getUtf8String(offset+19));
                                NativeDomain.require(source<0 ? NativeDomain.call(3,found) : NativeDomain.call(33,source,found),"race action");
                                break;
                            }
                        }
                        if(found>=0) break;
                        Thread.onSpinWait();
                    }
                    located.set(found);
                    acted.release();
                }
            } catch(Throwable e) { failure.set(e); ready.countDown(); acted.release(); }
        });
        ready.await(); if(failure.get()!=null) throw failure.get(); NativeDomain.close(fd);
        long taker=-1;
        for(int i=0;i<200;i++) {
            // Retained to process exit: iteration 100 moves the marker's number by construction.
            if(i==100) taker=open("/dev/null",0);
            returned.set(-1);
            armed.release();
            long result=NativeDomain.require(NativeDomain.call(2,path,0,0),"race marker open");
            returned.set(result);
            acted.acquire(); if(failure.get()!=null) throw failure.get();
            if(result!=located.get()) throw new IOException("race open got "+result+", observer acted on "+located.get());
            System.out.println("psi-race "+mode+" open "+i+" descriptor "+result);
            if(source>=0) NativeDomain.close(result);
        }
        observer.join(); NativeDomain.close(directory); if(source>=0) NativeDomain.close(source); if(write>=0) NativeDomain.close(write);
        System.out.println("psi-race "+mode+" opens 200 taker "+taker);
    }
    static long raceTable(long directory,MemorySegment entries) throws Throwable {
        NativeDomain.require(NativeDomain.call(8,directory,0,0),"race table rewind");
        long size=RaceGetdents.read(directory,entries);
        if(size==0 || size>entries.byteSize()-32) throw new IOException("race fd table missing or exceeds one read");
        return size;
    }
    /**
     * One i386 getdents64 per spin. NativeTrace's seccomp filter traces the x86-64 ABI;
     * this repository's fixed Java-FFM compatibility thunk therefore keeps the table read
     * from stopping on the tracer that must also finish the marker's open.
     */
    static final class RaceGetdents {
        static final long BUFFER_SIZE=65536, DATA_SIZE=BUFFER_SIZE+4096;
        static final long CODE=map(4096), DATA=map(DATA_SIZE), ARGUMENTS=DATA+BUFFER_SIZE;
        static final MemorySegment ENTRIES=MemorySegment.ofAddress(DATA).reinterpret(BUFFER_SIZE);
        static final MethodHandle INVOKE=invoker();
        static long map(long size) {
            try {
                long result=NativeDomain.call(9,0,size,3,0x62,-1,0); // RW, private anonymous, MAP_32BIT.
                if(result<=0 || result>=0x80000000L) throw new IOException("race getdents64 low mapping: "+result);
                return result;
            } catch(Throwable e) { throw new ExceptionInInitializerError(e); }
        }
        static MethodHandle invoker() {
            try {
                // SysV (nr, int[6]) -> i386 eax/ebx/ecx/edx/esi/edi/ebp, int 0x80, sign-extended result.
                byte[] code={0x53,0x55,(byte)0x89,(byte)0xf8,0x48,(byte)0x89,(byte)0xf3,
                        (byte)0x8b,0x4b,4,(byte)0x8b,0x53,8,(byte)0x8b,0x73,12,
                        (byte)0x8b,0x7b,16,(byte)0x8b,0x6b,20,(byte)0x8b,0x1b,
                        (byte)0xcd,(byte)0x80,0x48,(byte)0x98,0x5d,0x5b,(byte)0xc3};
                MemorySegment.ofAddress(CODE).reinterpret(4096).copyFrom(MemorySegment.ofArray(code));
                NativeDomain.require(NativeDomain.call(10,CODE,4096,5),"race getdents64 thunk RX");
                return NativeDomain.LINKER.downcallHandle(MemorySegment.ofAddress(CODE),
                        FunctionDescriptor.of(ValueLayout.JAVA_LONG,ValueLayout.JAVA_LONG,ValueLayout.JAVA_LONG));
            } catch(Throwable e) { throw new ExceptionInInitializerError(e); }
        }
        static MemorySegment entries() { return ENTRIES; }
        static long read(long directory,MemorySegment entries) throws Throwable {
            if(entries.address()!=DATA || entries.byteSize()!=BUFFER_SIZE || directory<0 || directory>Integer.MAX_VALUE)
                throw new IOException("race getdents64 arguments outside i386 ABI");
            var arguments=MemorySegment.ofAddress(ARGUMENTS).reinterpret(24);
            arguments.set(ValueLayout.JAVA_INT,0,(int)directory);
            arguments.set(ValueLayout.JAVA_INT,4,(int)entries.address());
            arguments.set(ValueLayout.JAVA_INT,8,(int)entries.byteSize());
            for(long offset=12;offset<24;offset+=4) arguments.set(ValueLayout.JAVA_INT,offset,0);
            long result=(long)INVOKE.invokeExact(220L,ARGUMENTS); // i386 getdents64
            if(result<0 && result>=-4095) throw new IOException("race getdents64: errno "+-result);
            return result;
        }
    }
    static int raceEntrySize(MemorySegment entries,long offset,long size) throws IOException {
        if(size-offset<20) throw new IOException("race fd table truncated entry");
        int length=Short.toUnsignedInt(entries.get(ValueLayout.JAVA_SHORT_UNALIGNED,offset+16));
        if(length<20 || length>size-offset) throw new IOException("race fd table invalid entry length");
        return length;
    }
    /** ψ3: descriptor names whose walks need not reach the descriptor's object. */
    static void descriptorStable(Path root) throws Throwable {
        closed(open(root.resolve("created").toString(),64|2));
        var pair=NativeDomain.MEMORY.allocate(8,4); NativeDomain.require(NativeDomain.call(22,pair.address()),"stable pipe");
        long read=pair.get(ValueLayout.JAVA_INT,0), write=pair.get(ValueLayout.JAVA_INT,4);
        closed(open("/dev/fd/"+read,0)); NativeDomain.close(read); NativeDomain.close(write);
        closed(open("/proc/self/stat",0)); closed(open(root.toString(),65536)); closed(open("/dev/ptmx",2));
        Path link=Files.createSymbolicLink(root.resolve("link"),root.resolve("created"));
        closed(open(link.toString(),2097152|131072));
    }
    /** ψ5: successful openat2 resolutions with and without an object at the entry walk's path. */
    static void descriptorResolve(Path root) throws Throwable {
        Files.writeString(root.resolve("file"),"file");
        long dir=open(root.toString(),65536); var how=NativeDomain.MEMORY.allocate(24,8);
        how.set(ValueLayout.JAVA_LONG,16,8);
        closed(NativeDomain.call(437,dir,NativeDomain.string("file").address(),how.address(),24));
        how.set(ValueLayout.JAVA_LONG,16,16);
        closed(NativeDomain.call(437,dir,NativeDomain.string("/file").address(),how.address(),24));
        NativeDomain.close(dir);
    }
    static void handles(Path root) throws Throwable {
        for(String name:List.of("source.java","bytes","store/ab/ab"+"0".repeat(62),"copy/bytes","shared/entry","traces/evidence")) {
            Path path=root.resolve(name); Files.createDirectories(path.getParent()); Files.writeString(path,"handle bytes");
            long fd=open(path.toString(),2097152|524288);
            closed(open("/proc/self/fd/"+fd,0)); NativeDomain.close(fd);
        }
        long directory=open(root.resolve("copy").toString(),2097152|65536);
        closed(NativeDomain.call(257,directory,NativeDomain.string("bytes").address(),0,0)); NativeDomain.close(directory);
        long image=open("/usr/bin/true",2097152|524288);
        execFd(image,NativeDomain.string("").address());
    }
    static long open(String path,long flags) throws Throwable {
        return NativeDomain.require(NativeDomain.call(2,NativeDomain.string(path).address(),flags,0600),"open "+path);
    }
    static void refused(long result,int error) throws Throwable {
        if(result!=-1 || NativeDomain.errno()!=error) throw new IOException("expected errno "+error+", got "+result+"/"+NativeDomain.errno());
    }
    static void reopen(long fd,boolean succeeds) throws Throwable {
        for(String prefix:List.of("/dev/fd/","/proc/self/fd/")) {
            long result=NativeDomain.call(2,NativeDomain.string(prefix+fd).address(),0,0);
            if(succeeds) closed(result); else if(result!=-1) throw new IOException("endpoint reopen succeeded");
        }
    }
    static void execFd(long fd,long pointer) throws Throwable {
        long result=NativeDomain.call(322,fd,pointer,NativeDomain.vector(List.of("/usr/bin/true")).address(),NativeDomain.vector(List.of()).address(),4096);
        throw new IOException("execveat returned "+result+" errno="+NativeDomain.errno());
    }
    static void pathUnits(Path root) throws Throwable {
        var trace=new NativeTrace(new BufferedWriter(new StringWriter()),root.resolve("unit.trace")); long pid=ProcessHandle.current().pid();
        byte[] bytes=(root+"/n\n").getBytes(java.nio.charset.StandardCharsets.UTF_8);
        byte[] nonUtf8=Arrays.copyOf(bytes,bytes.length+1); nonUtf8[bytes.length]=(byte)255;
        Path raw=NativeTrace.raw(nonUtf8);
        if(!Arrays.equals(nonUtf8,NativeTrace.pathBytes(raw)) || !NativeTrace.uri(raw).endsWith("/n%0a%ff")
                || NativeTrace.uri(root).endsWith("/")) throw new IOException("Y9 URI bytes differ");
        for(String where:List.of("name","canonical","row")) {
            try {
                if(where.equals("name")) trace.name(Path.of("relative"));
                else if(where.equals("canonical")) trace.canonical(pid,Path.of("relative"));
                else {
                    trace.processes.put(pid,new NativeTrace.ProcessInfo(List.of("unit"),0));
                    trace.record(pid,new NativeTrace.Pending("open",0,Path.of("relative"),List.of(),new NativeTrace.Walk(root,"absent"),false,"absent"),-2);
                }
                throw new IllegalStateException("relative path admitted at "+where);
            } catch(IOException expected) { if(!expected.getMessage().startsWith("relative")) throw expected; }
        }
        Path named=Path.of("/usr/bin/true");
        if(trace.foreign(pid) || !trace.canonical(pid,named).path().equals(named)) throw new IOException("own root differs");
        trace.referenceRoot=root;
        if(!trace.foreign(pid)) throw new IOException("another reference root not detected");
        var walk=trace.canonical(pid,trace.rooted(pid,named,true),false,true);
        if(!walk.path().equals(Path.of("/proc/"+pid+"/root/usr/bin/true")) || !walk.type().equals("unnamed")) throw new IOException("foreign root walk differs: "+walk);
        System.out.println("Y8: URI bytes, relative stops and root identity pass");
    }
    static void judgeUnits(Path root) throws Exception {
        Path checkout=Files.createDirectory(root.resolve("checkout")), copy=Files.createDirectory(root.resolve("copy")), output=Files.createDirectory(root.resolve("output")),
                unlisted=Files.createDirectory(root.resolve("unlisted")), own=root.resolve("T-own");
        Path file=Files.writeString(copy.resolve("input"),"same"), target=Files.writeString(output.resolve("input"),"same");
        var model=new TestReads.Model(Map.of("test",Set.of(target)),Map.of("test",Set.of(output)),
                Map.of("copy",new TestReads.Copy(Set.of(file),Set.of(copy),Set.of(output))));
        for(Path path:List.of(checkout.resolve("source.java"),Path.of("/usr/bin/true"),file,unlisted)) for(String type:List.of("endpoint","unnamed")) {
            var row=new TraceRecord.Open(1,1,"openat",0,-2,path,path,List.of("judge-unit"),List.of(),type);
            var t=TestReads.judge(List.of(row),model,checkout,root.resolve("git-dir"),root.resolve("git-common-dir"),Path.of("/opt"),Path.of("/opt"),Path.of("/opt"),List.of(root.resolve("store")),own);
            String expected=type.equals("unnamed") ? "red-unnamed" : "N1-endpoint";
            if(!t.counts().equals(Map.of(expected,1L,"refused",1L)) || t.red()!=(type.equals("unnamed") ? 1 : 0)) throw new IOException("Y10 T differs: "+t);
            var config=new TraceKinds.Config(checkout,root,root.resolve("traces"),root.resolve("store"),Path.of("/opt"),null,List.of(),List.of(),List.of(),Set.of(path),List.of(copy),List.of(checkout),
                    type.equals("unnamed") ? Set.of("unnamed","system","directories","declared","copy-other","tree-source-text") : Set.of(),"any");
            var kinds=TraceKinds.judge(List.of(row),config);
            if(!kinds.refused().keySet().equals(Set.of(type)) || kinds.red()!=(type.equals("unnamed") ? 1 : 0)) throw new IOException("Y10 kinds differs: "+kinds);
        }
        System.out.println("Y9: endpoint and unnamed at all four places pass");
    }
    static void processUnits(Path root) throws Throwable {
        long pid=NativeDomain.call(186), group=NativeDomain.call(39);
        var trace=new NativeTrace(new BufferedWriter(new StringWriter()),root.resolve("unit.trace")); trace.procRoot=root;
        try { trace.proc(pid); throw new IllegalStateException("non-procfs reference admitted"); }
        catch(IOException expected) { if(!expected.getMessage().startsWith("tracer procfs root required")) throw expected; }
        for(String name:List.of("/proc/"+pid+"/stat","/proc/"+group+"/stat","/proc/"+group+"/task/123/stat","/proc/123/stat")) {
            Path path=Path.of(name); String expected=name.equals("/proc/123/stat") ? "process" : "regular-file";
            if(!NativeTrace.rowType(path,"regular-file",pid,group).equals(expected)) throw new IOException("Π2 number differs: "+name);
        }
        for(String type:List.of("unnamed","endpoint"))
            if(!NativeTrace.rowType(Path.of("/proc/123/fd/4/x"),type,pid,group).equals(type)) throw new IOException("Π2 literal changed");
        System.out.println("P7: procfs reference and caller numbers pass");
    }
    static void processJudges(Path root) throws Exception {
        var model=new TestReads.Model(Map.of(),Map.of(),Map.of());
        var config=new TraceKinds.Config(root,root,root.resolve("traces"),root.resolve("store"),Path.of("/opt"),null,
                List.of(),List.of(),List.of(),Set.of(),List.of(),List.of(),Set.of("system","process"),"any");
        for(int i=0;i<7;i++) {
            Path path=Path.of("/proc/123/"+switch(i) { case 1 -> "stat"; case 2 -> "task/456/stat"; case 4 -> "task"; default -> "environ"; });
            var row=new TraceRecord.Open(1,1,i==5 ? "getdents64" : "openat",i==6 ? 2097152 : 0,i==0 ? -2 : 3,path,path,List.of("p8"),List.of(),"process");
            String expected=i<3 ? "N1-process" : i==6 ? "N2-handle" : "red-process";
            String observed=TestReads.kind(row,model,root,root.resolve("git-dir"),root.resolve("git-common-dir"),root,root,root,List.of(),root,false);
            if(!observed.equals(expected)) throw new IOException("Π3 T differs: "+observed+" expected "+expected);
            var kinds=TraceKinds.judge(List.of(row),config); String kind=i<3 ? "system" : "process";
            if(!(i==0 ? kinds.refused() : kinds.opened()).keySet().equals(Set.of(kind)) || kinds.red()!=(i<3 ? 0 : 1))
                throw new IOException("Π3 table differs: "+kinds);
        }
        System.out.println("P8: both process judges pass");
    }
    static long processOpen(String path,long flags,String real,String type,boolean succeeds) throws Throwable {
        long result=NativeDomain.call(2,NativeDomain.string(path).address(),flags,0);
        long recorded=result<0 ? -NativeDomain.errno() : result;
        if((result>=0)!=succeeds) throw new IOException("P open outcome differs: "+path+" result="+recorded);
        System.out.println("P-row\topen\t"+flags+"\t"+recorded+"\t"+path+"\t"+real+"\t"+type);
        return result;
    }
    static void processListing(long fd,String real,boolean succeeds) throws Throwable {
        var buffer=NativeDomain.MEMORY.allocate(4096,8);
        long result=NativeDomain.call(217,fd,buffer.address(),buffer.byteSize());
        long recorded=result<0 ? -NativeDomain.errno() : result;
        if((result>=0)!=succeeds) throw new IOException("P listing outcome differs: "+recorded);
        System.out.println("P-row\tgetdents64\t65536\t"+recorded+"\t"+real+"\t"+real+"\tprocess");
    }
    static Process processChild(Path root,List<String> command) throws IOException {
        return new ProcessBuilder(command).directory(root.toFile()).redirectError(ProcessBuilder.Redirect.INHERIT).start();
    }
    static void reap(Process child) throws InterruptedException { child.destroyForcibly(); child.waitFor(); }
    /** Π's cases use their own children and descriptors, with readiness lines rather than delays. */
    static void processPaths(String how,Path root) throws Throwable {
        long group=NativeDomain.call(39);
        if(how.equals("p2")) {
            var ready=new java.util.concurrent.CountDownLatch(1); var done=new java.util.concurrent.CountDownLatch(1);
            var tid=new java.util.concurrent.atomic.AtomicLong(); var failure=new java.util.concurrent.atomic.AtomicReference<Throwable>();
            Thread thread=Thread.ofPlatform().start(() -> { try { tid.set(NativeDomain.call(186)); ready.countDown(); done.await(); }
                catch(Throwable e) { failure.set(e); ready.countDown(); } });
            ready.await(); if(failure.get()!=null) throw failure.get();
            String task="/proc/"+group+"/task/"+tid.get()+"/stat", number="/proc/"+tid.get()+"/stat";
            long a=processOpen("/proc/self/task/"+tid.get()+"/stat",0,task,"regular-file",true), b=processOpen(number,0,number,"process",true);
            done.countDown(); thread.join(); if(failure.get()!=null) throw failure.get();
            for(long fd:List.of(a,b)) { long opened=processOpen("/proc/self/fd/"+fd,0,fd==a ? task : number,fd==a ? "regular-file" : "process",true); NativeDomain.close(opened); NativeDomain.close(fd); }
            return;
        }
        Process q=null,p=null;
        try {
            Map<String,Long> fds=new HashMap<>();
            if(how.equals("p5") || how.equals("p6")) {
                q=processChild(root,List.of("/bin/sleep","60"));
                var command=List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview","--enable-native-access=ALL-UNNAMED",
                        "-XX:-UsePerfData","--class-path",System.getProperty("java.class.path"),"NativeTraceProbe","p-child",root.toString(),Long.toString(q.pid()),how);
                p=processChild(root,command);
                String line=new BufferedReader(new InputStreamReader(p.getInputStream())).readLine();
                if(line==null || !line.startsWith("P-child\t")) throw new IOException("P child readiness missing: "+line);
                String[] values=line.split("\t"); for(int i=1;i<values.length;i+=2) fds.put(values[i],Long.parseLong(values[i+1]));
            } else p=processChild(root,List.of("/bin/sleep","60"));
            String proc="/proc/"+p.pid(); System.out.println("P-identity\t"+group+"\t"+p.pid()+"\t"+(q==null ? 0 : q.pid()));
            if(how.equals("p1")) {
                long fd=processOpen(proc+"/stat",0,proc+"/stat","process",true); reap(p);
                NativeDomain.close(processOpen("/proc/self/fd/"+fd,0,proc+"/stat","process",true));
                processOpen(proc+"/stat",0,proc+"/stat","process",false); NativeDomain.close(fd);
            } else if(how.equals("p3")) {
                long fd=processOpen(proc,65536,proc,"process",true); reap(p);
                long result=NativeDomain.call(257,fd,NativeDomain.string("stat").address(),0,0); refused(result,3);
                System.out.println("P-row\topenat\t0\t-3\t"+proc+"/stat\t"+proc+"/stat\tprocess"); NativeDomain.close(fd);
            } else if(how.equals("p4")) {
                long fd=processOpen(proc+"/task",65536,proc+"/task","process",true);
                processListing(fd,proc+"/task",true); reap(p); processListing(fd,proc+"/task",false); NativeDomain.close(fd);
            } else if(how.equals("p5")) {
                String file=root.resolve("input").toString(), stat="/proc/"+q.pid()+"/stat";
                List<Long> held=new ArrayList<>();
                for(String name:List.of(proc+"/root"+file,proc+"/cwd/input",proc+"/fd/"+fds.get("file"))) held.add(processOpen(name,0,file,"regular-file",true));
                long pipe=NativeDomain.call(2,NativeDomain.string(proc+"/fd/"+fds.get("pipe")).address(),0,0); NativeDomain.require(pipe,"P pipe");
                System.out.println("P-row\topen\t0\t"+pipe+"\t"+proc+"/fd/"+fds.get("pipe")+"\t/proc/"+NativeDomain.call(186)+"/fd/"+pipe+"\tendpoint"); NativeDomain.close(pipe);
                long fd=processOpen(proc+"/fd/"+fds.get("stat"),0,stat,"process",true); held.add(fd);
                long exe=processOpen(proc+"/exe",0,Path.of(System.getProperty("java.home"),"bin/java").toRealPath().toString(),"regular-file",true); held.add(exe);
                reap(p);
                for(int i=0;i<held.size();i++) { long handle=held.get(i); NativeDomain.close(processOpen("/proc/self/fd/"+handle,0,i<3 ? file : i==3 ? stat : Path.of(System.getProperty("java.home"),"bin/java").toRealPath().toString(),i==3 ? "process" : "regular-file",true)); NativeDomain.close(handle); }
            } else if(how.equals("p6")) {
                long environment=processOpen(proc+"/environ",0,proc+"/environ","process",true);
                for(String entry:List.of("cmdline","mem")) NativeDomain.close(processOpen(proc+"/"+entry,0,proc+"/"+entry,"process",true));
                NativeDomain.close(processOpen(proc+"/fd/"+fds.get("environ"),0,"/proc/"+q.pid()+"/environ","process",true));
                reap(p); processOpen("/proc/self/fd/"+environment,0,proc+"/environ","process",false); NativeDomain.close(environment);
            } else throw new IOException("unknown P case "+how);
        } finally { if(p!=null && p.isAlive()) reap(p); if(q!=null) reap(q); }
    }
    static void procChild(Path root,long other,String how) throws Throwable {
        long file=open(root.resolve("input").toString(),0); var pipe=NativeDomain.MEMORY.allocate(8,4); NativeDomain.require(NativeDomain.call(22,pipe.address()),"P pipe");
        long stat=open("/proc/"+other+"/stat",0), environment=how.equals("p6") ? open("/proc/"+other+"/environ",0) : -1;
        System.out.println("P-child\tfile\t"+file+"\tpipe\t"+pipe.get(ValueLayout.JAVA_INT,0)+"\tstat\t"+stat+"\tenviron\t"+environment); System.out.flush();
        if(System.in.read()!=-1) throw new IOException("P child unexpected input");
    }
    /** Y's named members. Each stand-in owns its objects; no other task or fixture is changed. */
    static void paths(String how,Path root,String variant) throws Throwable {
        System.out.println("Y-identity\t"+NativeDomain.call(39)+"\t"+NativeDomain.call(186));
        if(how.equals("y1")) {
            var pipe=NativeDomain.MEMORY.allocate(8,4); NativeDomain.require(NativeDomain.call(22,pipe.address()),"pipe");
            for(int offset:List.of(0,4)) { int fd=pipe.get(ValueLayout.JAVA_INT,offset); reopen(fd,true); NativeDomain.close(fd); } return;
        }
        if(how.equals("y2")) {
            for(long fd:List.of(NativeDomain.call(41,1,1,0),NativeDomain.call(290,0,0),NativeDomain.call(291,0),
                    NativeDomain.call(294,0),NativeDomain.call(283,1,0),NativeDomain.call(434,NativeDomain.call(39),0))) {
                NativeDomain.require(fd,"anonymous endpoint"); reopen(fd,false); NativeDomain.close(fd);
            } return;
        }
        if(how.equals("y3")) {
            Path held=Files.createDirectory(root.resolve("held")), sub=Files.createDirectory(root.resolve("sub"));
            long directory=open(held.toString(),65536), binary=open("/usr/bin/true",0);
            Path indirect=sub.resolve("indirect");
            Files.createSymbolicLink(indirect,Path.of("../".repeat(sub.getNameCount())+"proc/self/fd/"+directory));
            for(String path:List.of("/proc/./self/fd/"+directory+"/missing","/proc/self/../self/fd/"+directory+"/missing",indirect+"/missing"))
                refused(NativeDomain.call(2,NativeDomain.string(path).address(),0,0),2);
            NativeDomain.require(NativeDomain.call(80,NativeDomain.path(held).address()),"chdir held");
            refused(NativeDomain.call(2,NativeDomain.string("/proc/self/cwd/../missing").address(),0,0),2);
            String target;
            if(variant.equals("link")) {
                Path exec=sub.resolve("exec"); Files.createSymbolicLink(exec,Path.of("../".repeat(sub.getNameCount())+"proc/self/fd/"+binary)); target=exec.toString();
            } else target=(variant.equals("dot") ? "/proc/./self" : "/proc/self/../self")+"/fd/"+binary;
            NativeDomain.require(NativeDomain.call(59,NativeDomain.string(target).address(),NativeDomain.vector(List.of("/usr/bin/true")).address(),NativeDomain.vector(List.of()).address()),"exec through self");
            throw new IOException("exec returned");
        }
        if(how.equals("y4")) {
            Path sub=Files.createDirectory(root.resolve("sub")), other=Files.createDirectories(root.resolve("other/deep"));
            Files.createSymbolicLink(sub.resolve("link"),other);
            NativeDomain.require(NativeDomain.call(80,NativeDomain.path(sub).address()),"chdir sub");
            for(String path:List.of("../missing","link/../missing")) refused(NativeDomain.call(2,NativeDomain.string(path).address(),0,0),2);
            return;
        }
        if(how.equals("y5")) {
            for(byte[] component:List.of(new byte[]{'n','\n','x'},new byte[]{'n',(byte)255,'x'})) {
                byte[] prefix=(root+"/").getBytes(java.nio.charset.StandardCharsets.UTF_8), bytes=Arrays.copyOf(prefix,prefix.length+component.length+1);
                System.arraycopy(component,0,bytes,prefix.length,component.length);
                var path=NativeDomain.MEMORY.allocate(bytes.length,1); MemorySegment.copy(bytes,0,path,ValueLayout.JAVA_BYTE,0,bytes.length);
                long fd=NativeDomain.require(NativeDomain.call(2,path.address(),66,0600),"raw name open"); reopen(fd,true); NativeDomain.close(fd);
            } return;
        }
        if(how.equals("y6")) {
            NativeDomain.require(NativeDomain.call(80,NativeDomain.path(root).address()),"chdir names");
            refused(NativeDomain.call(257,-100,0,0,0),14);
            refused(NativeDomain.call(257,-100,NativeDomain.string("").address(),0,0),2);
            refused(NativeDomain.call(257,-100,1,0,0),14);
            long fd=open("/usr/bin/true",0);
            refused(NativeDomain.call(322,fd,0,NativeDomain.vector(List.of("/usr/bin/true")).address(),NativeDomain.vector(List.of()).address(),4096),14);
            execFd(fd,NativeDomain.string("").address());
        }
        if(how.equals("y7")) {
            Path target=Files.createDirectory(root.resolve("target")), link=Files.createSymbolicLink(root.resolve("link"),target);
            refused(NativeDomain.call(2,NativeDomain.string(link.toString()).address(),131072|65536,0),20);
            closed(NativeDomain.call(2,NativeDomain.string(link.toString()).address(),2097152|131072,0)); return;
        }
        if(how.equals("y10")) { closed(open("/proc/self/ns/net",0)); return; }
        if(how.equals("y11")) {
            long fd=NativeDomain.require(NativeDomain.call(319,NativeDomain.string("y-memfd").address(),0),"memfd");
            byte[] binary=Files.readAllBytes(Path.of("/usr/bin/true")); var bytes=NativeDomain.MEMORY.allocate(binary.length,1);
            MemorySegment.copy(binary,0,bytes,ValueLayout.JAVA_BYTE,0,binary.length);
            if(NativeDomain.call(1,fd,bytes.address(),binary.length)!=binary.length) throw new IOException("memfd short write");
            reopen(fd,true); execFd(fd,NativeDomain.string("").address());
        }
        if(how.equals("y12")) {
            Path file=Files.writeString(root.resolve("gone"),"original"), dir=Files.createDirectory(root.resolve("gone-dir"));
            long fd=open(file.toString(),0), directory=open(dir.toString(),65536);
            Files.delete(file); Files.writeString(root.resolve("gone (deleted)"),"decoy"); reopen(fd,true);
            Files.delete(dir); Files.createDirectory(root.resolve("gone-dir (deleted)"));
            refused(NativeDomain.call(257,directory,NativeDomain.string("x").address(),0,0),2);
            NativeDomain.close(fd); NativeDomain.close(directory); return;
        }
        if(how.equals("y13")) { closed(open(root.toString(),4194304|65536|2)); return; }
        if(how.equals("y14")) {
            NativeDomain.require(NativeDomain.call(80,NativeDomain.path(root).address()),"chdir deep root");
            String component="d".repeat(200);
            for(int i=0;i<22;i++) {
                NativeDomain.require(NativeDomain.call(83,NativeDomain.string(component).address(),0700),"mkdir deep");
                NativeDomain.require(NativeDomain.call(80,NativeDomain.string(component).address()),"chdir deep");
            }
            closed(open("x",66)); long directory=open(".",65536);
            var buffer=NativeDomain.MEMORY.allocate(4096,8); NativeDomain.require(NativeDomain.call(217,directory,buffer.address(),4096),"deep getdents64");
            NativeDomain.close(directory);
            NativeDomain.require(NativeDomain.call(87,NativeDomain.string("x").address()),"unlink deep x");
            for(int i=0;i<22;i++) { NativeDomain.require(NativeDomain.call(80,NativeDomain.string("..").address()),"chdir out"); NativeDomain.require(NativeDomain.call(84,NativeDomain.string(component).address()),"rmdir deep"); }
            return;
        }
        if(how.equals("y15")) {
            Path dir=Files.createDirectory(root.resolve("gone-cwd")); NativeDomain.require(NativeDomain.call(80,NativeDomain.path(dir).address()),"chdir deleted cwd");
            Files.delete(dir); Files.createDirectory(root.resolve("gone-cwd (deleted)")); Files.writeString(root.resolve("gone-cwd (deleted)/x"),"decoy");
            for(String path:List.of("x","/proc/self/cwd/../x")) refused(NativeDomain.call(2,NativeDomain.string(path).address(),0,0),2); return;
        }
        if(how.equals("y16")) {
            long fd=open(root.toString(),65536); var howArg=NativeDomain.MEMORY.allocate(24,8); howArg.set(ValueLayout.JAVA_LONG,16,16);
            refused(NativeDomain.call(437,fd,NativeDomain.string("/missing-in-r").address(),howArg.address(),24),2); NativeDomain.close(fd); return;
        }
        throw new IOException("unknown Y path case "+how);
    }
    static boolean matchesOpen(String line,long address) {
        String[] words=line.strip().split("\\s+");
        return words.length>=4 && words[0].equals("257")
                && Long.parseUnsignedLong(words[2].substring(2),16)==address
                && Long.parseUnsignedLong(words[3].substring(2),16)==(64|1);
    }
    /** H1(c1/c3): report identity, then enter exactly one open after the case's line. */
    static void heldOpen(Path marker) throws Throwable {
        long path=NativeDomain.path(marker).address(), pid=NativeDomain.call(39), tid=NativeDomain.call(186);
        var input=NativeDomain.MEMORY.allocate(1,1);
        for(int i=0;i<=6;i++) NativeDomain.call(39,new long[i]); NativeDomain.errno();
        System.out.println("trace-ready "+pid+" "+tid+" "+Long.toUnsignedString(path)); System.out.flush();
        if(NativeDomain.call(0,0,input.address(),1)!=1) throw new IOException("held open missing go line");
        NativeDomain.require(NativeDomain.call(257,-100,path,64|1,0600),"held marker open");
        NativeDomain.call(34);
    }
    /** Ξ1: the FIFO open ends while this case's tracer is held, after the observer acts. */
    static void heldDescriptor(Path marker,String mode) throws Throwable {
        var deadline=new HeldWait();
        long source=-1,write=-1;
        if(mode.equals("file")) source=open(Files.writeString(marker.resolveSibling("other"),"other").toString(),0);
        else if(mode.equals("pipe")) {
            var pair=NativeDomain.MEMORY.allocate(8,4); NativeDomain.require(NativeDomain.call(22,pair.address()),"held pipe");
            source=pair.get(ValueLayout.JAVA_INT,0); write=pair.get(ValueLayout.JAVA_INT,4);
        } else if(!mode.equals("gone")) throw new IOException("unknown held descriptor mode "+mode);
        long fd=open("/dev/null",0), replacement=source;
        long path=NativeDomain.path(marker).address();
        long[] names=new long[64];
        for(int number=0;number<names.length;number++) names[number]=NativeDomain.string("/proc/self/fd/"+number).address();
        var located=new java.util.concurrent.atomic.AtomicLong(-1);
        var returned=new java.util.concurrent.atomic.AtomicLong(-1);
        long pid=NativeDomain.call(39),tid=NativeDomain.call(186);
        var input=NativeDomain.MEMORY.allocate(1,1);
        var ready=new java.util.concurrent.CountDownLatch(1);
        var failure=new java.util.concurrent.atomic.AtomicReference<Throwable>();
        byte[] expected=marker.toString().getBytes(java.nio.charset.StandardCharsets.UTF_8);
        // Prepare diagnostics before readiness: the held window must not load a class
        // or initialize console formatting while its tracer is signal-stopped.
        var observerReady=deadline.prepare("observer ready");
        var go=deadline.prepare("go byte on stdin");
        var fifoOpen=deadline.prepare("FIFO openat");
        var observerCompletion=deadline.prepare("observer completion");
        // Warm the observer's arena, link read and byte comparison before reporting the call.
        try(var arena=Arena.ofConfined()) {
            var buffer=arena.allocate(65536,1);
            NativeDomain.call(267,-100,names[0],buffer.address(),buffer.byteSize());
            Arrays.equals(expected,buffer.asSlice(0,expected.length).toArray(ValueLayout.JAVA_BYTE));
        }
        Thread observer=Thread.ofPlatform().unstarted(() -> {
            try(var arena=Arena.ofConfined()) {
                var buffer=arena.allocate(65536,1);
                NativeDomain.call(267,-100,names[0],buffer.address(),buffer.byteSize());
                Arrays.equals(expected,buffer.asSlice(0,expected.length).toArray(ValueLayout.JAVA_BYTE));
                for(int i=0;i<=6;i++) NativeDomain.call(39,new long[i]); NativeDomain.errno();
                var finding=deadline.prepare("observer finding FIFO descriptor "+marker);
                ready.countDown();
                int found=-1;
                try(var waiting=finding.begin()) {
                    for(;;) {
                        for(int number=0;number<names.length;number++) {
                            long n=NativeDomain.call(267,-100,names[number],buffer.address(),buffer.byteSize());
                            if(n==expected.length && Arrays.equals(expected,buffer.asSlice(0,n).toArray(ValueLayout.JAVA_BYTE))) { found=number; break; }
                        }
                        if(found>=0) break;
                        if(returned.get()>=names.length) throw new IOException("held descriptor outside prepared names: "+returned.get());
                        Thread.onSpinWait();
                    }
                }
                NativeDomain.require(replacement<0 ? NativeDomain.call(3,found) : NativeDomain.call(33,replacement,found),"held descriptor action");
                located.set(found);
                System.out.println("psi-held-acted "+mode); System.out.flush();
            } catch(Throwable e) { failure.set(e); ready.countDown(); }
        });
        for(int i=0;i<=6;i++) NativeDomain.call(39,new long[i]); NativeDomain.errno();
        observer.start();
        try(var waiting=observerReady.begin()) { ready.await(); }
        if(failure.get()!=null) throw failure.get();
        NativeDomain.close(fd);
        // Retained to process exit, before the go line: the FIFO cannot reuse this slot.
        long taker=open("/dev/null",0);
        System.out.println("trace-ready "+pid+" "+tid+" "+Long.toUnsignedString(path)); System.out.flush();
        go.begin();
        heldGo(deadline,input);
        go.close();
        long result;
        try(var waiting=fifoOpen.begin()) {
            result=NativeDomain.require(NativeDomain.call(257,-100,path,65,0600),"held FIFO open");
        }
        returned.set(result);
        try(var waiting=observerCompletion.begin()) { observer.join(); }
        if(failure.get()!=null) throw failure.get();
        if(result!=located.get()) throw new IOException("held open got "+result+", observer acted on "+located.get());
        System.out.println("psi-held-open "+mode+" descriptor "+result+" taker "+taker);
        if(source>=0) { NativeDomain.close(result); NativeDomain.close(source); }
        if(write>=0) NativeDomain.close(write);
    }
    /** U3's unit case: both recovery paths leave an ended tid unknown. */
    static void endedFork(Path record) throws Throwable {
        var trace=new NativeTrace(new BufferedWriter(new StringWriter()),record);
        trace.processes.put(10L,new NativeTrace.ProcessInfo(List.of("unit-parent"),0)); trace.known.add(10L); trace.ended.add(20L);
        trace.unreceivedFork(10,20);
        if(!trace.known.equals(Set.of(10L)) || trace.processes.containsKey(20L)) throw new IOException("U3 re-added ended tid");
        trace.fork(10,20);
        if(!trace.known.equals(Set.of(10L)) || trace.processes.containsKey(20L)) throw new IOException("X2 re-added ended tid");
        System.out.println("U3 and X2: ended tid stays unknown");
    }
    static char state(long tid) throws IOException {
        String stat=Files.readString(Path.of("/proc/"+tid+"/stat"));
        return stat.charAt(stat.lastIndexOf(')')+2);
    }
    static void signal(long pid,int signal) throws Throwable {
        NativeDomain.require(NativeDomain.call(62,pid,signal),"case signal "+signal+" pid "+pid);
    }
    /** Wait evidence only. The test's unchanged guard owns the case's lifetime. */
    static final class HeldWait {
        static final String PREFIX="held-wait ";
        static final class Waiting implements AutoCloseable {
            final MemorySegment started,ended;
            Waiting(String event) {
                String identity="pid="+ProcessHandle.current().pid()+" thread="+Thread.currentThread().threadId()+" "+event;
                var arena=Arena.ofAuto();
                started=arena.allocateUtf8String(PREFIX+"begin "+identity+"\n");
                ended=arena.allocateUtf8String(PREFIX+"end "+identity+"\n");
            }
            void report(MemorySegment message) throws IOException {
                try {
                    if(NativeDomain.call(1,2,message.address(),message.byteSize()-1)!=message.byteSize()-1)
                        throw new IOException("held wait diagnostic short write");
                } catch(IOException e) { throw e; }
                catch(Throwable e) { throw new IOException("held wait diagnostic write",e); }
            }
            Waiting begin() throws IOException { report(started); return this; }
            public void close() throws IOException { report(ended); }
        }
        Waiting prepare(String event) { return new Waiting(event); }
        Waiting begin(String event) throws IOException { return prepare(event).begin(); }
        interface Check { boolean done() throws Throwable; }
        void until(String event,Check check) throws Throwable {
            if(check.done()) return;
            try(var waiting=begin(event)) { while(!check.done()) Thread.sleep(1); }
        }
        int exit(Process process) throws Exception {
            if(!process.isAlive()) return process.exitValue();
            try(var waiting=begin("tracer exit")) { return process.waitFor(); }
        }
    }
    /** Forward output immediately, including the tracee's wait evidence, even while the driver waits elsewhere. */
    static final class HeldOutput {
        record Line(String text,IOException failure) {}
        final java.util.concurrent.BlockingQueue<Line> lines=new java.util.concurrent.LinkedBlockingQueue<>();
        HeldOutput(Process process) {
            Thread.startVirtualThread(() -> {
                try(var input=process.inputReader()) {
                    char[] buffer=new char[4096]; var incoming=new StringBuilder(); int count;
                    while((count=input.read(buffer))!=-1) {
                        System.out.print(new String(buffer,0,count)); System.out.flush();
                        incoming.append(buffer,0,count);
                        int end;
                        while((end=incoming.indexOf("\n"))>=0) {
                            String line=incoming.substring(0,end); incoming.delete(0,end+1);
                            if(!line.startsWith(HeldWait.PREFIX)) lines.add(new Line(line,null));
                        }
                    }
                    if(!incoming.isEmpty() && !incoming.toString().startsWith(HeldWait.PREFIX)) lines.add(new Line(incoming.toString(),null));
                    lines.add(new Line(null,null));
                } catch(IOException e) { lines.add(new Line(null,e)); }
            });
        }
        String line(HeldWait deadline,String event) throws Exception {
            Line line=lines.poll();
            if(line==null) try(var waiting=deadline.begin(event)) { line=lines.take(); }
            if(line.failure()!=null) throw line.failure();
            return line.text();
        }
        void drain(HeldWait deadline) throws Exception {
            while(line(deadline,"tracer output EOF")!=null) { }
        }
    }
    static void heldGo(HeldWait deadline,MemorySegment input) throws Throwable {
        // pollfd: fd=stdin, events=POLLIN. Only this thread consumes the go byte.
        var poll=NativeDomain.MEMORY.allocate(8,4);
        poll.set(ValueLayout.JAVA_INT,0,0); poll.set(ValueLayout.JAVA_SHORT,4,(short)1);
        NativeDomain.require(NativeDomain.call(7,poll.address(),1,-1),"held go poll");
        if(NativeDomain.call(0,0,input.address(),1)!=1) throw new IOException("held descriptor missing go line");
    }
    static void held(long tracer) throws Throwable {
        held(tracer,new HeldWait());
    }
    static void held(long tracer,HeldWait deadline) throws Throwable {
        signal(tracer,19);
        deadline.until("all tracer "+tracer+" task states T",() -> {
            List<Path> tasks;
            try(var entries=Files.list(Path.of("/proc/"+tracer+"/task"))) { tasks=entries.toList(); }
            boolean stopped=!tasks.isEmpty();
            for(Path task:tasks) stopped &= state(Long.parseLong(task.getFileName().toString()))=='T';
            return stopped;
        });
    }
    static String syscall(long tid) throws IOException { return Files.readString(Path.of("/proc/"+tid+"/syscall")).strip(); }
    static boolean forkCall(String line) {
        return Set.of("56","57","58","435").contains(line.split("\\s+",2)[0]);
    }
    /** H1/H2's outside case owns its tracer, orders by a line, and names a wrong first stop. */
    static void heldTrace(Path record,String how,List<String> target) throws Throwable {
        var deadline=new HeldWait();
        boolean descriptor=how.startsWith("psi-"),nested=descriptor && how.endsWith("-nested");
        var command=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview",
                "--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","--class-path",System.getProperty("java.class.path"),"NativeTrace","--record",record.toString(),"--"));
        command.addAll(target);
        if(nested) {
            var owner=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview",
                    "--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","--class-path",System.getProperty("java.class.path"),"NativeTrace","--record",record+".owner","--"));
            owner.addAll(command); command=owner;
        }
        Process tracer=new ProcessBuilder(command).directory(record.getParent().toFile()).redirectErrorStream(true).start(); long pid=0,fifoReader=-1;
        try {
            var output=new HeldOutput(tracer); String line=output.line(deadline,"trace-ready line");
            if(line==null || !line.startsWith("trace-ready ")) throw new IOException("held case missed identity: "+line);
            String[] identity=line.split(" "); pid=Long.parseLong(identity[1]); long tid=Long.parseLong(identity[2]);
            long address=how.equals("fork") ? 0 : Long.parseUnsignedLong(identity[3]);
            if(!how.equals("exit") && !descriptor) held(tracer.pid(),deadline);
            tracer.getOutputStream().write('\n'); tracer.getOutputStream().flush();
            if(how.equals("exit") || descriptor) {
                // Wait for the FIFO body, then hold the tracer before supplying its reader.
                deadline.until("tid "+tid+" state S in FIFO openat",() -> state(tid)=='S' && matchesOpen(syscall(tid),address));
                held(tracer.pid(),deadline);
                Path fifo=Path.of(target.get(target.size()-(descriptor ? 2 : 1)));
                // Keep a nonblocking reader until the writer's exit stop: no blocking
                // open in this driver, and the FIFO has a reader throughout the handshake.
                fifoReader=NativeDomain.require(NativeDomain.call(257,-100,NativeDomain.path(fifo).address(),2048,0),"held FIFO reader");
            }
            if(descriptor) {
                String acted=output.line(deadline,"psi-held-acted line"),mode=target.getLast();
                if(!("psi-held-acted "+mode).equals(acted)) throw new IOException("held case missed action: "+acted);
                // The observer's line does not order the opener's independent exit stop.
                deadline.until("tid "+tid+" state t after descriptor action",() -> state(tid)=='t');
                String call=syscall(tid);
                if(!matchesOpen(call,address)) throw new IOException("held descriptor wrong stop: t "+call);
                NativeDomain.close(fifoReader); fifoReader=-1;
                signal(tracer.pid(),18);
                output.drain(deadline);
                int exit=deadline.exit(tracer); if(exit!=0) throw new IOException("held descriptor tracer exit "+exit);
                System.out.println("held "+how+": "+call+"; complete exit "+exit); return;
            }
            deadline.until("tid "+tid+" first state t",() -> state(tid)=='t');
            String call=syscall(tid);
            boolean expected=how.equals("fork") ? forkCall(call) : matchesOpen(call,address);
            if(!expected || how.equals("seccomp") && Files.exists(Path.of(target.getLast())))
                throw new IOException("held case wrong first stop: "+call);
            if(fifoReader>=0) { NativeDomain.close(fifoReader); fifoReader=-1; }
            signal(pid,9); signal(tracer.pid(),18);
            output.drain(deadline);
            int exit=deadline.exit(tracer); if(exit!=137) throw new IOException("held tracer exit "+exit);
            System.out.println("held "+how+": "+call+"; complete exit "+exit);
        } finally {
            if(tracer.isAlive()) {
                if(pid>0) NativeDomain.call(62,pid,9);
                NativeDomain.call(62,tracer.pid(),18);
                tracer.descendants().forEach(ProcessHandle::destroyForcibly); tracer.destroyForcibly();
                if(!tracer.waitFor(2,java.util.concurrent.TimeUnit.SECONDS)) throw new IOException("held tracer cleanup did not exit");
            }
            if(fifoReader>=0) NativeDomain.close(fifoReader);
        }
    }
    /** X1(b)/H1(c2): kill by the completed descriptor or the FIFO call's identity. */
    static void killedOpen(Path marker,String how) throws Throwable {
        long path=NativeDomain.path(marker).address(), pid=NativeDomain.call(39), tid=NativeDomain.call(186);
        String expected=marker.toString();
        Thread killer=new Thread(() -> {
            try(var arena=Arena.ofConfined()) {
                var buffer=arena.allocate(65536,8); long state=-1;
                if(how.equals("fifo")) state=NativeDomain.require(NativeDomain.call(257,-100,
                        arena.allocateUtf8String("/proc/self/task/"+tid+"/syscall").address(),0,0),"syscall before open");
                long[] names=new long[64];
                for(int fd=0;fd<names.length;fd++) names[fd]=arena.allocateUtf8String("/proc/self/fd/"+fd).address();
                monitorReady=true;
                for(;;) {
                    boolean ready=false;
                    if(state>=0) {
                        if(!openingArmed) { Thread.onSpinWait(); continue; }
                        long n=NativeDomain.call(17,state,buffer.address(),buffer.byteSize(),0);
                        if(n<=0) throw new IOException("thread syscall unreadable");
                        String line=new String(buffer.asSlice(0,n).toArray(ValueLayout.JAVA_BYTE),java.nio.charset.StandardCharsets.UTF_8);
                        ready=matchesOpen(line,path);
                    } else for(int fd=0;fd<64 && !ready;fd++) {
                        long n=NativeDomain.call(267,-100,names[fd],buffer.address(),buffer.byteSize());
                        if(n>0) ready=expected.equals(new String(buffer.asSlice(0,n).toArray(ValueLayout.JAVA_BYTE),java.nio.charset.StandardCharsets.UTF_8));
                    }
                    if(ready) {
                        if(how.equals("delay")) Thread.sleep(2);
                        NativeDomain.call(how.equals("exit-group") ? 231 : 62,how.equals("exit-group") ? 3 : pid,9);
                        throw new IOException("kill/exit_group returned");
                    }
                    Thread.onSpinWait();
                }
            } catch(Throwable e) { e.printStackTrace(); System.exit(2); }
        });
        killer.start();
        // Wait until the monitor has started before entering the one marker open.
        while(!monitorReady) Thread.onSpinWait();
        // The FIFO monitor's descriptor and clone return precede this open.
        openingArmed=true;
        NativeDomain.require(NativeDomain.call(257,-100,path,how.equals("fifo") ? 64|1 : 0,0600),"marker open");
        NativeDomain.call(34);
    }
    static void killLoops(Path root) throws Exception {
        for(String mode:List.of("opens","execs")) for(int delay:List.of(50,100,200,300,400)) {
            Process child=new ProcessBuilder("/bin/sh","-c",mode.equals("opens")
                    ? "read -r x < \"$1\"; echo ready; while :; do read -r x < \"$1\"; done"
                    : "/usr/bin/true; echo ready; while :; do /usr/bin/true; done",
                    "kill-loop",root.resolve("marker").toString()).directory(root.toFile()).redirectError(ProcessBuilder.Redirect.DISCARD).start();
            if(!"ready".equals(child.inputReader().readLine())) throw new IOException("kill loop missed first iteration: "+mode);
            Thread.sleep(delay); child.destroyForcibly(); child.waitFor();
        }
    }
    public static void main(String[] args) {
        try {
            if(args[0].equals("guard-stdin")) {
                // No output, and an owned child whose stdin stays open until the guard kills it.
                Process child=new ProcessBuilder("/usr/bin/cat").inheritIO().redirectInput(ProcessBuilder.Redirect.PIPE).start();
                Files.writeString(Path.of(args[1]),ProcessHandle.current().pid()+" "+child.pid());
                child.waitFor(); return;
            }
            if(args[0].equals("yu-stand")) { exitStand(Path.of(args[1]),args[2]); return; }
            if(args[0].equals("yu-case")) { exitCase(Path.of(args[1]),Path.of(args[2]),Integer.parseInt(args[3])); return; }
            if (args[0].equals("nonack")) { nonAcknowledging(List.of(args).subList(1,args.length)); return; }
            Path root=Path.of(args[1]);
            if(args[0].equals("psi-race")) { descriptorRace(root,args[2]); return; }
            if(args[0].equals("psi-stable")) { descriptorStable(root); return; }
            if(args[0].equals("psi-resolve")) { descriptorResolve(root); return; }
            if(args[0].equals("handles")) { handles(root); return; }
            if(args[0].equals("p7")) { processUnits(root); return; }
            if(args[0].equals("p8")) { processJudges(root); return; }
            if(args[0].equals("p-child")) { procChild(root,Long.parseLong(args[2]),args[3]); return; }
            if(args[0].matches("p[1-6]")) { processPaths(args[0],root); return; }
            if(args[0].equals("y8")) { pathUnits(root); return; }
            if(args[0].equals("y9")) { judgeUnits(root); return; }
            if(args[0].matches("y(?:[1-7]|1[0-6])")) { paths(args[0],root,args.length>2 ? args[2] : "dot"); return; }
            if(args[0].equals("kill-loops")) { killLoops(root); return; }
            if(args[0].equals("killed-open")) { killedOpen(root,args[2]); return; }
            if(args[0].equals("held-open")) { heldOpen(root); return; }
            if(args[0].equals("psi-held-open")) { heldDescriptor(root,args[2]); return; }
            if(args[0].equals("ended-fork")) { endedFork(root); return; }
            if(args[0].equals("held-trace")) { heldTrace(root,args[2],List.of(args).subList(3,args.length)); return; }
            if(args[0].equals("not-dumpable")) {
                long file=NativeDomain.path(root).address();
                NativeDomain.require(NativeDomain.call(157,4,0,0,0,0),"PR_SET_DUMPABLE");
                closed(NativeDomain.call(2,file,0,0)); return;
            }
            if(args[0].equals("failed-walks")) {
                for(String name:List.of("denied/x","file/x","loop","x".repeat(5000)))
                    if(NativeDomain.call(2,NativeDomain.path(root.resolve(name)).address(),0,0)>=0) throw new IOException("refused open succeeded");
                return;
            }
            if(args[0].equals("descriptor-arguments")) {
                MemorySegment relative=NativeDomain.string("relative"), buffer=NativeDomain.MEMORY.allocate(4096,8), pipe=NativeDomain.MEMORY.allocate(8,4);
                NativeDomain.require(NativeDomain.call(22,pipe.address()),"pipe");
                int fd=pipe.get(ValueLayout.JAVA_INT,0);
                if(NativeDomain.call(257,100000,relative.address(),0,0)!=-1) throw new IOException("closed dirfd open succeeded");
                if(NativeDomain.call(257,fd,relative.address(),0,0)!=-1) throw new IOException("pipe dirfd open succeeded");
                if(NativeDomain.call(217,fd,buffer.address(),buffer.byteSize())!=-1) throw new IOException("pipe listing succeeded");
                return;
            }
            if(args[0].equals("cloexec-exec")) {
                long fd=NativeDomain.require(NativeDomain.call(2,NativeDomain.string("/usr/bin/true").address(),524288,0),"cloexec binary");
                MemorySegment path=NativeDomain.string("/proc/self/fd/"+fd), argv=NativeDomain.vector(List.of("/usr/bin/true"));
                NativeDomain.require(NativeDomain.call(59,path.address(),argv.address(),NativeDomain.vector(List.of()).address()),"cloexec exec");
                throw new IOException("exec returned");
            }
            if (args[0].equals("removed-types")) {
                Path directory=Files.createDirectory(root.resolve("removed-directory"));
                closed(NativeDomain.call(2,NativeDomain.path(directory).address(),65536,0)); Files.delete(directory);
                Path file=Files.writeString(root.resolve("replaced-file"),"bytes at open");
                closed(NativeDomain.call(2,NativeDomain.path(file).address(),0,0)); Files.delete(file); Files.createDirectory(file);
                return;
            }
            if (args[0].equals("outlive")) {
                new ProcessBuilder("/bin/sh","-c","read -r x; /usr/bin/cat \"$1\"","outlive",root.resolve("input").toString())
                        .directory(root.toFile()).redirectOutput(ProcessBuilder.Redirect.INHERIT).redirectError(ProcessBuilder.Redirect.INHERIT).start();
                return;
            }
            if (args[0].equals("listing")) {
                try (var entries=Files.list(root)) { entries.count(); }
                long fd=NativeDomain.require(NativeDomain.call(2,NativeDomain.path(root).address(),65536,0),"directory open");
                var buffer=NativeDomain.MEMORY.allocate(4096,8); NativeDomain.require(NativeDomain.call(78,fd,buffer.address(),4096),"getdents"); NativeDomain.close(fd);
                Files.readAllBytes(root.resolve("input")); return;
            }
            if (args[0].equals("alias")) { Files.readAllBytes(Path.of(args[2])); return; }
            if (args[0].equals("cwd")) {
                NativeDomain.require(NativeDomain.call(80,NativeDomain.path(root).address()),"chdir");
                Files.readAllBytes(Path.of("/proc/self/cwd/input"));
                try { Files.readAllBytes(Path.of("/proc/thread-self/cwd/missing")); throw new IOException("missing file unexpectedly present"); }
                catch (NoSuchFileException expected) { }
                return;
            }
            if (args[0].equals("execveat")) {
                var image=NativeDomain.string("/usr/bin/true"); var argv=NativeDomain.vector(List.of("/usr/bin/true"));
                List<String> variables=new ArrayList<>(); System.getenv().forEach((k,v) -> variables.add(k+"="+v));
                var env=NativeDomain.vector(variables);
                NativeDomain.require(NativeDomain.call(322,-100,image.address(),argv.address(),env.address(),0),"execveat");
                throw new IOException("execveat returned");
            }
            if (!args[0].equals("opens")) throw new IOException("opens|execveat ROOT");
            Path input=root.resolve("input"), created=root.resolve("created"), missing=root.resolve("missing");
            closed(NativeDomain.call(2,NativeDomain.path(input).address(),0,0));
            closed(NativeDomain.call(257,-100,NativeDomain.path(input).address(),0,0));
            var how=NativeDomain.MEMORY.allocate(24,8);
            closed(NativeDomain.call(437,-100,NativeDomain.path(input).address(),how.address(),24));
            closed(NativeDomain.call(85,NativeDomain.path(created).address(),0600));
            if (NativeDomain.call(257,-100,NativeDomain.path(missing).address(),0,0)!=-1 || NativeDomain.errno()!=2) throw new IOException("missing-file probe differs");
            Thread thread=Thread.startVirtualThread(() -> {
                try { Files.readAllBytes(input); }
                catch (IOException e) { throw new UncheckedIOException(e); }
            }); thread.join();
            Process child=new ProcessBuilder("/usr/bin/cat",input.toString()).directory(root.toFile()).inheritIO().start();
            if (child.waitFor()!=0) throw new IOException("exec descendant failed");
            System.out.println("trace probe: opens, refusal, thread and exec descendant complete");
        } catch (Throwable e) { System.err.println("STOP: trace probe: "+e); System.exit(2); }
    }
}
