package t;

// Round 2, observation O7 (not a case of run.sh): under javac this method's theorem stops with
// `tv.helper.order.unprepared` at the inner loop, on the base walk (afc110d4f) and on the branch alike; under ecj it
// closes on both. A stop of another class than J1, J2 and C, in code this task does not change.
//   javac --release 21 -g -proc:none -d <d>/classes probes/V.java
//   achates extract --compiler=javac --classpath=<d>/classes --closure '--entry=t.V#v1(II)I' --out=<d>/ir.json
//   achates check --out=<d>/mf.json <d>/ir.json; achates lean --manifest=<d>/mf.json --out=<d>/pkg <d>/ir.json
//   scripts/lake.sh --root . -C <d>/pkg build Tv
public class V {
    // a switch with a fall-through into a do-while, inside an outer loop (the diagnosis's m0, one level down)
    public static int v1(int b, int n) {
        int s = 0;
        int j = 0;
        do {
            int k = 0;
            int a = j + b;
            switch (j) {
                case 1: s += 2; break;
                default: a = 7;
                case 3: do { k += 1; } while (k < 3);
            }
            s += k;
            j++;
        } while (j < n);
        return s;
    }
}
