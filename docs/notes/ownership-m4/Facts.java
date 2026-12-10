// JVM facts that docs/ownership.md (M4) rests on, run on the pinned JVM: `javac Facts.java && java Facts` (scratch; not part of the build).
public class Facts {
    static final class Box { int x; int[] w; }
    static final class Late { int[] w; int seen; Late(boolean leak) { if (leak) seen = peek(); w = new int[] { 7 }; } int peek() { return w == null ? -1 : w[0]; } }

    static void incBoth(int[] a, int[] b)   { a[0] = a[0] + 1; b[0] = b[0] + 1; }
    static int  sumTwo(int[] a, int[] b)    { return a[0] + b[0]; }
    static void writeX(Box b, int[] a)      { b.x = 1; a[0] = a[0] + 10; }
    static void replaceW(Box b, int[] a)    { b.w = new int[] { 99 }; a[0] = 5; }

    public static void main(String[] args) {
        // 1. a field read before the constructor assigns it is null: the model needs a rule (NULLABLE_FIELD), since a field has no null
        System.out.println("1. leaked this sees w == null: seen=" + new Late(true).seen + " (after the constructor: " + new Late(false).seen + ", w[0]=" + new Late(false).w[0] + ")");
        // 2. one array passed twice to a callee that writes both: the JVM sees the write through the other name (ALIAS_ARGS; the model's two copies differ)
        int[] a = { 3 };  incBoth(a, a);
        System.out.println("2. incBoth(a, a), a[0] was 3: a[0]=" + a[0] + "   (the model hands over two copies, each becomes 4, and writes back 4: ALIAS_ARGS)");
        int[] p = { 3 };  System.out.println("   sumTwo(p, p) = " + sumTwo(p, p) + "   (the callee only reads: the copies give the same 6: no ALIAS_ARGS)");
        // 3. an object and its own array as two arguments, the callee writes the field and the array element: the places are different
        Box bx = new Box(); bx.w = new int[] { 4 }; writeX(bx, bx.w);
        System.out.println("3. writeX(b, b.w): b.x=" + bx.x + " b.w[0]=" + bx.w[0] + "   (written separately; the model's copies agree: x=1, a[0]=14)");
        // 4. the callee replaces the field and writes the old array through the other argument: the write is lost on the JVM, kept on the copy
        Box by = new Box(); by.w = new int[] { 4 }; int[] old = by.w; replaceW(by, by.w);
        System.out.println("4. replaceW(b, b.w): b.w[0]=" + by.w[0] + " old[0]=" + old[0] + "   (the new array 99 is in the field and the old one has 5; a write-back of the whole object would put the old array back: two written arguments that overlap, rule 3b)");
        // 5. a local that holds a row keeps it when the slot is replaced (the path would lead to the new row)
        int[][] m = { { 1 }, { 2 } }; int[] t = m[0]; m[0] = new int[] { 8 }; t[0] = 7;
        System.out.println("5. t = m[0]; m[0] = new row; t[0] = 7: m[0][0]=" + m[0][0] + " t[0]=" + t[0] + "   (a call that replaces the row ends the path as the store does)");
        // 6. an immutable object stored twice is one object: no observable difference from two equal copies once identity is refused
        System.out.println("6. an immutable object stored in two fields is one object; the only difference from two equal copies is identity, which the lifter refuses (IDENTITY)");
    }
}
