// achates-fixture
// source: promoted:review-M2-T3b
// feature: FuelPkg
// milestone: M2
// compilers: javac
// verdict: ACCEPT
// evidence: diff+monitor
// method: f(I)I
// bound: n in -6..6
// method: loopy(I)I
// bound: n in -6..6
package fuel;

/** A class in a package named fuel: in fuel mode a function of a cycle names fuel.FuelPkg.f next to its own `fuel`. */
public class FuelPkg {
    static int f(int n) {
        if (n <= 0) return 0;
        return f(n - 1) + 1;
    }

    static int loopy(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (i % 2 == 0) s += i; else s -= 1;
            s = s + f(i);
        }
        return s;
    }
}
