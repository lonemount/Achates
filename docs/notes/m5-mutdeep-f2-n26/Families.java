import java.lang.reflect.InvocationTargetException;
import java.util.List;

/** The twenty-sixth note's reading of GateListing.family: each argument as the second word of a `bash` line, not fresh. */
public class Families {
    public static void main(String[] args) throws Exception {
        Class<?> line = Class.forName("GateListing$Line");
        var make = line.getConstructor(String.class, String.class, List.class);
        var family = Class.forName("GateListing").getMethod("family", line, boolean.class);
        for (String script : args) {
            String out;
            try { out = "family " + family.invoke(null, make.newInstance("plant", "", List.of("bash", script)), false); }
            catch (InvocationTargetException e) { out = "throws: " + e.getCause().getMessage(); }
            System.out.println(script + "\t" + out);
        }
    }
}
