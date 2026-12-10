import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.zip.GZIPInputStream;

/**
 * The thirty-first note's probe (architect, 2026-10-17). Compiled beside the head's mutation/ classes; never part of K.
 * Part 1: K5's planted lines in every kept record, read by the head's K5.unplantedFailure and by the note's accounting
 * (a prototype here, `account`), and N55's failingPlantLimit. Part 2: planted copies of K5a's kept lines 1 and 2 and of
 * the method-form stand-in. Part 3: Б2's other readers (the domain line, HotSpot's lines, the fresh lines) on every kept
 * full K (d) record. Every file read is copied into the scratch first; nothing in the checkout is written.
 */
public final class N31Probe {
    static Path repo,scratch; static K5 k5; static KPlants.Plant plant;

    // ---- The note's accounting, as the builder is to build it in K5.unplantedFailure's report branch. ----
    static long field(String value,String name) throws IOException {
        for(String word:value.split("\t")) if(word.startsWith(name+"=")) return KRows.number(word.substring(name.length()+1));
        return -1;
    }
    static long summary(String suite,KRows.Report report) throws IOException {
        var pattern=suite.equals("diff") ? KRows.DIFF_DETAILS : KRows.CONF_DETAILS; long found=-1;
        for(String total:report.totals()) { var m=pattern.matcher(total); if(m.matches()) {
            if(found>=0) throw new IOException("two detailed totals");
            found=Math.addExact(Math.addExact(KRows.number(m.group(1)),KRows.number(m.group(2))),KRows.number(m.group(3))); } }
        if(found<0) throw new IOException("no detailed totals");
        return found;
    }
    static String unit(String method) { return method.substring(method.lastIndexOf(" (")+2,method.length()-1); }
    static void account(String label,String suite,KSteps.Outcome outcome,boolean rerun) throws IOException {
        if(!suite.equals("conformance") && !suite.equals("diff")) { k5.unplantedFailure(label,suite,outcome,rerun); return; }
        var report=outcome.report();
        if(report==null) throw new IOException(label+" planted line has no report: "+suite);
        // First pass: the report's structure. Each limit is held once, by a result row or by a unit row's remainder.
        var units=new TreeMap<String,Long>(); var details=new TreeMap<String,Long>(); long held=0;
        for(var row:report.rows().entrySet()) {
            long timeouts=K5.count(row.getValue(),"timeouts");
            if(suite.equals("diff") && field(row.getValue(),"methods")>=0) { units.put(row.getKey(),timeouts); held=Math.addExact(held,timeouts); }
            else if(row.getKey().startsWith("detail:")) details.merge(unit(row.getKey()),timeouts,Math::addExact);
            else held=Math.addExact(held,timeouts);
        }
        for(String u:details.keySet()) if(!units.containsKey(u)) throw new IOException(label+" detail rows without their unit row: "+u);
        for(var u:units.entrySet()) if(u.getValue()<details.getOrDefault(u.getKey(),0L))
            throw new IOException(label+" unit row holds fewer limits than its detail rows: "+u.getKey());
        long total=summary(suite,report);
        if(held!=total) throw new IOException(label+" report rows hold "+held+" limits/crashes, its totals "+total+": "+suite);
        // Second pass: the judgments. A crash anywhere; each result by its name; each unit's remainder, never exempt.
        if(report.crashes()>0) KSteps.ownFailure(label+" own K5 result crashed: "+suite+" "+outcome.directory(),rerun);
        for(var row:report.rows().entrySet()) {
            String name=row.getKey(); long timeouts=K5.count(row.getValue(),"timeouts");
            if(units.containsKey(name) && !name.startsWith("detail:")) {
                long rest=timeouts-details.getOrDefault(name,0L);
                if(rest>0) KSteps.ownFailure(label+" own K5 result reached its limit: "+suite+" unit "+name+": "+rest+" on methods with no row of their own "+outcome.directory(),rerun);
                continue;
            }
            String result=name.startsWith("detail:") ? name.substring(7) : name;
            boolean intended=suite.equals("conformance") ? result.equals(plant.sOp()) : result.startsWith(plant.slowMethod()+" (");
            boolean n55=suite.equals("conformance") ? result.equals(plant.wOp()) : result.startsWith(plant.wrongMethod()+" (");
            if(!intended && !n55 && timeouts>0) KSteps.ownFailure(label+" own K5 result reached its limit: "+suite+" "+name+" "+outcome.directory(),rerun);
        }
    }

