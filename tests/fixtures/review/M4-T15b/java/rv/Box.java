package rv;

/** An owned class (final, mutable fields, an int[]): its objects are in a footprint. Instance methods for receivers. */
public final class Box {
    int[] arr;
    int x;

    Box() { arr = new int[2]; }

    void absorb(Box o) { this.arr = o.arr; }
    int get() { return x; }
    void inc() { x = x + 1; }
    Box self() { return this; }
    void moveTo(Box o) { o.x = x; x = 0; }
}
