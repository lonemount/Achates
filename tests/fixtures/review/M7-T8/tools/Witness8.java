/**
 * The JVM's run of M7-T8's analysed program (Probe8 program), started with no option but {@code -cp <program>:<this>}: for each
 * {@code <class>#<method>} argument, the static {@code (I)I} method called with -1, and what came out of it: {@code returned <n>} or
 * {@code threw <class>} (the throwable that the method's own code raised, through reflection's wrapper).
 *
 *   java -cp <program>:<classes> Witness8 p.Main#e p.Main#f
 */
public final class Witness8 {
    public static void main(String[] args) throws Exception {
        for (String a : args) {
            String[] cm = a.split("#");
            String out;
            try {
                out = "returned " + Class.forName(cm[0]).getMethod(cm[1], int.class).invoke(null, -1);
            } catch (java.lang.reflect.InvocationTargetException e) {
                out = "threw " + e.getCause().getClass().getName();
            }
            System.out.println(a + "\t" + out);
        }
    }
}
