import java.util.*;
/** Reviewer step 2, round 2 (M5-mutdeep-f2), F44: GateListing.freshNames (Б2 (f), the thirtieth note: "the date is replaced as a whole
 *  word ... A word that holds the date inside it is then a STOP, never a dropped difference") on MutationGateListingTest's two inputs and on
 *  a third, a word that holds the date inside it (`/tmp/x-1700000000` against `/tmp/x-1700000001`, the dates 1700000000 and 1700000001).
 *  The first two are the builder's cases, which a substring replacement (`w.replace(date,"<date>")`) passes as well; only the third tells
 *  the whole-word rule from the substring one. Compiled beside the checkout's GateListing (step2.sh fresh). Prints one line per input. */
public final class Fresh {
    static GateListing.Line line(String name,String... words) { return new GateListing.Line(name,"",List.of(words)); }
    static GateListing.Listing listing(GateListing.Line... lines) { return new GateListing.Listing(List.of(lines),new TreeMap<>(),List.of("hash of tree   ok  1.2  none")); }
    static String call(String label,GateListing.Listing a,GateListing.Listing b,String da,String db) {
        try { return label+": "+GateListing.freshNames(a,b,da,db); } catch(Exception e) { return label+": STOP "+e.getMessage(); }
    }
    public static void main(String[] args) {
        var fixed=line("fixed","bin/achates","coverage");
        GateListing.Line s1=line("fresh","bin/achates","near-miss","--seed","1"),s2=line("fresh","bin/achates","near-miss","--seed","2"),s3=line("fresh","bin/achates","near-miss","--seed","3");
        System.out.println(call("case 1 (seed 1 vs 2, dates 1,2; wants [fresh])",listing(fixed,s1),listing(s2,fixed),"1","2"));
        System.out.println(call("case 2 (seed 1 vs 3, dates 1,2; wants STOP)",listing(s1),listing(s3),"1","2"));
        GateListing.Line i1=line("fresh","bin/achates","near-miss","--out","/tmp/x-1700000000"),i2=line("fresh","bin/achates","near-miss","--out","/tmp/x-1700000001");
        System.out.println(call("inside (x-<date> words, dates 1700000000,1700000001; the note: STOP)",listing(i1),listing(i2),"1700000000","1700000001"));
    }
}
