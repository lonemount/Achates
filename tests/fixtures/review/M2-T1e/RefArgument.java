// achates-fixture
// source: promoted:review-M2-T1e
// feature: RefArgument
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: plain(I)I
// method: toObject(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: subToBase(I)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview/RefArgument$Sub;, UNSUPPORTED_TYPE:Lreview/RefArgument$Base;
// evidence: none
// method: exactType(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// method: jdkToObject(I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
package review;

// Reviewer fixture (M2-T1e, round 2): a caller that the lifter does not translate (L19 "What is refused": its callee has a
// reference in its signature, so it has no model) and whose code the pinned JVM verifies. Section 7 gives each such method
// its reasons: steps 1 to 3 find nothing (no block is entered with a reference: the result goes straight to the next call),
// so step 4 alone, UNKNOWN_EXTERNAL at each call; `plain` is modeled. `javac` writes `use(make(x))` as two `invokestatic`s
// with the reference on the stack between them: the commonest shape of a static helper in any Java program. The result of
// `make` is of a class of this file (`RefArgument$Thing`), which only the class path of the run can load; `jdkToObject`
// passes an `Integer`, which the tool's own JVM can load, for comparison. The document must have one record per method of
// the run (7.1, 2.1) whatever the types a method the lifter refuses may mention: the analyses of step 3 read the kinds
// of the entries (L15), not the classes.
class RefArgument {
    static Thing make(int x) { return null; }
    static Sub makeSub(int x) { return null; }
    static void use(Object o) { }
    static void useBase(Base b) { }
    static void useThing(Thing t) { }
    static int toObject(int x) { use(make(x)); return x; }
    static int subToBase(int x) { useBase(makeSub(x)); return x; }
    static int exactType(int x) { useThing(make(x)); return x; }
    static int jdkToObject(int x) { use(Integer.valueOf(x)); return x; }
    static int plain(int x) { return x + 1; }
    static class Thing {}
    static class Base {}
    static class Sub extends Base {}
}
