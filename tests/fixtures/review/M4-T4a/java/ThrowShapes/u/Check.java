package u;

public final class Check {
    public static void main(String[] args) {
        try { T.bump(new T(0), 1); System.out.println("bump returns"); } catch (RuntimeException e) { System.out.println("bump " + e.getClass().getName()); }
        try { T.spin(2); System.out.println("spin returns"); } catch (RuntimeException e) { System.out.println("spin " + e.getClass().getName()); }
        System.out.println("find " + T.find(new int[] {1, 2, 3}, 2));
        try { System.out.println("find " + T.find(new int[] {1, -1}, 5)); } catch (RuntimeException e) { System.out.println("find " + e.getClass().getName()); }
        System.out.println("find " + T.find(new int[] {1}, 5));
    }
}
