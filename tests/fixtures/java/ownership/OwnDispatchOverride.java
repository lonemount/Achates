// achates-fixture
// source: ownership-rule
// feature: OwnDispatchOverride
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: rule:dispatch
// method: run

package ownership;

// A base class with two subclasses that both override `sound`, called through the base type. The selections of `Animal`, `Dog` and
// `Cat` give three methods, so the call has no single target and the lifter refuses `run` with `UNRESOLVED_DISPATCH` at the call
// (docs/ir-spec.md L34, step 2 and step 4 of section 7). The checker copies the lifter's reason and adds none (docs/ownership.md
// section 7, "What the checker does not report").
public final class OwnDispatchOverride {
    static int run(Animal a) { return a.sound(); }
}

class Animal {
    int sound() { return 0; }
}

final class Dog extends Animal {
    int sound() { return 1; }
}

final class Cat extends Animal {
    int sound() { return 2; }
}
