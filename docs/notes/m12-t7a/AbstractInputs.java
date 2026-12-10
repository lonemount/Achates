package probe;

abstract class Abstract {}
final class Outside extends Abstract {}

public final class AbstractInputs {
    public static int f(Abstract x) { return 0; }
}

final class OutsideDriver {
    public static void main(String[] args) { System.out.println(AbstractInputs.f(new Outside())); }
}
