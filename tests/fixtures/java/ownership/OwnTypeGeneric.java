// achates-fixture
// source: ownership-rule
// feature: OwnTypeGeneric
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lownership/Cell;
// evidence: none
// covers: rule:type-classes
// method: f

package ownership;

// A generic class instance as a parameter. Erasure gives `Cell` the field `Object v` (the descriptor `Ljava/lang/Object;`), a
// type that no model has, so `Cell` is an open class (docs/ownership.md section 3, rule 3) although it is final; the lifter lifts
// the method (the descriptor of the parameter is that of an object class) and the checker reports it. The `Integer` in `Cell<Integer>` is not in
// the class file's descriptors.
public final class OwnTypeGeneric {
    static int f(Cell<Integer> c) { return 1; }
}

final class Cell<T> {
    T v;
}
