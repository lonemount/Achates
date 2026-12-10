package achates.cli;

import achates.conformance.Harness;
import achates.conformance.Hashes;
import achates.conformance.Rows;
import achates.verify.*;
import java.nio.file.*;
import java.util.*;

/** Item 17's first check, loaded beside the explicitly supplied install, never added to its jar. */
public final class KeyPrecheck {
    public static void main(String[] args) {
        try {
            if(args.length!=3) throw new IllegalArgumentException("key precheck takes control root, private upper and profile");
            Path root=Path.of(args[0]),upper=Path.of(args[1]);
            Profile profile=Profile.byName(args[2]);
            Objects.requireNonNull(RuntimeKey.of(root.resolve("lean")),"runtime key");
            var sources=Hashes.class.getDeclaredMethod("leanSources",Path.class);
            sources.setAccessible(true);
            Objects.requireNonNull(sources.invoke(null,root),"Lean sources key");
            var store=new MemoCache(upper);
            var config=DiffUnits.config(root,store,profile,Rows.DEFAULT_SEED,2_000L,null);
            Objects.requireNonNull(config.execHash(),"differential execHash");
            new Harness(new Harness.Config(root,root.resolve("conformance/cases"),Path.of(System.getProperty("java.home")),profile,Rows.DEFAULT_SEED,
                    new MemoCache(store.root().resolve("conformance")),2_000L,10_000,Math.min(4,Runtime.getRuntime().availableProcessors()),null,List.of()));
            new EvidenceJudge(store,Map.of());
            System.out.println("key precheck: PASS");
        } catch(Throwable e) { System.err.println("STOP: key precheck: "+e); System.exit(2); }
    }
}
