import java.io.*;
import java.net.*;
import java.nio.charset.*;
import java.nio.file.*;
import java.security.*;
import java.util.*;

/** Strict shared streaming reader of NativeTrace's records, used by item 14 and T. */
public final class TraceRecord {
    static final String HEADER="trace/6\tpid\tworker\tcall\tflags\tresult\tabs-uri\treal-uri\tcommand-b64\texec-argv-b64\ttype";
    public record Delegation(long helper,Path path) {}
    public record Open(long pid,long worker,String call,long flags,long result,Path path,Path real,List<String> command,List<String> argv,String type) {}
    public record Summary(long helper,long rows,long lines,long bytes,String end,String digest) {}
    public static boolean handle(Open row) { return Set.of("open","openat").contains(row.call) && (row.flags&2097152)!=0; }
    public static boolean processState(Open row) {
        return row.type.equals("process") && (row.result<0 || row.real.toString().matches("/proc/[0-9]+/(stat|task/[0-9]+/stat)"));
    }
    public record Copy(long helper,Path path,long count,String digest) {}
    static Copy copy(String line) throws IOException {
        try {
            String[] fields=line.split("\t",-1);
            if(fields.length!=5 || !fields[4].matches("[0-9a-f]{64}")) throw new IOException("malformed delegation copy: "+line);
            var copy=new Copy(Long.parseLong(fields[1]),Path.of(URI.create(fields[2])),Long.parseLong(fields[3]),fields[4]);
            if(copy.helper<=0 || copy.count<0 || !copy.path.isAbsolute()) throw new IOException("invalid delegation copy: "+line);
            return copy;
        } catch(RuntimeException e) { throw new IOException("invalid delegation copy: "+line,e); }
    }
    static List<String> words(String value) throws IOException {
        if (value.isEmpty()) return List.of();
        try { return List.of(StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT)
                .decode(java.nio.ByteBuffer.wrap(Base64.getDecoder().decode(value))).toString().split("\0",-1)); }
        catch (Exception e) { throw new IOException("malformed trace argv",e); }
    }
    static MessageDigest sha() { try { return MessageDigest.getInstance("SHA-256"); } catch(NoSuchAlgorithmException e) { throw new IllegalStateException(e); } }
    @FunctionalInterface interface Visitor { void row(long position,String line,Open row) throws IOException; }
    static final class Bytes extends FilterInputStream {
        long count;
        Bytes(InputStream in) { super(in); }
        public int read() throws IOException { int n=in.read(); if(n!=-1) count++; return n; }
        public int read(byte[] b,int off,int len) throws IOException { int n=in.read(b,off,len); if(n!=-1) count+=n; return n; }
    }
    /** Validate the whole record; counts and SHA-256 describe the same read as the judgement. */
    public static Summary scan(Path record,java.util.function.Consumer<Open> receive) throws IOException {
        return scanRaw(record,(position,line,row) -> { if(row!=null) receive.accept(row); });
    }
    static Summary scanRaw(Path record,Visitor receive) throws IOException {
        long count=0, lines=2; String endRow=null; MessageDigest digest=sha();
        try (var bytes=new Bytes(Files.newInputStream(record)); var input=new BufferedReader(new InputStreamReader(new DigestInputStream(bytes,digest),StandardCharsets.UTF_8.newDecoder().onMalformedInput(CodingErrorAction.REPORT).onUnmappableCharacter(CodingErrorAction.REPORT)))) {
            if (!HEADER.equals(input.readLine())) throw new IOException("missing or unknown trace header");
            String helper=input.readLine();
            if (helper==null || !helper.matches("helper\t[1-9][0-9]*")) throw new IOException("missing trace helper");
            boolean ended=false; Set<Long> marked=new HashSet<>();
            for (String line;(line=input.readLine())!=null;) {
                lines++;
                if (ended) throw new IOException("row after trace end");
                Open row=null;
                if (line.startsWith("delegate\t")) marked.add(delegation(line).helper);
                else if (line.startsWith("delegate-copy\t")) copy(line);
                else if (line.startsWith("delegate-member\t") || line.startsWith("delegate-remove\t") || line.startsWith("delegate-start\t")) {
                    if(!line.matches("delegate-(member|remove|start)\t[1-9][0-9]*\t[1-9][0-9]*")) throw new IOException("malformed delegation membership");
                    if(!marked.contains(Long.parseLong(line.split("\t",-1)[1]))) throw new IOException("membership of unmarked tree in "+record+": "+line);
                } else if (line.startsWith("end\t")) {
                    String[] end=line.split("\t",-1);
                    if (end.length!=3 || !end[1].equals(helper.substring(7)) || !end[2].matches("[0-9]+")) throw new IOException("invalid trace end");
                    ended=true; endRow=line;
                } else {
                    String[] fields=line.split("\t",-1); if (fields.length!=10) throw new IOException("malformed trace row");
                    try {
                        row=new Open(Long.parseLong(fields[0]),Long.parseLong(fields[1]),fields[2],Long.parseLong(fields[3]),Long.parseLong(fields[4]),
                                Path.of(URI.create(fields[5])),Path.of(URI.create(fields[6])),words(fields[7]),words(fields[8]),fields[9]);
                        if (row.pid<=0 || row.worker<0 || !Set.of("open","openat","openat2","creat","execve","execveat","getdents","getdents64").contains(row.call)
                                || !row.path.isAbsolute() || !row.real.isAbsolute() || row.command.isEmpty()
                                || !Set.of("directory","regular-file","other","absent","unknown","endpoint","unnamed","process").contains(row.type)) throw new IOException("invalid trace attribution/path/call/type");
                        count++;
                    } catch (RuntimeException e) { throw new IOException("invalid trace row",e); }
                }
                receive.row(lines,line,row);
            }
            if (!ended) throw new IOException("trace has no end row");
            if (count==0) throw new IOException("empty trace");
            return new Summary(Long.parseLong(helper.substring(7)),count,lines,bytes.count,endRow,HexFormat.of().formatHex(digest.digest()));
        }
    }
    static Delegation delegation(String line) throws IOException {
        try {
            String[] fields=line.split("\t",-1);
            if (fields.length!=3) throw new IOException("malformed delegation marker");
            long pid=Long.parseLong(fields[1]); Path path=Path.of(URI.create(fields[2]));
            if (pid<=0 || !path.isAbsolute()) throw new IOException("invalid delegation marker");
            return new Delegation(pid,path);
        } catch (RuntimeException e) { throw new IOException("invalid delegation marker",e); }
    }
    public static List<Delegation> delegations(Path record) throws IOException {
        List<Delegation> result=new ArrayList<>();
        scanRaw(record,(position,line,row) -> { if(line.startsWith("delegate\t")) result.add(delegation(line)); });
        return List.copyOf(result);
    }
    public static List<Copy> copies(Path record) throws IOException {
        List<Copy> result=new ArrayList<>();
        scanRaw(record,(position,line,row) -> { if(line.startsWith("delegate-copy\t")) result.add(copy(line)); });
        return List.copyOf(result);
    }
    static final class Rows {
        long count; final MessageDigest digest=sha();
        void add(String line) { count++; digest.update(line.getBytes(StandardCharsets.UTF_8)); digest.update((byte)'\n'); }
        String finish() { return HexFormat.of().formatHex(digest.digest()); }
    }
    public static void verifyDelegations(Path record) throws IOException { verify(record,true); }
    public static void verifyNested(Path record) throws IOException { verify(record,false); }
    static void verify(Path record,boolean owner) throws IOException {
        Map<Long,Set<Long>> members=new HashMap<>(); Set<Long> started=new HashSet<>(); Map<Long,Rows> expected=new HashMap<>();
        Map<Long,Delegation> markers=new LinkedHashMap<>(); Map<Long,Copy> copies=new HashMap<>();
        Map<Long,Long> lastMembership=new HashMap<>(), copyPosition=new HashMap<>();
        scanRaw(record,(position,line,row) -> {
            String[] fields=line.split("\t",-1);
            if(fields[0].equals("delegate")) {
                Delegation marker=delegation(line);
                if(markers.putIfAbsent(marker.helper,marker)!=null) throw new IOException("duplicate delegation: "+marker.path);
            } else if(fields[0].equals("delegate-copy")) {
                if(!owner) throw new IOException("copy row in delegated record "+record+": "+line);
                Copy copy=copy(line);
                if(!markers.containsKey(copy.helper) || copies.putIfAbsent(copy.helper,copy)!=null) throw new IOException("orphan or duplicate delegation copy: "+copy.path);
                copyPosition.put(copy.helper,position);
            } else if(fields[0].equals("delegate-member") || fields[0].equals("delegate-remove")) {
                long helper=Long.parseLong(fields[1]), pid=Long.parseLong(fields[2]); lastMembership.put(helper,position);
                Set<Long> tree=members.computeIfAbsent(helper,p -> new HashSet<>());
                if(fields[0].equals("delegate-member")) tree.add(pid); else tree.remove(pid);
            } else if(fields[0].equals("delegate-start")) started.add(Long.parseLong(fields[1]));
            else if(row!=null) {
                for(long helper:started) if(members.getOrDefault(helper,Set.of()).contains(row.pid)) expected.computeIfAbsent(helper,p -> new Rows()).add(line);
                if(Set.of("open","openat","openat2","creat").contains(row.call)) {
                    for(Delegation marker:markers.values()) if(row.real.equals(marker.path)
                            && (row.call.equals("creat") || (row.flags&3)!=0 || (row.flags&(64|512|1024))!=0))
                        throw new IOException("delegated record write open: "+marker.path+"; owner position "+position+": "+line);
                }
            }
        });
        for (Delegation delegation:markers.values()) {
            Copy copy=copies.get(delegation.helper);
            if(owner && (copy==null || copyPosition.get(delegation.helper)<=lastMembership.getOrDefault(delegation.helper,Long.MAX_VALUE))
                    || !members.getOrDefault(delegation.helper,Set.of()).isEmpty()) throw new IOException("missing or premature delegation copy: "+delegation.path);
            Path evidence=owner ? copy.path : delegation.path;
            try {
                Rows actual=new Rows();
                Summary summary;
                try { summary=scanRaw(evidence,(position,line,row) -> {
                    if(line.startsWith("delegate-copy\t")) throw new IOException("copy row in delegated record "+evidence+": "+line);
                    if(row!=null) {
                        if(actual.count==0 && (row.pid!=delegation.helper || !row.call.startsWith("exec"))) throw new IOException("copy helper or first exec differs");
                        actual.add(line);
                    }
                }); } catch(IOException invalid) {
                    // Only a malformed copy needs another byte pass, to preserve V1's earlier byte/digest stop.
                    if(owner) checkCopyBytes(evidence,copy);
                    throw invalid;
                }
                if(owner) checkCopy(summary.bytes,summary.digest,copy);
                if(summary.helper!=delegation.helper) throw new IOException("copy helper or first exec differs");
                Rows wanted=expected.getOrDefault(delegation.helper,new Rows());
                if(actual.count!=wanted.count || !actual.finish().equals(wanted.finish())) difference(record,evidence,delegation.helper);
            } catch(IOException e) { throw new IOException("delegation "+delegation.path+", "+(owner ? "copy " : "nested record ")+evidence+": "+e.getMessage(),e); }
        }
    }
    static void checkCopy(long bytes,String digest,Copy copy) throws IOException {
        if(bytes!=copy.count) throw new IOException("copy byte count differs");
        if(!digest.equals(copy.digest)) throw new IOException("copy digest differs");
    }
    static void checkCopyBytes(Path evidence,Copy copy) throws IOException {
        Bytes bytes=new Bytes(Files.newInputStream(evidence)); MessageDigest digest=sha();
        try(bytes) { byte[] buffer=new byte[65536]; for(int n;(n=bytes.read(buffer))!=-1;) digest.update(buffer,0,n); }
        checkCopy(bytes.count,HexFormat.of().formatHex(digest.digest()),copy);
    }
    /** A second pass locates a mismatch; only one row of each stream is held. Both were validated above. */
    static void difference(Path owner,Path copy,long helper) throws IOException {
        try(var left=new Cursor(owner,helper); var right=new Cursor(copy,0)) {
            long position=0;
            for(;;) {
                String wanted=left.next(),actual=right.next(); position++;
                if(!Objects.equals(wanted,actual)) throw new IOException("first differing position "+position+"; owner: "+(wanted==null ? "<end>" : wanted)+"; copy: "+(actual==null ? "<end>" : actual));
                if(wanted==null) throw new IOException("row digest differs without a differing position");
            }
        }
    }
    static final class Cursor implements AutoCloseable {
        final BufferedReader input; final long helper; final Set<Long> members=new HashSet<>(); boolean started;
        Cursor(Path path,long helper) throws IOException { input=Files.newBufferedReader(path); this.helper=helper; input.readLine(); input.readLine(); }
        String next() throws IOException {
            for(String line;(line=input.readLine())!=null;) {
                String[] f=line.split("\t",-1);
                if(f[0].equals("delegate-member") && Long.parseLong(f[1])==helper) members.add(Long.parseLong(f[2]));
                else if(f[0].equals("delegate-remove") && Long.parseLong(f[1])==helper) members.remove(Long.parseLong(f[2]));
                else if(f[0].equals("delegate-start") && Long.parseLong(f[1])==helper) started=true;
                else if(f.length==10 && (helper==0 || started && members.contains(Long.parseLong(f[0])))) return line;
            }
            return null;
        }
        public void close() throws IOException { input.close(); }
    }
}
