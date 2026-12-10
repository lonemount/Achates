// achates-fixture
// source: ownership-rule
// feature: OwnIdentityCopyLinked
// compilers: javac, ecj
// milestone: M6
// covers: rule:identity, rule:callee-models
// method: copyThenSame([I[II)Z
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityCopyLinkedDriver#run
// method: compareFirst([I[II)I
// verdict: REJECT
// reason: IDENTITY
// evidence: shared-vs-copied
// witness: OwnIdentityCopyLinkedDriver#runFirst
// method: copyOnly([I[II)V
// verdict: ACCEPT
// evidence: diff+monitor

package ownership;

// A caller that only step 3's identity row refuses (docs/ir-spec.md section 7: `if_acmpeq`/`if_acmpne` with no `null` operand is
// `IDENTITY`, L37). The refusal comes from a type row, so step 3's analysis exists (E2 item 3, second paragraph): the call of
// `System.arraycopy` between its two `int[]` operands links, and the method has no `UNKNOWN_EXTERNAL`; its one reason is `IDENTITY`.
// The two arrays are copies of one another in the sense that the call makes them equal. `copyThenSame` compares them after the copy,
// `compareFirst` before it. The answer depends on whether the caller passed one array twice (the witness's `shared`) or two equal
// arrays, which a value model cannot tell apart (fixture-format 6.2, `shared-vs-copied`: the two results differ). `copyOnly` is the
// copy without the comparison: the same call in a caller that nothing refuses, accepted.
public final class OwnIdentityCopyLinked {
    static boolean copyThenSame(int[] a, int[] b, int n) {
        System.arraycopy(a, 0, b, 0, n);
        return a == b;
    }

    static int compareFirst(int[] a, int[] b, int n) {
        if (a == b) { return 0; }
        System.arraycopy(a, 0, b, 0, n);
        return 1;
    }

    static void copyOnly(int[] a, int[] b, int n) { System.arraycopy(a, 0, b, 0, n); }
}

final class OwnIdentityCopyLinkedDriver {
    static int run(boolean shared) {
        int[] x = new int[] { 1, 2, 3 };
        int[] y = shared ? x : x.clone();
        return OwnIdentityCopyLinked.copyThenSame(x, y, 2) ? 1 : 0;
    }

    static int runFirst(boolean shared) {
        int[] x = new int[] { 1, 2, 3 };
        int[] y = shared ? x : x.clone();
        return OwnIdentityCopyLinked.compareFirst(x, y, 2);
    }
}
