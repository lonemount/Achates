package review;

// Probes of the M4-F4 review for the four `emit` patches (mutation/patches/emit-*.patch): methods that write `this`, calls whose callee
// writes its receiver, and constructors (docs/naming.md, "Objects, calls and exceptions (M4)": "The result of a method", "Calls",
// "A constructor"). A helper program: no header, no marker. tools/plant4.py emits it with the product and with each patched emitter;
// --deep builds each package and runs expected/emit-inputs.tsv through the model and the JVM (expected/emit.tsv).
public final class F4Emit {
    int n;
    int[] w;

    /** Writes this; the built object is the result. */
    F4Emit(int k) {
        this.n = k;
        this.w = new int[2];
        this.w[0] = k;
    }

    /** this(...) and a write after it. */
    F4Emit(int a, int b) {
        this(a + b);
        this.n = this.n * 2;
    }

    /** Writes this and returns an int: JResult (JInt × Option S). */
    int addGet(int d) {
        this.n = this.n + d;
        return this.n;
    }

    /** Writes this, no value: the one component. */
    void reset() { this.n = 0; }

    void put(int i, int v) { this.w[i & 1] = v; }

    /** Writes this through a call, then by itself. */
    void push(int v) {
        this.put(0, v);
        this.n = this.n + 1;
    }

    /** Reads what the call wrote. */
    int pushGet(int v) {
        this.put(1, v);
        return this.w[1] + this.n;
    }

    /** Writes this and another parameter: JResult (JInt × Option S × Option S). */
    int moveTo(F4Emit o, int v) {
        this.n = v;
        o.n = v + 1;
        return v;
    }

    /** A static caller: the receiver's path is a parameter's root. */
    static int viaParam(F4Emit b, int v) {
        b.put(0, v);
        return b.w[0];
    }

    /** A static callee that writes its argument 0: its write-back is no receiver's, so no patch drops it. */
    static int viaStatic(F4Emit b, int v) { return viaParam(b, v) + b.n; }

    /** Both write-backs of moveTo: the receiver's and the other parameter's. */
    static int both(F4Emit a, F4Emit b) { return a.moveTo(b, 3) + a.n + b.n; }

    /** A constructor's result, read. */
    static int make(int k) {
        F4Emit b = new F4Emit(k);
        return b.n + b.w[0];
    }

    /** A constructor, then a call that writes the fresh receiver, then the object returned. */
    static F4Emit build(int k) {
        F4Emit b = new F4Emit(k);
        b.put(1, k + 1);
        return b;
    }

    /** Writes this in a loop: the loop's function carries the root. */
    int loopAdd(int k) {
        for (int i = 0; i < k; i++) {
            this.n = this.n + i;
        }
        return this.n;
    }

    /** Two returns, each after a write. */
    int earlyRet(int k) {
        if (k > 3) {
            this.n = k;
            return 1;
        }
        this.n = -k;
        return 0;
    }

    /** Reads this only: no component for it, so no patch touches it. */
    int sum() { return this.n + this.w[0] + this.w[1]; }

    /** A return inside the loop: the loop's function hands the root back with the value (docs/naming.md, "For the control flow"). */
    int until(int k) {
        while (true) {
            this.n = this.n + 1;
            if (this.n >= k) {
                return this.n;
            }
        }
    }

    /** A void return inside a loop, and a call that writes this in the loop. */
    void fillUntil(int k) {
        for (int i = 0; ; i++) {
            this.put(i, i + k);
            if (i >= k) {
                return;
            }
        }
    }

    /** A constructor that returns from inside a loop. */
    F4Emit(int k, int stop, int step) {
        this.w = new int[2];
        for (int i = 0; i < k; i++) {
            this.n = this.n + step;
            if (this.n > stop) {
                return;
            }
        }
        this.w[1] = this.n;
    }

    /** The harness's hook (docs/fixture-format.md 9.1): `achates jvm-run` builds an object input from it. */
    static F4Emit gen(int seed) { return new F4Emit(seed); }

    /** Callers of the loop methods. */
    static int untilVia(F4Emit b, int k) { return b.until(k) + b.n; }

    static int fillVia(F4Emit b, int k) {
        b.fillUntil(k);
        return b.w[0] + b.w[1];
    }
}
