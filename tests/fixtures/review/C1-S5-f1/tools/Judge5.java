import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.stream.*;

/**
 * C1-S5-f1 step 2: the runner's readings (mutation/RunCatalog.java, compiled beside this class, its statics set here as --self-test sets them)
 * of closing records made before any run, of a harness error's detail, and item 9's manifest reading on planted dump trees.
 *
 *   Judge5 <repo root> <scratch> [<real cases dir>]
 *
 * Part A, captured results constructed here, for diff and evidence: F1 (each refusal code) and F2 are caught by error with the part's
 * line; F3, F4 (a cli frame, a checked root, UncheckedIOException, an Error, an unknown type, no frame) are harness errors; a mixed run
 * (closing error) is a harness error whose detail names exactly the recorded error units, the first quoted whole, with evidence's
 * judged record only for that unit; records of another suite, on stdout, or with another field count are not units; no record means
 * the old evidence; changed 0 stays "no fixture part changed"; a rewrite's refusal before any run is a FAILED planting check
 * (ir-rewrite and lean-rewrite, each refusal code), with or without a closing; a closing whose counts do not add up is no judgement.
 * Part A', the real cases <real cases dir>/<name>.{exit,out,err,expect} that Parts5 wrote with the CLI's own code: judged the same way.
 * Part B, item 9 on planted trees: see the checks' names.
 */
public final class Judge5 {
    static int failed=0;
    static void check(String what,boolean ok) { System.out.println((ok ? "ok   " : "FAIL ")+what); if(!ok) failed++; }
    static RunCatalog.Result captured(int exit,String out,String err) { return RunCatalog.captured(exit,out,err); }
    static final String PART="tests/fixtures/java/p/A.java:1: ";
    static String unit(String kind,int i,String line,String status) { return "mutation-unit\t"+kind+"\tpart|"+i+"|"+line+"\t"+status+"\t\n"; }
    static String closing(String kind,String judgement,long units,long fail,long error) { return "mutation-close\t"+kind+"\t"+judgement+"\t1\t"+units+"\t0\t"+fail+"\t"+error+"\t\n"; }

    public static void main(String[] args) throws Exception {
        Path repo=Path.of(args[0]).toAbsolutePath(), scratch=Files.createDirectories(Path.of(args[1]).toAbsolutePath());
        RunCatalog.root=repo; RunCatalog.tier="quick";
        partA(); if(args.length>2) realCases(Path.of(args[2])); partB(scratch);
        System.out.println(failed==0 ? "Judge5: all ok" : "Judge5: "+failed+" FAIL");
        System.exit(failed==0 ? 0 : 1);
    }

