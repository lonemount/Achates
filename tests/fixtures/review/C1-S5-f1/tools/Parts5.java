package achates.cli;

import achates.fixture.FixtureError;
import achates.verify.MemoCache;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.stream.*;

/**
 * C1-S5-f1 step 2, the CLI's side (against the install's jars, in the cli package): the before-any-run classifier and records, and real
 * `achates diff` / `achates evidence` runs on a scratch root. Writes each real run as <cases>/<name>.{exit,out,err,expect} for Judge5.
 *
 *   java -cp <drv>:<lib>/* achates.cli.Parts5 <scratch> <cases> plain      the classifier table; MutationRows.parts; not-built parts (both commands,
 *                                                                           with and without --mutation-rows); a built fixture whose helper class file is
 *                                                                           a directory (an IOException in the part's cause chain): no closing line
 *   java -Duser.home=<x> -cp ... achates.cli.Parts5 <scratch> <cases> guard  the lifter's guard refuses this JVM's argument (L38.4): a real refusal
 *                                                                           before any run, ir-extract-failed, closing fail
 *
 * Since C2-T2a (245e22d81, on main at e96c7de39; docs/mutation.md, "Failing suites also emit a `mutation-check` record"; plan/C2-tasks.md,
 * C2-T2a (e)) a `fail` part's unit record is followed by one record `mutation-check<TAB>suite<TAB>unit<TAB>golden` on the same stream, under the
 * flag only (frontend/cli's PartFailuresTest pins the form). The records this set expects are therefore exactly: each part's unit record in
 * order, and right after a `fail` unit its one check record; an `error` unit has none; nothing else (C2-T1t: the checks before it counted the
 * unit records as the stream's only lines, and were red on main from e96c7de39 behind a wrapper that lost this driver's exit).
 */
public final class Parts5 {
    static int failed=0;
    static void check(String what,boolean ok) { System.out.println((ok ? "ok   " : "FAIL ")+what); if(!ok) failed++; }
    static String escape(String text) { return text.replace("\\","\\\\").replace("\t","\\t").replace("\n","\\n"); }
    /** The records of one failed part under the flag, each with its line end: the unit record, and for a `fail` part its check record (C2-T2a). */
    static String records(String suite,String unit,String status) {
        return "mutation-unit\t"+suite+"\t"+escape(unit)+"\t"+status+"\t\n"+(status.equals("fail") ? "mutation-check\t"+suite+"\t"+escape(unit)+"\tgolden\n" : "");
    }
    static FixtureError error(String rule,String payload) { return new FixtureError("tests/fixtures/java/spec/A.java",1,rule,"javac: "+payload); }

    public static void main(String[] args) throws Exception {
        Path scratch=Files.createDirectories(Path.of(args[0]).toAbsolutePath()), cases=Files.createDirectories(Path.of(args[1]).toAbsolutePath());
        if(args[2].equals("plain")) { table(); composition(scratch); real(scratch,cases); } else guard(scratch,cases);
        System.out.println(failed==0 ? "Parts5 "+args[2]+": all ok" : "Parts5 "+args[2]+": "+failed+" FAIL");
        System.exit(failed==0 ? 0 : 1);
    }

