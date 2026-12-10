// achates-fixture
// source: ownership-rule
// feature: OwnKtDataClassEquals
// compilers: javac, ecj
// milestone: M6
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: rule:records
// method: sameEq
// method: hashOf
// method: shown

package ownership;

// Java twin of the Kotlin file: Java's own data class is a record, and the methods that javac generates for it are
// `invokedynamic` methods (`ObjectMethods.bootstrap`). A call of one is refused with `INVOKEDYNAMIC` (docs/ir-spec.md L39), where
// the same call on a Kotlin `data class` is `UNKNOWN_EXTERNAL`: both rejected, with two codes. (`a == b` is an identity test in
// Java, which is no twin of Kotlin's `==`; `OwnKtDataClassEquals.kt`'s `sameOp` has none.)
public final class OwnKtDataClassEquals {
    static boolean sameEq(Tag a, Tag b) { return a.equals(b); }

    static int hashOf(Tag a) { return a.hashCode(); }

    static int shown(Tag a) {
        a.toString();
        return 0;
    }
}

record Tag(int id, int kind) {
}
