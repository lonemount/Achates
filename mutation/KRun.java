import java.io.*;
import java.util.*;

/** The full K(d), form (1) alone. K0 writes masked listings before any later step starts. */
public final class KRun {
    public static void main(String[] args) {
        try {
            boolean rerun=args.length==10 && args[9].equals("--rerun");
            if(args.length!=9 && !rerun) throw new IOException("K(d) takes K0's nine arguments and optional --rerun");
            var k=new K0(Arrays.copyOf(args,9));
            long start=System.nanoTime(),cpu=K0.cpuMicros();
            var lines=k.run();
            var steps=new KSteps(k,lines,rerun);
            steps.timing("K0",start,cpu);
            steps.firstFour();
            start=System.nanoTime(); cpu=K0.cpuMicros();
            new K5(steps).complete();
            steps.timing("K5-whole",start,cpu);
            System.out.println("K(d): K0, K1, K2, K3, K4, K5a--K5d PASS");
        } catch(CodeCacheReading.Failure e) { System.err.println((e.red ? "RED: " : "INCONCLUSIVE: ")+e.getMessage()+(e.red ? "" : "; repeat K(d) whole from K0 once with --rerun in a new scratch")); System.exit(e.red ? 1 : 2); }
        catch(KSteps.Inconclusive e) { System.err.println("INCONCLUSIVE: K(d): "+e.getMessage()+"; repeat once with --rerun"); System.exit(2); }
        catch(KSteps.Red e) { System.err.println("RED: K(d): "+e.getMessage()); System.exit(1); }
        catch(Throwable e) { System.err.println("STOP: K(d): "+e); System.exit(2); }
    }
}