    /** The classifier: the code and the recorded type and frame alone. */
    static void table() {
        Map<FixtureError,String> want=new LinkedHashMap<>();
        for(String code:List.of("ir-extract-failed","lean-emit-failed","manifest-failed")) {
            want.put(error(code,"not-built internal-failure java.io.IOException at achates.cli.X: harness"),"fail");   // words of the message
            want.put(error(code,""),"fail");
        }
        for(String c:List.of("ir","lift","structure","own","emit","kotlin")) {
            want.put(error("internal-error","java.lang.IllegalStateException at achates."+c+".Check.run: m"),"fail");
            want.put(error("internal-error","java.lang.RuntimeException at achates."+c+".Outer$Inner.lambda$run$0: m"),"fail");
            want.put(error("internal-error","java.lang.ArrayIndexOutOfBoundsException at achates."+c+".Check.<init>: Index 3"),"fail");
        }
        for(String payload:List.of("java.lang.IllegalStateException at achates.cli.Check.run: m","java.lang.IllegalStateException at achates.fixture.Check.run: m",
                "java.lang.IllegalStateException at achates.emitter.Check.run: m","java.lang.IllegalStateException at achates.emit: m","java.lang.IllegalStateException at none: m",
                "java.io.IOException at achates.emit.Check.run: m","java.io.UncheckedIOException at achates.emit.Check.run: m","java.lang.OutOfMemoryError at achates.emit.Check.run: m",
                "java.lang.StackOverflowError at achates.lift.Walk.walk: m","java.lang.InterruptedException at achates.emit.Check.run: m","no.such.Type at achates.emit.Check.run: m",
                "achates.lift.LiftFailure at achates.lift.World.index: m","java.lang.Object at achates.emit.Check.run: m","not a recorded shape achates.emit.Check.run",
                "java.lang.IllegalStateException at achates.emit.Check.run","java.lang.IllegalStateException  at achates.emit.Check.run: m"))
            want.put(error("internal-error",payload),"error");
        for(String code:List.of("not-built","internal-failure","future-code","")) want.put(error(code,"java.lang.IllegalStateException at achates.emit.Check.run: m"),"error");
        for(var e:want.entrySet()) check("status "+e.getValue()+" for "+e.getKey().rule()+": "+e.getKey().message().substring(7),PartFailures.status(e.getKey()).equals(e.getValue()));
        List<String> selector=List.of("no-primary-class","empty-entry","no-class","no-method","ambiguous-selector","bound-target","bound-range","object-input","witness-missing","witness-signature");
        for(String code:selector) { var e=error(code,"x"); check("unit selector| for "+code,PartFailures.unit(e,4).equals("selector|4|"+e) && PartFailures.status(e).equals("error")); }
        for(String code:List.of("ir-extract-failed","internal-error","not-built","internal-failure","future-code")) { var e=error(code,"x"); check("unit part| for "+code,PartFailures.unit(e,4).equals("part|4|"+e)); }
    }

    /** MutationRows.parts: one record per part in order, the closing with its counts and exit 1, on stdout last. */
    static void composition(Path scratch) throws IOException {
        var store=new MemoCache(scratch.resolve("cache"));
        List<FixtureError> parts=List.of(error("ir-extract-failed","a"),error("internal-error","java.lang.IllegalStateException at achates.own.C.r: b\tc\nd"),error("not-built","e"),error("no-class","f"));
        for(int n=1;n<=parts.size();n++) {
            var out=new StringWriter(); var err=new StringWriter();
            MutationRows.parts("diff",parts.subList(0,n),MutationHits.trace(store,new PrintWriter(err)),new PrintWriter(out));
            long fail=parts.subList(0,n).stream().filter(e -> PartFailures.status(e).equals("fail")).count(), harness=n-fail;
            check("parts "+n+": closing "+(harness>0 ? "error" : "fail")+" "+n+" units, "+fail+" fail, "+harness+" error, exit 1, on stdout alone",
                    out.toString().equals("mutation-close\tdiff\t"+(harness>0 ? "error" : "fail")+"\t1\t"+n+"\t0\t"+fail+"\t"+harness+"\t\n"));
            var want=new StringBuilder();
            for(int i=0;i<n;i++) want.append(records("diff",PartFailures.unit(parts.get(i),i),PartFailures.status(parts.get(i))));
            check("parts "+n+": "+n+" unit records in order, one line each, escaped, no results; after each fail unit its one check record (golden), "+fail+" in all; no other line",
                    err.toString().equals(want.toString()) && err.toString().lines().filter(l -> l.startsWith("mutation-unit\t")).count()==n
                    && err.toString().lines().filter(l -> l.startsWith("mutation-check\t")).count()==fail);
        }
    }

