// achates-fixture
// source: ownership-rule
// feature: OwnObjectMethods
// compilers: javac, ecj
// milestone: M6
// verdict: REJECT
// reason: OBJECT_METHOD
// evidence: none
// covers: rule:object-methods
// method: Keyed#hashCode()I
// method: Fixed#hashCode()I
// method: keyHash
// reason: UNKNOWN_EXTERNAL
// method: fixedHash
// reason: UNKNOWN_EXTERNAL

package ownership;

// KD4 (docs/ownership.md section 6, `object-methods`): a lifted instance method named `hashCode` with the descriptor `()I` is
// refused in the checker's own judgement with `OBJECT_METHOD` alone, whatever its body: `Keyed#hashCode` reads two fields and
// computes with them, `Fixed#hashCode` is the constant `7` and reads nothing. The rule reads the name, the descriptor and the
// unset `ACC_STATIC` flag, never the body. Neither method has a type that the lifter refuses (the result is `I`, there is no
// parameter), so both are lifted and `OBJECT_METHOD` is their only reason. `equals(Ljava/lang/Object;)Z` and
// `toString()Ljava/lang/String;` cannot be fixtures of this rule alone in Java: their `Object` parameter and `String` result are
// refused by the lifter first (`UNSUPPORTED_TYPE`, section 7), so they are not lifted and the checker's rule does not see them.
//
// The callers `keyHash` and `fixedHash` call the refused method by its own class's name and descriptor (`invokevirtual
// Keyed.hashCode()I`, not `Object.hashCode`, so L37's `IDENTITY` does not apply). The method is outside S, so each caller gets
// `UNKNOWN_EXTERNAL` through the callable closure (section 6; section 5).
public final class OwnObjectMethods {
    static int keyHash(Keyed k) { return k.hashCode(); }

    static int fixedHash(Fixed f) { return f.hashCode(); }
}

final class Keyed {
    int a;
    int b;

    @Override
    public int hashCode() { return a * 31 + b; }
}

final class Fixed {
    @Override
    public int hashCode() { return 7; }
}
