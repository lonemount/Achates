import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Item 16's same plant in both trees, whole walks and six-result read-back. */
public final class K5 {
    final KSteps steps; final K0 k; final KPlants.Plant plant;
    K5(KSteps steps) throws Exception {
        this.steps=steps; k=steps.k;
        plant=KPlants.plan(k.checkout.resolve("mutation/catalog.toml"),k.b.resolve("lib"));
    }
    static void require(boolean condition,String message) throws IOException {
        if(!condition) throw new KSteps.Red(message);
    }
    List<KSteps.Call> calls(boolean readBack) throws IOException {
        var calls=new ArrayList<KSteps.Call>();
        if(!readBack) calls.add(new KSteps.Call(false,"","fixtures build",KPlants.fixtureBuildCommand(plant.fixture())));
        var conformance=new ArrayList<>(readBack
                ? RunCatalog.conformanceCommand("<cli>","<root>","<cases>",plant.wOp()+","+plant.sOp(),"smoke",1,"<below>")
                : List.of("<cli>","conformance","--ops",plant.wOp()+","+plant.sOp(),"--profile","smoke","--mutation-rows"));
        if(readBack) conformance.addAll(List.of("--cache","<store>"));
        calls.add(new KSteps.Call(false,"","conformance",List.copyOf(conformance)));
        var diff=new ArrayList<>(readBack
                ? RunCatalog.diffCommand("<cli>","<root>","<root>/build/fixtures","smoke",1,"<below>",List.of())
                : List.of("<cli>","diff","--method","all","--profile","smoke"));
        if(readBack) diff.addAll(List.of("--cache","<store>"));
        diff.add(plant.fixture()); calls.add(new KSteps.Call(false,"","diff",List.copyOf(diff)));
        var evidence=new ArrayList<>(readBack
                ? RunCatalog.patchSuiteCommand("<cli>","<root>","<root>/build/fixtures",new RunCatalog.Suite("evidence","all"),1,false,"quick","<below>")
                : List.of("<cli>","evidence"));
        if(readBack) { evidence.remove("--all"); evidence.addAll(List.of("--cache","<store>")); }
        evidence.add(plant.fixture()); calls.add(new KSteps.Call(false,"","evidence",List.copyOf(evidence)));
        return List.copyOf(calls);
    }
    Map<String,KSteps.Outcome> run(String label,Path tree,Path store,Path below,boolean readBack) throws Exception {
        long start=System.nanoTime(),cpu=K0.cpuMicros();
        var outcomes=new LinkedHashMap<String,KSteps.Outcome>(); int index=0;
        for(var call:calls(readBack)) {
            var outcome=steps.command(label,index++,call,tree,store,below,readBack,false,true);
            unplantedFailure(label,call.suite(),outcome,steps.rerun);
            if(readBack) lineRecord(label,call,outcome);
            failingPlantLimit(label,call.suite(),outcome,steps.rerun);
            if(outcome.exit()!=0 && outcome.exit()!=1) throw new IOException(label+" plant line stopped: "+outcome.directory());
            outcomes.put(call.suite(),outcome);
        }
        six(label,outcomes,readBack); steps.walk(label,store); steps.layout(label); steps.timing(label,start,cpu);
        return Collections.unmodifiableMap(outcomes);
    }
    String masked(String value) { return value.replace(k.scratch.toString(),"<scratch>"); }
    void lineRecord(String label,KSteps.Call call,KSteps.Outcome outcome) throws IOException {
        String command;
        try(var lines=Files.lines(k.records.resolve("commands.tsv"))) { command=lines.reduce((a,b) -> b).orElseThrow(); }
        String[] fields=command.split("\t",-1);
        List<String> domain=GateListing.words(fields[1]);
        List<String> words=domain.subList(domain.indexOf("--")+1,domain.size()).stream().map(this::masked).toList();
        System.out.println(label+" words\t"+call.suite()+"\t"+RunCatalog.jsonWords(words));
        System.out.println(label+" result\t"+call.suite()+"\texit="+fields[2]+"\twall="+fields[3]+"\tCPU="+fields[4]);
        String closing;
        try(var lines=Files.lines(outcome.stdout())) { closing=lines.reduce((a,b) -> b).orElseThrow(); }
        System.out.println(closing);
        var reads=outcome.reads();
        System.out.println(label+" counts (records)\t"+call.suite()+"\tresults="+reads.results().size()+"\tshown-read="+reads.readCount()+"\tnot-read="+(reads.results().size()-reads.readCount())+"\tunits="+reads.units().size()+"\tno-result="+reads.noResult());
    }
    static String row(KSteps.Outcome outcome,String name) throws IOException {
        if(outcome.report()==null || !outcome.report().rows().containsKey(name)) throw new IOException("missing planted report row: "+name);
        return outcome.report().rows().get(name);
    }
    static long count(String row,String field) throws IOException {
        for(String word:row.split("\t")) if(word.startsWith(field+"=")) return KRows.number(word.substring(field.length()+1));
        throw new IOException("missing planted report column: "+field);
    }
    static String method(KSteps.Outcome outcome,String name) throws IOException {
        var found=outcome.report().rows().keySet().stream().filter(n -> n.startsWith(name+" (") || n.startsWith("detail:"+name+" (")).toList();
        if(found.size()!=1) throw new IOException("planted method is not unique: "+name+" "+found);
        return row(outcome,found.getFirst());
    }
    static boolean has(Path file,String text) throws IOException {
        try(var lines=Files.lines(file)) { return lines.anyMatch(line -> line.contains(text)); }
    }
    void unplantedFailure(String label,String suite,KSteps.Outcome outcome,boolean rerun) throws IOException {
        if(suite.equals("fixtures build")) return;
        if(suite.equals("conformance") || suite.equals("diff")) {
            var report=outcome.report();
            if(report==null) throw new IOException(label+" planted line has no report: "+suite);
            String place=label+" "+suite+" "+outcome.directory();
            var units=new TreeMap<String,Long>();
            var details=new TreeMap<String,Long>();
            long held=0;
            for(var row:report.rows().entrySet()) {
                long timeouts=count(row.getValue(),"timeouts");
                if(suite.equals("diff") && row.getValue().startsWith("methods=")) units.put(row.getKey(),timeouts);
                if(suite.equals("diff") && row.getKey().startsWith("detail:")) {
                    String name=row.getKey();
                    String unit=name.substring(name.lastIndexOf(" (")+2,name.length()-1);
                    details.merge(unit,timeouts,Math::addExact);
                } else held=Math.addExact(held,timeouts);
            }
            for(var detail:details.entrySet()) {
                Long total=units.get(detail.getKey());
                if(total==null) throw new IOException(place+" detail row has no unit row: "+detail.getKey());
                if(total<detail.getValue()) throw new IOException(place+" unit timeouts below its detail rows: "+detail.getKey());
            }
            var totals=(suite.equals("diff") ? KRows.DIFF_DETAILS : KRows.CONF_DETAILS).matcher(report.totals().getLast());
            if(!totals.matches()) throw new IOException(place+" missing detailed totals");
            long total=Math.addExact(Math.addExact(KRows.n(totals,1),KRows.n(totals,2)),KRows.n(totals,3));
            if(held!=total) throw new IOException(place+" row timeouts differ from detailed totals: "+held+" != "+total);
            if(report.crashes()>0) KSteps.ownFailure(label+" own K5 result crashed: "+suite+" "+outcome.directory(),rerun);
            for(var row:report.rows().entrySet()) {
                if(units.containsKey(row.getKey())) {
                    if(units.get(row.getKey())>details.getOrDefault(row.getKey(),0L))
                        KSteps.ownFailure(label+" own K5 unit remainder reached its limit: "+suite+" "+row.getKey()+" "+outcome.directory(),rerun);
                    continue;
                }
                boolean intended=suite.equals("conformance") ? row.getKey().equals(plant.sOp())
                        : row.getKey().startsWith(plant.slowMethod()+" (") || row.getKey().startsWith("detail:"+plant.slowMethod()+" (");
                boolean n55=suite.equals("conformance") ? row.getKey().equals(plant.wOp())
                        : row.getKey().startsWith(plant.wrongMethod()+" (") || row.getKey().startsWith("detail:"+plant.wrongMethod()+" (");
                if(!intended && !n55 && count(row.getValue(),"timeouts")>0)
                    KSteps.ownFailure(label+" own K5 result reached its limit: "+suite+" "+row.getKey()+" "+outcome.directory(),rerun);
            }
        } else if(suite.equals("evidence")) {
            for(Path stream:List.of(outcome.stdout(),outcome.stderr())) try(var input=Files.newBufferedReader(stream)) {
                for(String line;(line=input.readLine())!=null;) if(line.startsWith("mutation-judged\t") || line.contains(": diff+monitor:") || line.contains(": static-write:")) {
                    String detail=line.startsWith("mutation-judged\t") ? KReads.decode(line) : line;
                    boolean sleeping=detail.contains("witness "+plant.sleeping()+": did not finish in 20 s");
                    boolean n55=detail.contains("witness "+plant.throwing()+": did not finish in 20 s");
                    boolean slow=detail.contains(plant.slowMethod()+": diff+monitor:") || line.startsWith("mutation-judged\t") && line.split("\t",-1).length==4 && KReads.decode(line.split("\t",-1)[2]).equals(plant.slowMethod());
                    boolean limited=detail.contains("did not finish") || detail.contains("\"timeout\":true");
                    boolean crashed=detail.contains("\"fail\":");
                    if(crashed || limited && !sleeping && !slow && !n55)
                        KSteps.ownFailure(label+" own K5 evidence result reached a limit/crash: "+detail+" "+outcome.directory(),rerun);
                }
            }
        } else throw new IOException("unknown planted suite: "+suite);
    }
    // N55 is read before the unchanged six-result comparison. S's intended limit is not inconclusive.
    void failingPlantLimit(String label,String suite,KSteps.Outcome outcome,boolean rerun) throws Exception {
        boolean limited=switch(suite) {
            case "fixtures build" -> false;
            case "conformance" -> count(row(outcome,plant.wOp()),"timeouts")>0;
            case "diff" -> count(method(outcome,plant.wrongMethod()),"timeouts")>0;
            case "evidence" -> has(outcome.stderr(),"witness "+plant.throwing()+": did not finish in 20 s");
            default -> throw new IOException("unknown planted suite: "+suite);
        };
        if(limited) {
            String detail=label+" planted failing result reached its own limit: "+suite+" "+outcome.directory();
            if(rerun) throw new KSteps.Red("rerun: "+detail);
            throw new KSteps.Inconclusive(detail);
        }
    }
    void six(String label,Map<String,KSteps.Outcome> outcomes,boolean readBack) throws Exception {
        var conf=outcomes.get("conformance"); String wrong=row(conf,plant.wOp()),slow=row(conf,plant.sOp());
        require(wrong.contains("result=fail") && count(wrong,"mismatch")>0 && count(wrong,"timeouts")==0,label+" W operation did not fail without a limit");
        require(slow.contains("result=fail") && count(slow,"timeouts")==1 && conf.report().crashes()==0,label+" S operation did not reach its model limit");
        var diff=outcomes.get("diff"); wrong=method(diff,plant.wrongMethod()); slow=method(diff,plant.slowMethod());
        require(wrong.contains("result=fail") && count(wrong,"mismatch")>0 && count(wrong,"timeouts")==0,label+" W method did not fail without a limit");
        require(count(slow,"timeouts")>0 && diff.report().crashes()==0,label+" S method did not reach its limit");
        var evidence=outcomes.get("evidence");
        require(has(evidence.stdout(),"K5 throwing witness") || has(evidence.stderr(),"K5 throwing witness"),label+" throwing witness outcome missing");
        require(has(evidence.stdout(),"did not finish") || has(evidence.stderr(),"did not finish"),label+" sleeping witness limit missing");
        System.out.println(label+" outcomes\tconformance: fail/limit\tdiff: fail/limit\tevidence: throw/limit");
        if(readBack) {
            shown(label,conf,"conformance",plant.wOp(),true,false);
            shown(label,conf,"conformance",plant.sOp(),false,false);
            shown(label,diff,"diff",plant.wrongMethod(),true,true);
            shown(label,diff,"diff",plant.slowMethod(),false,true);
            shown(label,evidence,"evidence",plant.throwing().replace('.','/'),true,true);
            shown(label,evidence,"evidence",plant.sleeping().replace('.','/'),false,true);
        }
    }
    void shown(String label,KSteps.Outcome outcome,String sub,String name,boolean expected,boolean qualified) throws Exception {
        if(outcome.reads()==null) throw new IOException("planted read-back lacks its hit record");
        var found=outcome.reads().results().stream().filter(r -> r.sub().equals(sub) && (qualified
                ? sub.equals("diff") ? r.name().endsWith("|"+name) : r.name().startsWith(name+"|")
                : r.name().equals(name))).toList();
        if(found.size()!=1) throw new IOException("planted result is not unique: "+sub+" "+name+" "+found);
        boolean actual=Boolean.TRUE.equals(outcome.reads().shown().get(found.getFirst().id()));
        String status;
        if(sub.equals("conformance")) status=row(outcome,name);
        else if(sub.equals("diff")) status=method(outcome,name);
        else {
            String id=found.getFirst().id();
            var units=outcome.reads().units().stream().filter(unit -> unit.refs().contains(id)).toList();
            if(units.size()!=1) throw new IOException("planted witness unit is not unique: "+name);
            String witness=name.replace('/','.');
            try(var lines=Files.lines(outcome.stderr())) {
                status=units.getFirst().status()+" "+lines.filter(line -> line.startsWith("mutation-judged\t") && line.contains(witness+":"))
                        .findFirst().orElseThrow(() -> new IOException("missing planted witness judgment: "+witness));
            }
        }
        System.out.println(label+" six\t"+sub+"\t"+found.getFirst().name()+"\tstatus="+status+"\tshown-read="+actual+"\trequires="+(expected ? "read failing result" : "not read; limit again")+"\t"+(actual==expected ? "PASS" : "red"));
        require(actual==expected,label+" planted read-back differs: "+sub+" "+name+" expected "+expected+" got "+actual);
        Files.writeString(k.records.resolve("K5-six.tsv"),label+"\t"+sub+"\t"+name+"\t"+expected+"\t"+actual+"\n",StandardOpenOption.CREATE,StandardOpenOption.APPEND);
    }
    void record() throws IOException {
        Files.writeString(k.records.resolve("plant"),plant+"\n");
        Files.writeString(k.records.resolve("P1-W"),plant.wrong().replacement());
        Files.writeString(k.records.resolve("P1-S"),plant.slow().replacement());
        Files.writeString(k.records.resolve("P2"),KPlants.P2); Files.writeString(k.records.resolve("P3"),KPlants.P3);
    }
    void complete() throws Exception {
        Path a=steps.tree("T-A-plus",k.base,k.a),b=steps.tree("T-B-plus",k.head,k.b);
        KPlants.apply(plant,a); KPlants.apply(plant,b); record();
        Path sa=steps.store("S-A-plus"),sb=steps.store("S-B-plus");
        var left=run("K5a",a,sa,null,false); var right=run("K5b",b,sb,null,false);
        for(var entry:left.entrySet()) steps.sameRows("K5b",calls(false).stream().filter(c -> c.suite().equals(entry.getKey())).findFirst().orElseThrow(),entry.getValue(),right.get(entry.getKey()));
        var delta=KStores.differences(sa,sb);
        if(!delta.isEmpty()) {
            Path again=steps.tree("T-A-plus-again",k.base,k.a),store=steps.store("S-A-plus-again"); KPlants.apply(plant,again);
            var own=run("K5a-again",again,store,null,false);
            for(var entry:left.entrySet()) steps.sameRows("K5b A-again",calls(false).stream().filter(c -> c.suite().equals(entry.getKey())).findFirst().orElseThrow(),entry.getValue(),own.get(entry.getKey()));
            var repeated=KStores.differences(sa,store);
            Files.write(k.records.resolve("K5b.differences"),delta.values().stream().map(Object::toString).toList());
            Files.write(k.records.resolve("K5b.A-again.differences"),repeated.values().stream().map(Object::toString).toList());
            require(KStores.sameNondeterminism(delta,repeated),"K5b differs beyond A's same-entry/same-lines nondeterminism");
        }
        Path sc=steps.root.resolve("S-plus-copy"); K0.copy(sa,sc); steps.stores.add(sc);
        run("K5c",b,sc,null,false); steps.equal("K5c",sa,sc);
        Path below=steps.root.resolve("S-plus-below"),upper=steps.store("S-plus-up"); K0.copy(sa,below); steps.stores.add(below);
        var before=StoreWalk.walk(below,false); run("K5d",b,upper,below,true); steps.empty("K5d",upper);
        System.out.println("K5d upper walk\t"+StoreWalk.walk(upper,false));
        require(before.equals(StoreWalk.walk(below,false)),"K5d changed its lower store");
        System.out.println("K5: whole-store comparisons and six-result read-back pass");
    }
}