    static void partA() {
        var own=new RunCatalog.Mutant("p","own","","java-patch","","","",null);
        var lift=new RunCatalog.Mutant("p","lift","","java-patch","","","",null);
        String internal=PART+"internal-error: javac: java.lang.IllegalStateException at achates.emit.Flow.emit: stop\n";
        for(String kind:List.of("diff","evidence")) {
            var suite=new RunCatalog.Suite(kind,kind.equals("diff") ? "quick" : "all");
            for(String code:List.of("ir-extract-failed","lean-emit-failed","manifest-failed")) {
                String line=PART+code+": javac: V-CST-1 internal-error at achates.cli.X: not-built\n";   // the words of the message do not count
                var r=captured(1,closing(kind,"fail",1,1,0),line+unit(kind,0,line.strip(),"fail"));
                var v=RunCatalog.judgePatch(own,List.of(suite),List.of(r),3,1);
                check(kind+" F1 "+code+": caught by error, the part's line, changed kept",v.status().equals("caught") && v.op().equals("error") && v.detail().equals(line.strip()) && v.changed()==3
                        && v.suite().equals(suite.label()) && RunCatalog.attempt(suite,"quick",r).detection().equals("error") && RunCatalog.attempt(suite,"quick",r).rows()==-1);
            }
            for(String frame:List.of("achates.emit.Flow.emit","achates.kotlin.Reader.<init>","achates.ir.Validator.lambda$check$0","achates.structure.Loops$Inner.walk")) {
                String line=PART+"internal-error: javac: java.lang.IllegalStateException at "+frame+": stop\n";
                var v=RunCatalog.judgePatch(own,List.of(suite),List.of(captured(1,closing(kind,"fail",1,1,0),line+unit(kind,0,line.strip(),"fail"))),1,1);
                check(kind+" F2 at "+frame+": caught by error",v.status().equals("caught") && v.op().equals("error") && v.detail().equals(line.strip()));
            }
            var f3=RunCatalog.judgePatch(own,List.of(suite),List.of(captured(1,closing(kind,"fail",1,1,0),internal.replace("achates.emit.","achates.own.")+unit(kind,0,"x","fail"))),1,1);
            check(kind+" F3 (the planted component's frame): harness error, F3 named",f3.status().equals("harness error") && f3.detail().startsWith("F3: "));
            var f2lift=RunCatalog.judgePatch(lift,List.of(suite),List.of(captured(1,closing(kind,"fail",1,1,0),internal.replace("achates.emit.","achates.own.")+unit(kind,0,"x","fail"))),1,1);
            check(kind+" the same frame under another component: F2, caught",f2lift.status().equals("caught"));
            for(String payload:List.of("java.lang.IllegalStateException at achates.cli.Check.run: m","java.io.IOException at achates.emit.Check.run: m","java.io.UncheckedIOException at achates.emit.Check.run: m",
                    "java.lang.OutOfMemoryError at achates.emit.Check.run: m","no.such.Type at achates.emit.Check.run: m","java.lang.IllegalStateException at none: m","java.lang.IllegalStateException at achates.emitter.Check.run: m")) {
                String line=PART+"internal-error: javac: "+payload+"\n";
                var v=RunCatalog.judgePatch(own,List.of(suite),List.of(captured(1,closing(kind,"fail",1,1,0),line+unit(kind,0,line.strip(),"fail"))),1,1);
                check(kind+" F4 "+payload.substring(0,payload.indexOf(' '))+" at "+payload.split(" ")[2]+" harness error",v.status().equals("harness error") && v.detail().startsWith("F4: "));
            }
            // the mixed run: a refusal beside a not-built part and a method unit the harness failed; the CLI closes error.
            String refusal=PART+"ir-extract-failed: javac: V-CST-1", notBuilt="tests/fixtures/java/p/B.java:1: not-built: javac: no build output at /x", method="javac/java/p/A|p.A#f()I";
            String records=refusal+"\n"+notBuilt+"\n"+unit(kind,0,refusal,"fail")+"mutation-unit\t"+kind+"\t"+method+"\terror\tr1\n"+unit(kind,1,notBuilt,"error")
                    +"mutation-unit\tother\tpart|2|"+notBuilt+"\terror\t\n"+"mutation-unit\t"+kind+"\tpart|3|x\terror\n"+"mutation-unit\t"+kind+"\tpart|4|x\terror\t\textra\n"
                    +"mutation-judged\tpart|0|"+refusal+"\t\tJudged[x]\n"+"mutation-judged\tjavac/java/p/A\tp.A#g()I\tJudged[other method]\n"+"mutation-judged\tjavac/java/p/A\tp.A#f()I\tJudged[checks=[could not run]]\n"
                    +"mutation-judged\tjavac/java/p/A\tp.A#f()I\tJudged[a second record of the same method]\n"+"STALE last line\n";
            var mixed=captured(1,"mutation-unit\t"+kind+"\tpart|5|on-stdout\terror\t\n"+closing(kind,"error",3,1,2),records);
            var v=RunCatalog.judgePatch(own,List.of(suite),List.of(mixed),1,1);
            String first="mutation-unit\t"+kind+"\t"+method+"\terror\tr1", want="2 of 3 units in error; first: "+first;
            check(kind+" mixed run: harness error naming only the recorded units ("+want.substring(0,30)+"…)",v.status().equals("harness error") && v.detail().startsWith(want)
                    && !v.detail().contains("part|1|") && !v.detail().contains("part|2|") && !v.detail().contains("part|3|") && !v.detail().contains("part|4|") && !v.detail().contains("on-stdout") && !v.detail().contains("STALE"));
            check(kind+" mixed run: evidence appends the first error unit's first judged record, diff none",kind.equals("evidence") ? v.detail().equals(want+"; mutation-judged\tjavac/java/p/A\tp.A#f()I\tJudged[checks=[could not run]]") : v.detail().equals(want));
            var partFirst=captured(1,closing(kind,"error",2,1,1),unit(kind,0,refusal,"fail")+unit(kind,1,notBuilt,"error")+"mutation-judged\tpart|1|"+notBuilt+"\t\tJudged[x]\n");
            check(kind+" a before-run part as the first error unit: no judged record is appended (none has one)",RunCatalog.harnessUnits(kind,partFirst).equals("1 of 2 units in error; first: "+unit(kind,1,notBuilt,"error").replace("\n","")));
            check(kind+" mixed run: attempt detection error",RunCatalog.attempt(suite,"quick",mixed).detection().equals("error"));
            var none=captured(1,closing(kind,"error",1,0,1),notBuilt+"\n");
            check(kind+" closing error with no records: the old evidence, no unit invented",RunCatalog.harnessUnits(kind,none)==null && RunCatalog.commandEvidence(suite.label(),none).equals(suite.label()+", exit 1: "+notBuilt));
            var onlyFail=captured(1,closing(kind,"error",1,0,1),unit(kind,0,"x","fail"));
            check(kind+" closing error whose units are all fail: no unit named",RunCatalog.harnessUnits(kind,onlyFail)==null);
            var zero=RunCatalog.judgePatch(own,List.of(suite),List.of(captured(1,closing(kind,"fail",1,1,0),refusal+"\n"+unit(kind,0,refusal,"fail"))),0,1);
            check(kind+" changed 0 with a refusal: harness error (no fixture part changed)",zero.status().equals("harness error") && zero.detail().startsWith("a suite fails and no fixture part changed"));
            var bad=RunCatalog.judgePatch(own,List.of(suite),List.of(captured(1,closing(kind,"fail",2,1,1),refusal+"\n"+unit(kind,0,refusal,"fail"))),1,1);
            check(kind+" a fail closing with an error count: no judgement, harness error",bad.status().equals("harness error"));
            var noClose=RunCatalog.judgePatch(own,List.of(suite),List.of(captured(1,"",refusal+"\n")),1,1);
            check(kind+" no closing at all (main's bytes): harness error, as before",noClose.status().equals("harness error"));
            var pass=RunCatalog.judgePatch(own,List.of(suite),List.of(captured(0,"mutation-close\t"+kind+"\tpass\t0\t1\t1\t0\t0\t\n","")),1,1);
            check(kind+" a pass closing: survived, untouched",pass.status().equals("survived"));
        }
        for(String kind:List.of("ir-rewrite","lean-rewrite")) for(String code:List.of("ir-extract-failed","lean-emit-failed","manifest-failed")) {
            var m=new RunCatalog.Mutant("rw","lift","",kind,"","","","plant");
            String line=PART+code+": javac: refused\n";
            for(String out:List.of(closing("diff","fail",1,1,0),"")) {
                var v=RunCatalog.judge(m,new RunCatalog.Suite("diff","quick"),captured(1,out,line+unit("diff",0,line.strip(),"fail")),new RunCatalog.Matched("plant",1,1,1,0),1);
                check(kind+" "+code+(out.isEmpty() ? " without" : " with")+" a closing: harness error, FAILED planting",v.status().equals("harness error") && RunCatalog.plantingFailed(v));
            }
        }
    }

