import java.io.*;
import java.nio.file.*;
import java.util.*;

/** (ч1)–(ч29): module cases on stand-ins, third note item 6. No product command starts. */
public final class CodeCacheCases {
    final Path scratch;
    final String original,err,baseline,block,report;
    final String domain;
    final KSteps.Call diff=new KSteps.Call(true,"","diff",List.of("<cli>","diff"));
    int sequence;
    CodeCacheCases(Path repo,Path scratch) throws IOException {
        this.scratch=scratch;
        Path data=repo.resolve("mutation/codecache-cases");
        original=Files.readString(data.resolve("b.stdout")); err=Files.readString(data.resolve("b.stderr")); baseline=Files.readString(data.resolve("a.stdout"));
        domain=err.substring(0,err.indexOf('\n'));
        int at=original.indexOf("diff, profile smoke\n");
        require(at>0,"verbatim record's report missing"); block=original.substring(0,at); report=original.substring(at);
    }
    static void require(boolean value,String message) throws IOException { if(!value) throw new IOException(message); }
    interface Action { void run() throws Exception; }
    static void failed(boolean filled,boolean rerun,Action action) throws Exception {
        try { action.run(); throw new IOException("case unexpectedly passed"); }
        catch(CodeCacheReading.Failure e) { require(filled && e.red==rerun && e.getMessage().contains("code cache filled"),e.toString()); }
        catch(KSteps.Red e) { require(!filled,"filled red escaped before fill reading: "+e); }
        catch(IOException e) { require(!filled && !e.getMessage().equals("case unexpectedly passed"),e.toString()); }
    }
    Path raw(String out,String error) throws IOException {
        Path owner=Files.createDirectory(scratch.resolve("ch-"+sequence++));
        Files.writeString(owner.resolve("stdout"),out); Files.writeString(owner.resolve("stderr"),error); return owner;
    }
    KSteps.Outcome read(KSteps.Call call,String out,String error,int exit,boolean rerun,KSteps.Outcome counterpart) throws Exception {
        Path owner=raw(out,error);
        var outcome=KSteps.readOutcome("ch",sequence,call,owner.resolve("tree"),owner.resolve("store"),owner,exit,false,false,false,rerun,counterpart);
        require(Files.readString(owner.resolve("stdout")).equals(out) && Files.readString(owner.resolve("stderr")).equals(error),"raw streams changed");
        return outcome;
    }
    KSteps.Outcome read(String out,String error) throws Exception { return read(diff,out,error,0,false,null); }
    void same(KSteps.Call call,KSteps.Outcome a,KSteps.Outcome b,boolean rerun) throws IOException { KSteps.compareRows("ch comparison",call,a,b,rerun); }
    void marked(String label,String out,String error,boolean filled) throws Exception {
        Path owner=raw(out,error); var reading=CodeCacheReading.read(label,owner.resolve("stdout"),owner.resolve("stderr"));
        require(reading.filled()==filled,"mark differs: "+label);
        require(reading.stdout().equals(owner.resolve("stdout")) && reading.stderr().equals(owner.resolve("stderr")),"altered block removed: "+label);
        for(boolean rerun:List.of(false,true)) failed(filled,rerun,() -> read(diff,out,error,0,rerun,null));
    }
    void tResult(Path file,int fills,boolean row) throws IOException {
        String uri=scratch.resolve("opened").toUri().toASCIIString();
        Files.writeString(file,"T-fill "+fills+"\nmodels: test-only 0, gate-only 0\n"+(row ? "RED\tred-other\t10\t10\topenat\t0\t3\t"+uri+"\t"+uri+"\t[stand-in]\n" : "")+"T: 1 worker roots; "+(row ? 1 : 0)+" red opens\n");
    }
    void run() throws Exception {
        var a=read(baseline,""); var b=read(original,err); same(diff,a,b,false); same(diff,a,b,true);
        require(b.reading().filled() && b.reading().numbers().equals("stdout=[1, 2, 3, 4, 5, 6] stderr=[2, 3]"),"ч1 missing line numbers");
        require(Files.readAllLines(b.reading().record()).stream().filter(l -> l.startsWith("stdout\t") || l.startsWith("stderr\t")).count()==8,"ч1 removed lines not recorded");
        System.out.println("ч1 PASS: verbatim K4 equals K1");
        int row=0; for(int line=0;line<3;line++) row=report.indexOf('\n',row)+1;
        same(diff,a,read(report.substring(0,row)+block+report.substring(row),err),false);
        System.out.println("ч2 PASS: between rows");
        same(diff,a,read(report+block,err),false);
        String close="mutation-close\tdiff\tpass\t0\t1\t1\t0\t0\t\n";
        Path after=raw(report+close+block,err);
        var reading=CodeCacheReading.read("ч3 after closing",after.resolve("stdout"),after.resolve("stderr"));
        require(KPass.closing(reading.stdout(),"diff",0)!=null && KSteps.closing(reading.stdout(),"diff",0)!=null,"ч3 closing reader failed");
        try(var input=Files.newBufferedReader(reading.stdout())) { require(KRows.read("diff",input).equals(a.report()),"ч3 report after closing differs"); }
        System.out.println("ч3 PASS: after last/closing line");
        var ls=block.lines().toList();
        marked("ч4",original.replace("size=49152Kb","size=49153Kb"),err,true);
        marked("ч5",String.join("\n",ls.subList(0,3))+"\n"+String.join("\n",ls.subList(4,6))+"\n"+report,err,true);
        marked("ч6",ls.get(1)+"\n"+ls.get(0)+"\n"+String.join("\n",ls.subList(2,6))+"\n"+report,err,true);
        marked("ч7",block+block+report,err,true);
        marked("ч8","prefix"+original,err,true);
        marked("ч9",ls.get(0)+"\n"+ls.get(1)+"\n"+report.lines().skip(2).findFirst().orElseThrow()+"\n"+String.join("\n",ls.subList(2,6))+"\n"+report,err,true);
        marked("ч10","CodeCache: something else\n"+report,"",false);
        marked("ч11",ls.getFirst()+"\n"+report,err,true);
        marked("ч12",original.replace("[8.785s][warning][codecache] Try","[8.786s][warning][codecache] Try"),err,true);
        System.out.println("ч4–ч12 PASS: altered blocks untouched; first inconclusive, rerun red; unfilled stop");
        String pair="OpenJDK 64-Bit Server VM warning: ";
        String split=pair+CodeCacheReading.MESSAGE+"\nmutation-unit\tdiff\tstand-in\tpass\t\n"+pair+CodeCacheReading.TRY+"\n";
        var splitOutcome=read(original,split); same(diff,a,splitOutcome,false);
        require(Files.readString(splitOutcome.stderr()).equals(split),"ч13 split pair changed");
        try(var input=Files.newBufferedReader(splitOutcome.stderr())) { require(KReads.read(input,"diff",1).allRead(),"ч13 passing protocol not read"); }
        same(diff,a,read(original,""),false);
        marked("ч15","[1.000s][warning][codecache] CodeHeap 'non-profiled nmethods' is full. Compiler has been disabled.\n"+report,"",false);
        var stderrOnly=read(report,CodeCacheReading.MESSAGE+"\n"); same(diff,a,stderrOnly,false);
        require(stderrOnly.reading().filled() && stderrOnly.stdout().equals(stderrOnly.directory().resolve("stdout")),"ч16 stderr-only mark/reading");
        System.out.println("ч13–ч16 PASS");
        var coverage=new KSteps.Call(true,"","coverage",List.of("<cli>","coverage"));
        var ca=read(coverage,"first\n765 of 765 met\n",domain+"\n",0,false,null);
        var cb=read(coverage,block+"first\n765 of 765 met\n",domain+"\n"+pair+CodeCacheReading.MESSAGE+"\n"+pair+CodeCacheReading.TRY+"\n",0,false,null);
        same(coverage,ca,cb,false); same(coverage,ca,cb,true);
        System.out.println("ч17 PASS: Ш2 equality");
        var exitOnly=new KSteps.Call(true,"","fixtures golden",List.of("<cli>","fixtures","golden"));
        read(exitOnly,block,"",0,false,null); System.out.println("ч18 PASS: exit only");
        String changed=report.replace("PitAddOverflowInt","DifferentUnit");
        for(boolean rerun:List.of(false,true)) {
            var changedB=read(diff,block+changed,err,0,rerun,null);
            failed(true,rerun,() -> same(diff,a,changedB,rerun));
            var unfilledB=read(changed,""); failed(true,rerun,() -> same(diff,b,unfilledB,rerun));
            failed(false,rerun,() -> same(diff,a,unfilledB,rerun));
            // A's filled baseline is considered before B's own reader can turn a failure red.
            failed(true,rerun,() -> read(diff,"not a report\n","",1,rerun,b));
            String error="diff, profile smoke\nresult rows mismatch timeouts not run stop fail jvm ms model ms method (unit)\nerror 0 0 0 0 0 0 0 F#f()I (F)\n1 method(s) in 1 unit(s): 0 pass, 0 fail, 0 not modeled, 1 error(s); 0 row(s), 0 mismatch(es); 0 memoized\n0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches\n";
            failed(true,rerun,() -> read(diff,block+error,"",1,rerun,null));
            var moved=read(coverage,block+"765 of 765 met\nfirst\n",domain+"\n",0,rerun,null);
            failed(true,rerun,() -> same(coverage,ca,moved,rerun));
            failed(true,rerun,() -> read(exitOnly,block,"",1,rerun,null));
        }
        System.out.println("ч19–ч23 PASS: first inconclusive; rerun red, Blockers");
        for(String variable:List.of("JAVA_OPTS","JAVA_TOOL_OPTIONS","JDK_JAVA_OPTIONS","_JAVA_OPTIONS")) {
            boolean stopped=false;
            try { new KPass(null,List.of(),false).complete(Map.of(variable,"")); } catch(IOException e) { stopped=e.getMessage().contains(variable); }
            require(stopped,"ч24 variable accepted: "+variable);
        }
        KPass.requireEnvironment(Map.of()); System.out.println("ч24 PASS: all four set variables stop before lines");
        Path log=Files.writeString(scratch.resolve("gradle.log"),CodeCacheReading.MESSAGE+"\nBUILD FAILED\n");
        for(boolean rerun:List.of(false,true)) failed(true,rerun,() -> GradleReading.check(log,false,rerun,"ч25"));
        require(GradleReading.check(log,true,false,"passing filled run")==1,"passing filled Gradle run failed");
        Path xml=Files.createDirectory(scratch.resolve("xml"));
        for(String field:List.of("failures","errors","skipped")) {
            Files.writeString(xml.resolve("TEST-standin.xml"),"<testsuite tests=\"1\" failures=\""+(field.equals("failures") ? 1 : 0)+"\" errors=\""+(field.equals("errors") ? 1 : 0)+"\" skipped=\""+(field.equals("skipped") ? 1 : 0)+"\"><testcase>"+(field.equals("skipped") ? "<skipped/>" : "")+"</testcase></testsuite>");
            failed(true,false,() -> GradleReading.checkTests(log,0,false,"ч25 "+field,List.of(xml)));
        }
        Files.writeString(log,"BUILD FAILED\n"); require(GradleReading.check(log,false,false,"ч26")==0,"unfilled failure reclassified");
        failed(false,false,() -> GradleReading.checkTests(log,1,false,"ч26",List.of(xml)));
        System.out.println("ч25–ч26 PASS: failed, erred and skipped Gradle outcomes");
        Path store=Files.createDirectory(scratch.resolve("series-store")),listing=scratch.resolve("listing"),base=scratch.resolve("base"),plant=scratch.resolve("plant"),expected=Files.writeString(scratch.resolve("expected"),"");
        CompareTestReads.list(store,listing);
        tResult(base,2,false); tResult(plant,0,false);
        for(boolean rerun:List.of(false,true)) failed(true,rerun,() -> CompareTestReads.check(base,listing,listing,plant,listing,listing,expected,rerun));
        tResult(base,0,true); tResult(plant,1,false);
        for(boolean rerun:List.of(false,true)) failed(true,rerun,() -> CompareTestReads.check(base,listing,listing,plant,listing,listing,expected,rerun));
        tResult(plant,1,true); require(CompareTestReads.check(base,listing,listing,plant,listing,listing,expected).isEmpty(),"ч29 exact filled plant failed");
        System.out.println("ч27–ч29 PASS: base unfilled, filled plant requires exact Z4");
    }
}
