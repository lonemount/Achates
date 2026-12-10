// achates-fixture
// source: jvm-spec
// feature: UnsupCollection
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// evidence: none
// method: sizeOfList
// reason: UNSUPPORTED_TYPE:Ljava/util/List;, UNKNOWN_EXTERNAL:java.util.List#size()I
// method: sizeOfArrayList
// reason: UNSUPPORTED_TYPE:Ljava/util/ArrayList;, UNKNOWN_EXTERNAL:java.util.ArrayList#size()I
// method: ignoreList
// reason: UNSUPPORTED_TYPE:Ljava/util/List;
// method: noList
// reason: UNSUPPORTED_TYPE:Ljava/util/List;

package spec;

// A collection of the JDK as a parameter or a result. No class of the JDK is an object class (docs/ir-spec.md 2.6), so a parameter
// or a return of one is `UNSUPPORTED_TYPE:<descriptor>` (section 7, first rows), and a call of one of its methods has no model,
// `UNKNOWN_EXTERNAL:<callee id>` (7.1: a platform callee; M5's library models are the route in). `ignoreList` only carries the
// parameter, `noList` only returns `null` through the result type; the other two also call `size` through the interface and
// through the class.
public final class UnsupCollection {
    static int sizeOfList(java.util.List<Integer> l) { return l.size(); }
    static int sizeOfArrayList(java.util.ArrayList<Integer> l) { return l.size(); }
    static int ignoreList(java.util.List<Integer> l, int x) { return x; }
    static java.util.List<Integer> noList(int x) { return null; }
}
