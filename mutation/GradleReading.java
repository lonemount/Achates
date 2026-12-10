import java.io.*;
import java.nio.file.*;
import java.util.*;
import javax.xml.parsers.*;

/** Ч5's single reader, shared by T, the S driver and the forced I6 reader. No retry starts here. */
public final class GradleReading {
    public static void checkTests(Path log,int exit,boolean rerun,String label,List<Path> results) throws IOException {
        boolean passed=exit==0;
        Exception problem=null;
        try {
            var factory=DocumentBuilderFactory.newInstance();
            factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl",true);
            factory.setFeature("http://xml.org/sax/features/external-general-entities",false);
            factory.setFeature("http://xml.org/sax/features/external-parameter-entities",false);
            for(Path directory:results) {
                long here=0;
                try(var files=Files.list(directory)) {
                    for(Path file:files.filter(p -> p.getFileName().toString().startsWith("TEST-") && p.toString().endsWith(".xml")).sorted().toList()) {
                        var suite=factory.newDocumentBuilder().parse(file.toFile()).getDocumentElement();
                        long count=Long.parseLong(suite.getAttribute("tests")); here+=count;
                        for(String field:List.of("failures","errors","skipped")) passed&=Long.parseLong(suite.getAttribute(field))==0;
                        passed&=suite.getElementsByTagName("skipped").getLength()==0;
                    }
                }
                passed&=here>0;
            }
        } catch(Exception e) { passed=false; problem=e; }
        check(log,passed,rerun,label);
        if(!passed) throw new IOException("Gradle measurement did not pass: "+label+" exit="+exit,problem);
    }
    public static long check(Path log,boolean passed,boolean rerun,String label) throws IOException {
        long fills=CodeCacheReading.count(log);
        if(fills>0 && !passed) throw new CodeCacheReading.Failure(rerun,"code cache filled: "+label+"; Gradle run did not pass; log="+log
                +(rerun ? "; Blockers: C1-codecache, second occurrence" : "; start again from the beginning once"),null);
        return fills;
    }
    public static void main(String[] args) {
        try {
            if(args.length>=5 && args[0].equals("--tests")) {
                boolean rerun=args[args.length-1].equals("--rerun");
                var results=Arrays.stream(args,4,args.length-(rerun ? 1 : 0)).map(Path::of).toList();
                checkTests(Path.of(args[1]),Integer.parseInt(args[2]),rerun,args[3],results); return;
            }
            boolean rerun=args.length==4 && args[3].equals("--rerun");
            if(args.length!=3 && !rerun || !java.util.Set.of("pass","fail").contains(args[1])) throw new IOException("takes log pass|fail label [--rerun]");
            check(Path.of(args[0]),args[1].equals("pass"),rerun,args[2]);
        } catch(CodeCacheReading.Failure e) { System.err.println((e.red ? "RED: " : "INCONCLUSIVE: ")+e.getMessage()); System.exit(e.red ? 1 : 2); }
        catch(Exception e) { System.err.println("STOP: Gradle reading: "+e); System.exit(2); }
    }
}
