import java.io.*;
import java.math.BigInteger;
import java.net.*;
import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/** Item 15, P29: a deterministic cover of both installs' fixture listings. */
public final class FixtureSelection {
    static final Map<String,String> FIELDS = Map.ofEntries(
        Map.entry("f.key","name"), Map.entry("f.path","name"), Map.entry("f.extension","value"), Map.entry("f.package","name"),
        Map.entry("f.primaryClass","presence"), Map.entry("f.compilers","value"), Map.entry("f.active","value"), Map.entry("f.built.*","value"), Map.entry("f.parts","part"),
        Map.entry("p.selector","selector"), Map.entry("p.stop","presence"), Map.entry("p.entry","presence"), Map.entry("p.line","name"), Map.entry("p.source","name"), Map.entry("p.feature","name"),
        Map.entry("p.milestone","value"), Map.entry("p.active","value"), Map.entry("p.waiting","presence"), Map.entry("p.verdict","value"),
        Map.entry("p.reasons","presence"), Map.entry("p.evidence","value"), Map.entry("p.witnesses","presence"), Map.entry("p.covers","presence"),
        Map.entry("p.bounds","presence"), Map.entry("p.entries.*","entry"), Map.entry("w.class","name"), Map.entry("w.kind","value"), Map.entry("w.method","value"),
        Map.entry("b.target","call"), Map.entry("b.lo","sign"), Map.entry("b.hi","sign"), Map.entry("e.id","name"), Map.entry("e.class","name"),
        Map.entry("e.name","name"), Map.entry("e.descriptor","desc"), Map.entry("e.static","static"));
    static final Pattern SELECTOR = Pattern.compile("(?:([A-Za-z_$][A-Za-z0-9_$.]*)#)?(<init>|<clinit>|[A-Za-z_$][A-Za-z0-9_$-]*?(?:[-$]\\*)?)(\\(.*)?$");
    static final Pattern CALL = Pattern.compile("^([A-Za-z_]\\w*)\\(");
    public record Cover(SortedMap<String,Map<String,Object>> fixtures, SortedMap<String,Set<String>> kinds, SortedSet<String> universe, List<String> paths) {}
    @SuppressWarnings("unchecked") static Map<String,Object> map(Object value) throws IOException {
        if (!(value instanceof Map<?,?> result) || result.keySet().stream().anyMatch(k -> !(k instanceof String))) throw new IOException("expected object");
        return (Map<String,Object>)result;
    }
    static List<?> list(Object value) throws IOException { if (!(value instanceof List<?> result)) throw new IOException("expected list"); return result; }
    static boolean empty(Object value) { return value==null || value.equals("") || value instanceof Collection<?> c && c.isEmpty() || value instanceof Map<?,?> m && m.isEmpty(); }
    static String classified(String path) throws IOException { String kind=FIELDS.get(path); if(kind==null) throw new IOException("unclassified field: "+path); return kind; }
    static String scalar(Object value) throws IOException {
        if(value==null) return "null";
        if(value instanceof String s) return "string:"+s;
        if(value instanceof Boolean || value instanceof Number) return value.getClass().getSimpleName()+":"+value;
        throw new IOException("non-scalar kind value: "+value);
    }
    static String selector(Object value) {
        if(value==null) return "none";
        var match=SELECTOR.matcher(value.toString()); if(!match.matches()) return "not a selector";
        String c=match.group(1), n=match.group(2), d=match.group(3);
        return "class "+(c==null ? "none" : c.contains(".") ? "qualified" : "simple")+" name "+
            (Set.of("<init>","<clinit>").contains(n) ? n : n.endsWith("*") ? "wildcard"+n.charAt(n.length()-2) : "plain")+" descriptor "+(d==null ? "none" : "given");
    }
    static String category(String descriptor, int[] index) throws IOException {
        int dimensions=0;
        while(index[0]<descriptor.length() && descriptor.charAt(index[0])=='[') { dimensions++; index[0]++; }
        if(index[0]>=descriptor.length()) throw new IOException("bad descriptor: "+descriptor);
        char kind=descriptor.charAt(index[0]++);
        if("BCDFIJSZLV".indexOf(kind)<0) throw new IOException("bad descriptor: "+descriptor);
        if(kind=='L') { int end=descriptor.indexOf(';',index[0]); if(end<index[0]) throw new IOException("bad descriptor: "+descriptor); index[0]=end+1; }
        return "[".repeat(Math.min(dimensions,2))+kind;
    }
    static void add(Set<String> kinds,String path,String classification,Object value,String verdict) throws IOException {
        switch(classification) {
            case "name", "part", "entry" -> { }
            case "presence" -> kinds.add(path+"\t"+(empty(value) ? "empty" : "present"));
            case "value" -> { for(Object item:value instanceof List<?> values ? values : Collections.singletonList(value)) kinds.add(path+"\t"+scalar(item)); }
            case "sign" -> { int sign=new BigInteger(value.toString()).signum(); kinds.add(path+"\t"+(sign<0 ? "negative" : sign==0 ? "zero" : "positive")); }
            case "call" -> { String target=value.toString(); var match=CALL.matcher(target); kinds.add(path+"\t"+(match.find() ? match.group(1)+"()" : target.startsWith("#") ? "#" : "name")); }
            case "selector" -> kinds.add(path+"\t"+selector(value));
            case "static" -> kinds.add(path+"\t"+verdict+"\t"+scalar(value));
            case "desc" -> {
                String descriptor=value.toString(); int[] index={1};
                if(!descriptor.startsWith("(")) throw new IOException("bad descriptor: "+descriptor);
                if(index[0]<descriptor.length() && descriptor.charAt(index[0])==')') kinds.add(path+"\t"+verdict+"\tno parameter");
                while(index[0]<descriptor.length() && descriptor.charAt(index[0])!=')') kinds.add(path+"\t"+verdict+"\tparameter "+category(descriptor,index));
                if(index[0]>=descriptor.length()) throw new IOException("bad descriptor: "+descriptor);
                index[0]++; kinds.add(path+"\t"+verdict+"\treturn "+category(descriptor,index));
                if(index[0]!=descriptor.length()) throw new IOException("bad descriptor: "+descriptor);
            }
            default -> throw new IOException("unknown field class: "+classification);
        }
    }
    static Set<String> kinds(Map<String,Object> fixture) throws IOException {
        Set<String> kinds=new TreeSet<>();
        for(var field:fixture.entrySet()) {
            if(field.getKey().equals("built")) { classified("f.built.*"); for(Object built:map(field.getValue()).values()) add(kinds,"f.built","value",built,null); }
            else add(kinds,"f."+field.getKey(),classified("f."+field.getKey()),field.getValue(),null);
        }
        for(Object entry:list(fixture.get("parts"))) {
            var part=map(entry); if(!Boolean.TRUE.equals(part.get("active")) && empty(part.get("waiting"))) continue;
            String verdict=Objects.toString(part.get("verdict"));
            for(var field:part.entrySet()) {
                if(field.getKey().equals("entries")) {
                    classified("p.entries.*");
                    for(Object values:map(field.getValue()).values()) for(Object method:list(values)) for(var value:map(method).entrySet())
                        add(kinds,"e."+value.getKey(),classified("e."+value.getKey()),value.getValue(),verdict);
                } else {
                    add(kinds,"p."+field.getKey(),classified("p."+field.getKey()),field.getValue(),verdict);
                    String prefix=field.getKey().equals("bounds") ? "b." : field.getKey().equals("witnesses") ? "w." : null;
                    if(prefix!=null) for(Object object:list(field.getValue())) for(var value:map(object).entrySet())
                        add(kinds,prefix+value.getKey(),classified(prefix+value.getKey()),value.getValue(),null);
                }
            }
        }
        return Set.copyOf(kinds);
    }
    static long methods(Map<String,Object> fixture) throws IOException {
        long count=0;
        for(Object value:list(fixture.get("parts"))) { var part=map(value); if(Boolean.TRUE.equals(part.get("active")) && "ACCEPT".equals(part.get("verdict"))) for(Object entries:map(part.get("entries")).values()) count+=list(entries).size(); }
        return count;
    }
    static SortedMap<String,Integer> packs(Collection<String> paths,Map<String,Map<String,Object>> fixtures) throws IOException {
        var packs=new TreeMap<String,Integer>();
        for(String path:paths) for(Object compiler:list(fixtures.get(path).get("compilers"))) if(!compiler.equals("document")) packs.merge(path.substring(0,path.lastIndexOf('/'))+"\t"+compiler,1,Integer::sum);
        return packs;
    }
    public static Cover cover(List<Map<String,Object>> listings) throws IOException {
        var fixtures=new TreeMap<String,Map<String,Object>>(); var kinds=new TreeMap<String,Set<String>>(); var universe=new TreeSet<String>();
        for(var listing:listings) for(Object value:list(listing.get("fixtures"))) {
            var fixture=map(value); String path=Objects.toString(fixture.get("path")); Set<String> found=kinds(fixture);
            fixtures.put(path,fixture); kinds.computeIfAbsent(path,p -> new TreeSet<>()).addAll(found); universe.addAll(found);
        }
        var chosen=new ArrayList<String>(); var covered=new HashSet<String>();
        while(!covered.equals(universe)) {
            String best=null; int most=0; long least=Long.MAX_VALUE;
            for(var fixture:fixtures.entrySet()) {
                int gain=0; for(String kind:kinds.get(fixture.getKey())) if(!covered.contains(kind)) gain++;
                long methods=methods(fixture.getValue());
                if(gain>most || gain==most && gain>0 && methods<least) { best=fixture.getKey(); most=gain; least=methods; }
            }
            if(best==null) throw new IOException("cover made no progress"); chosen.add(best); covered.addAll(kinds.get(best));
        }
        var packs=packs(chosen,fixtures);
        if(packs.values().stream().noneMatch(n -> n>=2)) {
            String best=null; long least=Long.MAX_VALUE;
            for(var entry:fixtures.entrySet()) if(!chosen.contains(entry.getKey())) {
                String directory=entry.getKey().substring(0,entry.getKey().lastIndexOf('/'));
                boolean partner=list(entry.getValue().get("compilers")).stream().anyMatch(c -> packs.containsKey(directory+"\t"+c));
                long methods=methods(entry.getValue()); if(partner && methods<least) { best=entry.getKey(); least=methods; }
            }
            if(best==null) throw new IOException("no partner for the pack rule"); chosen.add(best);
        }
        for(var entry:fixtures.entrySet()) for(Object value:list(entry.getValue().get("parts"))) if(!empty(map(value).get("waiting"))) {
            if(!chosen.contains(entry.getKey())) chosen.add(entry.getKey()); break;
        }
        var result=new Cover(fixtures,kinds,universe,List.copyOf(chosen));
        var errors=check(result,result.paths); if(!errors.isEmpty()) throw new IOException("selection does not satisfy its rule: "+errors);
        return result;
    }
    public static List<String> check(Cover cover,Collection<String> paths) throws IOException {
        var errors=new ArrayList<String>(); var got=new HashSet<String>();
        for(String path:paths) { if(!cover.fixtures.containsKey(path)) errors.add("not a fixture: "+path); else got.addAll(cover.kinds.get(path)); }
        for(String kind:cover.universe) if(!got.contains(kind)) errors.add("missing kind: "+kind);
        var packs=packs(paths.stream().filter(cover.fixtures::containsKey).toList(),cover.fixtures);
        if(packs.values().stream().noneMatch(n -> n==1)) errors.add("no pack of one member");
        if(packs.values().stream().noneMatch(n -> n>=2)) errors.add("no pack of two or more members");
        for(var fixture:cover.fixtures.entrySet()) for(Object part:list(fixture.getValue().get("parts"))) if(!empty(map(part).get("waiting")) && !paths.contains(fixture.getKey())) { errors.add("waiting fixture missing: "+fixture.getKey()); break; }
        return List.copyOf(errors);
    }
    /** JSON is read by the explicit install's existing parser, without an implicit class path. */
    public static Map<String,Object> read(Path lib,Path listing) throws Exception {
        URL[] jars; try(var files=Files.list(lib)) { jars=files.filter(p -> p.toString().endsWith(".jar")).sorted().map(p -> {try{return p.toUri().toURL();}catch(Exception e){throw new IllegalArgumentException(e);}}).toArray(URL[]::new); }
        try(var loader=new URLClassLoader(jars,ClassLoader.getPlatformClassLoader())) {
            Class<?> parser=loader.loadClass("com.fasterxml.jackson.databind.ObjectMapper"); Object mapper=parser.getConstructor().newInstance();
            return map(parser.getMethod("readValue",byte[].class,Class.class).invoke(mapper,Files.readAllBytes(listing),Object.class));
        }
    }
    static Object copy(Object value) {
        if(value instanceof Map<?,?> map) { var out=new LinkedHashMap<String,Object>(); map.forEach((k,v) -> out.put(k.toString(),copy(v))); return out; }
        if(value instanceof List<?> list) return new ArrayList<>(list.stream().map(FixtureSelection::copy).toList());
        return value;
    }
    static void expectStop(Map<String,Object> listing,String field) throws IOException {
        try { cover(List.of(listing)); }
        catch(IOException e) { if(e.getMessage().contains("unclassified field: "+field)) return; throw e; }
        throw new IOException("self-test did not stop on "+field);
    }
    public static void selfTest(Map<String,Object> listing) throws IOException {
        documentPackTest();
        var unknown=map(copy(listing)); var fixture=map(list(unknown.get("fixtures")).getFirst());
        fixture.put("newFixtureField",1); expectStop(unknown,"f.newFixtureField");
        unknown=map(copy(listing)); fixture=map(list(unknown.get("fixtures")).getFirst());
        var part=map(list(fixture.get("parts")).getFirst()); part.put("active",true); part.put("newField",1); expectStop(unknown,"p.newField");
        Cover original=cover(List.of(listing));
        for(String form:List.of("len()","elem()")) {
            String kind="b.target\t"+form;
            if(!original.universe.contains(kind)) throw new IOException("self-test listing lacks "+form);
            List<String> without=original.paths.stream().filter(p -> !original.kinds.get(p).contains(kind)).toList();
            if(check(original,without).stream().noneMatch(s -> s.equals("missing kind: "+kind))) throw new IOException("self-test accepted missing "+form);
        }
        var changed=map(copy(listing)); boolean planted=false;
        for(Object f:list(changed.get("fixtures"))) for(Object p:list(map(f).get("parts"))) {
            var fields=map(p);
            if(!planted && !list(fields.get("bounds")).isEmpty()) {
                @SuppressWarnings("unchecked") var bounds=(List<Object>)fields.get("bounds");
                bounds.add(Map.of("target","width(n)","lo","0","hi","1")); planted=true;
            }
        }
        if(!planted) throw new IOException("self-test has no bound to extend");
        Cover extended=cover(List.of(changed));
        if(!extended.universe.contains("b.target\twidth()") || !check(extended,extended.paths).isEmpty()) throw new IOException("self-test did not take the new bound");
        System.out.println("F self-test: unknown fields stopped; missing len/elem refused; new bound covered; "+original.universe.size()+" kinds");
    }

