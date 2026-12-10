import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Item 16's K1--K4. Every target runs in the same newly made domain root. */
public final class KSteps {
    public static final class Red extends IOException { Red(String message) { super(message); } }
    public static final class Inconclusive extends IOException { Inconclusive(String message) { super(message); } }
    public record Call(boolean gate,String jvm,String suite,List<String> words) {}
    public record Outcome(int exit,KRows.Report report,RunCatalog.Closing closing,KReads.Judgment reads,Path directory,CodeCacheReading.Reading reading) {
        public Outcome(int exit,KRows.Report report,RunCatalog.Closing closing,KReads.Judgment reads,Path directory) { this(exit,report,closing,reads,directory,null); }
        Path stdout() { return reading==null ? directory.resolve("stdout") : reading.stdout(); }
        Path stderr() { return reading==null ? directory.resolve("stderr") : reading.stderr(); }
    }
    public record State(Path root,Path a,Path b,Path sa,Path sab,Path upper,Path sb,List<Call> aCalls,Map<Call,Outcome> baseline) {}
    final K0 k; final K0.Lines lines; final Path root; final boolean rerun;
    final List<Path> stores=new ArrayList<>();
    KSteps(K0 k,K0.Lines lines,boolean rerun) throws IOException {
        this.k=k; this.lines=lines; this.rerun=rerun; root=Files.createDirectory(k.scratch.resolve("K"));
    }
    static String suite(List<String> words) throws IOException {
        if(words.size()<2) throw new IOException("command has no subcommand");
        if(words.getFirst().equals("bash")) {
            if(!words.equals(List.of("bash","-c","\"$0\" fixtures list --json > /dev/null","bin/achates"))) throw new IOException("unknown W shell command");
            return "exit";
        }
        String command=words.get(1);
        if(command.equals("fixtures")) {
            if(words.size()<3) throw new IOException("fixtures has no subcommand");
            return "fixtures "+words.get(2);
        }
        return command;
    }
    Call gate(GateListing.Line line) throws IOException { return new Call(true,line.jvm(),suite(line.words()),line.words()); }
    Call runner(KLines.Line line) throws Exception {
        List<String> unplanted=KLines.unplanted(line);
        List<String> input=unplanted.subList(1,unplanted.size());
        List<Path> models=!line.role().equals("mutant") && CliModel.declares(k.a.resolve("lib"),input)
                ? List.of(k.a.resolve("lib"),k.b.resolve("lib")) : List.of(k.b.resolve("lib"));
        var words=new ArrayList<>(List.of("<cli>")); words.addAll(KLines.selection(models,input,lines.fixtures()));
        return new Call(false,"",line.suite().startsWith("diff:") ? "diff" : line.suite(),List.copyOf(words));
    }
    List<Call> aCalls() throws Exception {
        var calls=new ArrayList<Call>(); for(var line:lines.gate()) calls.add(gate(line));
        for(var line:lines.runner().aLines()) calls.add(runner(line)); return List.copyOf(calls);
    }
    Path tree(String name,String revision,Path install) throws Exception {
        Path tree=root.resolve(name); k.archive(revision,tree,root); K0.install(install,tree.resolve("frontend/cli/build/install/achates")); return tree;
    }
    Path store(String name) throws IOException { Path value=Files.createDirectory(root.resolve(name)); stores.add(value); return value; }
    void guard(List<String> command,Map<String,String> environment,Path tree) throws IOException {
        var values=new ArrayList<>(command); values.addAll(environment.values());
        for(String value:values) if(value.contains(k.checkout.toString()) || value.contains(k.denied.toString()))
            throw new IOException("target argument/environment reaches checkout or session store: "+value);
        if(!tree.startsWith(root)) throw new IOException("target tree outside K's scratch");
        for(Path store:stores) if(!store.startsWith(root)) throw new IOException("store outside K's scratch");
    }
    static boolean noJudgment(Call call) {
        return Set.of("exit","fixtures lint","coverage","licenses","jdk-closure").contains(call.suite);
    }
    List<String> words(Call call,Path tree,Path store,Path below,Path data,Path out,Path report) throws IOException {
        Path cli=tree.resolve("frontend/cli/build/install/achates/bin/achates");
        var replacements=new LinkedHashMap<String,String>(); replacements.put("<cli>",cli.toString()); replacements.put("<root>",tree.toString());
        replacements.put("<built>",data.toString()); replacements.put("<cases>",tree.resolve("conformance/cases").toString());
        replacements.put("<store>",store.toString()); replacements.put("<out>",out.toString()); replacements.put("<report>",report.toString());
        if(below!=null) replacements.put("<below>",below.toString());
        var command=new ArrayList<String>();
        for(String original:call.words) {
            String word=original.equals("bin/achates") ? cli.toString() : original;
            for(var replacement:replacements.entrySet()) word=word.replace(replacement.getKey(),replacement.getValue());
            if(word.matches(".*<(cli|root|built|cases|store|below|out|report)>.*")) throw new IOException("unfilled listing place: "+word);
            command.add(word);
        }
        return List.copyOf(command);
    }
    static RunCatalog.Closing closing(Path stdout,String kind,int exit) throws IOException {
        int count=0; String last=null;
        try(var input=Files.newBufferedReader(stdout)) { for(String line;(line=input.readLine())!=null;) { last=line; if(line.startsWith("mutation-close\t")) count++; } }
        if(count!=1 || last==null || !last.startsWith("mutation-close\t")) throw new IOException("missing/duplicate/non-final closing record: "+stdout);
        var close=RunCatalog.closing(kind,RunCatalog.captured(exit,last+"\n",""));
        if(close==null) throw new IOException("invalid closing record: "+stdout); return close;
    }
    Outcome command(String label,int index,Call call,Path tree,Path store,Path below,boolean typed,boolean allRead) throws Exception {
        return command(label,index,call,tree,store,below,typed,allRead,false);
    }
    Outcome command(String label,int index,Call call,Path tree,Path store,Path below,boolean typed,boolean allRead,boolean planted) throws Exception {
        return command(label,index,call,tree,store,below,typed,allRead,planted,null);
    }
    Outcome command(String label,int index,Call call,Path tree,Path store,Path below,boolean typed,boolean allRead,boolean planted,Outcome counterpart) throws Exception {
        Path step=root.resolve(label); Files.createDirectories(step); Path owner=Files.createDirectory(step.resolve("line-"+index));
        RunCatalog.makeOwnerDirectories(owner);
        Map<String,String> env=new LinkedHashMap<>(RunCatalog.environmentForOwner(owner,store,k.toolchain,Path.of(System.getProperty("java.home")),k.locale));
        if(call.gate && !call.jvm.isBlank()) env.put("JAVA_OPTS",call.jvm);
        // RunCatalog's shared build feeds its later dumps and mutant forms too.
        // Each install's tree owns these data places across the K steps.
        Path data=tree.resolve("build/K-data/built"),dump=tree.resolve("build/K-data/dump"),report=owner.resolve("rewrite-report");
        List<String> target=words(call,tree,store,below,data,dump,report); guard(target,env,tree);
        Path stdout=owner.resolve("stdout"),stderr=owner.resolve("stderr");
        System.out.println(label+" line "+index+"\t"+call.suite+"\t"+GateListing.encode(target)); System.out.flush();
        int exit=k.run(tree,NativeDomain.command(k.classes,root,k.denied,List.of(k.denied),true,target),env,stdout,stderr);
        return readOutcome(label,index,call,tree,store,owner,exit,typed,allRead,planted,rerun,counterpart);
    }
    static Outcome readOutcome(String label,int index,Call call,Path tree,Path store,Path owner,int exit,boolean typed,boolean allRead,boolean planted,boolean rerun,Outcome counterpart) throws Exception {
        var reading=CodeCacheReading.read(label+" line "+index+" side "+tree.getFileName(),owner.resolve("stdout"),owner.resolve("stderr"));
        Path stdout=reading.stdout(),stderr=reading.stderr();
        try {
        if(noJudgment(call)) {
            readingExit(label,exit,owner);
            mask(stdout,tree,store,owner); mask(stderr,tree,store,owner);
        }
        if(exit!=0 && exit!=1 && exit!=2) throw new IOException(label+" command exit outside E1: "+exit+" at "+owner);
        KRows.Report rows=null; RunCatalog.Closing close=null; KReads.Judgment reads=null;
        if(Set.of("conformance","diff","evidence").contains(call.suite)) {
            try(var input=Files.newBufferedReader(stdout)) { rows=KRows.read(call.suite,input); }
            if(!planted && (rows.limits()>0 || rows.crashes()>0)) {
                String message=label+" own report has limit/crash: "+owner;
                if(rerun) throw new Red("rerun: "+message); throw new Inconclusive(message);
            }
            if(!planted && !rows.passed()) throw new Red(label+" nonpassing report: "+owner);
        }
        if(typed && (Set.of("conformance","diff","evidence","fixtures dump").contains(call.suite) || call.suite.equals("proofs"))) {
            String kind=call.suite.equals("proofs") ? "build" : call.suite;
            close=closing(stdout,kind,exit);
            String wanted=kind.equals("build") ? "built" : kind.equals("fixtures dump") ? "dumped" : "pass";
            if(!planted && (exit!=0 || !close.judgement().equals(wanted))) throw new Red(label+" closing line does not pass: "+owner);
        }
        if((allRead || planted && typed) && Set.of("conformance","diff","evidence").contains(call.suite)) {
            if(close==null) throw new IOException("read check without closing units");
            try(var input=Files.newBufferedReader(stderr)) { reads=KReads.read(input,call.suite,close.units()); }
            if(!reads.errors().isEmpty() || allRead && (!reads.allRead() || reads.units().stream().anyMatch(unit -> unit.status().equals("error")))) throw new Red(label+" result not shown read: "+owner+" "+reads.errors());
            System.out.println(label+" hits\t"+index+"\t"+reads.results().size()+"\t"+reads.readCount()+"\t"+reads.units().size()+"\t"+reads.noResult());
        }
        if(!planted && !noJudgment(call) && exit!=0) throw new Red(label+" command exit "+exit+": "+owner);
        if(rows!=null) {
            try(var output=Files.newBufferedWriter(owner.resolve("rows"))) {
                for(var row:rows.rows().entrySet()) output.write("row\t"+GateListing.encode(List.of(row.getKey(),row.getValue()))+"\n");
                for(String total:rows.totals()) output.write("total\t"+total+"\n");
            }
        }
        return new Outcome(exit,rows,close,reads,owner,reading);
        } catch(Exception e) {
            CodeCacheReading.failure(label+" line "+index,rerun,e,reading,counterpart==null ? null : counterpart.reading);
            throw e;
        }
    }
    void cold(String label,Path tree,Path store) throws Exception {
        long start=System.nanoTime(),cpu=K0.cpuMicros();
        Path owner=Files.createDirectory(root.resolve(label)); RunCatalog.makeOwnerDirectories(owner);
        var env=RunCatalog.environmentForOwner(owner,store,k.toolchain,Path.of(System.getProperty("java.home")),k.locale);
        List<String> target=RunCatalog.lakeRoute(tree,tree.resolve("lean"),"build"); guard(target,env,tree);   // the tree's own copy of the script (git archive of its revision): never a checkout path
        k.require(k.run(tree.resolve("lean"),NativeDomain.command(k.classes,root,k.denied,List.of(k.denied),true,target),env,owner.resolve("stdout"),owner.resolve("stderr")),label);
        timing(label,start,cpu);
    }
    void sameRows(String label,Call call,Outcome a,Outcome b) throws IOException {
        compareRows(label,call,a,b,rerun);
    }
    static void compareRows(String label,Call call,Outcome a,Outcome b,boolean rerun) throws IOException {
        try {
        if(noJudgment(call)) {
            readingExit(label,a.exit,a.directory); readingExit(label,b.exit,b.directory);
            String da=domainForm(label,masked(a.stderr())),db=domainForm(label,masked(b.stderr()));
            for(Outcome side:List.of(a,b)) for(Path file:List.of(masked(side.stdout()),masked(side.stderr())))
                hotspot(label,file,rerun);
            if(!da.equals(db)) throw new Red(label+" domain forms differ: "+da+" / "+db);
            if(a.exit!=b.exit) throw new Red(label+" exits differ: "+a.exit+" at "+a.directory+" / "+b.exit+" at "+b.directory);
            sameLines(label,masked(a.stdout()),masked(b.stdout()));
            sameLines(label,masked(a.stderr()),masked(b.stderr()),1);
            return;
        }
        if(a.exit!=b.exit || !Objects.equals(a.report,b.report)) throw new Red(label+" rows/exits differ: "+call.words+" "+a.directory+" "+b.directory);
        } catch(IOException e) { CodeCacheReading.failure(label+" comparison",rerun,e,a.reading,b.reading); throw e; }
    }
    static void ownFailure(String message,boolean rerun) throws IOException {
        if(rerun) throw new Red("rerun: "+message);
        throw new Inconclusive(message);
    }
    static void hotspot(String label,Path file,boolean rerun) throws IOException {
        String warning=System.getProperty("java.vm.name")+" warning: ";
        try(var input=Files.newBufferedReader(file)) {
            for(String line;(line=input.readLine())!=null;)
                if(line.startsWith(warning) || line.matches("\\[[0-9]+\\.[0-9]+s]\\[(warning|error)]\\[[^]]+].*"))
                    ownFailure(label+" HotSpot host report: "+file+" = "+line,rerun);
        }
    }
    static final java.util.regex.Pattern DOMAIN=java.util.regex.Pattern.compile("domain: abi ([0-9]+), \\{([^}]*)\\}; no TCP; abstract UNIX/signal scopes");
    static String domainForm(String label,Path file) throws IOException {
        String first; try(var input=Files.newBufferedReader(file)) { first=input.readLine(); }
        var match=first==null ? null : DOMAIN.matcher(first);
        if(match==null || !match.matches()) throw new IOException(label+" standard error's first line is not the domain helper's: "+file+" = "+first);
        var kept=new ArrayList<String>(); var keys=new HashSet<String>();
        for(String pair:match.group(2).split(", ",-1)) {
            if(!pair.matches("[a-z][a-z-]*=[0-9]+")) throw new IOException(label+" malformed domain counter: "+file+" = "+first);
            String key=pair.substring(0,pair.indexOf('='));
            if(!keys.add(key)) throw new IOException(label+" duplicate domain counter: "+file+" = "+first);
            if(!Set.of("read","withheld","unresolved").contains(key)) kept.add(pair);
        }
        return "abi "+match.group(1)+" "+kept;
    }
    static Path masked(Path file) { return file.resolveSibling(file.getFileName()+".masked"); }
    static void readingExit(String label,int exit,Path owner) throws IOException {
        if(exit!=0 && exit!=1) throw new IOException(label+" undecided command exit "+exit+": "+owner);
    }
    static void mask(Path file,Path tree,Path store,Path owner) throws IOException {
        var places=new TreeMap<String,String>(Comparator.comparingInt(String::length).reversed().thenComparing(Comparator.naturalOrder()));
        places.put(tree.toString(),"<tree>"); places.put(store.toString(),"<store>"); places.put(owner.toString(),"<owner>");
        try(var input=Files.newBufferedReader(file); var output=Files.newBufferedWriter(file.resolveSibling(file.getFileName()+".masked"))) {
            for(String line;(line=input.readLine())!=null;) {
                for(var place:places.entrySet()) line=line.replace(place.getKey(),place.getValue());
                output.write(line); output.newLine();
            }
        }
    }
    static void sameLines(String label,Path a,Path b) throws IOException {
        sameLines(label,a,b,0);
    }
    static void sameLines(String label,Path a,Path b,int skip) throws IOException {
        try(var left=Files.newBufferedReader(a); var right=Files.newBufferedReader(b)) {
            for(int i=0;i<skip;i++) { left.readLine(); right.readLine(); }
            for(long number=skip+1;;number++) {
                String x=left.readLine(),y=right.readLine();
                if(!Objects.equals(x,y)) throw new Red(label+" output differs at line "+number+": "+a+" = "+x+" / "+b+" = "+y);
                if(x==null) return;
            }
        }
    }
    static SortedMap<String,String> fixtureFiles(Path tree) throws IOException {
        Path built=tree.resolve("build/fixtures"); var files=new TreeMap<String,String>();
        try(var paths=Files.walk(built)) {
            for(Path file:paths.filter(Files::isRegularFile).sorted().toList()) files.put(built.relativize(file).toString(),StoreWalk.hash(file,false,""));
        }
        return Collections.unmodifiableSortedMap(files);
    }
    static void samePreparation(String label,Map<String,String> a,Map<String,String> b) throws IOException {
        var paths=new TreeSet<>(a.keySet()); paths.addAll(b.keySet()); var differences=new ArrayList<String>();
        for(String path:paths) if(!Objects.equals(a.get(path),b.get(path))) differences.add(path+"\t"+a.get(path)+"\t"+b.get(path));
        if(!differences.isEmpty()) throw new Red(label+" fixture preparations differ:\n"+String.join("\n",differences));
    }
    SortedMap<String,String> prepare(String label,Path tree) throws Exception {
        long start=System.nanoTime(),cpu=K0.cpuMicros();
        Path owner=Files.createDirectory(root.resolve(label)); RunCatalog.makeOwnerDirectories(owner);
        Path store=store(label+"-store");
        var env=RunCatalog.environmentForOwner(owner,store,k.toolchain,Path.of(System.getProperty("java.home")),k.locale);
        List<String> target=List.of(tree.resolve("frontend/cli/build/install/achates/bin/achates").toString(),"fixtures","build","--out","build/fixtures","--no-cache"); guard(target,env,tree);
        k.require(k.run(tree,NativeDomain.command(k.classes,root,k.denied,List.of(k.denied),true,target),env,owner.resolve("stdout"),owner.resolve("stderr")),label);
        requirePreparationEmpty(label,store);
        walk(label+"-store",store);
        var files=fixtureFiles(tree); Files.write(k.records.resolve(label+".files"),files.entrySet().stream().map(e -> e.getKey()+"\t"+e.getValue()).toList());
        System.out.println(label+" fixture preparation\t"+files.size()+" files\tstore empty"); timing(label,start,cpu); return files;
    }
    static void requirePreparationEmpty(String label,Path store) throws IOException {
        if(!StoreWalk.walk(store,false).isEmpty()) throw new IOException(label+" fixture preparation kept store entries: "+store);
    }
    void walk(String label,Path store) throws IOException {
        try(var output=Files.newBufferedWriter(k.records.resolve(label+".walk"))) { for(var entry:StoreWalk.walk(store,false)) output.write(entry+"\n"); }
    }
    void equal(String label,Path a,Path b) throws IOException {
        if(!StoreWalk.walk(a,false).equals(StoreWalk.walk(b,false))) throw new Red(label+" whole-store walks differ");
    }
    void empty(String label,Path store) throws IOException { if(!StoreWalk.walk(store,false).isEmpty()) throw new Red(label+" upper is not empty"); }
    void layout(String label) throws IOException {
        List<String> found=StoreWalk.layout(root,stores); Files.write(k.records.resolve(label+".layout"),found);
        if(!found.isEmpty()) throw new Red(label+" kept a result outside its stores: "+found);
    }
    State firstFour() throws Exception {
        Path a=tree("T-A",k.base,k.a),b=tree("T-B",k.head,k.b),sa=store("S-A"),sab=root.resolve("S-AB"),upper=store("S-up"),sb=store("S-B");
        cold("cold-A",a,sa); cold("cold-B",b,sb);
        var preparation=prepare("prepare-A",a); samePreparation("prepare-B",preparation,prepare("prepare-B",b));
        List<Call> calls=aCalls(); var baseline=new LinkedHashMap<Call,Outcome>(); int index=0;
        long start=System.nanoTime(),cpu=K0.cpuMicros();
        for(Call call:calls) baseline.put(call,command("K1",index++,call,a,sa,null,false,false));
        walk("K1-S-A",sa); layout("K1"); timing("K1",start,cpu);
        K0.copy(sa,sab); stores.add(sab); index=0; start=System.nanoTime(); cpu=K0.cpuMicros();
        for(var line:lines.gate()) { Call call=gate(line); sameRows("K2",call,baseline.get(call),command("K2",index++,call,b,sab,null,false,false,false,baseline.get(call))); }
        for(var line:lines.runner().lines()) if(!line.role().equals("mutant")) {
            Call call=runner(line); Outcome outcome=command("K2",index++,call,b,sab,null,true,false,false,baseline.get(call));
            if(baseline.containsKey(call)) sameRows("K2",call,baseline.get(call),outcome);
        }
        equal("K2",sa,sab); walk("K2-S-AB",sab); layout("K2"); timing("K2",start,cpu);
        index=0; start=System.nanoTime(); cpu=K0.cpuMicros(); var before=StoreWalk.walk(sab,false);
        for(var line:lines.runner().lines()) if(line.role().equals("mutant")) command("K3",index++,runner(line),b,upper,sab,true,true);
        empty("K3",upper); if(!before.equals(StoreWalk.walk(sab,false))) throw new Red("K3 changed S-AB");
        walk("K3-S-up",upper); walk("K3-S-AB",sab); layout("K3"); timing("K3",start,cpu);
        index=0; start=System.nanoTime(); cpu=K0.cpuMicros();
        for(Call call:calls) sameRows("K4",call,baseline.get(call),command("K4",index++,call,b,sb,null,false,false,false,baseline.get(call)));
        var delta=KStores.differences(sa,sb); Files.write(k.records.resolve("K4.differences"),delta.values().stream().map(Object::toString).toList());
        if(!delta.isEmpty()) {
            Path again=tree("T-A-again",k.base,k.a),store=store("S-A-again"); cold("cold-A-again",again,store); index=0;
            samePreparation("prepare-A-again",preparation,prepare("prepare-A-again",again));
            for(Call call:calls) sameRows("K4 A-again",call,baseline.get(call),command("K1-again",index++,call,again,store,null,false,false,false,baseline.get(call)));
            var own=KStores.differences(sa,store); Files.write(k.records.resolve("K4.A-again.differences"),own.values().stream().map(Object::toString).toList());
            if(!KStores.sameNondeterminism(delta,own)) throw new Red("K4 differs beyond A's same-entry/same-lines nondeterminism");
            System.out.println("K4: main's nondeterminism recorded\t"+delta.size()+" entries");
        }
        walk("K4-S-B",sb); layout("K4"); timing("K4",start,cpu);
        return new State(root,a,b,sa,sab,upper,sb,calls,Collections.unmodifiableMap(baseline));
    }
    void timing(String step,long start,long cpu) throws IOException {
        Files.writeString(k.records.resolve("K-times.tsv"),step+"\t"+String.format(Locale.ROOT,"%.6f\t%.6f\n",(System.nanoTime()-start)/1e9,(K0.cpuMicros()-cpu)/1e6),StandardOpenOption.CREATE,StandardOpenOption.APPEND);
    }
}
