package p;

public final class CheckDispatch {
    public static void main(String[] args) {
        System.out.println("viaIface " + A.viaIface(7));
        A.Sq q = new A.Sq(3);
        System.out.println("viaClass " + A.viaClass(q) + " cast " + A.cast(q));
    }
}
