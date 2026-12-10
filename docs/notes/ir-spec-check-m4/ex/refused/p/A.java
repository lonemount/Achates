package p;

public class A {
    public static final class Box {
        int v;
        public Box(int v) { this.v = v; }
    }

    public record P(int x, int y) {}

    public interface Animal { int sound(); }

    public static final class Dog implements Animal { public int sound() { return 1; } }

    public static final class Cat implements Animal { public int sound() { return 2; } }

    static int counter;
    static int[] table = new int[4];

    public static boolean same(Box a, Box b) { return a == b; }

    public static int hash(Box a) { return a.hashCode(); }

    public static int bump() {
        counter++;
        return counter;
    }

    public static void put(int i, int v) { table[i] = v; }

    public static int sync(Box a) {
        synchronized (a) {
            return a.v;
        }
    }

    public static boolean eq(P p, P q) { return p.equals(q); }

    public static int speak(Animal a) { return a.sound(); }

    public static void boom() { throw new AssertionError(); }
}
