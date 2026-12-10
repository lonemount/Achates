import java.io.*;
import java.lang.foreign.*;
import java.lang.invoke.*;
import java.net.*;
import java.nio.*;
import java.nio.channels.*;
import java.nio.charset.*;
import java.nio.file.*;
import java.nio.file.attribute.*;
import java.security.*;
import java.util.*;

/** Item 14's ptrace/seccomp method in Java 21. No compiler, Python, JNI library or CLI jar dependency. */
public final class NativeTrace {
    static final int WALL = 0x40000000;
    static final long OPTIONS = 1|2|4|8|16|64|128|0x100000;
    static final Map<Long,String> CALLS = Map.of(2L,"open",257L,"openat",437L,"openat2",85L,"creat",59L,"execve",322L,"execveat",78L,"getdents",217L,"getdents64");
    static final String HEADER="trace/6\tpid\tworker\tcall\tflags\tresult\tabs-uri\treal-uri\tcommand-b64\texec-argv-b64\ttype";
    public static long tracerPid() throws IOException {
        for (String line:Files.readAllLines(Path.of("/proc/self/status")))
            if (line.startsWith("TracerPid:")) return Long.parseLong(line.substring(10).strip());
        throw new IOException("kernel omitted TracerPid");
    }
    static void header(BufferedWriter out,long helper) throws IOException {
        out.write(HEADER+"\nhelper\t"+helper+"\n"); out.flush();
    }
    static void end(BufferedWriter out,long helper,int exit) throws IOException {
        out.write("end\t"+helper+"\t"+exit+"\n"); out.flush();
    }
    static long ptrace(long request,long pid,long address,long data) throws Throwable {
        return NativeDomain.require(NativeDomain.call(101,request,pid,address,data),"ptrace " + request + " pid " + pid);
    }
    static long waitFor(long pid,MemorySegment status) throws Throwable {
        for (;;) {
            long value = NativeDomain.call(61,pid,status.address(),WALL,0);
            if (value >= 0) return value;
            if (NativeDomain.errno() != 4) return NativeDomain.require(value,"wait4");
        }
    }
    static long spawn(List<String> command) throws Throwable {
        var linker = NativeDomain.LINKER;
        var spawn = linker.downcallHandle(linker.defaultLookup().find("posix_spawn").orElseThrow(),
                FunctionDescriptor.of(ValueLayout.JAVA_INT,ValueLayout.ADDRESS,ValueLayout.ADDRESS,ValueLayout.ADDRESS,
                        ValueLayout.ADDRESS,ValueLayout.ADDRESS,ValueLayout.ADDRESS));
        var pid = NativeDomain.MEMORY.allocate(4,4);
        List<String> env = new ArrayList<>(); new TreeMap<>(System.getenv()).forEach((k,v) -> env.add(k+"="+v));
        int error = (int)spawn.invokeExact(pid,NativeDomain.path(Path.of(command.getFirst())),MemorySegment.NULL,MemorySegment.NULL,
                NativeDomain.vector(command),NativeDomain.vector(env));
        if (error != 0) throw new IOException("posix_spawn errno " + error);
        return pid.get(ValueLayout.JAVA_INT,0);
    }
    static class Child {
        public static void main(String[] command) {
            try {
                // Prepare every pointer/downcall before the trace stop; the child JVM is replaced, never forked from a JVM.
                MemorySegment image = NativeDomain.path(NativeDomain.executable(command[0])), argv = NativeDomain.vector(List.of(command));
                List<String> values = new ArrayList<>(); new TreeMap<>(System.getenv()).forEach((k,v) -> values.add(k+"="+v));
                MemorySegment env = NativeDomain.vector(values), program = filter();
                for (int i=0;i<=6;i++) NativeDomain.call(39,new long[i]); NativeDomain.errno();
                NativeDomain.require(NativeDomain.call(101,0,0,0,0),"PTRACE_TRACEME");
                NativeDomain.require(NativeDomain.call(234,NativeDomain.call(39),NativeDomain.call(186),19),"trace stop");
                NativeDomain.require(NativeDomain.call(157,38,1,0,0,0),"no_new_privs");
                NativeDomain.require(NativeDomain.call(157,22,2,program.address(),0,0),"seccomp filter");
                NativeDomain.require(NativeDomain.call(59,image.address(),argv.address(),env.address()),"execve target");
                throw new IOException("execve returned");
            } catch (Throwable e) { System.err.println("STOP: trace child: " + e); System.exit(2); }
        }
        static MemorySegment filter() {
            List<int[]> instructions = new ArrayList<>();
            instructions.add(new int[]{0x20,0,0,4}); instructions.add(new int[]{0x15,1,0,0xc000003e});
            instructions.add(new int[]{6,0,0,0x7fff0000}); instructions.add(new int[]{0x20,0,0,0});
            List<Long> calls = CALLS.keySet().stream().sorted().toList();
            for (int i=0;i<calls.size();i++) instructions.add(new int[]{0x15,calls.size()-i,0,calls.get(i).intValue()});
            instructions.add(new int[]{6,0,0,0x7fff0000}); instructions.add(new int[]{6,0,0,0x7ff00000});
            var code = NativeDomain.MEMORY.allocate(instructions.size()*8L,8);
            for (int i=0;i<instructions.size();i++) {
                var row = instructions.get(i); long p=i*8L;
                code.set(ValueLayout.JAVA_SHORT,p,(short)row[0]); code.set(ValueLayout.JAVA_BYTE,p+2,(byte)row[1]);
                code.set(ValueLayout.JAVA_BYTE,p+3,(byte)row[2]); code.set(ValueLayout.JAVA_INT,p+4,row[3]);
            }
            var program = NativeDomain.MEMORY.allocate(16,8); program.set(ValueLayout.JAVA_SHORT,0,(short)instructions.size());
            program.set(ValueLayout.ADDRESS,8,code); return program;
        }
    }
    /** Executed under the inherited filter; its first act requires the owner's exec-stop acknowledgement. */
    static class Delegated {
        public static void main(String[] args) {
            try {
                long pid=ProcessHandle.current().pid();
                try (var input=Files.newBufferedReader(Path.of(args[0]))) {
                    if (!HEADER.equals(input.readLine()) || !("helper\t"+pid).equals(input.readLine()))
                        throw new IOException("missing or wrong delegation acknowledgement");
                }
                List<String> command=List.of(args).subList(1,args.length);
                MemorySegment image=NativeDomain.path(NativeDomain.executable(command.getFirst())), argv=NativeDomain.vector(command);
                List<String> values=new ArrayList<>(); new TreeMap<>(System.getenv()).forEach((k,v) -> values.add(k+"="+v));
                NativeDomain.require(NativeDomain.call(59,image.address(),argv.address(),NativeDomain.vector(values).address()),"delegated execve");
                throw new IOException("delegated execve returned");
            } catch (Throwable e) { System.err.println("STOP: delegated trace child: "+e); System.exit(2); }
        }
    }
    static final class Delegation {
        final long helper; final Path path; final FileChannel channel; final BufferedWriter output;
        final List<Delegation> enclosing; final Set<Long> members=new HashSet<>();
        boolean started; int exit=2;
        Delegation(long helper,Path path,FileChannel channel,BufferedWriter output,List<Delegation> enclosing) {
            this.helper=helper; this.path=path; this.channel=channel; this.output=output; this.enclosing=enclosing; members.add(helper);
        }
    }
    record ProcessInfo(List<String> command,long worker) {}
    record Walk(Path path,String type,boolean literal,ObjectStat object) {
        Walk(Path path,String type) { this(path,type,false,null); }
        Walk(Path path,String type,boolean literal) { this(path,type,literal,null); }
    }
    record Pending(String call,long flags,Path path,List<String> argv,Walk walk,boolean foreign,String objectType) {}
    record ObjectStat(long dev,long ino,int mode,int error) {
        boolean same(ObjectStat other) { return error==0 && other.error==0 && dev==other.dev && ino==other.ino; }
        String type() { return error==0 ? NativeTrace.type(mode) : failedType(error); }
        String literalType() {
            if(error!=0) return failedType(error);
            int bits=mode&0170000;
            return bits==0010000 || bits==0140000 || bits==0 ? "endpoint" : "unnamed";
        }
    }
    record Link(Path path,boolean literal,ObjectStat object) {}
    Path referenceRoot=Path.of("/");
    Path procRoot=Path.of("/proc");
    ObjectStat referenceProc,referenceNamespace;
    // Only names decoded from kernel bytes need this dictionary. Path equality compares Unix bytes;
    // every constructed name outside it is UTF-8 text. Components survive resolve/getParent unchanged.
    static final Map<Path,byte[]> rawNames=new HashMap<>();
    final BufferedWriter output;
    final Path recordPath;
    Path copies;
    final Map<Long,Long> memory = new HashMap<>();
    final Map<Long,Pending> pending = new HashMap<>();
    final Map<Long,Integer> lost = new HashMap<>();
    final Map<Long,ProcessInfo> processes = new HashMap<>();
    final Set<Long> known = new HashSet<>();
    final Set<Long> parked = new HashSet<>();
    final Set<Long> ended = new HashSet<>();
    final Set<Long> lastExec = new HashSet<>();
    final Map<Long,Long> groups = new HashMap<>();
    final Set<Long> exitHandled = new HashSet<>();
    static final class GroupExec {
        final long thread; final Pending call;
        final Map<Long,String> waits = new LinkedHashMap<>();
        boolean unmade;
        GroupExec(long thread,Pending call) { this.thread=thread; this.call=call; }
    }
    final Map<Long,GroupExec> groupExecs = new HashMap<>();
    final List<Delegation> delegations=new ArrayList<>();
    final MemorySegment statBuffer=NativeDomain.MEMORY.allocate(144,8), linkBuffer=NativeDomain.MEMORY.allocate(65536,1),
            stringBuffer=NativeDomain.MEMORY.allocate(4096,8), wordBuffer=NativeDomain.MEMORY.allocate(8,8),
            pathBuffer=NativeDomain.MEMORY.allocate(1_048_577,1);
    NativeTrace(BufferedWriter output,Path recordPath) { this.output = output; this.recordPath=recordPath.toAbsolutePath(); }
    MemorySegment name(Path path) throws IOException {
        byte[] value=pathBytes(path);
        if(value.length>=pathBuffer.byteSize()) throw new IOException("trace path exceeds Linux's argument limit");
        MemorySegment.copy(value,0,pathBuffer,ValueLayout.JAVA_BYTE,0,value.length); pathBuffer.set(ValueLayout.JAVA_BYTE,value.length,(byte)0);
        return pathBuffer;
    }
    // Linux x86-64 struct stat: mode at 24, uid at 28. Reads keep the kernel's errno.
    static String type(int mode) {
        return (mode&0170000)==0040000 ? "directory" : (mode&0170000)==0100000 ? "regular-file" : "other";
    }
    IOException unreadable(long pid,String read,int error) throws Throwable {
        var stat=statBuffer;
        long answer=NativeDomain.call(262,-100,name(Path.of("/proc/"+pid+"/fd")).address(),stat.address(),0);
        String owner=answer<0 ? "unreadable(errno "+NativeDomain.errno()+")" : Integer.toUnsignedString(stat.get(ValueLayout.JAVA_INT,28));
        ProcessInfo process=processes.get(pid);
        return new IOException("pid="+pid+" command="+(process==null ? "<unattributed>" : process.command)+" read="+read
                +" errno="+error+(error==13 ? " (EACCES)" : "")+" fd-owner="+owner);
    }
    boolean ownProc(long pid,Path path) throws Throwable {
        return path.startsWith(Path.of("/proc/"+pid)) || path.startsWith(Path.of("/proc/"+group(pid)));
    }
    static String failedType(int error) { return error==2 || error==20 ? "absent" : "unknown"; }
    ObjectStat object(long pid,Path path,boolean follow,boolean strict) throws Throwable {
        return object(pid,path,follow,strict,false);
    }
    ObjectStat object(long pid,Path path,boolean follow,boolean strict,boolean beneathLiteral) throws Throwable {
        var value=statBuffer;
        if(NativeDomain.call(262,-100,name(path).address(),value.address(),follow ? 0 : 256)<0) {
            int error=NativeDomain.errno();
            if(strict || (error!=2 && error!=20 && !beneathLiteral && ownProc(pid,path))) throw unreadable(pid,"stat "+path,error);
            return new ObjectStat(0,0,0,error);
        }
        return new ObjectStat(value.get(ValueLayout.JAVA_LONG,0),value.get(ValueLayout.JAVA_LONG,8),value.get(ValueLayout.JAVA_INT,24),0);
    }
    Walk stat(long pid,Path path,boolean follow,boolean strict) throws Throwable {
        ObjectStat value=object(pid,path,follow,strict);
        return new Walk(path,value.error==0 && (value.mode&0170000)==0120000 ? "link" : value.type());
    }
    ObjectStat proc(long pid) throws Throwable {
        if(referenceProc==null) {
            ObjectStat root=object(pid,procRoot,true,true);
            var fs=NativeDomain.MEMORY.allocate(120,8);
            if(NativeDomain.call(137,name(procRoot).address(),fs.address())<0)
                throw new IOException("tracer procfs root statfs: "+procRoot+" errno="+NativeDomain.errno());
            if(root.ino!=1 || (root.mode&0170000)!=0040000 || fs.get(ValueLayout.JAVA_LONG,0)!=0x9fa0)
                throw new IOException("tracer procfs root required: "+procRoot);
            referenceProc=root;
        }
        return referenceProc;
    }
    Link link(long pid,Path path,boolean descriptorArgument,boolean foreign) throws Throwable {
        return link(pid,path,descriptorArgument,foreign,false);
    }
    Link link(long pid,Path path,boolean descriptorArgument,boolean foreign,boolean beneathLiteral) throws Throwable {
        ObjectStat proc=proc(pid);
        ObjectStat reached=object(pid,path,true,false,beneathLiteral);
        var bytes=linkBuffer;
        long count=NativeDomain.call(267,-100,name(path).address(),bytes.address(),bytes.byteSize());
        if(count<0) {
            int error=NativeDomain.errno();
            if(descriptorArgument && error==2 || error==36) return new Link(path,true,reached);
            if(error!=2 && error!=20 && !beneathLiteral && ownProc(pid,path)) throw unreadable(pid,"readlink "+path,error);
            return new Link(path,true,new ObjectStat(0,0,0,error));
        }
        if(count==bytes.byteSize()) return new Link(path,true,reached);
        byte[] string=bytes.asSlice(0,count).toArray(ValueLayout.JAVA_BYTE);
        if(!foreign && reached.error==0 && reached.dev==proc.dev) {
            byte[] suffix=" (deleted)".getBytes(StandardCharsets.UTF_8);
            byte[] procName=string;
            if(string.length>=suffix.length && Arrays.equals(string,string.length-suffix.length,string.length,suffix,0,suffix.length))
                procName=Arrays.copyOf(string,string.length-suffix.length);
            Path kernel=raw(procName);
            if(kernel.isAbsolute() && kernel.toString().startsWith("/proc/")) return new Link(kernel,false,reached);
        }
        Path target=raw(string);
        if(target.isAbsolute()) target=rooted(pid,target,foreign);
        else target=path.getParent().resolve(target);
        Path foreignRoot=Path.of("/proc/"+pid+"/root");
        boolean rootedLiteral=foreign && target.startsWith(foreignRoot) && !target.equals(foreignRoot);
        ObjectStat named=object(pid,target,(reached.mode&0170000)!=0120000,false,beneathLiteral || rootedLiteral);
        if(foreign && path.equals(Path.of("/proc/"+pid+"/root"))) return new Link(path,true,reached);
        if(reached.same(named) || reached.error==2 || reached.error==20) return new Link(target,false,reached);
        return new Link(path,true,reached);
    }
    // Ю1: ESRCH means this received stop ended; every other errno stays strict.
    void resume(long request,long pid,int signal) throws Throwable {
        if(NativeDomain.call(101,request,pid,0,signal)<0) {
            int error=NativeDomain.errno(); if(error!=3) throw unreadable(pid,"ptrace resume "+request,error);
        }
    }
    boolean request(long request,long pid,long size,MemorySegment data,boolean exitStop) throws Throwable {
        if(NativeDomain.call(101,request,pid,size,data.address())>=0) return true;
        int error=NativeDomain.errno();
        if(error==3) return false;
        throw unreadable(pid,"ptrace "+request,error);
    }
    void retain(Delegation delegation) throws IOException {
        delegation.output.flush();
        if(copies==null) copies=Files.createTempDirectory(recordPath.getParent(),recordPath.getFileName()+".copies-");
        Path copy=copies.resolve(delegation.helper+".tsv");
        try {
            MessageDigest digest=MessageDigest.getInstance("SHA-256"); long count=0;
            try(var out=FileChannel.open(copy,StandardOpenOption.CREATE_NEW,StandardOpenOption.WRITE)) {
                var buffer=ByteBuffer.allocate(65536);
                for(int n;(n=delegation.channel.read(buffer,count))!=-1;) {
                    if(n==0) throw new IOException("record read made no progress: "+delegation.path);
                    buffer.flip(); digest.update(buffer.asReadOnlyBuffer());
                    while(buffer.hasRemaining()) out.write(buffer);
                    count+=n; buffer.clear();
                }
            }
            String marker="delegate-copy\t"+delegation.helper+"\t"+copy.toUri().toASCIIString()+"\t"+count+"\t"+HexFormat.of().formatHex(digest.digest())+"\n";
            output.write(marker);
        } catch(NoSuchAlgorithmException e) { throw new IOException(e); }
    }
    void membership(String action,Delegation delegation,long pid) throws IOException {
        String marker=action+"\t"+delegation.helper+"\t"+pid+"\n";
        output.write(marker);
        for (Delegation enclosing:delegation.enclosing) enclosing.output.write(marker);
    }
    long memory(long pid) throws Throwable {
        Long fd = memory.get(pid);
        if (fd == null) {
            fd=NativeDomain.call(257,-100,name(Path.of("/proc/"+pid+"/mem")).address(),0,0);
            if(fd<0) throw unreadable(pid,"open memory",NativeDomain.errno());
            memory.put(pid,fd);
        }
        return fd;
    }
    byte[] string(long pid,long address,boolean pathArgument) throws Throwable {
        if (address == 0 && pathArgument) return null;
        var result = new ByteArrayOutputStream();
        while (result.size() < 1_048_576) {
            var bytes=stringBuffer.asSlice(0,Math.min(4096-(address&4095),1_048_576-result.size()));
            int count=(int)NativeDomain.call(17,memory(pid),bytes.address(),bytes.byteSize(),address);
            if (count <= 0) {
                int error=count<0 ? NativeDomain.errno() : 5;
                if(pathArgument && error==5) return null;
                throw unreadable(pid,"pread memory string",error);
            }
            byte[] data = bytes.toArray(ValueLayout.JAVA_BYTE); int end=0;
            while (end<count && data[end]!=0) end++;
            result.write(data,0,end); if (end<count) return result.toByteArray(); address+=count;
        }
        if(pathArgument) return null;
        throw new IOException("tracee string exceeded Linux's argument limit");
    }
    long word(long pid,long address) throws Throwable {
        var value = wordBuffer;
        long count=NativeDomain.call(17,memory(pid),value.address(),8,address);
        if(count!=8) throw unreadable(pid,"pread memory word",count<0 ? NativeDomain.errno() : 5);
        return value.get(ValueLayout.JAVA_LONG,0);
    }
    List<String> argv(long pid,long address) throws Throwable {
        List<String> values = new ArrayList<>();
        for (int i=0;i<131072;i++) {
            long pointer = word(pid,address+i*8L); if (pointer==0) return List.copyOf(values);
            values.add(new String(string(pid,pointer,false),StandardCharsets.UTF_8));
        }
        throw new IOException("unterminated tracee argv");
    }
    /** URI spelling preserves Unix name bytes, including invalid UTF8, as the store walker does. */
    static String escaped(byte[] bytes) {
        StringBuilder uri = new StringBuilder();
        for (byte b : bytes) {
            int c=b&255;
            if (c=='/' || c>='a'&&c<='z' || c>='A'&&c<='Z' || c>='0'&&c<='9' || c=='-' || c=='_' || c=='.' || c=='~') uri.append((char)c);
            else uri.append('%').append(Character.forDigit(c>>4,16)).append(Character.forDigit(c&15,16));
        }
        return uri.toString();
    }
    static Path raw(byte[] bytes) {
        Path path=bytes.length>0 && bytes[0]=='/' ? Path.of("/") : Path.of("");
        for(int start=0,end=0;end<=bytes.length;end++) if(end==bytes.length || bytes[end]=='/') {
            if(end>start) {
                byte[] component=Arrays.copyOfRange(bytes,start,end);
                Path part=Path.of(URI.create("file:///"+escaped(component))).getFileName();
                rawNames.put(part,component); path=path.resolve(part);
            }
            start=end+1;
        }
        return path;
    }
    static byte[] pathBytes(Path path) throws IOException {
        if(!path.isAbsolute()) throw new IOException("relative trace path: "+path);
        var bytes=new ByteArrayOutputStream(); bytes.write('/'); boolean first=true;
        for(Path part:path) {
            if(!first) bytes.write('/'); first=false;
            bytes.writeBytes(rawNames.getOrDefault(part,part.toString().getBytes(StandardCharsets.UTF_8)));
        }
        return bytes.toByteArray();
    }
    static String uri(Path path) throws IOException { return "file://"+escaped(pathBytes(path)); }
    Path rooted(long pid,Path path,boolean foreign) {
        if(!foreign) return path;
        Path value=Path.of("/proc/"+pid+"/root"); for(Path part:path) value=value.resolve(part); return value;
    }
    Link base(long pid,long fd,boolean foreign) throws Throwable {
        Path path=Path.of("/proc/"+pid+((int)fd==-100 ? "/cwd" : "/fd/"+(int)fd));
        Link read=link(pid,path,(int)fd!=-100,foreign);
        return foreign ? new Link(path,true,read.object) : read;
    }
    boolean foreign(long pid) throws Throwable {
        if(referenceNamespace==null) referenceNamespace=object(pid,Path.of("/proc/self/ns/mnt"),true,true);
        ObjectStat root=object(pid,Path.of("/proc/"+pid+"/root"),true,true);
        // Read the root's string too: Y1 holds at every link, even this context comparison.
        link(pid,Path.of("/proc/"+pid+"/root"),false,false);
        return !root.same(object(pid,referenceRoot,true,true))
                || !object(pid,Path.of("/proc/"+pid+"/ns/mnt"),true,true).same(referenceNamespace);
    }
    long group(long pid) throws Throwable {
        Long cached=groups.get(pid); if (cached!=null) return cached;
        Path path=Path.of("/proc/"+pid+"/status");
        long fd=NativeDomain.call(257,-100,name(path).address(),0,0);
        if(fd<0) throw unreadable(pid,"open "+path,NativeDomain.errno());
        String status;
        try {
            long count=NativeDomain.call(0,fd,linkBuffer.address(),linkBuffer.byteSize());
            if(count<=0) throw unreadable(pid,"read "+path,count<0 ? NativeDomain.errno() : 5);
            status=new String(linkBuffer.asSlice(0,count).toArray(ValueLayout.JAVA_BYTE),StandardCharsets.UTF_8);
        } finally { NativeDomain.close(fd); }
        for (String line:status.split("\n")) if (line.startsWith("Tgid:")) {
            long group=Long.parseLong(line.substring(5).strip()); groups.put(pid,group); return group;
        }
        throw new IOException("tracee has no Tgid");
    }
    /** Resolve in the caller's proc context, retaining symlink-before-dot-dot semantics and missing components. */
    Walk canonical(long pid,Path path) throws Throwable {
        return canonical(pid,path,false,false);
    }
    Walk canonical(long pid,Path path,boolean nofollow,boolean foreign) throws Throwable {
        if(!path.isAbsolute()) throw new IOException("relative path reached canonical: "+path);
        proc(pid);
        Path current=path.getRoot(), literal=null; String literalType=null;
        Deque<Path> parts=new ArrayDeque<>(); path.forEach(parts::addLast); int links=0;
        while (!parts.isEmpty()) {
            Path part=parts.removeFirst(); String name=part.toString();
            if(name.equals("self") || name.equals("thread-self")) {
                ObjectStat directory=object(pid,current,true,false,literal!=null);
                if(directory.same(referenceProc)) {
                    part=Path.of(Long.toString(group(pid)));
                    if(name.equals("thread-self")) { parts.addFirst(Path.of(Long.toString(pid))); parts.addFirst(Path.of("task")); }
                } else if(directory.error==0 && directory.ino==1) {
                    var fs=NativeDomain.MEMORY.allocate(120,8);
                    if(NativeDomain.call(137,name(current).address(),fs.address())<0) {
                        int error=NativeDomain.errno(); if(literal==null && ownProc(pid,current)) throw unreadable(pid,"statfs "+current,error);
                        Path candidate=current.resolve(part); for(Path tail:parts) candidate=candidate.resolve(tail);
                        return new Walk(candidate,"unknown");
                    }
                    if(fs.get(ValueLayout.JAVA_LONG,0)==0x9fa0) {
                        Path candidate=current.resolve(part); for(Path tail:parts) candidate=candidate.resolve(tail);
                        return new Walk(candidate,"unnamed");
                    }
                }
            }
            Path candidate=current.resolve(part);
            ObjectStat observed=object(pid,candidate,false,false,literal!=null);
            Walk attributes=new Walk(candidate,observed.error==0 && (observed.mode&0170000)==0120000 ? "link" : observed.type());
            if(observed.error==0 && (observed.mode&0170000)==0040000 && observed.ino==1 && observed.dev!=referenceProc.dev) {
                var fs=NativeDomain.MEMORY.allocate(120,8);
                if(NativeDomain.call(137,name(candidate).address(),fs.address())<0) {
                    int error=NativeDomain.errno(); if(literal==null && ownProc(pid,candidate)) throw unreadable(pid,"statfs "+candidate,error);
                    for(Path tail:parts) candidate=candidate.resolve(tail); return new Walk(candidate,literal==null ? "unknown" : literalType,literal!=null);
                }
                if(fs.get(ValueLayout.JAVA_LONG,0)==0x9fa0) {
                    for(Path tail:parts) candidate=candidate.resolve(tail); return new Walk(candidate,"unnamed");
                }
            }
            if(attributes.type.equals("absent") || attributes.type.equals("unknown")) {
                for(Path tail:parts) candidate=candidate.resolve(tail);
                return new Walk(candidate,literal==null ? attributes.type : literalType,literal!=null);
            }
            if(name.equals(".")) continue;
            if(name.equals("..")) {
                if(literal!=null && current.equals(literal)) {
                    if(!current.equals(Path.of("/proc/"+pid+"/root"))) { current=candidate; literal=current; }
                } else if(current.getParent()!=null) current=current.getParent();
                continue;
            }
            if (attributes.type.equals("link") && !(nofollow && parts.isEmpty())) {
                if (++links>40) { for(Path tail:parts) candidate=candidate.resolve(tail); return new Walk(candidate,"unknown",literal!=null); }
                Link read=link(pid,candidate,false,foreign,literal!=null);
                if(read.literal) { current=candidate; literal=candidate; literalType=read.object.literalType(); continue; }
                Path target=read.path; current=target.getRoot(); literal=null; literalType=null;
                List<Path> names=new ArrayList<>(); target.forEach(names::add);
                for (int i=names.size()-1;i>=0;i--) parts.addFirst(names.get(i));
            } else {
                current=candidate;
            }
        }
        ObjectStat value=object(pid,current,!nofollow,false,literal!=null);
        String type=value.error==0 && (value.mode&0170000)==0120000 ? "link" : value.type();
        return new Walk(current,foreign ? "unnamed" : literal!=null ? literalType : type.equals("link") ? "other" : type,literal!=null,
                value.error==0 ? value : null);
    }
    void entry(long pid,MemorySegment info) throws Throwable {
        long nr=info.get(ValueLayout.JAVA_LONG,24); String call=CALLS.get(nr);
        if (call==null) throw new IOException("seccomp stop for an unlisted syscall "+nr);
        long a0=info.get(ValueLayout.JAVA_LONG,32), a1=info.get(ValueLayout.JAVA_LONG,40), a2=info.get(ValueLayout.JAVA_LONG,48);
        boolean foreign=foreign(pid);
        if (nr==78 || nr==217) {
            Link read=base(pid,a0,foreign); Path path=read.path;
            Walk walk=read.literal ? new Walk(path,read.object.literalType(),true) : canonical(pid,path,false,foreign);
            pending.put(pid,new Pending(call,65536,path,List.of(),walk,foreign,read.object.type())); return;
        }
        long fd=-100, pointer=a0, flags=nr==85 ? 1|64|512 : a1, args=0, resolve=0, execFlags=0;
        if (nr==257 || nr==437 || nr==322) { fd=a0; pointer=a1; flags=nr==437 ? word(pid,a2) : a2; }
        if(nr==437) resolve=word(pid,a2+16);
        if(nr==322) execFlags=info.get(ValueLayout.JAVA_LONG,64);
        if (nr==59) args=a1; if (nr==322) args=a2;
        if (nr==59 || nr==322) flags=-1;
        byte[] bytes=string(pid,pointer,true);
        Path path; Walk walk;
        if(bytes==null || bytes.length==0 && !(nr==322 && (execFlags&4096)!=0)) {
            path=base(pid,fd,foreign).path; walk=new Walk(path,"absent");
        } else {
            Path value=raw(bytes);
            path=value.isAbsolute() ? rooted(pid,value,foreign) : bytes.length==0 ? base(pid,fd,foreign).path : base(pid,fd,foreign).path.resolve(value);
            walk=canonical(pid,path,flags>=0 ? (flags&131072)!=0 : (execFlags&256)!=0,foreign);
            if(resolve!=0) walk=new Walk(walk.path,"unnamed");
        }
        pending.put(pid,new Pending(call,flags,path,args==0 ? List.of() : argv(pid,args),walk,foreign,walk.type));
        if(call.startsWith("exec")) groupExecs.put(group(pid),new GroupExec(pid,pending.get(pid)));
    }
    static String encoded(String value) { return Base64.getEncoder().encodeToString(value.getBytes(StandardCharsets.UTF_8)); }
    static String words(List<String> command) { return String.join("\0",command); }
    static String rowType(Path path,String type,long pid,long group) {
        if(Set.of("unnamed","endpoint").contains(type) || path.getNameCount()<2 || !path.getName(0).toString().equals("proc")) return type;
        String number=path.getName(1).toString();
        if(!number.matches("[0-9]+")) return type;
        number=number.replaceFirst("^0+(?!$)","");
        if(number.equals(Long.toString(pid)) || number.equals(Long.toString(group))) return type;
        return "process";
    }
    void record(long pid,Pending open,long result) throws Throwable {
        ProcessInfo process=processes.get(pid); if (process==null) throw new IOException("missing process attribution "+pid);
        Path real=open.walk.path; String reached=open.walk.type;
        boolean literal=open.walk.literal;
        String objectType=open.objectType; boolean established=true;
        if(result>=0) {
            if(open.call.startsWith("exec")) { if(!Set.of("unnamed","endpoint").contains(reached)) reached="regular-file"; }
            else if(!open.call.startsWith("getdents")) {
                Path descriptor=Path.of("/proc/"+pid+"/fd/"+result);
                // Ψ1: naming reads precede the second descriptor stat. Only the
                // two descriptor objects establish identity; a name's walk does not.
                Link read=link(pid,descriptor,false,open.foreign);
                ObjectStat object=object(pid,descriptor,true,false);
                if(read.object.error!=0 && read.object.error!=2) throw unreadable(pid,"stat/readlink "+descriptor,read.object.error);
                if(object.error!=0 && object.error!=2) throw unreadable(pid,"stat "+descriptor,object.error);
                boolean gone=read.object.error==2 || object.error==2;
                Walk resolved=gone ? null : read.literal ? new Walk(descriptor,object.literalType(),true)
                        : canonical(pid,read.path,(object.mode&0170000)==0120000,open.foreign);
                established=!gone && object.same(read.object);
                if(established) {
                    if(object.dev==proc(pid).dev) established=!read.literal && resolved.path.equals(open.walk.path);
                    else {
                        ObjectStat entry=open.walk.object;
                        if(entry==null) entry=object(pid,open.walk.path,(open.flags&131072)==0,false,open.walk.literal);
                        established=object.same(entry);
                    }
                }
                if(established) {
                    objectType=object.type(); real=resolved.path; literal=resolved.literal;
                    reached=open.foreign ? "unnamed" : read.literal ? object.literalType() : objectType;
                } else {
                    if(gone) object(pid,Path.of("/proc/"+pid+"/fd"),true,true);
                    reached=gone && !open.walk.type.equals("unnamed") ? "unknown" : "unnamed";
                }
            }
            if(established && (open.call.startsWith("getdents") || !open.call.startsWith("exec") && (open.flags&65536)!=0 && (open.flags&4194304)==0) && !objectType.equals("directory"))
                throw new IOException("pid="+pid+" successful "+open.call+" requires directory: "+real+" type="+reached);
            if(open.call.startsWith("getdents") && !Set.of("unnamed","endpoint").contains(reached)) reached=objectType;
        }
        if(!literal || !established) reached=rowType(real,reached,pid,group(pid));
        String row=pid+"\t"+process.worker+"\t"+open.call+"\t"+open.flags+"\t"+result+"\t"+uri(open.path)+"\t"
                +uri(real)+"\t"+encoded(words(process.command))+"\t"+encoded(words(open.argv))+"\t"+reached+"\n";
        output.write(row);
        for (Delegation delegation:delegations) if (delegation.started && delegation.members.contains(pid)) delegation.output.write(row);
    }
    void exit(long pid,MemorySegment info) throws Throwable {
        Pending open=pending.remove(pid);
        if(open!=null && open.call.startsWith("exec")) groupExecs.remove(group(pid));
        if (open!=null) record(pid,open,info.get(ValueLayout.JAVA_LONG,24));
    }
    void exec(long pid,long previous) throws Throwable {
        if (previous!=0 && previous!=pid) {
            known.remove(previous); ProcessInfo process=processes.remove(previous); Pending open=pending.remove(previous);
            closeMemory(previous); groups.remove(previous); if (process!=null) processes.put(pid,process); if (open!=null) pending.put(pid,open); known.add(pid);
            for (Delegation delegation:delegations) if (delegation.members.remove(previous)) {
                membership("delegate-remove",delegation,previous); delegation.members.add(pid); membership("delegate-member",delegation,pid);
            }
        }
        closeMemory(pid); Pending open=pending.remove(pid);
        if (open==null || !open.call.startsWith("exec")) throw new IOException("exec event without the traced exec entry");
        groups.put(pid,pid); groupExecs.remove(pid);
        ProcessInfo before=processes.get(pid); long worker=before==null ? 0 : before.worker;
        if (open.argv.contains("worker.org.gradle.process.internal.worker.GradleWorkerMain")) worker=pid;
        processes.put(pid,new ProcessInfo(open.argv,worker));
        for (Delegation delegation:delegations) if (delegation.helper==pid && !delegation.started) {
            delegation.started=true; membership("delegate-start",delegation,pid);
        }
        record(pid,open,0);
        int main=open.argv.indexOf("NativeTrace$Delegated");
        if (main>=0) {
            if (main+2>=open.argv.size()) throw new IOException("malformed delegation request");
            Path path=Path.of(open.argv.get(main+1));
            if (!path.isAbsolute()) throw new IOException("delegation record must be absolute");
            var channel=FileChannel.open(path,StandardOpenOption.CREATE_NEW,StandardOpenOption.READ,StandardOpenOption.WRITE,LinkOption.NOFOLLOW_LINKS);
            var out=new BufferedWriter(Channels.newWriter(channel,StandardCharsets.UTF_8));
            if (!Files.isRegularFile(path,LinkOption.NOFOLLOW_LINKS)) { out.close(); throw new IOException("delegation record is not regular"); }
            path=path.toRealPath();
            header(out,pid); Delegation added=new Delegation(pid,path,channel,out,delegations.stream().filter(d -> d.started && d.members.contains(pid)).toList()); delegations.add(added);
            String marker="delegate\t"+pid+"\t"+path.toUri().toASCIIString()+"\n"; output.write(marker);
            for (Delegation delegation:delegations) if (delegation.helper!=pid && delegation.started && delegation.members.contains(pid)) delegation.output.write(marker);
            membership("delegate-member",added,pid);
        }
    }
    void closeMemory(long pid) throws Throwable { Long fd=memory.remove(pid); if(fd!=null) NativeDomain.close(fd); }
    void fork(long pid,long child) throws Throwable {
        if(child<=0) throw new IOException("pid="+pid+" fork event has no child: "+child);
        if(ended.contains(child)) return;
        ProcessInfo parent=processes.get(pid);
        if(parent==null) throw new IOException("pid="+pid+" fork without attribution");
        processes.put(child,parent); known.add(child);
        for(Delegation delegation:delegations) if(delegation.members.contains(pid) && delegation.members.add(child))
            membership("delegate-member",delegation,child);
        if(parked.remove(child)) resume(7,child,0);
    }
    void unreceivedFork(long pid,long child) throws Throwable {
        if(!processes.containsKey(child)) fork(pid,child);
    }
    /** X2 and U1–U4: complete received or unreceived stops while the exit event keeps their state. */
    void dying(long pid,MemorySegment registers,MemorySegment info,boolean previousExec) throws Throwable {
        exitHandled.add(pid);
        if(!request(12,pid,0,registers,true)) { unreadExit(pid,true); return; }
        Integer event=lost.remove(pid); Pending open=pending.get(pid);
        long nr=registers.get(ValueLayout.JAVA_LONG,15*8), result=registers.get(ValueLayout.JAVA_LONG,10*8);
        if((nr==59 || nr==322) && result==0 && (open==null || !open.call.startsWith("exec")) && !previousExec)
            throw new IOException("pid="+pid+" unreceived exec stop of a non-leader thread: former id unavailable");
        if(event==null && open==null) {
            if(CALLS.containsKey(nr) && result==-38) event=7;
            else if((nr==56 || nr==57 || nr==58 || nr==435) && result>0) {
                unreceivedFork(pid,result);
                return;
            } else return;
        }
        if(event!=null && event>=1 && event<=3) fork(pid,result);
        else if((event!=null && event==4) || (open!=null && open.call.startsWith("exec") && result==0)) {
            if(open==null || !open.call.startsWith("exec"))
                throw new IOException("pid="+pid+" lost exec stop of a non-leader thread: former id unavailable");
            exec(pid,pid);
        } else {
            if(open==null && event!=null && event==7) {
                info.set(ValueLayout.JAVA_LONG,24,nr);
                int[] args={14,13,12,7,9,8};
                for(int i=0;i<args.length;i++) info.set(ValueLayout.JAVA_LONG,32+i*8,registers.get(ValueLayout.JAVA_LONG,args[i]*8));
                entry(pid,info); open=pending.get(pid);
                if(result!=-38) throw new IOException("pid="+pid+" unread seccomp stop has result "+result);
            }
            if(open!=null) {
                if(open.call.startsWith("exec")) unmadeExec(pid,open);
                pending.remove(pid); record(pid,open,result);
            }
        }
    }
    IOException exitNotHeld(long pid,String detail) {
        ProcessInfo process=processes.get(pid);
        return new IOException("pid="+pid+" command="+(process==null ? "<unattributed>" : process.command)
                +" exit stop not held: "+detail);
    }
    void unmadeExec(long pid,Pending open) throws Throwable {
        GroupExec exec=groupExecs.get(group(pid));
        if(exec!=null) exec.unmade=true;
        throw exitNotHeld(pid,"unmade exec "+open.call+" "+open.path+(exec==null ? "" : " waits="+exec.waits));
    }
    /** Ю2: no register value exists for this stop. Keep the group's exec obligation until made. */
    void unreadExit(long pid,boolean received) throws Throwable {
        Pending open=pending.get(pid); Integer event=lost.get(pid);
        if(open!=null && open.call.startsWith("exec")) unmadeExec(pid,open);
        GroupExec exec=groupExecs.get(group(pid));
        String detail=event!=null ? "lost event "+event : open!=null ? "pending "+open.call+" "+open.path : "no pending call";
        if(event!=null || received && open!=null) throw exitNotHeld(pid,detail);
        if(exec!=null) {
            if(exec.unmade) throw exitNotHeld(pid,"unmade exec "+exec.call.call+" "+exec.call.path);
            exec.waits.put(pid,detail);
        }
    }
    void forget(long pid,int exit) throws Throwable {
        if(!exitHandled.remove(pid)) unreadExit(pid,false);
        Pending open=pending.remove(pid); if(open!=null) record(pid,open,-38);
        groupExecs.remove(pid);
        ended.add(pid); lastExec.remove(pid);
        known.remove(pid); parked.remove(pid); lost.remove(pid); processes.remove(pid); groups.remove(pid); closeMemory(pid);
        List<Delegation> completed=new ArrayList<>();
        for (Delegation delegation:delegations) {
            if (delegation.helper==pid) delegation.exit=exit;
            if (delegation.members.remove(pid)) {
                membership("delegate-remove",delegation,pid);
                if(delegation.members.isEmpty()) completed.add(delegation);
            }
        }
        for(int i=completed.size()-1;i>=0;i--) {
            Delegation delegation=completed.get(i);
            end(delegation.output,delegation.helper,delegation.exit); retain(delegation); delegation.output.close(); delegations.remove(delegation);
        }
    }
    int run(List<String> target) throws Throwable {
        List<String> command=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview",
                "--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","--class-path",System.getProperty("java.class.path"),"NativeTrace$Child"));
        command.addAll(target); long root=spawn(command);
        header(output,root);
        var status=NativeDomain.MEMORY.allocate(4,4); var info=NativeDomain.MEMORY.allocate(88,8); var message=NativeDomain.MEMORY.allocate(8,8);
        var siginfo=NativeDomain.MEMORY.allocate(128,8); var registers=NativeDomain.MEMORY.allocate(27*8,8);
        int outcome=2; boolean rootAlive=true, completed=false;
        try {
            long first=waitFor(-1,status); int initial=status.get(ValueLayout.JAVA_INT,0);
            if ((initial&255)!=127) { if (first==root) rootAlive=false; throw new IOException("trace child did not stop: "+initial); }
            known.add(first); processes.put(first,new ProcessInfo(command,0));
            ptrace(0x4200,first,0,OPTIONS); group(first); resume(7,first,0);
            while (!known.isEmpty()) {
                long pid=waitFor(-1,status); int value=status.get(ValueLayout.JAVA_INT,0);
                if ((value&255)!=127) {
                    if (pid==root) { rootAlive=false; outcome=(value&127)==0 ? (value>>8)&255 : 128+(value&127); }
                    forget(pid,(value&127)==0 ? (value>>8)&255 : 128+(value&127)); continue;
                }
                int signal=(value>>8)&255, event=value>>>16;
                group(pid);
                boolean previousExec=lastExec.remove(pid);
                if (!known.contains(pid) && event!=4) {
                    known.add(pid);
                    if (!processes.containsKey(pid)) { parked.add(pid); continue; }
                    resume(7,pid,0); continue;
                }
                if (event==7 || signal==133) {
                    if(!request(0x420e,pid,88,info,false)) { lost.put(pid,event); continue; }
                    int op=info.get(ValueLayout.JAVA_BYTE,0)&255;
                    if(op==0) { lost.put(pid,event); continue; }
                    if (event==7 && op==3) { entry(pid,info); resume(24,pid,0); }
                    else if (event==0 && op==1) resume(24,pid,0);
                    else if (event==0 && op==2) { exit(pid,info); resume(7,pid,0); }
                    else throw new IOException("syscall-info op "+op+" at pid "+pid+" event="+event);
                } else if(event==6) {
                    dying(pid,registers,info,previousExec); resume(7,pid,0);
                } else if(event>=1 && event<=4) {
                    if(!request(0x4201,pid,0,message,false)) { lost.put(pid,event); continue; }
                    long valueAtStop=message.get(ValueLayout.JAVA_LONG,0);
                    if(!request(0x4202,pid,0,siginfo,false) || siginfo.get(ValueLayout.JAVA_INT,8)!=(event<<8|5)) { lost.put(pid,event); continue; }
                    if(event==4) { exec(pid,valueAtStop); lastExec.add(pid); } else fork(pid,valueAtStop);
                    resume(7,pid,0);
                } else resume(7,pid,signal==19 ? 0 : signal);
            }
            end(output,root,outcome); completed=true; return outcome;
        } finally {
            if (!completed) {
                if (rootAlive) NativeDomain.call(62,root,9);
                for (long pid : known) NativeDomain.call(200,pid,9);
                for (long pid : known) NativeDomain.call(101,7,pid,0,0);
                for (;;) {
                    long reaped=NativeDomain.call(61,-1,status.address(),WALL,0);
                    if (reaped<0 && NativeDomain.errno()==10) break;
                    if (reaped<0 && NativeDomain.errno()!=4) break;
                    if(reaped>0 && (status.get(ValueLayout.JAVA_INT,0)&255)==127) NativeDomain.call(101,7,reaped,0,0);
                }
            }
            for (long fd : memory.values()) NativeDomain.close(fd); memory.clear();
            for (Delegation delegation:delegations) delegation.output.close(); delegations.clear();
        }
    }
    static int delegate(Path record,List<String> target,long owner) throws Throwable {
        record=record.toAbsolutePath();
        if (!Files.isDirectory(record.getParent()) || Files.exists(record,LinkOption.NOFOLLOW_LINKS)) throw new IOException("delegation requires a new record in an existing scratch directory");
        var command=new ArrayList<>(List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--enable-preview",
                "--enable-native-access=ALL-UNNAMED","-XX:-UsePerfData","--class-path",System.getProperty("java.class.path"),"NativeTrace$Delegated",record.toAbsolutePath().toString()));
        command.addAll(target); long helper=spawn(command);
        var status=NativeDomain.MEMORY.allocate(4,4); waitFor(helper,status); int value=status.get(ValueLayout.JAVA_INT,0);
        int exit=(value&127)==0 ? (value>>8)&255 : 128+(value&127);
        for (;;) {
            if (Files.exists(record)) {
                if(acknowledged(record,helper,exit)) return exit;
            } else throw new IOException("owner did not acknowledge delegation");
            if (!ProcessHandle.of(owner).map(ProcessHandle::isAlive).orElse(false)) throw new IOException("trace owner ended without end row");
            Thread.sleep(10);
        }
    }
    /** Poll the header, attribution and end only; argv-bearing rows are never retained. */
    static boolean acknowledged(Path record,long helper,int exit) throws IOException {
        try(var input=Files.newBufferedReader(record)) {
            if(!HEADER.equals(input.readLine()) || !("helper\t"+helper).equals(input.readLine())) throw new IOException("wrong delegation acknowledgement");
        }
        try(var input=java.nio.channels.FileChannel.open(record,StandardOpenOption.READ)) {
            long size=input.size(); int length=(int)Math.min(size,512);
            var tail=java.nio.ByteBuffer.allocate(length); input.position(size-length);
            while(tail.hasRemaining() && input.read(tail)!=-1) {}
            int end=tail.position(); byte[] bytes=tail.array();
            // An incomplete last row is not an acknowledgement, even if its prefix looks like an end.
            if(end==0 || bytes[end-1]!='\n') return false;
            int start=end-2; while(start>=0 && bytes[start]!='\n') start--;
            if(start<0) return false;
            return new String(bytes,start+1,end-start-2,StandardCharsets.UTF_8).equals("end\t"+helper+"\t"+exit);
        }
    }
    public static void main(String[] args) {
        try {
            if (!System.getProperty("os.arch").equals("amd64") || !System.getProperty("os.name").equals("Linux")) throw new IOException("Linux x86-64 trace required");
            if (args.length<4 || !args[0].equals("--record") || !args[2].equals("--")) throw new IOException("--record FILE -- COMMAND...");
            long owner=tracerPid(); Path record=Path.of(args[1]); List<String> target=List.of(args).subList(3,args.length);
            if (owner!=0) { int exit=delegate(record,target,owner); if (exit!=0) System.exit(exit); }
            else try (var out=Files.newBufferedWriter(record,StandardCharsets.UTF_8,StandardOpenOption.CREATE_NEW,StandardOpenOption.WRITE,LinkOption.NOFOLLOW_LINKS)) {
                int exit=new NativeTrace(out,record).run(target); out.flush(); if (exit!=0) System.exit(exit);
            }
        } catch (Throwable e) { System.err.println("STOP: native trace: "+e); System.exit(2); }
    }
}
