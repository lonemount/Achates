// achates-fixture
// source: promoted:review-M2-T1e
// feature: RefJoin
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: plain(I)I
// method: joinTwo(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none
// method: joinJdk(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none
// method: joinSame(I)I
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// method: joinJdkOnly(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none
package review;

// Reviewer fixture (M2-T1e, round 2): a conditional expression of reference type as the argument of a static call. `javac`
// writes a join block (the `invokestatic use`) that is entered with the reference on the stack, with a StackMapTable frame
// whose stack entry is the least common type of the two arms (`Object` for two unrelated classes). The pinned JVM verifies
// the class. Section 7: steps 1 and 2 find nothing; step 3's stack-entry row of L15 fires at the join block (a block entered
// with an entry that is neither an int nor a long: UNSUPPORTED_INSN:invokestatic at its offset); the structurer is not asked
// (step 3: "if it did not fire"); step 4 adds UNKNOWN_EXTERNAL at each call. The arms are two classes of this file
// (`joinTwo`), a class of this file and a JDK class (`joinJdk`), the same class twice (`joinSame`) and two JDK classes
// (`joinJdkOnly`): the record is the same shape in each case, since the analyses read kinds, not classes (L15).
class RefJoin {
    static Thing make(int x) { return null; }
    static Other makeOther(int x) { return null; }
    static void use(Object o) { }
    static void useThing(Thing t) { }
    static int joinTwo(int x) { use(x > 0 ? make(x) : makeOther(x)); return x; }
    static int joinJdk(int x) { use(x > 0 ? make(x) : String.valueOf(x)); return x; }
    static int joinSame(int x) { useThing(x > 0 ? make(x) : make(-x)); return x; }
    static int joinJdkOnly(int x) { use(x > 0 ? Integer.valueOf(x) : String.valueOf(x)); return x; }
    static int plain(int x) { return x + 1; }
    static class Thing {}
    static class Other {}
}
