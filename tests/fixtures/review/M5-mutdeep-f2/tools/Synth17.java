// Round 17's reviewer probe (M5-mutdeep-f2, step 0; probes17r.sh, section synth): what the JVM says of a method's flags once a class is
// loaded. Run with the source launcher: java -cp <dir with the plant>:<the install's jars> Synth17.java <binary name with dots> <method name>
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;

public class Synth17 {
  public static void main(String[] a) throws Exception {
    Class<?> c = Class.forName(a[0], false, Synth17.class.getClassLoader());
    for (Method m : c.getDeclaredMethods()) {
      if (!m.getName().equals(a[1])) continue;
      System.out.println(m.getName() + " " + m.getParameterCount() + " parameters: modifiers 0x" + Integer.toHexString(m.getModifiers())
          + " synthetic=" + m.isSynthetic() + " bridge=" + m.isBridge() + " " + Modifier.toString(m.getModifiers()));
    }
  }
}
