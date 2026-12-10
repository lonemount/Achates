package p;

public final class CheckThrow {
    static String app(int a) { try { return "app " + A.app(a); } catch (RuntimeException e) { return "app " + e.getClass().getName() + " " + e.getClass().getSuperclass().getName(); } }
    static String check(int a) { try { return "check " + A.check(a); } catch (RuntimeException e) { return "check " + e.getClass().getName() + " " + e.getClass().getSuperclass().getName(); } }
    static String bare(int a) { try { A.bare(a); return "bare returns"; } catch (RuntimeException e) { return "bare " + e.getClass().getName(); } }
    public static void main(String[] args) {
        System.out.println(app(0)); System.out.println(app(5));
        System.out.println(check(-1)); System.out.println(check(1));
        System.out.println(bare(6)); System.out.println(bare(5));
    }
}
