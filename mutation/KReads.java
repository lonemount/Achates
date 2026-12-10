import java.io.*;
import java.util.*;

/** Item 4: an independent reader of the per-call result/read/unit protocol. */
public final class KReads {
    public record Read(long bracket,boolean open,String path,String layer,String sha) {
        String sub() { int last=path.lastIndexOf('/'),before=last<0 ? -1 : path.lastIndexOf('/',last-1); return before<0 ? "" : path.substring(0,before); }
    }
    public record Result(String id,long bracket,String sub,String name,boolean flag,String sha) {}
    public record Unit(String suite,String name,String status,List<String> refs) {}
    public record Judgment(List<Read> reads,List<Result> results,List<Unit> units,Map<String,Boolean> shown,
                           Map<String,Boolean> unitsRead,List<String> errors) {
        public long readCount() { return shown.values().stream().filter(Boolean::booleanValue).count(); }
        public long noResult() { return units.stream().filter(u -> u.refs.isEmpty()).count(); }
        public boolean allRead() { return errors.isEmpty() && readCount()==results.size(); }
    }
    static String decode(String text) throws IOException {
        StringBuilder value=new StringBuilder();
        for(int i=0;i<text.length();i++) {
            char c=text.charAt(i);
            if(c!='\\') { value.append(c); continue; }
            if(++i==text.length()) throw new IOException("unfinished protocol escape");
            switch(text.charAt(i)) { case '\\' -> value.append('\\'); case 't' -> value.append('\t'); case 'n' -> value.append('\n'); case 'r' -> value.append('\r'); default -> throw new IOException("unknown protocol escape"); }
        }
        return value.toString();
    }
    static long number(String text) throws IOException { return KRows.number(text); }
    static boolean bool(String text) throws IOException {
        if(!Set.of("true","false").contains(text)) throw new IOException("invalid protocol boolean: "+text);
        return Boolean.parseBoolean(text);
    }
    static String hash(String text) throws IOException {
        if(!text.matches("[0-9a-f]{64}")) throw new IOException("invalid protocol digest"); return text;
    }
    public static Judgment read(String text,String suite,long expected) throws IOException {
        return read(new BufferedReader(new StringReader(text)),suite,expected);
    }
    public static Judgment read(BufferedReader input,String suite,long expected) throws IOException {
        var reads=new ArrayList<Read>(); var results=new ArrayList<Result>(); var units=new ArrayList<Unit>();
        for(String line;(line=input.readLine())!=null;) {
            if(!line.startsWith("mutation-read\t") && !line.startsWith("mutation-hit\t") && !line.startsWith("mutation-unit\t")) continue;
            String[] f=line.split("\t",-1); for(int i=0;i<f.length;i++) f[i]=decode(f[i]);
            switch(f[0]) {
                case "mutation-read" -> {
                    if(f.length!=6 || !Set.of("below","above","none").contains(f[4])) throw new IOException("invalid read record");
                    reads.add(new Read(number(f[1]),bool(f[2]),f[3],f[4],f[5].isEmpty() ? "" : hash(f[5])));
                }
                case "mutation-hit" -> {
                    if(f.length!=7 || !Set.of("conformance","diff","evidence").contains(f[3]) || !f[1].matches("r[1-9][0-9]*")) throw new IOException("invalid result record");
                    results.add(new Result(f[1],number(f[2]),f[3],f[4],bool(f[5]),hash(f[6])));
                }
                case "mutation-unit" -> {
                    if(f.length!=5 || !Set.of("conformance","diff","evidence").contains(f[1]) || f[2].isEmpty() || f[3].isEmpty()) throw new IOException("invalid unit record");
                    units.add(new Unit(f[1],f[2],f[3],f[4].isEmpty() ? List.of() : List.of(f[4].split(",",-1))));
                }
                default -> throw new IOException("unknown protocol row");
            }
        }
        var errors=new ArrayList<String>(); var consumed=new HashSet<Integer>(); var shown=new LinkedHashMap<String,Boolean>();
        for(Read read:reads) if(read.layer.equals("below") && Set.of("conformance","diff","evidence").contains(read.sub()) && (read.bracket==0 || !read.open))
            errors.add("read outside an open bracket: "+read.path);
        for(Result result:results) {
            boolean matched=false;
            if(result.flag || result.sub.equals("evidence")) for(int i=0;i<reads.size();i++) {
                Read read=reads.get(i);
                if(read.bracket==result.bracket && read.open && read.layer.equals("below") && read.sub().equals(result.sub)
                        && read.sha.equals(result.sha) && consumed.add(i)) { matched=true; break; }
            }
            if(shown.putIfAbsent(result.id,matched)!=null) errors.add("duplicate result: "+result.id);
        }
        var unitReads=new LinkedHashMap<String,Boolean>();
        for(Unit unit:units) {
            if(!unit.suite.equals(suite)) errors.add("unit of another suite: "+unit.name);
            boolean all=!unit.refs.isEmpty();
            for(String id:unit.refs) {
                if(!shown.containsKey(id)) errors.add("unit names missing result: "+unit.name+" "+id);
                all&=Boolean.TRUE.equals(shown.get(id));
            }
            if(unitReads.putIfAbsent(unit.name,all)!=null) errors.add("duplicate unit: "+unit.name);
        }
        if(units.size()!=expected) errors.add("unit count: "+units.size()+" != "+expected);
        return new Judgment(List.copyOf(reads),List.copyOf(results),List.copyOf(units),Collections.unmodifiableMap(shown),Collections.unmodifiableMap(unitReads),List.copyOf(errors));
    }
}
