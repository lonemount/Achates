import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

/** K4's named time lines, then the same-entry/same-lines A-against-A fallback. */
public final class KStores {
    public record Difference(String path,String kind,SortedSet<Long> lines) {}
    static Map<String,StoreWalk.Entry> entries(Path root) throws IOException {
        var result=new TreeMap<String,StoreWalk.Entry>();
        for(var entry:StoreWalk.walk(root,true)) if(result.put(entry.path(),entry)!=null) throw new IOException("duplicate store entry");
        return result;
    }
    static final class Lines implements AutoCloseable {
        final InputStream input; final boolean clock,diff,conformance; long index; byte[] first;
        Lines(Path file,String relative) throws IOException {
            input=new BufferedInputStream(Files.newInputStream(file,LinkOption.NOFOLLOW_LINKS)); first=StoreWalk.line(input);
            String header=new String(first,StandardCharsets.UTF_8);
            diff=relative.startsWith("diff/") && header.equals("achates-diff-result/2\n");
            conformance=relative.startsWith("conformance/") && header.equals("achates-conformance-result/2\n");
            clock=relative.startsWith("conformance/") && header.matches("[0-9]+\n");
        }
        byte[] next() throws IOException {
            byte[] bytes=index++==0 ? first : StoreWalk.line(input);
            if(index==1 && clock) return "<millis>\n".getBytes(StandardCharsets.UTF_8);
            if((diff || conformance) && index>1 && new String(bytes,StandardCharsets.UTF_8).startsWith("millis\t")) return "millis\t<time>\n".getBytes(StandardCharsets.UTF_8);
            return bytes;
        }
        public void close() throws IOException { input.close(); }
    }
    public static SortedMap<String,Difference> differences(Path a,Path b) throws IOException {
        var left=entries(a); var right=entries(b); var all=new TreeSet<>(left.keySet()); all.addAll(right.keySet());
        var differences=new TreeMap<String,Difference>();
        for(String path:all) {
            var x=left.get(path); var y=right.get(path); if(Objects.equals(x,y)) continue;
            if(x==null || y==null || !x.kind().equals("file") || !y.kind().equals("file")) {
                differences.put(path,new Difference(path,"kind/entry",Collections.unmodifiableSortedSet(new TreeSet<>()))); continue;
            }
            var lines=new TreeSet<Long>();
            // StoreWalk.path is a raw URI path; reconstruct it without decoding through a Java String.
            Path af=Path.of(a.toUri().resolve(path)),bf=Path.of(b.toUri().resolve(path));
            try(var ai=new Lines(af,path); var bi=new Lines(bf,path)) {
                for(long position=1;;position++) {
                    byte[] av=ai.next(),bv=bi.next(); if(av.length==0 && bv.length==0) break;
                    if(!Arrays.equals(av,bv)) lines.add(position);
                }
            }
            if(lines.isEmpty()) throw new IOException("normalized store digest differs without a differing line: "+path);
            differences.put(path,new Difference(path,"file",Collections.unmodifiableSortedSet(lines)));
        }
        return Collections.unmodifiableSortedMap(differences);
    }
    public static boolean sameNondeterminism(Map<String,Difference> actual,Map<String,Difference> aAgain) {
        if(actual.isEmpty()) return true;
        for(var difference:actual.values()) {
            Difference own=aAgain.get(difference.path);
            if(!difference.kind.equals("file") || own==null || !own.kind.equals("file") || !difference.lines.equals(own.lines)) return false;
        }
        return true;
    }
}
