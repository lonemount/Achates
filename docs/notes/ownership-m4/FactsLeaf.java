// JVM facts that docs/ownership.md (M4-T16c, the leaf rule) and docs/promise/assumptions.md (`closed_world`, "Leaf class", "Footprint") rest on,
// run on the pinned JVM: `java FactsLeaf.java` (the source launcher; scratch; not part of the build). Each line says what it shows.
public class FactsLeaf {
    // the leaf class of the promise's example: not final, no analysed class extends it
    static class Cell { int v; String madeBy; Cell() { madeBy = getClass().getName(); } int get() { return v; } }
    // a class outside the analysed classes (a plugin's jar, in the promise's words) that extends it, and one that extends that one
    static class Tagged extends Cell { int tag; @Override int get() { return v + 100; } }
    static class D extends Cell { }
    static class E extends D { }
    // the footprint example: a leaf class with a scalar field
    static class L { int v; }

    static void put(Cell c, int x) { c.v = x; }
    static int  read(Cell c)       { return c.get(); }
    static void f(L a, L b)        { a.v = 1; b.v = 2; }

    public static void main(String[] args) {
        // 1. the footprint: two arguments that are one leaf object. The JVM leaves 2; a model that takes the two as separate values (copies, written back in
        //    order) leaves 1 or 2 by the order, and `disjoint(a, b)` is what excludes the run: so an object of a leaf class is in the footprint (assumptions.md, "Footprint of p")
        L x = new L(); f(x, x);
        System.out.println("1. f(x, x) with `a.v = 1; b.v = 2`: x.v=" + x.v + "  (one object: the write through b is seen through a)");
        // 2. `new Cell()` makes exactly a Cell, whatever else the JVM has loaded: the object of an `exact` allocation is of the leaf class itself
        Cell c = new Cell();
        System.out.println("2. new Cell() while Tagged, D and E are loaded: class=" + c.getClass().getSimpleName() + "  madeBy=" + c.madeBy);
        // 3. an object of a class outside the analysed classes goes through a method of the leaf class: the method writes the inherited field, the object is not a Cell
        Tagged t = new Tagged(); put(t, 1);
        System.out.println("3. put(new Tagged(), 1): v=" + t.v + " tag=" + t.tag + " class=" + t.getClass().getSimpleName() + " (a model with Cell's fields alone has no value equal to it: the row for a leaf class in same-behavior.md section 2)");
        // 4. the constructor of the leaf class runs on the subclass's object, from the subclass's `super()`: the object being built is a Tagged
        System.out.println("4. new Tagged(): Cell's constructor saw madeBy=" + t.madeBy + "  (the activation of Cell.<init> meets a subclass object: the constructor names the leaf class)");
        // 5. a call that class-hierarchy analysis resolved to Cell.get() on a receiver of the subclass runs the override: case 1 of closed_world
        System.out.println("5. read(new Cell()) = " + read(new Cell()) + ", read(new Tagged()) = " + read(new Tagged()) + "  (invokevirtual selects the receiver's class's method)");
        // 6. a chain through a class outside: E's superclass D is outside too. An object of E is an instance of Cell, and of D
        E e = new E(); put(e, 2);
        System.out.println("6. put(new E(), 2): v=" + e.v + " instanceof Cell=" + (((Object) e) instanceof Cell) + " class=" + e.getClass().getSimpleName() + "  (an E is an instance of D, which is outside: case 2 puts the run outside A. If D were an analysed class, a record would name Cell as its super, and Cell would be no leaf class)");
        // 7. what the JVM lets a verified method do with the declared class: pass a subclass object where the leaf class is declared (the verifier accepts the flow)
        Cell up = t;
        System.out.println("7. Cell up = new Tagged(): " + (up.getClass() == Tagged.class) + "  (no check at the assignment: only closed_world keeps it out of A)");
    }
}
