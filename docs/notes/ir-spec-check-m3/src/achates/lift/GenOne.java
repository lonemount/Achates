package achates.lift;

final class GenOne {
    public static void main(String[] a) {
        System.out.print(new GenArr(Long.parseLong(a[0])).program(Integer.parseInt(a[1])));
    }
}
