package q;

// Compiled public; tools/Review1c.java then clears ACC_PUBLIC on the class file (a class recompiled package-private after its caller was compiled).
public class Pub extends RuntimeException {
    public Pub() {
        super();
    }
}
