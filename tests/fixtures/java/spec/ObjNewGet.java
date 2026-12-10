// achates-fixture
// source: jvm-spec
// feature: ObjNewGet
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: roundTrip
// method: make
// method: viaParam
// method: twoObjects
// method: Item#get()I
// method: Item#<init>(I)V

package spec;

// `new`, `invokespecial <init>`, `getfield` on a final class with one int field (docs/ir-spec.md L31 to L33). `roundTrip`
// builds an object and reads the field back; `make` returns the new object (the caller of an accepted method gets a fresh
// object); `viaParam` reads a field of a parameter; `twoObjects` makes two objects, so each `new` is a root of its
// own; `get` is an instance method and `<init>` the constructor, judged on its own (the constructed object is the result,
// docs/promise/same-behavior.md 3.4).
public final class ObjNewGet {
    static int roundTrip(int v) { Item o = new Item(v); return o.v; }
    static Item make(int v) { return new Item(v); }
    static int viaParam(Item o) { return o.v + 1; }
    static int twoObjects(int a, int b) { Item p = new Item(a); Item q = new Item(b); return p.v - q.v; }
}

final class Item {
    int v;
    Item(int v) { this.v = v; }
    int get() { return this.v; }
    static Item gen(int seed) { return new Item(seed * 7 - 3); }
}