    static void realCases(Path dir) throws IOException {
        try(Stream<Path> files=Files.list(dir)) {
            for(Path expect:files.filter(p -> p.toString().endsWith(".expect")).sorted().toList()) {
                String name=expect.getFileName().toString().replace(".expect","");
                String[] want=Files.readString(expect).strip().split("\t");   // kind, status, op or detail prefix
                int exit=Integer.parseInt(Files.readString(dir.resolve(name+".exit")).strip());
                String out=Files.readString(dir.resolve(name+".out")), err=Files.readString(dir.resolve(name+".err"));
                var suite=new RunCatalog.Suite(want[0],want[0].equals("diff") ? "quick" : "all");
                var v=RunCatalog.judgePatch(new RunCatalog.Mutant("real","own","","java-patch","","","",null),List.of(suite),List.of(captured(exit,out,err)),1,1);
                boolean named=!v.status().equals("harness error") || !v.detail().contains("first: ") || err.lines().anyMatch(l -> l.equals(v.detail().substring(v.detail().indexOf("first: ")+7).split("; mutation-judged")[0]));
                check("real "+name+": "+want[1]+(want.length>2 ? " "+want[2] : "")+" (got "+v.status()+" "+v.op()+")",v.status().equals(want[1]) && (want.length<3 || v.op().equals(want[2]) || v.detail().startsWith(want[2])) && named);
            }
        }
    }

