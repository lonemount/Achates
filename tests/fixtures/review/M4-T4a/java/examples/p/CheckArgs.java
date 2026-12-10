package p;

public final class CheckArgs {
    public static void main(String[] args) {
        System.out.println("viaArrays " + A.viaArrays(4));
        System.out.println("useByte " + A.useByte(300));
        System.out.println("useFlag " + A.useFlag(3) + " " + A.useFlag(0));
    }
}
