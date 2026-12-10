package probe;
public class UnknownParentInputs extends java.util.ArrayList<Object> {
    public int value = 7;
    public static final class Child extends UnknownParentInputs {}
    public static int f(UnknownParentInputs x) { return 0; }
    public static int read(UnknownParentInputs x) { return x.value; }
    public static void main(String[] args) {
        System.out.println(f(null));
        System.out.println(read(new Child()));
    }
}
