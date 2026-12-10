import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Item 17/C1--C5: one own snapshot, one overlay, then the exact acceptance invocation. */
public final class KPass {
    final K0 k;
    final List<String> invocation;
    final boolean rerun;
    Path root,upper,built,dump;
    RunCatalog.FrozenInput input;
    KPass(K0 k,List<String> invocation,boolean rerun) { this.k=k; this.invocation=List.copyOf(invocation); this.rerun=rerun; }
    static String suite(KLines.Line line) { return line.suite().startsWith("diff:") ? "diff" : line.suite(); }
    List<String> words(KLines.Line line) {
        return words(line,built);
    }
    List<String> words(KLines.Line line,Path fixtures) {
        var places=new LinkedHashMap<String,String>(); places.put("<cli>",input.cli().resolve("bin/achates").toString()); places.put("<root>",root.toString());
        places.put("<built>",fixtures.toString()); places.put("<cases>",root.resolve("conformance/cases").toString()); places.put("<out>",dump.toString());
        return line.words().stream().map(original -> { String word=original; for(var entry:places.entrySet()) word=word.replace(entry.getKey(),entry.getValue()); return word; }).toList();
    }
    Map<String,String> environment(Path owner,Path store,boolean overlay) throws IOException {
        RunCatalog.makeOwnerDirectories(owner);
        var env=new LinkedHashMap<>(RunCatalog.environmentForOwner(owner,store,k.toolchain,Path.of(System.getProperty("java.home")),k.locale));
        if(overlay) env.put("ACHATES_CACHE_BELOW",k.denied.toString());
        return env;
    }
    int run(String name,List<String> target,Path store,boolean confined,boolean overlay) throws Exception {
        Path owner=Files.createDirectory(k.scratch.resolve(name));
        var env=environment(owner,store,overlay);
        var command=confined ? NativeDomain.command(k.classes,k.scratch,k.denied,List.of(),true,target) : target;
        return k.run(root,command,env,owner.resolve("stdout"),owner.resolve("stderr"));
    }
    void snapshot() throws Exception {
        var environment=k.gitEnv(k.own);
        Path listing=k.scratch.resolve("listed");
        k.require(k.run(k.checkout,k.git(k.checkout,"ls-files","-z","-co","--exclude-standard"),environment,listing,k.scratch.resolve("listed.err")),"pass snapshot listing");
        List<String> paths=Arrays.stream(Files.readString(listing).split("\0")).filter(s -> !s.isEmpty()).toList();
        RunCatalog.requireBoundModes(Files.readString(Path.of("/proc/self/status")));
        input=RunCatalog.freezeInputs(k.checkout,Path.of("frontend/cli/build/install/achates"),paths,k.scratch.resolve("shared"));
        root=RunCatalog.frozenRoot(input,k.scratch.resolve("control/root"),List.of(k.checkout.toString(),k.scratch.toString()));
        upper=Files.createDirectory(k.scratch.resolve("upper")); built=k.scratch.resolve("shared/fixtures"); dump=k.scratch.resolve("dump");
        Files.writeString(k.records.resolve("snapshot"),input.digest()+"\n");
    }
    List<KLines.Line> listing() throws Exception {
        // The very function used by --list-commands; no launcher/install is added to the cold control root.
        RunCatalog.root=input.tree(); RunCatalog.tier=value(invocation,"--tier","quick"); RunCatalog.withWaiting=invocation.contains("--with-waiting");
        RunCatalog.caseOps.clear();
        try(var files=Files.list(input.tree().resolve("conformance/cases"))) {
            files.map(file -> file.getFileName().toString()).filter(name -> name.endsWith(".case")).sorted().forEach(name -> RunCatalog.caseOps.add(name.substring(0,name.length()-5)));
        }
        Path catalog=input.tree().resolve(value(invocation,"--catalog","mutation/catalog.toml"));
        var selected=RunCatalog.select(RunCatalog.parse(Files.readString(catalog)),value(invocation,"--targets","all"),value(invocation,"--only",null));
        var listed=RunCatalog.listedRunCommands(selected);
        Files.write(k.records.resolve("listing.jsonl"),listed.stream().map(RunCatalog.ListedCommand::serialize).toList());
        return listed.stream().filter(line -> Set.of("control","shared").contains(line.role()))
                .map(line -> new KLines.Line(line.role(),line.id(),line.suite(),"E_D",line.words(),line.plantOptions())).toList();
    }
    void precheck() throws Exception {
        var command=new ArrayList<>(k.javaCommand("achates.cli.KeyPrecheck",root.toString(),upper.toString(),value(invocation,"--tier","quick")));
        command.set(command.indexOf("--class-path")+1,k.classes+":"+input.cli().resolve("lib/*"));
        k.require(run("precheck",command,upper,true,true),"pass run-wide key precheck");
    }
    void seed(List<KLines.Line> lines) throws Exception {
        List<List<String>> gate=RunCatalog.gateSuiteDeclaration(input.tree().resolve("mutation/gate-suite-lines.tsv"));
        int index=0;
        for(var line:lines) if(line.role().equals("control") && suite(line).equals("diff")) {
            String profile=KLines.value(line.words(),"--profile","quick");
            boolean whole=gate.stream().anyMatch(words -> words.getFirst().equals("diff") && !words.contains("--affected")
                    && profile.equals(value(words,"--profile","quick")));
            if(!whole) {
                if(index==0) prepareSeed(lines);
                // C3: outside the pass's domain, writing only the explicitly named real store.
                String name="seed-"+index++;
                int exit=run(name,words(line,k.scratch.resolve("prepared/fixtures")),k.denied,false,false);
                var reading=CodeCacheReading.read(name,k.scratch.resolve(name+"/stdout"),k.scratch.resolve(name+"/stderr"));
                try {
                KRows.Report report;
                try(var reader=Files.newBufferedReader(reading.stdout())) { report=KRows.read("diff",reader); }
                ownLimit(name,report,rerun);
                System.out.println(name+" counts (record)\texit="+exit+"\t"+report.totals());
                k.require(exit,"whole-tree differential before pass");
                } catch(Exception e) { CodeCacheReading.failure(name,rerun,e,reading); throw e; }
            }
        }
    }
    int fixtureFiles(Path fixtures,String record) throws IOException {
        var files=new TreeMap<String,String>();
        try(var paths=Files.walk(fixtures)) {
            for(Path file:paths.filter(Files::isRegularFile).sorted().toList()) files.put(fixtures.relativize(file).toString(),StoreWalk.hash(file,false,""));
        }
        Files.write(k.records.resolve(record),files.entrySet().stream().map(e -> e.getKey()+"\t"+e.getValue()).toList());
        return files.size();
    }
    void prepareSeed(List<KLines.Line> lines) throws Exception {
        var builds=lines.stream().filter(line -> line.role().equals("shared") && line.suite().equals("fixtures build")).toList();
        if(builds.size()!=1) throw new IOException("seed needs exactly one shared fixtures build row");
        Path prepared=Files.createDirectory(k.scratch.resolve("prepared")),store=Files.createDirectory(prepared.resolve("store"));
        Path owner=Files.createDirectory(k.scratch.resolve("seed-build"));
        var env=environment(owner,store,false);
        var target=new ArrayList<>(words(builds.getFirst(),prepared.resolve("fixtures"))); target.add("--no-cache");
        k.require(k.run(root,NativeDomain.command(k.classes,k.scratch,k.denied,List.of(k.denied),true,target),env,owner.resolve("stdout"),owner.resolve("stderr")),"seed-build");
        var walk=StoreWalk.walk(store,false); Files.write(k.records.resolve("seed-build.walk"),walk.stream().map(Object::toString).toList());
        if(!walk.isEmpty()) throw new IOException("seed-build fixture preparation kept store entries: "+store);
        int count=fixtureFiles(prepared.resolve("fixtures"),"seed-build.files");
        System.out.println("seed-build fixture preparation\t"+count+" files\tstore empty");
    }
    static String value(List<String> words,String key,String fallback) { int at=words.indexOf(key); return at<0 ? fallback : words.get(at+1); }
    void pass(List<KLines.Line> lines) throws Exception {
        int index=0;
        for(var line:lines) {
            String name="pass-"+index++; int exit=run(name,words(line),upper,true,true); String suite=suite(line);
            Path owner=k.scratch.resolve(name);
            try { judge(name,suite,exit,owner,rerun); }
            catch(Exception e) {
                if(line.suite().equals("diff:smoke") && e.getMessage()!=null && e.getMessage().startsWith("computed or unattributed result:"))
                    fixtureFiles(built,"pass-build.files");
                throw e;
            }
        }
        var walk=StoreWalk.walk(upper,false); Files.write(k.records.resolve("upper.walk"),walk.stream().map(Object::toString).toList());
        if(!walk.isEmpty()) throw new IOException("pass computed an entry in its upper: "+walk);
    }
    static void judge(String name,String suite,int exit,Path owner,boolean rerun) throws Exception {
        var reading=CodeCacheReading.read(name,owner.resolve("stdout"),owner.resolve("stderr"));
        try {
        if(Set.of("conformance","diff","evidence").contains(suite)) {
                KRows.Report report;
                try(var reader=Files.newBufferedReader(reading.stdout())) { report=KRows.read(suite,reader); }
                ownLimit(name,report,rerun);
                var close=closing(reading.stdout(),suite,exit);
                if(exit!=0 || !report.passed() || !close.judgement().equals("pass")) throw new IOException("pass line did not pass: "+name);
                KReads.Judgment reads;
                try(var reader=Files.newBufferedReader(reading.stderr())) { reads=KReads.read(reader,suite,close.units()); }
                System.out.println(name+" hit counts\t"+suite+"\tresults="+reads.results().size()+"\tshown-read="+reads.readCount()+"\tno-result="+reads.noResult()+"\tunits="+reads.units().size());
                if(!reads.allRead() || reads.units().stream().anyMatch(unit -> unit.status().equals("error"))) throw new IOException("computed or unattributed result: "+name+" "+reads.errors());
            } else if(suite.equals("fixtures dump")) {
                var close=closing(reading.stdout(),suite,exit);
                if(exit!=0 || !close.judgement().equals("dumped") || close.units()<1) throw new IOException("pass dump did not pass: "+name);
            } else if(!suite.equals("fixtures build") || exit!=0) throw new IOException("unknown or failed pass line: "+suite);
        } catch(Exception e) { CodeCacheReading.failure(name,rerun,e,reading); throw e; }
    }
    static void ownLimit(String name,KRows.Report report,boolean rerun) throws IOException {
        if(report.limits()>0 || report.crashes()>0) {
            String detail=name+" own line reports a limit/crash";
            if(rerun) throw new KSteps.Red("rerun: "+detail);
            throw new KSteps.Inconclusive(detail);
        }
    }
    static RunCatalog.Closing closing(Path stdout,String kind,int exit) throws IOException {
        String last=null; int count=0;
        try(var reader=Files.newBufferedReader(stdout)) { for(String line;(line=reader.readLine())!=null;) { last=line; if(line.startsWith("mutation-close\t")) count++; } }
        if(count!=1 || last==null || !last.startsWith("mutation-close\t")) throw new IOException("missing/duplicate/non-final closing line: "+stdout);
        var close=RunCatalog.closing(kind,RunCatalog.captured(exit,last+"\n",""));
        if(close==null) throw new IOException("invalid closing line: "+stdout); return close;
    }
    void complete() throws Exception {
        complete(System.getenv());
    }
    void complete(Map<String,String> environment) throws Exception {
        requireEnvironment(environment);
        snapshot(); var lines=listing(); precheck(); seed(lines); pass(lines);
        Path memo=Files.createDirectory(k.scratch.resolve("verdict-memo"));
        var target=new ArrayList<>(invocation); target.addAll(List.of("--memo",memo.toString()));
        var env=new LinkedHashMap<>(System.getenv()); env.put("ACHATES_NO_REBUILD","1");
        int exit=k.run(k.checkout,target,env,k.records.resolve("mutation.stdout"),k.records.resolve("mutation.stderr"));
        var reading=CodeCacheReading.read("acceptance",k.records.resolve("mutation.stdout"),k.records.resolve("mutation.stderr"));
        try {
        if(exit!=0) throw new IOException("acceptance mutation line exit "+exit);
        List<String> snapshots;
        try(var records=Files.lines(reading.stderr())) { snapshots=records.filter(line -> line.startsWith("mutation-snapshot\t")).map(line -> line.substring(18)).toList(); }
        if(!snapshots.equals(List.of(input.digest()))) throw new IOException("pass and mutation snapshots differ: "+input.digest()+" "+snapshots);
        Path report=Path.of(Objects.requireNonNull(value(invocation,"--report",null),"acceptance report path"));
        Path json=RunCatalog.jsonSibling(report);
        Path catalog=input.tree().resolve(value(invocation,"--catalog","mutation/catalog.toml"));
        var selected=RunCatalog.select(RunCatalog.parse(Files.readString(catalog)),value(invocation,"--targets","all"),value(invocation,"--only",null));
        var expected=new TreeSet<String>(); selected.forEach(mutant -> expected.add(mutant.id()));
        MutationAcceptance.caught(input.cli().resolve("lib"),json,expected);
        Files.copy(report,k.records.resolve("mutation.md")); Files.copy(json,k.records.resolve("mutation.json"));
        System.out.println("overlay pass and acceptance line: PASS\tsnapshot="+input.digest());
        } catch(Exception e) { CodeCacheReading.failure("acceptance",rerun,e,reading); throw e; }
    }
    static void requireEnvironment(Map<String,String> environment) throws IOException {
        for(String name:List.of("JAVA_OPTS","JAVA_TOOL_OPTIONS","JDK_JAVA_OPTIONS","_JAVA_OPTIONS"))
            if(environment.containsKey(name)) throw new IOException("pass JVM option variable set: "+name);
    }
    public static void main(String[] args) {
        try {
            int separator=Arrays.asList(args).indexOf("--");
            boolean rerun=separator==10 && args[9].equals("--rerun");
            if(separator!=9 && !rerun || args.length<=separator+2) throw new IOException("pass takes K0's nine arguments, optional --rerun, --, and the acceptance word list");
            var k=new K0(Arrays.copyOf(args,9));
            new KPass(k,Arrays.asList(args).subList(separator+1,args.length),rerun).complete();
        } catch(CodeCacheReading.Failure e) { System.err.println((e.red ? "RED: " : "INCONCLUSIVE: ")+e.getMessage()); System.exit(e.red ? 1 : 2); }
        catch(KSteps.Inconclusive e) { System.err.println("INCONCLUSIVE: overlay pass: "+e.getMessage()); System.exit(2); }
        catch(KSteps.Red e) { System.err.println("RED: overlay pass: "+e.getMessage()); System.exit(1); }
        catch(Throwable e) { System.err.println("STOP: overlay pass: "+e); System.exit(2); }
    }
}
