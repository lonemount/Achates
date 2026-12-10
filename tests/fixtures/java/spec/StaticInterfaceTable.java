// achates-fixture
// source: jvm-spec
// feature: StaticInterfaceTable
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics

package spec;

// A table declared in an interface is a `public static final` field of the interface, set by the interface's `<clinit>`. The read
// names the interface itself (`Table.DATA`), so it is linked (docs/ir-spec.md L38.1), and L38.2 asks that D be a class and not an
// interface: a class outside its clauses is `CLINIT_SIDE_EFFECT`, whatever its initializer holds. The class below reads it by the
// qualified name on purpose: a read by simple name through `implements` names the implementing class in the constant pool (JLS
// 13.1), which L38.1 leaves unlinked as `UNSUPPORTED_INSN:getstatic`, and that is another entry.
public final class StaticInterfaceTable {
    static int sum(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += Table.DATA[i];
        }
        return s;
    }

    static int at(int i) {
        return Table.DATA[i];
    }
}

interface Table {
    int[] DATA = {10, 20, 30};
}
