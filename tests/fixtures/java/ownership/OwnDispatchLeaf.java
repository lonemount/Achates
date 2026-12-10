// achates-fixture
// source: ownership-rule
// feature: OwnDispatchLeaf
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch, rule:type-classes, rule:call-sites
// method: tick
// method: twice
// method: run
// method: Ctr#next()I
// method: Ctr#bumpTwice()I

package ownership;

// `invokevirtual` of a method that is neither private nor final, on a class that nothing extends. The selection of `Ctr.next`
// gives the one method `Ctr.next`, so the lifter writes `dispatch: cha` (docs/ir-spec.md L34). A leaf class has no analysed
// subclass, so the one selection is the class's own method, and the checker accepts the call (docs/ownership.md section 6,
// `dispatch`). Each method lists `closed_world`: the call is resolved by class-hierarchy analysis and the method names a leaf
// class (section 8, item 7). `twice` calls on one receiver twice, `run` on an object that it makes, and `bumpTwice` on `this`.
public final class OwnDispatchLeaf {
    static int tick(Ctr c) { return c.next(); }
    static int twice(Ctr c) { return c.next() + c.next(); }
    static int run(int n) {
        Ctr c = new Ctr(n);
        return c.next() * 2;
    }
}

class Ctr {
    int n;
    int[] w;

    Ctr(int n) {
        this.n = n;
        this.w = new int[2];
    }

    int next() {
        n = n + 1;
        return n;
    }

    int bumpTwice() {
        next();
        return next();
    }

    static Ctr gen(int seed) { return new Ctr(seed - 2); }
}