    // ---- Readings ----
    interface Check { void run() throws Exception; }
    static String outcome(Check check) {
        try { check.run(); return "pass"; }
        catch(KSteps.Inconclusive e) { return "INCONCLUSIVE"; }
        catch(KSteps.Red e) { return "RED"; }
        catch(Exception e) { return "STOP("+e.getMessage().replaceAll("/var/tmp/[^ ]*","<p>").replaceAll(" +$","")+")"; }
    }
    static String why(Check check) {
        try { check.run(); return ""; } catch(Exception e) { return e.getMessage().replaceAll("/var/tmp/[^ ]*","<p>").replaceAll(" +$",""); }
    }
    static Path copy(Path from,Path to) throws IOException {
        Files.createDirectories(to.getParent());
        if(from.getFileName().toString().endsWith(".gz")) try(var in=new GZIPInputStream(Files.newInputStream(from))) { Files.copy(in,to); }
        else Files.copy(from,to);
        return to;
    }
    static String suite(Path stdout) throws IOException {
        String first; try(var in=Files.newBufferedReader(stdout)) { first=in.readLine(); }
        if(first==null) return "?";
        if(first.startsWith("conformance, profile")) return "conformance";
        if(first.startsWith("diff, profile")) return "diff";
        if(first.startsWith("evidence results:")) return "evidence";
        if(first.startsWith("compile memo:")) return "fixtures build";
        return "?";
    }
    static int planted=0;
    /** One kept line, copied, read as K5.run reads it (Ч's reading first, then the report). */
    static KSteps.Outcome line(String label,Path dir) throws Exception {
        Path to=scratch.resolve("lines").resolve(label.replace('/','_'));
        Path out=null,err=null;
        for(String name:List.of("stdout","stdout.gz")) if(Files.exists(dir.resolve(name))) out=copy(dir.resolve(name),to.resolve("stdout"));
        for(String name:List.of("stderr","stderr.gz")) if(Files.exists(dir.resolve(name))) err=copy(dir.resolve(name),to.resolve("stderr"));
        var reading=CodeCacheReading.read(label,out,err);
        String suite=suite(reading.stdout());
        KRows.Report report=null;
        if(suite.equals("conformance") || suite.equals("diff")) try(var in=Files.newBufferedReader(reading.stdout())) { report=KRows.read(suite,in); }
        return new KSteps.Outcome(1,report,null,null,to,reading);
    }
    static String form(KSteps.Outcome o) throws IOException {
        if(o.report()==null) return "-";
        long units=0,details=0,methods=0;
        for(var row:o.report().rows().entrySet()) {
            if(field(row.getValue(),"methods")>=0) units++; else if(row.getKey().startsWith("detail:")) details++; else methods++;
        }
        return units>0 ? "unit form: "+units+" unit rows, "+details+" detail rows" : methods+" result rows";
    }
    static void part1() throws Exception {
        System.out.println("# Part 1: every kept K5 line; head = K5.unplantedFailure at the head, note = the accounting, N55 = failingPlantLimit");
        Path data=repo.resolve("docs/notes/m5-mutdeep-f2-domain-data");
        for(String record:List.of("K-d-m5-f2-b23-K.uV1XsF4x","K-d-m5-f2-n24-K-first.MbmtvKfb","k5-sigma","k5-prepared"))
            for(String step:List.of("K5a","K5b","K5c","K5d")) {
                Path stepDir=data.resolve(record).resolve(step); if(!Files.isDirectory(stepDir)) continue;
                List<Path> dirs; try(var s=Files.list(stepDir)) { dirs=s.filter(p -> p.getFileName().toString().matches("line-[0-9]+")).sorted(Comparator.comparing(p -> Integer.parseInt(p.getFileName().toString().substring(5)))).toList(); }
                for(Path dir:dirs) {
                    String label=record+"/"+step+"/"+dir.getFileName();
                    var o=line(label,dir); String suite=suite(o.stdout());
                    if(suite.equals("fixtures build")) { System.out.println(label+"\t"+suite+"\t(no results: not read)"); continue; }
                    String head=outcome(() -> k5.unplantedFailure(label,suite,o,false));
                    String note=outcome(() -> account(label,suite,o,false));
                    String n55=outcome(() -> k5.failingPlantLimit(label,suite,o,false));
                    String sum=o.report()==null ? "" : "\ttotals "+summary(suite,o.report());
                    System.out.println(label+"\t"+suite+"\t"+form(o)+sum+"\thead "+head+"\tnote "+note+"\tN55 "+n55
                            +(head.equals("pass") ? "" : "\t[head: "+why(() -> k5.unplantedFailure(label,suite,o,false)).replace(label+" ","")+"]"));
                }
            }
    }
    /** A planted copy of a kept report: each edit replaces one exact line's text; the copy is read by KRows as K5 reads it. */
    static void plant(String name,KSteps.Outcome base,String suite,String expect,String... edits) throws Exception {
        String text=Files.readString(base.stdout());
        for(int i=0;i<edits.length;i+=2) {
            if(!text.contains(edits[i])) throw new IOException("plant "+name+": no such text: "+edits[i]);
            text=text.replace(edits[i],edits[i+1]);
        }
        Path dir=Files.createDirectories(scratch.resolve("plants").resolve("p"+(++planted)));
        Files.writeString(dir.resolve("stdout"),text); Files.copy(base.stderr(),dir.resolve("stderr"));
        KRows.Report report; try { report=KRows.read(suite,text); }
        catch(IOException e) { System.out.println(name+"\tKRows STOP: "+e.getMessage()); return; }
        var o=new KSteps.Outcome(1,report,null,null,dir);
        String head=outcome(() -> k5.unplantedFailure(name,suite,o,false));
        String first=outcome(() -> account(name,suite,o,false)),again=outcome(() -> account(name,suite,o,true));
        String n55=outcome(() -> k5.failingPlantLimit(name,suite,o,false));
        String note=first.equals(again) ? first : first+" then "+again;
        System.out.println(name+"\t"+suite+"\thead "+head+"\tnote "+note+" (rerun "+again+")\tN55 "+n55+"\trequired: "+expect
                +"\t"+(note.startsWith(expect) || first.startsWith("STOP") && expect.equals("STOP") ? "ok" : "BAD")
                +(first.startsWith("pass") ? "" : "\t["+why(() -> account(name,suite,o,false)).replace(name+" ","")+"]"));
    }
    static void part2() throws Exception {
        System.out.println("# Part 2: planted copies (required: the note's outcome on the first run; INCONCLUSIVE runs are RED on the rerun)");
        Path k5a=repo.resolve("docs/notes/m5-mutdeep-f2-domain-data/K-d-m5-f2-b23-K.uV1XsF4x/K5a");
        var diff=line("b23/K5a/line-2",k5a.resolve("line-2")); var conf=line("b23/K5a/line-1",k5a.resolve("line-1"));
        String sum="0 JVM timeout(s), 1 model timeout(s), 0 crash(es);";
        String unitK5="1        0         0      2117     12011  javac/review/M5-mutdeep-f2-K5/K5Plant";
        String unitGen="0        0         0      4629      1049  gen/javac/s1/c0000";
        String wDetail="fail              60        58        0        0         0      1814         6  mutation.k5.K5Plant#wrong(II)I";
        String genDetail="fail              60        15        0        0         0        19         2  gen.G0000#m2(I)J (gen/javac/s1/c0000)";
        plant("d0 as kept (the stop's input)",diff,"diff","pass");
        plant("d1 a timeout on a unit with no detail row",diff,"diff","INCONCLUSIVE",unitGen,unitGen.replaceFirst("^0","1"),sum,"0 JVM timeout(s), 2 model timeout(s), 0 crash(es);");
        plant("d2 a crash on a unit with no detail row",diff,"diff","INCONCLUSIVE",unitGen,unitGen.replaceFirst("^0","1"),sum,"0 JVM timeout(s), 1 model timeout(s), 1 crash(es);");
        plant("d3 the plant's unit over its exempted details",diff,"diff","INCONCLUSIVE",unitK5,unitK5.replaceFirst("^1","2"),sum,"0 JVM timeout(s), 2 model timeout(s), 0 crash(es);");
        plant("d4 an unplanted method's detail row with a timeout",diff,"diff","INCONCLUSIVE",unitGen,unitGen.replaceFirst("^0","1"),genDetail,genDetail.replace("15        0","15        1"),sum,"0 JVM timeout(s), 2 model timeout(s), 0 crash(es);");
        plant("d5 W's own limit (N55), detail and unit",diff,"diff","pass",wDetail,wDetail.replace("58        0","58        1"),unitK5,unitK5.replaceFirst("^1","2"),sum,"0 JVM timeout(s), 2 model timeout(s), 0 crash(es);");
        plant("d6 a unit row below its details",diff,"diff","STOP",unitK5,unitK5.replaceFirst("^1","0"),sum,"0 JVM timeout(s), 0 model timeout(s), 0 crash(es);");
        plant("d7 totals with a limit no row holds",diff,"diff","STOP",sum,"0 JVM timeout(s), 2 model timeout(s), 0 crash(es);");
        plant("d8 S's detail limit moved to a passing method of the unit (unit 1, details 0)",diff,"diff","INCONCLUSIVE","fail               1         1        1        0","fail               1         1        0        0");
        String csum="0 JVM timeout(s), 1 model timeout(s), 0 crash(es);";
        plant("c0 as kept",conf,"conformance","pass");
        plant("c1 W's operation limit (N55)",conf,"conformance","pass","ishl           fail            60        20        0","ishl           fail            60        20        1",csum,"0 JVM timeout(s), 2 model timeout(s), 0 crash(es);");
        plant("c2 totals with a limit no row holds",conf,"conformance","STOP",csum,"1 JVM timeout(s), 1 model timeout(s), 0 crash(es);");
        plant("c3 a crash on S's operation",conf,"conformance","INCONCLUSIVE","jdk_integer_bitcount fail             1         1        1","jdk_integer_bitcount fail             1         1        2",csum,"0 JVM timeout(s), 1 model timeout(s), 1 crash(es);");
        // The method form (at most 400 methods): KRuleCases' own diff stand-in.
        var cases=new KRuleCases(repo,Files.createDirectories(scratch.resolve("stand-in")),Path.of(System.getProperty("n31.classes")));
        var stand=cases.result("diff",-1,false);
        String ssum="0 JVM timeout(s), 1 model timeout(s), 0 crash(es);";
        plant("m0 the method-form stand-in as built",stand,"diff","pass");
        plant("m1 method form, an unplanted method with a timeout",stand,"diff","INCONCLUSIVE","2 method(s) in 1 unit(s): 0 pass, 2 fail","3 method(s) in 1 unit(s): 0 pass, 3 fail",
                "fail 1 1 1 0 0 0 12000 "+plant.slowMethod()+" (stand-in)\n","fail 1 1 1 0 0 0 12000 "+plant.slowMethod()+" (stand-in)\nfail 1 1 1 0 0 0 12000 Other#f()I (stand-in)\n",ssum,"0 JVM timeout(s), 2 model timeout(s), 0 crash(es);");
    }
    static void part3() throws Exception {
        System.out.println("# Part 3: Б2 (a) the domain line, (b) HotSpot's lines, sameLines from line 2, on every kept non-result line; (f) the fresh lines on every kept listing pair");
        Path data=repo.resolve("docs/notes/m5-mutdeep-f2-domain-data");
        var noJudgment=Set.of("exit","fixtures lint","coverage","licenses","jdk-closure");
        for(String record:List.of("K-d-m5-f2-b23-K.uV1XsF4x","K-d-m5-f2-n24-K-first.MbmtvKfb","K-d-m5-f2-ch-K-full.hKMJF0yK","K-d-m5-f2-ch-K-rerun.2kavm7Vm","K-d-m5-f2-K-full.D4cIHHgG","K-d-m5-f2-yusha-K-full.y78yBF22")) {
            Path r=data.resolve(record); var lines=new TreeMap<String,String>();
            try(var in=Files.newBufferedReader(r.resolve("stdout"))) {
                for(String text;(text=in.readLine())!=null;) { String[] f=text.split("\t",-1);
                    if(f.length==3 && f[0].matches("K[0-9][a-z-]* line [0-9]+") && noJudgment.contains(f[1])) lines.put(f[0],f[1]); }
            }
            int read=0,hot=0,compared=0,red=0; var forms=new TreeSet<String>(); var counters=new TreeSet<String>(); var problems=new ArrayList<String>();
            for(var e:lines.entrySet()) {
                String[] w=e.getKey().split(" "); Path dir=r.resolve(w[0]).resolve("line-"+w[2]);
                if(!Files.exists(dir.resolve("stderr.masked"))) { problems.add(e.getKey()+" no masked streams"); continue; }
                read++;
                String form=why(() -> KSteps.domainForm(e.getKey(),dir.resolve("stderr.masked")));
                if(!form.isEmpty()) problems.add(e.getKey()+" "+form);
                else forms.add(KSteps.domainForm(e.getKey(),dir.resolve("stderr.masked")));
                try(var in=Files.newBufferedReader(dir.resolve("stderr.masked"))) { String first=in.readLine();
                    var m=first==null ? null : KSteps.DOMAIN.matcher(first);
                    if(m!=null && m.matches()) for(String pair:m.group(2).split(", ")) counters.add(pair.substring(0,pair.indexOf('='))); }
                for(String s:List.of("stdout.masked","stderr.masked")) if(!outcome(() -> KSteps.hotspot(e.getKey(),dir.resolve(s),false)).equals("pass")) { hot++; problems.add(e.getKey()+" HotSpot "+s); }
                if(!w[0].equals("K1")) {
                    Path a=r.resolve("K1").resolve("line-"+w[2]);
                    if(!Files.exists(a.resolve("stderr.masked"))) continue;
                    compared++;
                    var call=new KSteps.Call(true,"",e.getValue(),List.of("<cli>"));
                    String c=outcome(() -> KSteps.compareRows("n31 "+e.getKey(),call,new KSteps.Outcome(0,null,null,null,a),new KSteps.Outcome(0,null,null,null,dir),false));
                    if(!c.equals("pass")) { red++; problems.add(e.getKey()+" against K1: "+c); }
                }
            }
            System.out.println(record+"\tnon-result lines read "+read+"\tdomain forms "+forms+"\tcounter keys "+counters+"\tHotSpot lines "+hot+"\tcompared with K1 "+compared+", not passing "+red);
            for(String p:problems) System.out.println("    "+p);
            // (f): each kept listing pair, by its digest, read again by freshNames with the two dates.
            var sums=new TreeMap<String,String>();
            if(Files.exists(r.resolve("SHA256SUMS"))) for(String text:Files.readAllLines(r.resolve("SHA256SUMS"))) { String[] f=text.split("  ",2); if(f.length==2) sums.put(f[1],f[0]); }
            int pairs=0; var fresh=new TreeSet<String>(); var stops=new ArrayList<String>();
            for(String name:sums.keySet()) if(name.endsWith("-1700000000.listing")) {
                String other=name.replace("1700000000","1700000001"); if(!sums.containsKey(other)) continue;
                try {
                    var first=GateListing.retained(r.resolve(name),sums.get(name)); var second=GateListing.retained(r.resolve(other),sums.get(other));
                    fresh.addAll(GateListing.freshNames(first,second,"1700000000","1700000001")); pairs++;
                } catch(Exception x) { stops.add(name+": "+x.getMessage()); }
            }
            System.out.println("    fresh lines: "+pairs+" listing pairs, fresh "+fresh+(stops.isEmpty() ? "" : ", stops "+stops));
        }
    }
    public static void main(String[] args) {
        try {
            repo=Path.of(args[0]); scratch=Path.of(args[1]);
            var cases=new KRuleCases(repo,Files.createDirectories(scratch.resolve("checker")),Path.of(args[2]));
            System.setProperty("n31.classes",args[2]);
            k5=cases.checker; plant=k5.plant;
            System.out.println("plant: S op "+plant.sOp()+", W op "+plant.wOp()+", S method "+plant.slowMethod()+", W method "+plant.wrongMethod());
            String part=args.length>3 ? args[3] : "all";
            if(part.equals("all") || part.equals("1")) part1();
            if(part.equals("all") || part.equals("2")) part2();
            if(part.equals("all") || part.equals("3")) part3();
        } catch(Throwable e) { e.printStackTrace(); System.exit(2); }
    }
}
