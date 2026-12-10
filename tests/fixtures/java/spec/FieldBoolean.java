// achates-fixture
// source: jvm-spec
// feature: FieldBoolean
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: get
// method: set
// method: flip
// method: andIn
// method: orIn
// method: xorIn
// method: setIf
// method: count
// method: both
// method: any
// method: copy
// method: Flag#isOn()Z
// method: Flag#toggle()V
// method: Flag#assign(Z)V

package spec;

// `putfield` and `getfield` of a `boolean` field (descriptor `Z`; D10). Inside a body a boolean is an int that holds 0 or 1;
// the field is read as 0 or 1 and written with the low bit (docs/ir-spec.md section 1, "Objects"). `flip`, `and`, `or`
// and `xor` write the field from its own value, `setIf` writes the result of a comparison, `both` and `any` are
// short-circuit tests of fields. The JVMS narrows a boolean `putfield` by `& 1`; no compiler can write a value
// that the narrowing changes (that case is an assembler listing of M4-F7).
public final class FieldBoolean {
    static boolean get(Flag f) { return f.on; }
    static void set(Flag f, boolean v) { f.on = v; }
    static void flip(Flag f) { f.on = !f.on; }
    static void andIn(Flag f, boolean x) { f.on &= x; }
    static void orIn(Flag f, boolean x) { f.on |= x; }
    static void xorIn(Flag f, boolean x) { f.on ^= x; }
    static void setIf(Flag f, int x) { f.on = x > 0; }
    static int count(Flag a, Flag b, Flag c) { return (a.on ? 1 : 0) + (b.on ? 1 : 0) + (c.on ? 1 : 0); }
    static boolean both(Flag a, Flag b) { return a.on && b.on; }
    static boolean any(Flag a, Flag b) { return a.on || b.on; }
    static void copy(Flag dst, Flag src) { dst.on = src.on; }
}

final class Flag {
    boolean on;
    boolean isOn() { return this.on; }
    void toggle() { this.on = !this.on; }
    void assign(boolean v) { this.on = v; }
}
