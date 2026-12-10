import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Б2's named module cases on stand-ins (third note, item 6). */
public final class B2Cases {
    static void require(boolean condition,String message) throws IOException { KRuleCases.require(condition,message); }
    static void run(KRuleCases cases,Path classes) throws Exception {
        Path scratch=cases.scratch;
        String domain=cases.domain;
        var call=new KSteps.Call(true,"","coverage",List.of("<cli>","coverage"));
        var a=cases.reading("b2-a",0,"765 of 765 met\n","");
        var b=cases.reading("b2-b",0,"765 of 765 met\n","");
        Path ae=KSteps.masked(a.stderr()),be=KSteps.masked(b.stderr());
        // (a): real helper runs, with a directory added beside the denied path.
        Path owner=scratch.resolve("owner"),denied=scratch.resolve("denied");
        for(int run=0;run<2;run++) {
            if(run==1) Files.createDirectory(scratch.resolve("host-directory"));
            Path out=owner.resolve("domain-"+run+".out"),err=owner.resolve("domain-"+run+".err");
            var target=NativeDomain.command(classes,owner,denied,List.of(denied),false,List.of("/usr/bin/true"));
            require(new ProcessBuilder(target).directory(owner.toFile()).redirectInput(new File("/dev/null")).redirectOutput(out.toFile()).redirectError(err.toFile()).start().waitFor()==0,"domain stand-in failed");
            Files.copy(err,run==0 ? ae : be,StandardCopyOption.REPLACE_EXISTING);
        }
        require(!Files.readString(ae).equals(Files.readString(be)),"directory did not change the host count");
        KSteps.compareRows("Б2a real",call,a,b,false);
        for(String host:List.of("read=99, ","withheld=2, ","unresolved=2, ","")) {
            Files.writeString(be,"domain: abi 6, {"+host+"write=2, write-file=1}; no TCP; abstract UNIX/signal scopes\n");
            Files.writeString(ae,domain+"\n");
            KSteps.compareRows("Б2a counters",call,a,b,false);
        }
        for(String changed:List.of(domain.replace("write=2","write=3")+"\n",domain+"\nchanged\n",domain.replace("abi 6","abi 7")+"\n",domain.replace("write-file=1","extra=1, write-file=1")+"\n")) {
            Files.writeString(be,changed); boolean red=false;
            try { KSteps.compareRows("Б2a changed",call,a,b,false); } catch(KSteps.Red e) { red=true; }
            require(red,"domain or later line change passed: "+changed);
        }
        for(boolean left:List.of(false,true)) for(String bad:List.of("","another first line\n")) {
            Files.writeString(ae,domain+"\n"); Files.writeString(be,domain+"\n");
            Files.writeString(left ? ae : be,bad); boolean stopped=false;
            try { KSteps.compareRows("Б2a first",call,a,b,false); }
            catch(KSteps.Red e) { throw new IOException("malformed first line was red",e); }
            catch(IOException e) { stopped=e.getMessage().contains("first line is not the domain helper's"); }
            require(stopped,"malformed first line passed: "+left+" "+bad);
        }
        // (b): both forms on either side, read before the differing text.
        for(boolean left:List.of(false,true)) for(String warning:List.of(System.getProperty("java.vm.name")+" warning: host pressure","[0.123s][warning][os,thread] host pressure","[0.123s][error][os] host pressure")) for(boolean rerun:List.of(false,true)) {
            Files.writeString(ae,domain+"\n"); Files.writeString(be,domain+"\n");
            Files.writeString(left ? ae : be,domain+"\n"+warning+"\n");
            boolean classified=false;
            try { KSteps.compareRows("Б2b",call,a,b,rerun); }
            catch(KSteps.Inconclusive e) { classified=!rerun && e.getMessage().contains("HotSpot host report"); }
            catch(KSteps.Red e) { classified=rerun && e.getMessage().contains("HotSpot host report"); }
            require(classified,"warning classification changed");
        }
        // (c): report rows for conformance/diff, judged evidence lines, no build report.
        for(String suite:List.of("conformance","diff","evidence")) {
            var outcome=cases.result(suite,-1,false); cases.checker.unplantedFailure("Б2c expected",suite,outcome,false);
            KRows.Report report=outcome.report();
            if(report!=null) {
                String text=Files.readString(outcome.stdout());
                text=suite.equals("conformance")
                        ? text.replace("2 operation(s) run, 2 failed","unplanted fail 1 1 1 0 0 0 0\n3 operation(s) run, 3 failed")
                        : text.replace("2 method(s) in 1 unit(s): 0 pass, 2 fail", "fail 1 1 1 0 0 0 0 Unplanted#f()I (stand-in)\n3 method(s) in 1 unit(s): 0 pass, 3 fail")
                                .replace("61 row(s), 59 mismatch(es)","62 row(s), 60 mismatch(es)");
                report=KRows.read(suite,text.replace("1 model timeout(s)","2 model timeout(s)"));
            } else Files.writeString(outcome.stderr(),"mutation-judged\tstand-in\tother\twitness Other#run: did not finish in 20 s\n");
            var limited=new KSteps.Outcome(1,report,null,outcome.reads(),outcome.directory());
            for(boolean rerun:List.of(false,true)) {
                boolean classified=false;
                try { cases.checker.unplantedFailure("Б2c",suite,limited,rerun); }
                catch(KSteps.Inconclusive e) { classified=!rerun; } catch(KSteps.Red e) { classified=rerun; }
                require(classified,"unplanted K5 limit passed: "+suite);
            }
            if(report!=null) {
                String text=Files.readString(outcome.stdout());
                report=KRows.read(suite,text.replace("1 model timeout(s), 0 crash(es)","0 model timeout(s), 1 crash(es)"));
            }
            else Files.writeString(outcome.stderr(),"mutation-judged\tstand-in\tother\tthe differential: fail; first: model {\"fail\":\"crash\"}\n");
            var crashed=new KSteps.Outcome(1,report,null,outcome.reads(),outcome.directory());
            for(boolean rerun:List.of(false,true)) {
                boolean classified=false;
                try { cases.checker.unplantedFailure("Б2c crash",suite,crashed,rerun); }
                catch(KSteps.Inconclusive e) { classified=!rerun; } catch(KSteps.Red e) { classified=rerun; }
                require(classified,"unplanted K5 crash passed: "+suite);
            }
        }
        cases.checker.unplantedFailure("Б2c build","fixtures build",new KSteps.Outcome(0,null,null,null,scratch),false);
        unitReports(cases);
        // (d): only a differing unclean entry is inconclusive; every rerun difference stops.
        var clean=new TreeMap<String,Map<String,Object>>();
        clean.put("mutant",Map.of("status","caught","attempts",List.of(Map.of("suite","diff:smoke","exit",1,"detection","oracle","first","one"))));
        for(String kind:List.of("clean","harness error","detection","exit")) {
            var changed=new TreeMap<String,Map<String,Object>>();
            changed.put("mutant",Map.of("status",kind.equals("harness error") ? kind : "caught","attempts",List.of(Map.of("suite","diff:smoke","exit",kind.equals("exit") ? 2 : 1,"detection",kind.equals("detection") ? "error" : "oracle","first","two"))));
            for(boolean rerun:List.of(false,true)) {
                boolean stopped=false;
                try { MutationAcceptance.compare(clean,changed,rerun); }
                catch(KSteps.Inconclusive e) { stopped=!rerun && !kind.equals("clean"); }
                catch(IOException e) { stopped=rerun || kind.equals("clean"); }
                require(stopped,"jobs difference classification changed: "+kind);
            }
        }
        MutationAcceptance.compare(clean,clean,false);
    }
    static void unitReports(KRuleCases cases) throws Exception {
        String base=cases.b2UnitReport();
        var outcome=cases.b2Report("diff",base);
        cases.checker.unplantedFailure("Б2c unit baseline","diff",outcome,false);
        cases.checker.failingPlantLimit("Б2c unit baseline","diff",outcome,false);
        String passing="1 1 1 0 0 0 0 0 0 passing-unit";
        String plant="2 0 61 59 1 0 0 0 12000 plant-unit";
        var variants=new LinkedHashMap<String,String>();
        String passingFails=base.replace("1 pass, 2 fail","0 pass, 3 fail").replace("62 row(s), 59 mismatch(es)","62 row(s), 60 mismatch(es)");
        variants.put("unit without detail",passingFails.replace(passing,"1 0 1 1 1 0 0 0 0 passing-unit").replace("1 model timeout(s)","2 model timeout(s)"));
        variants.put("unit crash",passingFails.replace(passing,"1 0 1 1 1 0 0 0 0 passing-unit").replace("0 crash(es)","1 crash(es)"));
        variants.put("plant unit remainder",base.replace(plant,"2 0 61 59 2 0 0 0 12000 plant-unit").replace("1 model timeout(s)","2 model timeout(s)"));
        variants.put("unplanted detail",passingFails.replace(passing,"1 0 1 1 1 0 0 0 0 passing-unit\nfail 1 1 1 0 0 0 0 Unplanted#f()I (passing-unit)").replace("1 model timeout(s)","2 model timeout(s)"));
        variants.put("S zero with unit limit",base.replace("fail 1 1 1 0 0 0 12000 "+cases.plant.slowMethod(),"fail 1 1 0 0 0 0 12000 "+cases.plant.slowMethod()));
        for(var variant:variants.entrySet()) for(boolean rerun:List.of(false,true)) {
            boolean classified=false;
            try { cases.checker.unplantedFailure("Б2c "+variant.getKey(),"diff",cases.b2Report("diff",variant.getValue()),rerun); }
            catch(KSteps.Inconclusive e) { classified=!rerun; } catch(KSteps.Red e) { classified=rerun; }
            require(classified,"unit report own failure passed: "+variant.getKey());
        }
        String wrong=base.replace(plant,"2 0 61 59 2 0 0 0 12000 plant-unit")
                .replace("fail 60 58 0","fail 60 58 1").replace("1 model timeout(s)","2 model timeout(s)");
        for(boolean rerun:List.of(false,true)) {
            outcome=cases.b2Report("diff",wrong);
            cases.checker.unplantedFailure("Б2c W unit","diff",outcome,rerun);
            boolean classified=false;
            try { cases.checker.failingPlantLimit("Б2c W unit","diff",outcome,rerun); }
            catch(KSteps.Inconclusive e) { classified=!rerun; } catch(KSteps.Red e) { classified=rerun; }
            require(classified,"W unit limit no longer N55's");
        }
        var malformed=new LinkedHashMap<String,String>();
        malformed.put("unit below details",base.replace(plant,"2 0 61 59 0 0 0 0 12000 plant-unit").replace("1 model timeout(s)","0 model timeout(s)"));
        malformed.put("totals without row",base.replace("1 model timeout(s)","2 model timeout(s)"));
        malformed.put("detail without unit",base.replace(" (plant-unit)"," (missing-unit)"));
        for(var variant:malformed.entrySet()) reportStop(cases,"diff",variant.getValue(),variant.getKey());
        String conf=Files.readString(cases.result("conformance",-1,false).stdout());
        reportStop(cases,"conformance",conf.replace("1 model timeout(s)","2 model timeout(s)"),"conformance totals without row");
    }
    static void reportStop(KRuleCases cases,String suite,String text,String name) throws Exception {
        var outcome=cases.b2Report(suite,text);
        for(boolean rerun:List.of(false,true)) {
            boolean stopped=false;
            try { cases.checker.unplantedFailure("Б2c "+name,suite,outcome,rerun); }
            catch(KSteps.Inconclusive | KSteps.Red e) { throw new IOException("structure was classified as host state: "+name,e); }
            catch(IOException e) { stopped=e.getMessage().contains("Б2c "+name) && e.getMessage().contains(suite) && e.getMessage().contains(cases.scratch.toString()); }
            require(stopped,"invalid report structure passed: "+name);
        }
    }
}
