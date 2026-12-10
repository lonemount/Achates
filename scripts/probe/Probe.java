// The gate's probe (M3-T13c, scripts/gate-probe.sh): a small program to compile and run. Fixed: any change to it needs a new quiet reading
// (scripts/gate-costs.tsv, "probe quiet cpu"). It does the kind of work the review sets do: collections, strings, a few loops.
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class Probe {
    static int fib(int n) { return n < 2 ? n : fib(n - 1) + fib(n - 2); }

    public static void main(String[] args) {
        Map<String, Integer> counts = new HashMap<>();
        List<String> words = new ArrayList<>();
        for (int i = 0; i < 80000; i++) {
            String w = "w" + (i * 7919 % 503);
            words.add(w);
            counts.merge(w, 1, Integer::sum);
        }
        words.sort(null);
        long h = 17;
        for (String w : words) h = h * 31 + w.hashCode();
        for (int v : counts.values()) h += v;
        System.out.println(h + " " + fib(32));
    }
}
