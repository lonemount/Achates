import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

/** Item 15: compare word vectors by name and occurrence, with each listing's own exact masks. */
public final class GateListing {
    public record Line(String name,String jvm,List<String> words) {}
    public record Listing(List<Line> lines,SortedMap<String,String> functions,List<String> rows) {}
    static String mask(String text,Map<String,String> masks) {
        for(String key:masks.keySet().stream().sorted(Comparator.comparingInt(String::length).reversed()).toList())
            text=text.replace(key,masks.get(key));
        return text;
    }
    static List<String> words(String value) throws IOException {
        try {
            String text=StandardCharsets.UTF_8.newDecoder().decode(java.nio.ByteBuffer.wrap(Base64.getDecoder().decode(value))).toString();
            if(!text.endsWith("\0")) throw new IOException("word vector is not NUL terminated");
            return List.of(text.substring(0,text.length()-1).split("\0",-1));
        } catch(IllegalArgumentException e) { throw new IOException("invalid word vector",e); }
    }
    static String encode(List<String> words) {
        return Base64.getEncoder().encodeToString((String.join("\0",words)+"\0").getBytes(StandardCharsets.UTF_8));
    }
    public static Listing read(Path file,Map<String,String> places) throws IOException {
        Map<String,String> masks=new LinkedHashMap<>(places);
        List<String> raw=Files.readAllLines(file);
        var keys=raw.stream().filter(s -> s.startsWith("install-key\t")).toList();
        if(keys.size()!=1 || !keys.getFirst().substring(12).matches("[0-9a-f]{64}")) throw new IOException("missing or invalid install key");
        masks.put(keys.getFirst().substring(12),"<install-key>");
        var lines=new ArrayList<Line>(); var functions=new TreeMap<String,String>(); var rows=new ArrayList<String>();
        boolean runners=false; int rowCount=-1;
        for(String text:raw) {
            String[] f=text.split("\t",-1);
            switch(f[0]) {
                case "line" -> {
                    if(f.length!=5 || !Set.of("step","bg").contains(f[1])) throw new IOException("malformed listed line: "+text);
                    lines.add(new Line(mask(f[2],masks),mask(f[3],masks),words(f[4]).stream().map(w -> mask(w,masks)).toList()));
                }
                case "store-function" -> {
                    if(f.length!=3 || functions.put(f[1],mask(new String(Base64.getDecoder().decode(f[2]),StandardCharsets.UTF_8),masks))!=null)
                        throw new IOException("malformed or duplicate store function");
                }
                case "runners" -> { if(runners || !text.equals("runners\tbg_begin\tstep")) throw new IOException("runner set differs"); runners=true; }
                case "rows" -> { if(f.length!=2 || rowCount!=-1) throw new IOException("duplicate rows count"); rowCount=Integer.parseInt(f[1]); }
                case "row" -> { if(f.length!=2) throw new IOException("malformed row"); rows.add(mask(f[1],masks)); }
                default -> { /* The sourced gate also prints its own informational output. */ }
            }
        }
        if(!runners || functions.size()!=10 || lines.isEmpty() || rowCount!=rows.size()) throw new IOException("incomplete gate listing");
        return new Listing(List.copyOf(lines),functions,List.copyOf(rows));
    }
    public static SortedMap<Line,Integer> multiset(List<Line> lines) {
        var result=new TreeMap<Line,Integer>(Comparator.comparing(Line::name).thenComparing(Line::jvm).thenComparing(l -> encode(l.words)));
        lines.forEach(l -> result.merge(l,1,Integer::sum)); return result;
    }
    public static void same(Listing a,Listing b) throws IOException {
        if(!a.functions.equals(b.functions)) throw new IOException("gate store functions differ");
        var left=multiset(a.lines); var right=multiset(b.lines);
        if(!left.equals(right)) {
            var all=new TreeSet<Line>(left.comparator()); all.addAll(left.keySet()); all.addAll(right.keySet());
            for(Line line:all) if(!Objects.equals(left.get(line),right.get(line)))
                System.out.println("listing difference\t"+left.getOrDefault(line,0)+"\t"+right.getOrDefault(line,0)+"\t"+line);
            throw new IOException("gate listings differ by name and word vector");
        }
        if(!multisetRows(a.rows).equals(multisetRows(b.rows))) throw new IOException("gate's own row names differ");
    }
    static Map<String,Integer> multisetRows(List<String> rows) { var m=new TreeMap<String,Integer>(); rows.forEach(s -> m.merge(s.strip().split("\\s{2,}",2)[0],1,Integer::sum)); return m; }
    public static Set<String> freshNames(Listing first,Listing second,String firstDate,String secondDate) throws IOException {
        if(!first.functions.equals(second.functions)) throw new IOException("date changed store functions");
        var a=new TreeMap<String,List<Line>>(); var b=new TreeMap<String,List<Line>>();
        first.lines.forEach(l -> a.computeIfAbsent(l.name,k -> new ArrayList<>()).add(l));
        second.lines.forEach(l -> b.computeIfAbsent(l.name,k -> new ArrayList<>()).add(l));
        if(!a.keySet().equals(b.keySet())) throw new IOException("date changed step names");
        var fresh=new TreeSet<String>();
        for(String name:a.keySet()) {
            if(a.get(name).size()!=b.get(name).size()) throw new IOException("date changed occurrence count: "+name);
            if(!multiset(a.get(name)).equals(multiset(b.get(name)))) {
                if(!multiset(dateWords(a.get(name),firstDate)).equals(multiset(dateWords(b.get(name),secondDate))))
                    throw new IOException("date changed a word other than the date: "+name);
                fresh.add(name);
            }
        }
        if(!multisetRows(first.rows).equals(multisetRows(second.rows))) throw new IOException("date changed own row names");
        return Set.copyOf(fresh);
    }
    static List<Line> dateWords(List<Line> lines,String date) {
        return lines.stream().map(l -> new Line(l.name,l.jvm,l.words.stream().map(w -> w.equals(date) ? "<date>" : w).toList())).toList();
    }
    public static String render(Listing listing) {
        StringBuilder out=new StringBuilder("gate-listing/1\n");
        listing.functions.forEach((name,body) -> out.append("store-function\t").append(name).append('\t').append(Base64.getEncoder().encodeToString(body.getBytes(StandardCharsets.UTF_8))).append('\n'));
        for(var line:listing.lines) out.append("line\t").append(line.name).append('\t').append(line.jvm).append('\t').append(encode(line.words)).append('\n');
        for(String row:listing.rows) out.append("row\t").append(row).append('\n');
        return out.toString();
    }
    /** Read item 19's retained listing after verifying the digest kept by K(d). */
    public static Listing retained(Path file,String digest) throws Exception {
        var hash=java.security.MessageDigest.getInstance("SHA-256");
        try(var input=Files.newInputStream(file)) { input.transferTo(new OutputStream() {
            public void write(int b) { hash.update((byte)b); }
            public void write(byte[] b,int at,int n) { hash.update(b,at,n); }
        }); }
        if(!HexFormat.of().formatHex(hash.digest()).equals(digest)) throw new IOException("retained listing digest differs: "+file);
        var lines=new ArrayList<Line>(); var functions=new TreeMap<String,String>(); var rows=new ArrayList<String>();
        try(var input=Files.newBufferedReader(file)) {
            if(!"gate-listing/1".equals(input.readLine())) throw new IOException("retained listing header differs");
            for(String text;(text=input.readLine())!=null;) {
                String[] fields=text.split("\t",-1);
                if(fields.length==3 && fields[0].equals("store-function")) {
                    if(functions.put(fields[1],new String(Base64.getDecoder().decode(fields[2]),StandardCharsets.UTF_8))!=null) throw new IOException("duplicate retained store function");
                } else if(fields.length==4 && fields[0].equals("line")) lines.add(new Line(fields[1],fields[2],words(fields[3])));
                else if(fields.length==2 && fields[0].equals("row")) rows.add(fields[1]);
                else throw new IOException("unknown retained listing row: "+text);
            }
        }
        if(functions.size()!=10 || lines.isEmpty() || rows.isEmpty()) throw new IOException("incomplete retained listing");
        return new Listing(List.copyOf(lines),functions,List.copyOf(rows));
    }
    /** Closed table: C11's exact shell forms, and each family named by the approved gate table. */
    public static String family(Line line,boolean fresh) throws IOException {
        List<String> w=line.words;
        if(w.isEmpty()) throw new IOException("empty listed command");
        if(fresh) return "Fr";
        if(w.getFirst().equals("bin/achates")) {
            if(w.size()<2) throw new IOException("CLI line without a command");
            if(w.get(1).equals("mutate")) return "M";
            if(w.get(1).equals("affected")) return "D";
            return "W";
        }
        if(w.equals(List.of("bash","-c","\"$0\" fixtures list --json > /dev/null","bin/achates"))) return "W";
        if(w.equals(List.of("bash","-c","install_cli \"$0\"","<install-key>"))) return "I";
        if(w.equals(List.of("bash","-c","./gradlew -q -Pachates.t0=true \"$0\" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built","test"))) return "G";
        if(w.equals(List.of("bash","-c",". scripts/gradle-env.sh && achates_gradle_locked_run \"$PWD\" bash -c \"$0\"","./gradlew -q --no-configuration-cache build -x :frontend:cli:installDist && bash scripts/gate.sh --check-gradle-reads"))) return "G";
        if(w.equals(List.of("bash","scripts/gate.sh","--check-keys-reading"))) return "K";
        if(w.equals(List.of("deep_all_modules")) || w.equals(List.of("deep_modules","probe-revision"))) return "G";
        if(w.getFirst().equals("make") || w.getFirst().equals("env") && w.contains("lake")) return "L";
        if(w.getFirst().equals("env") && w.size()>2 && w.get(1).equals("JOBS=3")) w=w.subList(2,w.size());
        if(w.size()>=2 && w.getFirst().equals("bash")) {
            if(Set.of("scripts/exec-keywords.sh","scripts/deep-verdict.sh","scripts/build-generated.sh","scripts/determinism.sh","scripts/gen-step.sh").contains(w.get(1))) return "S";
            if(w.get(1).startsWith("tests/fixtures/review/") && w.get(1).endsWith("/run.sh")) return "R";
            if(w.get(1).equals("scripts/review-loaded-run.sh")) return "R";
        }
        if(Set.of("install_scratch","gradle_scratch","prove_gradle_lock","prove_keys").contains(w.getFirst())) return "K";
        if(Set.of("reads_prove","review_scratch","reads_loaded_compare").contains(w.getFirst())) return "R";
        // review_deep's proof of its own harness belongs to K, by the approved family table.
        if(w.equals(List.of("bash","scripts/prove-deep-verdict.sh"))) return "K";
        throw new IOException("line in no family: "+line.name+" "+w);
    }
}
