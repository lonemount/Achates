package achates.lift;

final class Dump {
    public static void main(String[] a) throws Exception {
        System.out.print(Gen.fixReturns(new Gen(Long.parseLong(a[0])).program(Integer.parseInt(a[1]))));
    }
}