    static void documentPackTest() throws IOException {
        var fixtures=new TreeMap<String,Map<String,Object>>();
        fixtures.put("tests/fixtures/java/document/D.ir", Map.of("compilers",List.of("document"),"parts",List.of()));
        fixtures.put("tests/fixtures/java/spec/A.java", Map.of("compilers",List.of("javac"),"parts",List.of()));
        fixtures.put("tests/fixtures/java/spec/B.java", Map.of("compilers",List.of("javac"),"parts",List.of()));
        var kinds=new TreeMap<String,Set<String>>();
        fixtures.keySet().forEach(path -> kinds.put(path,Set.of()));
        var cover=new Cover(fixtures,kinds,new TreeSet<>(),List.copyOf(fixtures.keySet()));
        if(!check(cover,cover.paths).equals(List.of("no pack of one member"))) throw new IOException("self-test counted document as a pack");
        var listing=map(copy(Map.of("schema","achates-fixtures/0.1","milestone","M6","fixtures",List.of(
            Map.of("path","tests/fixtures/java/document/D.ir","extension","ir","compilers",List.of("document"),"parts",List.of()),
            Map.of("path","tests/fixtures/java/spec/A.java","extension","java","compilers",List.of("javac"),"parts",List.of()),
            Map.of("path","tests/fixtures/java/spec/B.java","extension","java","compilers",List.of("javac"),"parts",List.of()),
            Map.of("path","tests/fixtures/java/tricky/C.asm","extension","asm","compilers",List.of("assembler"),"parts",List.of())))));
        Cover documents=cover(List.of(listing));
        if(!documents.paths.contains("tests/fixtures/java/document/D.ir") || documents.universe.stream().noneMatch(k -> k.endsWith("string:ir"))
            || documents.universe.stream().noneMatch(k -> k.endsWith("string:document"))) throw new IOException("self-test dropped document kinds from the cover");
    }
    public static void main(String[] args) {
        try {
            if(args.length<2) throw new IOException("takes install-lib and fixture-listing(s)");
            var listings=new ArrayList<Map<String,Object>>();
            for(int i=1;i<args.length;i++) if(!args[i].equals("--self-test")) listings.add(read(Path.of(args[0]),Path.of(args[i])));
            if(List.of(args).contains("--self-test")) { for(var listing:listings) selfTest(listing); return; }
            Cover cover=cover(listings); System.out.println("# F: "+cover.universe.size()+" kinds, "+cover.paths.size()+" fixtures");
            cover.paths.forEach(System.out::println);
        } catch(Throwable e) { System.err.println("STOP: fixture selection: "+e); System.exit(2); }
    }
}
