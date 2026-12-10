import java.io.*;
import java.nio.file.*;
import java.util.*;

/** Item 16's real-tree K5 plant development, outside Gradle; never a complete K(d). */
public final class K5Cases {
    static void require(boolean condition,String message) throws IOException { if(!condition) throw new IOException(message); }
    public static void main(String[] args) {
        try {
            if(args.length==10 && args[9].equals("--six")) {
                var k=new K0(Arrays.copyOf(args,9));
                var steps=new KSteps(k,new K0.Lines(List.of(),new KLines.Plan(List.of(),List.of(),0),List.of()),false);
                new K5(steps).complete(); return;
            }
            var k=new K0(args); var plan=KPlants.plan(k.checkout.resolve("mutation/catalog.toml"),k.b.resolve("lib"));
            var steps=new KSteps(k,new K0.Lines(List.of(),new KLines.Plan(List.of(),List.of(),0),List.of()),false);
            Path a=steps.tree("T-A-plus",k.base,k.a),b=steps.tree("T-B-plus",k.head,k.b);
            KPlants.apply(plan,a); KPlants.apply(plan,b);
            Files.writeString(k.records.resolve("plant"),plan+"\n");
            Files.writeString(k.records.resolve("P1-W"),plan.wrong().replacement());
            Files.writeString(k.records.resolve("P1-S"),plan.slow().replacement());
            Files.writeString(k.records.resolve("P2"),KPlants.P2);
            Files.writeString(k.records.resolve("P3"),KPlants.P3);
            var words=List.of("<cli>","conformance","--ops",plan.wOp()+","+plan.sOp(),"--profile","smoke","--mutation-rows");
            var call=new KSteps.Call(false,"","conformance",words);
            var left=steps.command("K5a-conformance",0,call,a,steps.store("S-A-plus"),null,false,false,true);
            require(left.report()!=null && left.report().limits()>0,"K5a S did not reach its limit");
            require(left.report().rows().get(plan.wOp()).contains("result=fail"),"K5a W did not fail");
            require(left.report().rows().get(plan.sOp()).contains("result=fail")
                    && left.report().rows().get(plan.sOp()).contains("\ttimeouts=1\t"),"K5a S did not report its one model limit");
            var right=steps.command("K5b-conformance",0,call,b,steps.store("S-B-plus"),null,true,false,true);
            require(right.report()!=null && right.report().limits()>0,"K5b S did not reach its limit");
            require(right.report().rows().get(plan.wOp()).contains("result=fail"),"K5b W did not fail");
            require(right.report().rows().get(plan.sOp()).contains("result=fail")
                    && right.report().rows().get(plan.sOp()).contains("\ttimeouts=1\t"),"K5b S did not report its one model limit");
            System.out.println("K5 real-tree plant: W fails and S is limit-ended under both installs; not a complete K(d)");
        } catch(Throwable e) { System.err.println("STOP: K5 real-tree cases: "+e); System.exit(2); }
    }
}
