import java.io.*;
import java.net.*;
import java.nio.file.*;
import java.util.*;

/** Item 15's Λ, C9/C10 and the person's form (1), derived from live word vectors. */
public final class KLines {
    public record Line(String role,String id,String suite,String environment,List<String> words,List<String> plant) {
        public Line { words=List.copyOf(words); plant=List.copyOf(plant); }
    }
    static String string(Object value) throws IOException { if(value instanceof String s) return s; throw new IOException("listing field is not a string"); }
    static List<String> strings(Object value) throws IOException {
        if(!(value instanceof List<?> values)) throw new IOException("listing field is not a word vector");
        var words=new ArrayList<String>(); for(Object v:values) words.add(string(v)); return List.copyOf(words);
    }
    public static Line line(Map<String,Object> fields) throws IOException {
        if(!fields.keySet().equals(Set.of("role","id","suite","environment","words","plant_options"))) throw new IOException("unknown or missing RunCatalog listing field");
        var line=new Line(string(fields.get("role")),string(fields.get("id")),string(fields.get("suite")),string(fields.get("environment")),strings(fields.get("words")),strings(fields.get("plant_options")));
        if(!Set.of("shared","control","mc2-control","mc2","mc2-dump","mutant").contains(line.role) || !line.environment.equals("E_D")
                || !Set.of("conformance","diff","diff:smoke","diff:quick","diff:deep","evidence","proofs","fixtures build","fixtures dump").contains(line.suite)
                || line.words.isEmpty() || !line.words.getFirst().equals("<cli>")) throw new IOException("unknown RunCatalog listing row: "+line);
        return line;
    }
    public static List<Line> read(Path lib,Path record) throws Exception {
        URL[] jars;
        try(var files=Files.list(lib)) { jars=files.filter(p -> p.toString().endsWith(".jar")).sorted().map(p -> {try{return p.toUri().toURL();}catch(Exception e){throw new IllegalArgumentException(e);}}).toArray(URL[]::new); }
        var result=new ArrayList<Line>();
        try(var loader=new URLClassLoader(jars,ClassLoader.getPlatformClassLoader()); var input=Files.newBufferedReader(record)) {
            Class<?> parser=loader.loadClass("com.fasterxml.jackson.databind.ObjectMapper"); Object mapper=parser.getConstructor().newInstance();
            for(String text;(text=input.readLine())!=null;) {
                if(text.isBlank()) continue;
                Object value=parser.getMethod("readValue",String.class,Class.class).invoke(mapper,text,Object.class);
                var fields=FixtureSelection.map(value);
                if("tvcheck".equals(fields.get("role"))) continue; // the validation check's rows (C2-T2b) start no `achates` suite and read no result store: no K check reads them
                result.add(line(fields));
            }
        }
        if(result.isEmpty()) throw new IOException("empty RunCatalog listing"); return List.copyOf(result);
    }
    static String value(List<String> words,String option,String fallback) throws IOException {
        int at=words.indexOf(option); if(at<0) return fallback;
        if(at==words.size()-1 || words.lastIndexOf(option)!=at) throw new IOException("missing or repeated option: "+option);
        return words.get(at+1);
    }
    /** P28's forms: entry kind, suite, profile; conformance distinguishes all from one operation. */
    static String form(Line line,String kind) throws IOException {
        String suite=line.suite.startsWith("diff:") ? "diff" : line.suite;
        if(suite.equals("conformance")) suite+=value(line.words,"--ops","").equals("all") ? " --ops all" : " --ops <op>";
        if(suite.equals("proofs")) suite+=" <module>";
        String profile=suite.startsWith("conformance") || suite.equals("diff") || suite.equals("evidence") ? value(line.words,"--profile","quick") : "-";
        return kind+": "+suite+" @"+profile;
    }
    public static List<Line> select(List<Line> listing,Map<String,String> kinds) throws IOException {
        var first=new LinkedHashMap<String,String>();
        for(Line line:listing) if(line.role.equals("mutant") && !line.suite.equals("fixtures dump")) {
            String kind=kinds.get(line.id); if(kind==null) throw new IOException("listed mutant absent from catalog: "+line.id);
            first.putIfAbsent(form(line,kind),line.id);
        }
        var selected=new HashSet<>(first.values()); var out=new ArrayList<Line>();
        for(Line line:listing) {
            if(!line.role.equals("mutant")) out.add(line);
            else if(line.suite.equals("fixtures dump") ? selected.contains(line.id) : line.id.equals(first.get(form(line,kinds.get(line.id))))) out.add(line);
        }
        return List.copyOf(out);
    }
    public static List<String> unplanted(Line line) throws IOException {
        var words=new ArrayList<>(line.words);
        if(line.plant.size()%2!=0) throw new IOException("plant option is not paired with its value");
        for(int i=0;i<line.plant.size();i+=2) {
            String option=line.plant.get(i),value=line.plant.get(i+1); int at=words.indexOf(option);
            if(at<0 || at+1>=words.size() || !words.get(at+1).equals(value) || words.lastIndexOf(option)!=at) throw new IOException("plant option differs from its listed words");
            words.subList(at,at+2).clear();
        }
        return List.copyOf(words);
    }
    /** Selection is the only addition. C9 removes the change selector; no conformance paths are added. */
    public static List<String> selection(List<Path> installs,List<String> input,List<String> fixtures) throws Exception {
        var words=new ArrayList<>(input); boolean changed=words.remove("--affected");
        int since=words.indexOf("--since");
        if(since>=0) { if(!changed || since+1>=words.size()) throw new IOException("since without an affected selector"); words.subList(since,since+2).clear(); }
        if(words.isEmpty()) throw new IOException("empty suite words");
        if(installs.isEmpty()) throw new IOException("selection has no install model");
        Boolean takes=null;
        for(Path lib:installs) {
            boolean next=CliModel.model(lib,words).fixtureSelection();
            if(takes!=null && takes!=next) throw new IOException("fixture selection models differ: "+words+" at "+lib);
            takes=next;
        }
        if(words.getFirst().equals("evidence")) words.remove("--all");
        boolean paths=words.stream().anyMatch(w -> w.startsWith("tests/fixtures/"));
        if(takes && !paths) words.addAll(fixtures);
        return List.copyOf(words);
    }
    public static List<GateListing.Line> gate(List<Path> installs,List<GateListing.Listing> listings,List<String> fixtures,Set<String> fresh,Set<List<String>> emptyMutates) throws Exception {
        var unique=new LinkedHashMap<List<String>,GateListing.Line>();
        for(GateListing.Listing listing:listings) for(GateListing.Line line:listing.lines()) {
            String family=GateListing.family(line,fresh.contains(line.name()));
            if(family.equals("M") && emptyMutates.contains(line.words().subList(1,line.words().size()))) family="W";
            if(!family.equals("W")) continue;
            List<String> words=line.words();
            if(words.getFirst().equals("bin/achates")) {
                var selected=new ArrayList<>(List.of("bin/achates")); selected.addAll(selection(installs,words.subList(1,words.size()),fixtures)); words=List.copyOf(selected);
            } else if(!words.equals(List.of("bash","-c","\"$0\" fixtures list --json > /dev/null","bin/achates"))) throw new IOException("unrecognised W shell line");
            unique.putIfAbsent(words,new GateListing.Line(line.name(),line.jvm(),words));
        }
        return List.copyOf(unique.values());
    }
    public static Map<String,String> kinds(Path catalog) throws IOException {
        var kinds=new LinkedHashMap<String,String>();
        for(var mutant:RunCatalog.parse(Files.readString(catalog))) if(kinds.put(mutant.id(),mutant.kind())!=null) throw new IOException("duplicate catalog identity");
        return Map.copyOf(kinds);
    }
    public static void write(Path file,List<Line> lines) throws IOException {
        try(var out=Files.newBufferedWriter(file)) {
            for(Line line:lines) out.write(line.role+"\t"+line.id+"\t"+line.suite+"\t"+line.environment+"\t"+GateListing.encode(line.words)+"\t"+GateListing.encode(line.plant)+"\n");
        }
    }
    public record Plan(List<Line> lines,List<Line> aLines,int nonMutantWords) {}
    public static Plan plan(Path aLib,Path catalog,List<Line> all) throws Exception {
        List<Line> chosen=select(all,kinds(catalog));
        var distinct=new LinkedHashMap<List<String>,Line>(); var supported=new LinkedHashMap<List<String>,Line>();
        for(Line line:chosen) {
            if(line.role.equals("mutant")) continue;
            List<String> full=unplanted(line),words=full.subList(1,full.size());
            distinct.putIfAbsent(words,line);
            if(CliModel.declares(aLib,words)) supported.putIfAbsent(words,line);
        }
        return new Plan(chosen,List.copyOf(supported.values()),distinct.size());
    }
    public static void record(Path out,Plan plan) throws IOException {
        write(out.resolve("Lambda-R.tsv"),plan.lines); write(out.resolve("A-R.tsv"),plan.aLines);
        System.out.println("K0 Lambda-R\t"+plan.lines.size()+" rows\t"+plan.nonMutantWords+" non-mutant word lists\t"+plan.aLines.size()+" A word lists");
    }
    public static void main(String[] args) {
        try {
            if(args.length<5) throw new IOException("KLines takes A-lib B-lib catalog output-directory listing...");
            Path a=Path.of(args[0]),b=Path.of(args[1]),out=Path.of(args[3]);
            var all=new ArrayList<Line>(); for(int i=4;i<args.length;i++) all.addAll(read(b,Path.of(args[i])));
            record(out,plan(a,Path.of(args[2]),all));
        } catch(Throwable e) { System.err.println("STOP: KLines: "+e); System.exit(2); }
    }
}
