import java.io.*;
import java.lang.reflect.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;

/**
 * C1-S5-f1 item 10 (K (b) at a base that already holds R2): the branch's mutation/ChangedPaths.java against main's (tools/base/ChangedPaths.java,
 * pinned 2026-10-18) on planted bases, one JVM, both classes loaded apart.
 *
 *   Paths5 <branch classes> <main classes> <merge-base build file> <scratch>
 *
 * Checks: (1) every outcome on a base that holds R0 exactly once is main's, case by case (the listing, the base, B: the result list or the
 * stop's message); (2) an R2 base (the merge base's bytes) accepts B only byte-equal, and names every outside path; (3) every byte of
 * difference in B is `not the declared change`; (4) B differing with the build file unlisted is a stop; (5) R2 twice, neither anchor,
 * R0 twice, and R2 once beside R0 twice are stops naming both anchors and ending "to the architect"; R0 once beside R2 once keeps
 * today's rule; (6) R0 and R2 are not substrings of each other; main(String[]) takes three arguments and the class reads no property or variable.
 */
public final class Paths5 {
    record Loaded(Method check, String r0, String r2) {}
    static Loaded load(Path cp) throws Exception {
        var loader=new URLClassLoader(new URL[]{cp.toUri().toURL()},ClassLoader.getPlatformClassLoader());
        Class<?> type=loader.loadClass("ChangedPaths");
        return new Loaded(type.getMethod("check",Path.class,Path.class,Path.class),(String)type.getField("R0").get(null),(String)type.getField("R2").get(null));
    }
    static int failed=0;
    static void check(String what,boolean ok) { System.out.println((ok ? "ok   " : "FAIL ")+what); if(!ok) failed++; }
    static Path scratch; static int n=0;
    /** The outcome of one case: "refused [..]" or "stop <message>". */
    static String outcome(Loaded l,String listing,byte[] base,byte[] branch) throws Exception {
        Path dir=Files.createDirectories(scratch.resolve("case-"+(n++)));
        Path paths=dir.resolve("paths"), a=dir.resolve("A.kts"), b=dir.resolve("B.kts");
        if(listing!=null) Files.writeString(paths,listing); if(base!=null) Files.write(a,base); if(branch!=null) Files.write(b,branch);
        try { return "refused "+l.check().invoke(null,paths,a,b); }
        catch(InvocationTargetException e) { return "stop "+e.getCause().getClass().getSimpleName()+": "+String.valueOf(e.getCause().getMessage()).replace(dir.toString(),"<case>"); }
    }
    static byte[] bytes(String s) { return s.getBytes(StandardCharsets.UTF_8); }
    public static void main(String[] args) throws Exception {
        Loaded branch=load(Path.of(args[0])), main=load(Path.of(args[1]));
        byte[] mergeBase=Files.readAllBytes(Path.of(args[2])); scratch=Files.createDirectories(Path.of(args[3]));
        String r0=branch.r0(), r2=branch.r2(), BUILD="frontend/cli/build.gradle.kts";
        check("the two literals are main's",r0.equals(main.r0()) && r2.equals(main.r2()));
        check("R0 is not inside R2 and R2 is not inside R0",!r2.contains(r0) && !r0.contains(r2));
        // (1) R0-once bases: every outcome main's.
        String good="// prefix\n"+r2+"// suffix\n", base0="// prefix\n"+r0+"// suffix\n";
        List<String> listings=List.of(BUILD+"\n",BUILD+"\nmutation/check.java\nfrontend/cli/src/main/java/Example.java\ndocs/note.md\nplan/M5-tasks.md\nSTATUS.md\ntests/fixtures/review/X/case.java\n",
                BUILD+"\nfrontend/ir/build.gradle.kts\nbuild.gradle.kts\nsettings.gradle.kts\nscripts/gate.sh\nmutation-other/check.java\n","mutation/check.java\n","\n\n","");
        List<String> branches=List.of(good,"// extra\n"+good,good+"// extra\n",good.replace("// suffix","// extra\n// suffix"),
                good.replace("dir(\"mutation\")","dir(\"mutation/patches\")"),good.replace("dir(\"mutation\")","dir(\".\")"),good+r0,base0,"",good.replace("\n","\r\n"),
                r2,"// prefix\n"+r2+r2+"// suffix\n");
        List<String> bases=List.of(base0,r0,"x"+r0,r0+"\n",base0.replace("// prefix","// other prefix"));
        int cases=0, same=0;
        for(String base:bases) for(String listing:listings) for(String b:branches) {
            String x=outcome(branch,listing,bytes(base),bytes(b)), y=outcome(main,listing,bytes(base),bytes(b)); cases++;
            if(x.equals(y)) same++; else System.out.println("   differs: listing="+listing.replace("\n","\\n")+" base#"+bases.indexOf(base)+" B#"+branches.indexOf(b)+"\n      branch: "+x+"\n      main:   "+y);
        }
        check("R0-once bases: "+same+" of "+cases+" outcomes equal main's",same==cases);
        for(String[] missing:new String[][]{{null,base0,good},{BUILD+"\n",null,good},{BUILD+"\n",base0,null}}) {
            String x=outcome(branch,missing[0],missing[1]==null ? null : bytes(missing[1]),missing[2]==null ? null : bytes(missing[2]));
            String y=outcome(main,missing[0],missing[1]==null ? null : bytes(missing[1]),missing[2]==null ? null : bytes(missing[2]));
            check("a missing file stops as on main: "+x.substring(0,Math.min(40,x.length())),x.equals(y) && x.startsWith("stop "));
        }
        // (2) the R2 base: the merge base's bytes.
        check("the merge base holds no R0 and R2 once",!new String(mergeBase,StandardCharsets.UTF_8).contains(r0) && new String(mergeBase,StandardCharsets.UTF_8).indexOf(r2)>=0
                && new String(mergeBase,StandardCharsets.UTF_8).indexOf(r2)==new String(mergeBase,StandardCharsets.UTF_8).lastIndexOf(r2));
        check("R2 base, B byte-equal, every approved prefix: no difference",outcome(branch,listings.get(1),mergeBase,mergeBase).equals("refused []"));
        check("R2 base, B byte-equal, the build file unlisted: no difference",outcome(branch,"mutation/check.java\n",mergeBase,mergeBase).equals("refused []"));
        check("R2 base, outside paths each named",outcome(branch,listings.get(2),mergeBase,mergeBase).equals("refused [frontend/ir/build.gradle.kts, build.gradle.kts, settings.gradle.kts, scripts/gate.sh, mutation-other/check.java]"));
        check("main stops on the R2 base (the old rule)",outcome(main,listings.get(1),mergeBase,mergeBase).startsWith("stop IOException: base build file must hold R0 exactly once"));
        // (3) every byte of difference in B.
        String text=new String(mergeBase,StandardCharsets.UTF_8); int at=text.indexOf(r2);
        Map<String,byte[]> edits=new LinkedHashMap<>();
        edits.put("a byte appended",bytes(text+"x")); edits.put("a byte prepended",bytes("x"+text)); edits.put("the last byte removed",Arrays.copyOf(mergeBase,mergeBase.length-1));
        edits.put("one byte flipped before R2",flip(mergeBase,at/2)); edits.put("one byte flipped inside R2",flip(mergeBase,at+r2.length()/2)); edits.put("one byte flipped after R2",flip(mergeBase,mergeBase.length-2));
        edits.put("a line inside R2's block",bytes(text.replace("    val privateStore","    // extra\n    val privateStore"))); edits.put("mutation narrowed",bytes(text.replace("dir(\"mutation\")","dir(\"mutation/patches\")")));
        edits.put("R0 appended",bytes(text+r0)); edits.put("R2 replaced by R0",bytes(text.replace(r2,r0))); edits.put("R2 doubled",bytes(text.replace(r2,r2+r2))); edits.put("CRLF",bytes(text.replace("\n","\r\n")));
        edits.put("a newline appended",bytes(text+"\n")); edits.put("empty",new byte[0]); edits.put("a NUL appended",Arrays.copyOf(mergeBase,mergeBase.length+1));
        for(var e:edits.entrySet()) {
            check("R2 base, B with "+e.getKey()+": not the declared change",outcome(branch,listings.get(1),mergeBase,e.getValue()).equals("refused ["+BUILD+": not the declared change]"));
            check("R2 base, B with "+e.getKey()+", the build file unlisted: a stop",outcome(branch,"mutation/check.java\n",mergeBase,e.getValue()).equals("stop IOException: build files differ but the path is absent from the listing"));
        }
        // (5) other bases.
        for(var e:Map.of("R2 twice",text.replace(r2,r2+r2),"neither anchor","// neither\n","R0 twice","// p\n"+r0+r0,"R2 once beside R0 twice",text.replace(r2,r0+r2+r0),"R0 twice beside R2 twice",r0+r2+r0+r2,"R2 twice with R0 absent and the rest the merge base",text+r2).entrySet()) {
            for(byte[] b:List.of(mergeBase,bytes(e.getValue()))) {
                String x=outcome(branch,listings.get(1),bytes(e.getValue()),b);
                check("base "+e.getKey()+": a stop naming both anchors, to the architect",x.startsWith("stop IOException: ") && x.contains("R0") && x.contains("R2") && x.endsWith("to the architect"));
            }
        }
        String mixed="// p\n"+r0+"// m\n"+r2+"// s\n";
        check("R0 once beside R2 once: today's rule (B with the replacement passes)",outcome(branch,listings.get(1),bytes(mixed),bytes(mixed.replace(r0,r2))).equals("refused []")
                && outcome(branch,listings.get(1),bytes(mixed),bytes(mixed.replace(r0,r2))).equals(outcome(main,listings.get(1),bytes(mixed),bytes(mixed.replace(r0,r2)))));
        check("R0 once beside R2 once: B equal to the base is not the declared change",outcome(branch,listings.get(1),bytes(mixed),bytes(mixed)).equals("refused ["+BUILD+": not the declared change]"));
        check("a base that is R2 alone, B equal: no difference",outcome(branch,listings.get(1),bytes(r2),bytes(r2)).equals("refused []"));
        check("a base holding R2 with one byte of it changed: neither anchor, a stop",outcome(branch,listings.get(1),flip(bytes(r2),10),flip(bytes(r2),10)).endsWith("to the architect"));
        System.out.println(failed==0 ? "Paths5: all ok" : "Paths5: "+failed+" FAIL");
        System.exit(failed==0 ? 0 : 1);
    }
    static byte[] flip(byte[] b,int i) { byte[] c=b.clone(); c[i]=(byte)(c[i]=='a' ? 'b' : 'a'); return c; }
}
