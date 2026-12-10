public class AddMain {
    public static void main(String[] a) throws Exception {
        java.lang.reflect.Method f = null;
        for (var m : Class.forName("probe.AddKt").getMethods()) if (m.getName().startsWith("add")) f = m;
        System.out.println(f.getName() + "(1, 2) = " + f.invoke(null, 1, 2));
    }
}
