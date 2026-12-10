import java.nio.file.*;
import java.util.*;

/** Reviewer step 2 (M5-mutdeep-f2), F41, after the k-notes helper: the Ш2 reproducer: the same Ш2 line (jdk-closure --check, the gate's JAVA_OPTS), same install, same tree, same store,
 *  run twice through the BUILT KSteps.command; between the runs one directory is created beside the denied session store.
 *  Then KSteps.compareRows. args: K0's nine arguments (the ninth, the denied store, must sit in a parent this driver may write). */
public final class DomLine2 {
    public static void main(String[] args) throws Exception {
        var k=new K0(Arrays.copyOf(args,9)); var steps=new KSteps(k,null,false);
        Path b=steps.tree("T-B",k.head,k.b),store=steps.store("S-B");
        var call=new KSteps.Call(true,"-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData","jdk-closure",List.of("bin/achates","jdk-closure","--check"));
        var first=steps.command("K1",0,call,b,store,null,false,false);
        Path extra=Files.createTempDirectory(k.denied.getParent(),"rv2-new-entry-");
        System.out.println("created between the two runs: "+extra);
        var second=steps.command("K2",0,call,b,store,null,false,false,false,first);
        for(var o:List.of(first,second)) System.out.println("exit "+o.exit()+"\tstderr line 1: "+Files.readAllLines(o.stderr()).getFirst());
        try { KSteps.compareRows("K2",call,first,second,false); System.out.println("OUTCOME\tPASS"); }
        catch(KSteps.Red e) { System.out.println("OUTCOME\tRED\t"+e.getMessage()); }
    }
}
