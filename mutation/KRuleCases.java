import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Item 16's module stand-ins; no suite, git, fixture tree or domain is run. */
public final class KRuleCases {
    static final String SHA="a".repeat(64);
    final K5 checker;
    final Path scratch;
    final KPlants.Plant plant;
    final String domain;
    KRuleCases(Path repo,Path scratch,Path classes) throws Exception {
        this.scratch=scratch;
        domain=Files.readAllLines(repo.resolve("mutation/codecache-cases/b.stderr")).getFirst();
        Path denied=Files.createDirectory(scratch.resolve("denied"));
        Path owner=Files.createDirectory(scratch.resolve("owner"));
        require(Files.getFileStore(owner).equals(Files.getFileStore(denied)),"case's roots must share one file store");
        Path install=repo.resolve("frontend/cli/build/install/achates");
        var k=new K0(new String[]{repo.toString(),"stand-in","stand-in",install.toString(),install.toString(),owner.toString(),classes.toString(),System.getProperty("java.home"),denied.toString()});
        checker=new K5(new KSteps(k,null,false)); plant=checker.plant;
    }
    static void require(boolean condition,String detail) throws IOException { if(!condition) throw new IOException(detail); }
    static KReads.Judgment read(String suite,List<String> names,int changed,boolean shown) throws Exception {
        StringBuilder protocol=new StringBuilder();
        for(int i=0;i<names.size();i++) {
            boolean hit=i%2==0; if(i==changed) hit=shown;
            if(hit) protocol.append("mutation-read\t"+(i+1)+"\ttrue\t"+suite+"/aa/"+SHA+"\tbelow\t"+SHA+"\n");
            protocol.append("mutation-hit\tr"+(i+1)+"\t"+(i+1)+"\t"+suite+"\t"+names.get(i)+"\t"+hit+"\t"+SHA+"\n");
            protocol.append("mutation-unit\t"+suite+"\t"+names.get(i)+"\t"+(suite.equals("evidence") ? "error" : "fail")+"\tr"+(i+1)+"\n");
        }
        return KReads.read(protocol.toString(),suite,names.size());
    }
    KSteps.Outcome result(String suite,int changed,boolean shown) throws Exception {
        String report=null; List<String> names;
        if(suite.equals("conformance")) {
            names=List.of(plant.wOp(),plant.sOp());
            report="conformance, profile smoke\noperation result rows mismatch timeouts not run stop fail jvm ms model ms\n"+plant.wOp()+" fail 60 20 0 0 0 0 0\n"+plant.sOp()+" fail 1 1 1 0 0 0 12000\n2 operation(s) run, 2 failed\n0 JVM timeout(s), 1 model timeout(s), 0 crash(es); 0 JVM row(s) not run, 0 model row(s) not run; 0 JVM failure(s), 0 model failure(s) stopped batches\n";
        } else if(suite.equals("diff")) {
            names=List.of("stand-in|"+plant.wrongMethod(),"stand-in|"+plant.slowMethod());
            report="diff, profile smoke\nresult rows mismatch timeouts not run stop fail jvm ms model ms method (unit)\nfail 60 58 0 0 0 0 0 "+plant.wrongMethod()+" (stand-in)\nfail 1 1 1 0 0 0 12000 "+plant.slowMethod()+" (stand-in)\n2 method(s) in 1 unit(s): 0 pass, 2 fail, 0 not modeled, 0 error(s); 61 row(s), 59 mismatch(es); 0 memoized\n0 JVM timeout(s), 1 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches\n";
        } else names=List.of(plant.throwing().replace('.','/')+"|STATIC_WRITE",plant.sleeping().replace('.','/')+"|STATIC_WRITE");
        Path directory=Files.createTempDirectory(scratch,"result-");
        Files.writeString(directory.resolve("stdout"),report==null ? "K5 throwing witness\ndid not finish\n" : report);
        Files.writeString(directory.resolve("stderr"),"mutation-judged\tstand-in\tthrow\twitness "+plant.throwing()+": threw java.lang.IllegalStateException: K5 throwing witness\nmutation-judged\tstand-in\tsleep\twitness "+plant.sleeping()+": did not finish in 20 s\n");
        return new KSteps.Outcome(1,report==null ? null : KRows.read(suite,report),null,read(suite,names,changed,shown),directory);
    }
    Map<String,KSteps.Outcome> outcomes() throws Exception {
        var map=new LinkedHashMap<String,KSteps.Outcome>();
        for(String suite:List.of("conformance","diff","evidence")) map.put(suite,result(suite,-1,false));
        return map;
    }
    String b2UnitReport() {
        return "diff, profile smoke\nmethods pass rows mismatch timeouts not run stop fail jvm ms model ms unit\n"
                +"2 0 61 59 1 0 0 0 12000 plant-unit\n1 1 1 0 0 0 0 0 0 passing-unit\n"
                +"fail 60 58 0 0 0 0 0 "+plant.wrongMethod()+" (plant-unit)\n"
                +"fail 1 1 1 0 0 0 12000 "+plant.slowMethod()+" (plant-unit)\n"
                +"3 method(s) in 2 unit(s): 1 pass, 2 fail, 0 not modeled, 0 error(s); 62 row(s), 59 mismatch(es); 0 memoized\n"
                +"0 JVM timeout(s), 1 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches\n";
    }
    KSteps.Outcome b2Report(String suite,String text) throws IOException {
        return new KSteps.Outcome(1,KRows.read(suite,text),null,null,scratch);
    }
    void p35() throws Exception {
        checker.six("stand-in",outcomes(),true);
        for(String suite:List.of("conformance","diff","evidence")) for(int index=0;index<2;index++) {
            var map=outcomes(); map.put(suite,result(suite,index,index==1));
            boolean red=false;
            try { checker.six("stand-in",map,true); }
            catch(KSteps.Red e) { require(e.getMessage().contains("planted read-back differs"),e.toString()); red=true; }
            require(red,"P35 plant passed: "+suite+" "+index);
        }
    }
    void sigma1() throws Exception {
        for(var call:checker.calls(true)) if(call.suite().equals("diff")) {
            require(!call.words().contains("--stop-at-first-mismatch"),"K5d carries the stop");
            require(call.words().contains("--cache-below"),"K5d lacks the lower");
            require(call.words().get(call.words().indexOf("--jobs")+1).equals("1"),"K5d moved its jobs");
        }
        require(RunCatalog.mutantDiff(List.of()).contains("--stop-at-first-mismatch"),"K3 lost its stop");
    }
    KSteps.Outcome reading(String name,int exit,String out,String err) throws Exception {
        Path owner=Files.createDirectory(scratch.resolve(name)),tree=scratch.resolve(name+"-tree"),store=scratch.resolve(name+"-store");
        Files.writeString(owner.resolve("stdout"),out.replace("TREE",tree.toString()).replace("STORE",store.toString()).replace("OWNER",owner.toString()));
        Files.writeString(owner.resolve("stderr"),domain+"\n"+err.replace("TREE",tree.toString()).replace("STORE",store.toString()).replace("OWNER",owner.toString()));
        KSteps.mask(owner.resolve("stdout"),tree,store,owner); KSteps.mask(owner.resolve("stderr"),tree,store,owner);
        return new KSteps.Outcome(exit,null,null,null,owner);
    }
    void sha() throws Exception {
        var steps=checker.steps;
        // (ш0): module stand-ins for the five non-result commands, with their own places.
        for(String suite:List.of("fixtures lint","coverage","licenses","jdk-closure","exit")) {
            var call=new KSteps.Call(true,"",suite,List.of("<cli>",suite));
            var a=reading("a-"+suite.replace(' ','-'),0,"TREE/frontend/cli/build/install/achates STORE OWNER/home OWNER/tmp\n765 of 765 met\n","");
            var b=reading("b-"+suite.replace(' ','-'),0,"TREE/frontend/cli/build/install/achates STORE OWNER/home OWNER/tmp\n765 of 765 met\n","");
            require(KSteps.noJudgment(call),"non-result command missing: "+suite);
            steps.sameRows("ш0",call,a,b);
            if(!suite.equals("coverage")) continue;
            // (ш1), (ш2), (ш5): missing outputs after F, both usage errors, and no build.
            for(String name:List.of("ш1","ш2","ш5")) {
                var missing=reading(name,2,"",name.equals("ш2") ? "Unknown option: --no-such-option\n" : "no build output at TREE/build/fixtures\n");
                boolean stopped=false;
                try { steps.sameRows(name,call,missing,missing); }
                catch(KSteps.Red e) { throw new IOException("undecided reading compared: "+name,e); }
                catch(IOException e) { stopped=e.getMessage().contains("undecided command"); }
                require(stopped,name+" did not stop before equality");
            }
            for(int exit:List.of(-1,3,137)) {
                boolean stopped=false; try { KSteps.readingExit("ш3 exit domain",exit,scratch); } catch(IOException e) { stopped=true; }
                require(stopped,"other exit accepted: "+exit);
            }
            // (ш3): an earlier-table failure changes exit. (ш4): a current-table gap changes output alone.
            for(String name:List.of("ш3","ш4","stderr","extra-line")) {
                var changed=reading(name.equals("stderr") ? "stderr-reading" : name,name.equals("ш3") ? 1 : 0,
                        "TREE/frontend/cli/build/install/achates STORE OWNER/home OWNER/tmp\n"+(name.equals("ш4") ? "765 of 766 met\n" : "765 of 765 met\n")+(name.equals("extra-line") ? "extra\n" : ""),name.equals("stderr") ? "changed\n" : "");
                boolean red=false; try { steps.sameRows(name,call,a,changed); }
                catch(KSteps.Red e) { red=e.getMessage().contains(name.equals("ш3") ? "exits differ" : "output differs at line"); }
                require(red,"changed reading passed: "+name);
            }
            var failA=reading("fail-a",1,"no requirement met\n",""); var failB=reading("fail-b",1,"no requirement met\n","");
            steps.sameRows("equal exit 1",call,failA,failB);
        }
        Path first=Files.createDirectory(scratch.resolve("first-tree")),second=Files.createDirectory(scratch.resolve("second-tree"));
        for(Path tree:List.of(first,second)) { Files.createDirectories(tree.resolve("build/fixtures/p")); Files.writeString(tree.resolve("build/fixtures/p/A.class"),"class bytes"); }
        var files=KSteps.fixtureFiles(first); KSteps.samePreparation("ш1′ baseline",files,KSteps.fixtureFiles(second));
        for(String change:List.of("bytes","missing","extra")) {
            Path file=second.resolve("build/fixtures/p/A.class"),extra=second.resolve("build/fixtures/p/B.class");
            Files.writeString(file,"class bytes"); Files.deleteIfExists(extra);
            switch(change) { case "bytes" -> Files.writeString(file,"other bytes"); case "missing" -> Files.delete(file); case "extra" -> Files.writeString(extra,"extra bytes"); }
            boolean red=false; try { KSteps.samePreparation("ш1′ "+change,files,KSteps.fixtureFiles(second)); }
            catch(KSteps.Red e) { red=e.getMessage().contains("p/"); }
            require(red,"preparation difference passed: "+change);
        }
        Path store=Files.createDirectory(scratch.resolve("preparation-store")); KSteps.requirePreparationEmpty("ш1′",store);
        Files.writeString(store.resolve("kept"),"entry"); boolean stopped=false;
        try { KSteps.requirePreparationEmpty("ш1′",store); } catch(IOException e) { stopped=e.getMessage().contains("kept store entries"); }
        require(stopped,"preparation kept an entry");
        // Ш5's ordinary step walks must still catch a non-result command's write.
        Path empty=Files.createDirectory(scratch.resolve("empty-result-store")); boolean red=false;
        try { steps.equal("Ш5",empty,store); } catch(KSteps.Red e) { red=true; }
        require(red,"non-result store write passed");
    }
    void n55() throws Exception {
        for(String suite:List.of("conformance","diff","evidence")) {
            var outcome=result(suite,-1,false);
            checker.failingPlantLimit("stand-in",suite,outcome,false); // S's own limit is expected.
            KRows.Report report=outcome.report();
            if(report!=null) {
                String text=Files.readString(outcome.directory().resolve("stdout"));
                text=suite.equals("conformance") ? text.replace(plant.wOp()+" fail 60 20 0",plant.wOp()+" fail 60 20 1")
                        : text.replace("fail 60 58 0","fail 60 58 1");
                text=text.replace("1 model timeout(s)","2 model timeout(s)");
                report=KRows.read(suite,text);
            } else {
                Path stderr=outcome.directory().resolve("stderr");
                Files.writeString(stderr,Files.readString(stderr).replace("threw java.lang.IllegalStateException: K5 throwing witness","did not finish in 20 s"));
            }
            var limited=new KSteps.Outcome(1,report,null,outcome.reads(),outcome.directory());
            boolean first=false,second=false;
            try { checker.failingPlantLimit("stand-in",suite,limited,false); } catch(KSteps.Inconclusive e) { first=true; }
            try { checker.failingPlantLimit("stand-in",suite,limited,true); } catch(KSteps.Red e) { second=true; }
            require(first && second,"N55 first/rerun classification differs: "+suite);
        }
        checker.failingPlantLimit("stand-in","fixtures build",new KSteps.Outcome(0,null,null,null,scratch),false);
    }
    void precheck(Path repo,Path classes) throws Exception {
        var command=List.of(Path.of(System.getProperty("java.home"),"bin/java").toString(),"--class-path",classes+":"+repo.resolve("frontend/cli/build/install/achates/lib/*"),"achates.cli.KeyPrecheck",scratch.resolve("missing-root").toString(),scratch.resolve("upper").toString(),"quick");
        Path out=scratch.resolve("key.stdout"),err=scratch.resolve("key.stderr");
        int exit=new ProcessBuilder(command).directory(scratch.toFile()).redirectOutput(out.toFile()).redirectError(err.toFile()).start().waitFor();
        require(exit==2 && Files.readString(err).contains("STOP: key precheck:"),"first check's own throw did not stop: "+exit);
    }
    void pass() throws Exception {
        Path owner=Files.createDirectory(scratch.resolve("pass"));
        String report="conformance, profile smoke\noperation result rows mismatch timeouts not run stop fail jvm ms model ms\niadd pass 3 0 0 0 0 0 0\n1 operation(s) run, 0 failed\n0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 JVM row(s) not run, 0 model row(s) not run; 0 JVM failure(s), 0 model failure(s) stopped batches\nmutation-close\tconformance\tpass\t0\t1\t1\t0\t0\t\n";
        String protocol="mutation-read\t1\ttrue\tconformance/aa/"+SHA+"\tbelow\t"+SHA+"\nmutation-hit\tr1\t1\tconformance\tiadd\ttrue\t"+SHA+"\nmutation-unit\tconformance\tiadd\tpass\tr1\n";
        Path stdout=owner.resolve("stdout"),stderr=owner.resolve("stderr");
        Files.writeString(stdout,report); Files.writeString(stderr,protocol);
        KPass.judge("stand-in","conformance",0,owner,false);
        Files.writeString(stderr,protocol.substring(protocol.indexOf("mutation-hit")));
        boolean red=false;
        try { KPass.judge("stand-in","conformance",0,owner,false); }
        catch(IOException e) { require(e.getMessage().contains("computed or unattributed"),e.toString()); red=true; }
        require(red,"computed result passed the overlay pass");
        Files.writeString(stderr,protocol);
        String limited=report.replace("iadd pass 3 0 0","iadd fail 3 1 1").replace("run, 0 failed","run, 1 failed").replace("0 model timeout(s)","1 model timeout(s)");
        Files.writeString(stdout,limited);
        boolean inconclusive=false;
        try { KPass.judge("stand-in","conformance",1,owner,false); }
        catch(KSteps.Inconclusive e) { inconclusive=true; }
        require(inconclusive,"a first own limit was not inconclusive");
        red=false;
        try { KPass.judge("stand-in","conformance",1,owner,true); }
        catch(KSteps.Red e) { red=true; }
        require(red,"a rerun's own limit was not red");
        Files.writeString(stdout,report);
        // P42's four conditions in the case's own surroundings; no verdict reads any of them.
        Path surroundings=Files.createDirectory(scratch.resolve("surroundings"));
        for(String condition:List.of("leftover-store","leftover-scratch","stale-records","writers")) {
            Path outside=Files.createDirectory(surroundings.resolve(condition));
            Files.writeString(outside.resolve(SHA+".123"),"stale, never the pass's record");
            if(!condition.equals("writers")) KPass.judge("stand-in","conformance",0,owner,false);
            else {
                var start=new java.util.concurrent.CountDownLatch(3);
                var running=new java.util.concurrent.atomic.AtomicBoolean(true);
                var failure=new java.util.concurrent.atomic.AtomicReference<Throwable>();
                var threads=new ArrayList<Thread>();
                for(String place:List.of("tmp","scratch-sibling","S2-stand-in")) {
                    Path dir=Files.createDirectory(outside.resolve(place));
                    threads.add(Thread.ofPlatform().start(() -> {
                        try {
                            Files.writeString(dir.resolve(SHA+".123"),"unrelated"); start.countDown();
                            while(running.get()) Files.writeString(dir.resolve(SHA+".123"),"unrelated");
                        } catch(Exception e) { failure.compareAndSet(null,e); start.countDown(); }
                    }));
                }
                try { start.await(); KPass.judge("stand-in","conformance",0,owner,false); }
                finally { running.set(false); for(Thread thread:threads) thread.join(); }
                require(failure.get()==null,"stand-in writer failed: "+failure.get());
            }
        }
    }
    public static void main(String[] args) {
        try {
            if(args.length!=4) throw new IOException("K rule cases take checkout, case scratch, classes and kind");
            var cases=new KRuleCases(Path.of(args[0]),Path.of(args[1]),Path.of(args[2]));
            switch(args[3]) { case "b2" -> B2Cases.run(cases,Path.of(args[2])); case "ch" -> new CodeCacheCases(Path.of(args[0]),Path.of(args[1])).run(); case "p35" -> cases.p35(); case "sigma1" -> cases.sigma1(); case "sha" -> cases.sha(); case "n55" -> cases.n55(); case "precheck" -> cases.precheck(Path.of(args[0]),Path.of(args[2])); case "pass" -> cases.pass(); default -> throw new IOException("unknown case kind"); }
            System.out.println(args[3]+": PASS");
        } catch(Throwable e) { System.err.println("STOP: K rule cases: "+e); System.exit(2); }
    }
}
