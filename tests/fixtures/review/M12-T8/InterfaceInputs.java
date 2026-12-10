package review;

// Driver for the IR meaning probe, not a verdict fixture.
public class InterfaceInputs {
    public interface I {}
    public static final class C implements I {}
    public static int f(I x) { return 0; }
    public static int g(C x) { return 0; }
    public static void main(String[] args) { System.out.println(f(new C())); }
}
