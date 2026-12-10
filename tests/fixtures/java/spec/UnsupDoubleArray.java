// achates-fixture
// source: jvm-spec
// feature: UnsupDoubleArray
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: FLOAT
// evidence: none

package spec;

// An array whose leaf is float or double is refused with FLOAT, as a parameter or a return (`FLOAT:[D`, `FLOAT:[F`,
// `FLOAT:[[D`) and as an instruction (`newarray` of double, `multianewarray` of a double leaf: `FLOAT:newarray`,
// `FLOAT:multianewarray`). `lenDouble` does nothing with the elements: the type of the parameter is the reason.
public final class UnsupDoubleArray {
    static int lenDouble(double[] a) { return a.length; }
    static int lenFloat(float[] a) { return a.length; }
    static int lenRowsDouble(double[][] m) { return m.length; }
    static int lenNewDouble(int n) { return new double[n].length; }
    static int lenNewFloat(int n) { return new float[n].length; }
    static int lenNewGrid(int n, int m) { return new double[n][m].length; }
    static double[] makeDoubles(int n) { return new double[n]; }
    static int ignoreDoubles(int x, double[] a) { return x; }
}