    static Path root(Path scratch) throws IOException {
        Path root=Files.createDirectories(scratch.resolve("root"));
        Files.createDirectories(root.resolve("lean")); Files.writeString(root.resolve("lean/lean-toolchain"),"unused\n");
        Path source=root.resolve("tests/fixtures/java/spec/Parts5A.java"); Files.createDirectories(source.getParent());
        Files.writeString(source,"""
                // achates-fixture
                // source: jvm-spec
                // feature: Parts5A
                // compilers: javac
                // milestone: M5
                // verdict: ACCEPT
                // evidence: diff+monitor
                package spec;
                public class Parts5A { public static int f(int x) { return Parts5B.g(x) + 1; } }
                class Parts5B { static int g(int x) { return x * 2; } }
                """);
        return root;
    }
    record Run(int exit,String out,String err) {}
    static Run run(Path root,String suite,boolean rows) {
        List<String> args=new ArrayList<>(List.of(suite,"--root",root.toString(),"--milestone","M5","--cache",root.resolve("cache").toString()));
        args.addAll(suite.equals("diff") ? List.of("--method","all","--generated","0") : List.of("--all"));
        if(rows) args.add("--mutation-rows");
        var out=new StringWriter(); var err=new StringWriter();
        var cli=Main.commandLine().setOut(new PrintWriter(out,true)).setErr(new PrintWriter(err,true));
        int exit=cli.execute(args.toArray(String[]::new));
        return new Run(exit,out.toString(),err.toString());
    }
    static void record(Path cases,String name,Run r,String expect) throws IOException {
        Files.writeString(cases.resolve(name+".exit"),r.exit()+"\n"); Files.writeString(cases.resolve(name+".out"),r.out()); Files.writeString(cases.resolve(name+".err"),r.err());
        Files.writeString(cases.resolve(name+".expect"),expect+"\n");
    }
    static String scrub(String text,Path root) { return text.replace(root.toString(),"<root>"); }

    static void real(Path scratch,Path cases) throws IOException {
        Path root=root(scratch);
        String part="tests/fixtures/java/spec/Parts5A.java:1: not-built: javac: no build output at "+root.resolve("build/fixtures/javac/java/spec/Parts5A")+" (run `achates fixtures build`)\n";
        for(String suite:List.of("diff","evidence")) {
            Run plain=run(root,suite,false), rows=run(root,suite,true);
            String old=part+"achates "+suite+": 1 error(s) before any run (run `achates fixtures build`)\n";
            check(suite+" not-built without the flag: exit 1, today's bytes, nothing on stdout",plain.exit()==1 && plain.out().isEmpty() && plain.err().equals(old));
            check(suite+" not-built with the flag: the same lines, one error unit, closing error",rows.exit()==1 && rows.out().equals("mutation-close\t"+suite+"\terror\t1\t1\t0\t0\t1\t\n")
                    && rows.err().equals(old+records(suite,"part|0|"+part.strip(),"error")) && !rows.err().contains("mutation-check"));
            record(cases,"notbuilt-"+suite,rows,suite+"\tharness error\t1 of 1 units in error; first: mutation-unit\t"+suite+"\tpart|0|");
        }
        var out=new StringWriter(); var err=new StringWriter();
        int built=Main.commandLine().setOut(new PrintWriter(out,true)).setErr(new PrintWriter(err,true)).execute("fixtures","build","--root",root.toString(),"--milestone","M5","--cache",root.resolve("cache").toString(),
                "--out",root.resolve("build/fixtures").toString(),root.resolve("tests/fixtures/java/spec/Parts5A.java").toString());
        check("fixtures build of the two-class fixture: exit 0",built==0);
        if(built!=0) { System.out.println(out+"\n"+err); return; }
        Path helper;
        try(Stream<Path> files=Files.walk(root.resolve("build/fixtures"))) { helper=files.filter(p -> p.getFileName().toString().equals("Parts5B.class")).findFirst().orElseThrow(); }
        Files.setPosixFilePermissions(helper,Set.of());   // an IOException when the lifter reads the class path: AccessDeniedException
        if(Files.isReadable(helper)) { System.out.println("skip the IOException plant: this user reads a mode-000 file (root)"); return; }
        for(String suite:List.of("diff","evidence")) {
            Run rows=run(root,suite,true), plain=run(root,suite,false);
            check(suite+" IOException in a part's cause chain, with the flag: exit not 0, no closing line, no unit record, no check record",rows.exit()!=0 && !rows.out().contains("mutation-close") && !rows.err().contains("mutation-unit") && !rows.err().contains("mutation-close")
                    && !rows.err().contains("mutation-check"));
            check(suite+" IOException: the same bytes without the flag",plain.exit()==rows.exit() && plain.out().equals(rows.out()) && plain.err().equals(rows.err()));
            System.out.println("   "+suite+" IOException run: exit "+rows.exit()+"; first lines: "+scrub(rows.err(),root).lines().limit(2).collect(Collectors.joining(" | ")));
            record(cases,"ioexception-"+suite,rows,suite+"\tharness error");
        }
    }