    static void part(Path dir,String part,String ir,String manifest) throws IOException {
        Path a=dir.resolve(part+".ir.json"), b=dir.resolve(part+".manifest.json"); Files.createDirectories(a.getParent());
        if(ir!=null) Files.writeString(a,ir); else Files.deleteIfExists(a);
        if(manifest!=null) Files.writeString(b,manifest); else Files.deleteIfExists(b);
    }
    static void golden(Path snapshot,String part,String ir,String manifest) throws IOException {
        Path a=snapshot.resolve("tests/fixtures/expected/ir/"+part+".ir.json"), b=snapshot.resolve("tests/fixtures/expected/manifest/"+part+".manifest.json");
        Files.createDirectories(a.getParent()); Files.createDirectories(b.getParent());
        if(ir!=null) Files.writeString(a,ir); else Files.deleteIfExists(a);
        if(manifest!=null) Files.writeString(b,manifest); else Files.deleteIfExists(b);
    }
    static RunCatalog.Verdict read(RunCatalog.Verdict v,Path control,Path mutant) throws IOException { return RunCatalog.manifestVerdict(v,control,mutant); }

    static void partB(Path scratch) throws IOException {
        Path snapshot=Files.createDirectories(scratch.resolve("snapshot")), control=Files.createDirectories(scratch.resolve("control")), mutant=Files.createDirectories(scratch.resolve("mutant"));
        RunCatalog.root=snapshot;
        var m=new RunCatalog.Mutant("mf","own","","java-patch","","","",null);
        var suite=new RunCatalog.Suite("diff","quick");
        var pass=captured(0,"mutation-close\tdiff\tpass\t0\t1\t1\t0\t0\t\n","");
        var survived=RunCatalog.judgePatch(m,List.of(suite),List.of(pass),7,2.5).withAttempts(List.of(RunCatalog.attempt(suite,"quick",pass)));
        check("B0 the suites passing with changed 7: survived",survived.status().equals("survived") && survived.changed()==7);
        String P="javac/java/p/A", doc="{\"doc\":1}\n", man="{\"m\":1}\n";
        golden(snapshot,P,doc,man); part(control,P,doc,man); part(mutant,P,doc,man);
        check("B1 equal dumps: survived, the same verdict",read(survived,control,mutant)==survived);
        part(mutant,P,doc,"{\"m\":2}\n");
        var caught=read(survived,control,mutant);
        check("B2 equal document, manifest differs: caught, detection manifest, the part named with its count",caught.status().equals("caught") && caught.op().equals("manifest") && caught.suite().equals("manifest")
                && caught.detail().equals("1 part(s) with equal IR and a different manifest; first: "+P) && caught.changed()==7 && caught.seconds()==2.5 && caught.m()==m
                && caught.attempts().size()==2 && caught.attempts().get(0).equals(survived.attempts().get(0)) && caught.attempts().get(1).suite().equals("manifest")
                && caught.attempts().get(1).detection().equals("manifest") && caught.attempts().get(1).first().equals(P) && caught.attempts().get(1).rows()==-1);
        check("B3 the memo round trip keeps the manifest verdict",caught.equals(RunCatalog.decode(m,RunCatalog.encode(caught))));
        String json=RunCatalog.c1Json(List.of(caught),"PASS"), md=RunCatalog.c1Markdown(List.of(caught),"PASS");
        check("B4 the JSON and Markdown carry detection manifest under schema achates-mutation/1",json.contains("\"schema\":\"achates-mutation/1\"") && json.contains("\"detection\":\"manifest\"") && json.contains("\"rows_run\":null")
                && md.contains("| manifest |") && RunCatalog.rowLine(caught).contains("caught: manifest (changed 7)"));
        part(mutant,P,doc,"{\"m\":1}\r\n");
        check("B5 a manifest that differs by CRLF alone is a different manifest (bytes, no normalization): caught",read(survived,control,mutant).status().equals("caught"));
        part(mutant,P,"{\"doc\":1}\r\n","{\"m\":2}\n");
        check("B6 a document that differs by CRLF alone is not byte-equal: survived",read(survived,control,mutant)==survived);
        part(mutant,P,doc+"\n","{\"m\":2}\n");
        check("B7 a document with a trailing newline more: survived",read(survived,control,mutant)==survived);
        part(mutant,P,doc,null);
        check("B8 the manifest in the control's dump only: survived",read(survived,control,mutant)==survived);
        part(mutant,P,null,"{\"m\":2}\n");
        check("B9 the mutant's document missing: survived",read(survived,control,mutant)==survived);
        part(mutant,P,doc,"{\"m\":2}\n"); part(control,P,doc,null);
        check("B10 the control's manifest missing: not read",read(survived,control,mutant)==survived);
        part(control,P,null,man);
        check("B11 the control's document missing: the part is not enumerated",read(survived,control,mutant)==survived);
        part(control,P,doc,man);
        part(mutant,"javac/java/p/Only",doc,man); part(mutant,"javac/java/p/Only2",doc,"x");
        check("B12 a part in the mutant's dump only: not read",read(survived,control,mutant).detail().equals(caught.detail()));
        golden(snapshot,P,null,man);
        check("B13 the IR golden missing: not read",read(survived,control,mutant)==survived);
        golden(snapshot,P,doc,null);
        check("B14 the manifest golden missing: not read",read(survived,control,mutant)==survived);
        Files.createDirectory(snapshot.resolve("tests/fixtures/expected/manifest/"+P+".manifest.json"));
        check("B15 a directory at the manifest golden's path: not read, no error",read(survived,control,mutant)==survived);
        Files.delete(snapshot.resolve("tests/fixtures/expected/manifest/"+P+".manifest.json")); golden(snapshot,P,doc,man);
        golden(snapshot,P,doc+" ",man);
        check("B16 the control's document differs from its golden by a byte: not read",read(survived,control,mutant)==survived);
        golden(snapshot,P,doc,man+"\n");
        check("B17 the control's manifest differs from its golden by a byte: not read",read(survived,control,mutant)==survived);
        golden(snapshot,P,doc,man);
        for(Path other:List.of(control.resolve("tests/fixtures/expected"),mutant.resolve("tests/fixtures/expected"),scratch.resolve("command-root/tests/fixtures/expected"),scratch.resolve("scratch-root/tests/fixtures/expected"))) {
            Files.createDirectories(other.resolve("ir/javac/java/p")); Files.createDirectories(other.resolve("manifest/javac/java/p"));
            Files.writeString(other.resolve("ir/"+P+".ir.json"),"another tree"); Files.writeString(other.resolve("manifest/"+P+".manifest.json"),"another tree");
        }
        check("B18 goldens in the dumps, a command root or a scratch root change nothing",read(survived,control,mutant).detail().equals(caught.detail()));
        golden(snapshot,P,null,null);
        check("B19 with the snapshot's goldens gone, those other trees grant no premise",read(survived,control,mutant)==survived);
        golden(snapshot,P,doc,man);
        String G="gen/ecj/s1/c0000"; part(control,G,"same","before"); part(mutant,G,"same","after");
        check("B20 a generated chunk beside the part: the part named, count 1",read(survived,control,mutant).detail().equals(caught.detail()));
        part(mutant,P,doc,man);
        check("B21 the generated chunk alone: survived",read(survived,control,mutant)==survived);
        golden(snapshot,G,"same","before");
        check("B22 a generated chunk with goldens planted in the snapshot and the control equal to them: read (the rule is the goldens, not the name)",read(survived,control,mutant).detail().endsWith(G));
        golden(snapshot,G,null,null); part(control,G,null,null); part(mutant,G,null,null);
        String Q="ecj/java/p/A", AB="javac/java/p/AB";
        golden(snapshot,Q,doc,man); part(control,Q,doc,man); part(mutant,Q,doc,man); golden(snapshot,AB,doc,man); part(control,AB,doc,man); part(mutant,AB,doc,man);
        part(mutant,AB,doc,"moved");
        check("B23 a stem that is a prefix of another: only the moved one named",read(survived,control,mutant).detail().equals("1 part(s) with equal IR and a different manifest; first: "+AB));
        part(mutant,AB,doc,man); part(mutant,Q,doc,"moved");
        check("B24 one stem under two compilers, ecj moved: ecj named",read(survived,control,mutant).detail().endsWith(Q));
        part(mutant,P,doc,"moved");
        check("B25 both moved: count 2, first in name order (ecj before javac)",read(survived,control,mutant).detail().equals("2 part(s) with equal IR and a different manifest; first: "+Q));
        part(mutant,Q,doc,man); part(mutant,P,doc,man);
        Files.createDirectories(mutant.resolve(P)); Files.writeString(mutant.resolve(P).resolve("A.lean"),"changed module"); Files.createDirectories(control.resolve(P)); Files.writeString(control.resolve(P).resolve("A.lean"),"module");
        check("B26 a Lean module that differs with the document and manifest equal: survived",read(survived,control,mutant)==survived);
        Files.writeString(control.resolve("javac/java/p/Loose.manifest.json"),"m"); Files.writeString(mutant.resolve("javac/java/p/Loose.manifest.json"),"m2");
        check("B27 a manifest with no document in the control: not a part",read(survived,control,mutant)==survived);
        Files.writeString(control.resolve("javac/java/p/A.error"),"e"); Files.writeString(mutant.resolve("javac/java/p/A.error"),"e2");
        check("B28 an .error file that differs: not read",read(survived,control,mutant)==survived);
        part(mutant,P,doc,"moved");
        Path absent=scratch.resolve("absent");
        for(String status:RunCatalog.STATUSES) if(!status.equals("survived")) {
            var kept=new RunCatalog.Verdict(m,"—",status,"","",0,"",1,1,List.of());
            check("B29 status "+status+" is never read (no tree needed)",RunCatalog.manifestVerdict(kept,absent,absent)==kept);
        }
        for(int changed:new int[]{0,-1}) {
            var kept=new RunCatalog.Verdict(m,"—","survived","","",0,"",1,changed,List.of());
            check("B30 survived with changed "+changed+": not read",RunCatalog.manifestVerdict(kept,absent,absent)==kept);
        }
        for(String kind:List.of("replace-def","ir-rewrite","lean-rewrite")) {
            var other=new RunCatalog.Mutant("o","lift","",kind,"","","",kind.equals("replace-def") ? null : "plant");
            var kept=new RunCatalog.Verdict(other,"—","survived","","",0,"",1,1,List.of());
            check("B31 kind "+kind+": never read",RunCatalog.manifestVerdict(kept,absent,absent)==kept);
        }
        check("B32 the moved part is still caught after all that",read(survived,control,mutant).status().equals("caught"));
    }
}
