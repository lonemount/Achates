import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;

/**
 * The JVM's answer on a class path (the application loader, as `java -cp` gives it): where p.q.A is defined from, and
 * p.q.Use.call on a new p.q.A and a new p.q.Base; or the error that loading p.q.A ends with. Element names are printed as the
 * last component of their path.
 */
public final class Witness2g {
    public static void main(String[] args) {
        try {
            Class<?> a = Class.forName("p.q.A");
            Class<?> base = Class.forName("p.q.Base");
            Method call = Class.forName("p.q.Use").getMethod("call", base);
            String from = a.getProtectionDomain().getCodeSource().getLocation().getPath().replaceAll("/$", "").replaceAll(".*/", "");
            int onA = (int) call.invoke(null, a.getConstructor().newInstance());
            int onBase = (int) call.invoke(null, base.getConstructor().newInstance());
            System.out.println("p.q.A from " + from + " extends " + a.getSuperclass().getName() + "; call(new A()) = " + onA
                    + ", call(new Base()) = " + onBase);
        } catch (InvocationTargetException e) {
            System.out.println("throws " + e.getCause());
        } catch (ReflectiveOperationException | LinkageError e) {
            System.out.println("throws " + e);
        }
    }
}
