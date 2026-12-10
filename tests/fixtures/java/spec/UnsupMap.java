// achates-fixture
// source: jvm-spec
// feature: UnsupMap
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// evidence: none
// method: sizeOf
// reason: UNSUPPORTED_TYPE:Ljava/util/Map;, UNKNOWN_EXTERNAL:java.util.Map#size()I
// method: putOne
// reason: UNSUPPORTED_TYPE:Ljava/util/Map;, UNKNOWN_EXTERNAL
// method: local
// reason: UNSUPPORTED_INSN:new, UNKNOWN_EXTERNAL

package spec;

// A `java.util.Map`. As a parameter it is `UNSUPPORTED_TYPE:Ljava/util/Map;`, and `size` and `put` (with the two `Integer.valueOf`
// that box the key and the value) are platform callees with no model, `UNKNOWN_EXTERNAL` (docs/ir-spec.md section 7, 7.1). The
// method `local` makes a `HashMap` itself: its `new` is `UNSUPPORTED_INSN:new` (a platform class that is not a predefined exception
// class, L31) beside the callees that have no model, the constructor of `HashMap` among them. Each `UNKNOWN_EXTERNAL` is listed
// bare in the two parts that have several.
public final class UnsupMap {
    static int sizeOf(java.util.Map<Integer, Integer> m) { return m.size(); }
    static void putOne(java.util.Map<Integer, Integer> m, int k, int v) { m.put(k, v); }
    static int local(int x) {
        java.util.Map<Integer, Integer> m = new java.util.HashMap<>();
        m.put(x, x);
        return m.size();
    }
}