    /** This JVM was started with an argument the lifter's guard refuses: every extraction is a refusal, before any run. */
    static void guard(Path scratch,Path cases) throws IOException {
        Path root=root(scratch);
        var out=new StringWriter(); var err=new StringWriter();
        int built=Main.commandLine().setOut(new PrintWriter(out,true)).setErr(new PrintWriter(err,true)).execute("fixtures","build","--root",root.toString(),"--milestone","M5","--cache",root.resolve("cache").toString(),
                "--out",root.resolve("build/fixtures").toString(),root.resolve("tests/fixtures/java/spec/Parts5A.java").toString());
        check("fixtures build under the refused argument: exit 0 (the guard is the lifter's)",built==0);
        if(built!=0) { System.out.println(out+"\n"+err); return; }
        for(String suite:List.of("diff","evidence")) {
            Run rows=run(root,suite,true), plain=run(root,suite,false);
            String line=rows.err().lines().filter(l -> l.startsWith("tests/fixtures/java/spec/Parts5A.java:1: ")).findFirst().orElse("");
            check(suite+" a real refusal before any run: ir-extract-failed, the guard's words",line.startsWith("tests/fixtures/java/spec/Parts5A.java:1: ir-extract-failed: javac: ") && line.contains("refuses this JVM input argument"));
            check(suite+" with the flag: closing fail, 1 unit, 1 fail, 0 error; the unit record part|0| fail",rows.exit()==1 && rows.out().equals("mutation-close\t"+suite+"\tfail\t1\t1\t0\t1\t0\t\n")
                    && rows.err().lines().anyMatch(l -> l.equals("mutation-unit\t"+suite+"\tpart|0|"+line+"\tfail\t")));
            // the flag's records, whole: the unit record and right after it the fail unit's one check record (C2-T2a), no other `mutation-` line
            String records=rows.err().lines().filter(l -> l.startsWith("mutation-")).map(l -> l+"\n").collect(Collectors.joining());
            check(suite+" with the flag: its records are exactly the unit record and then that unit's check record (golden)",!line.isEmpty() && records.equals(records(suite,"part|0|"+line,"fail"))
                    && rows.err().endsWith(records));
            check(suite+" without the flag: nothing on stdout, the error lines alone, byte for byte the flag's run without its records",plain.exit()==1 && plain.out().isEmpty()
                    && !plain.err().contains("mutation-") && plain.err().equals(rows.err().lines().filter(l -> !l.startsWith("mutation-unit\t") && !l.startsWith("mutation-check\t")).collect(Collectors.joining("\n"))+"\n"));
            record(cases,"guard-"+suite,rows,suite+"\tcaught\terror");
        }
    }
}
