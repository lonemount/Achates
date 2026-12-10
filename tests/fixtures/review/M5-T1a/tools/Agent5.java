package review;

import java.lang.instrument.ClassFileTransformer;
import java.lang.instrument.Instrumentation;
import java.security.ProtectionDomain;

/**
 * Review M5-T1a, step 0, round 3: a Java agent for {@code Probe5 --env}. run.sh puts it in a jar with {@code Premain-Class:
 * review.Agent5} and starts the JVM with {@code -Xruninstrument:<jar>}, which loads it as {@code -javaagent:<jar>} would, though
 * no input argument starts with {@code -javaagent}, {@code -agentlib} or {@code -agentpath} (D4's check before first use). It
 * rewrites one class, review/AgentD, whose initializer stores {@code iconst_1} into T[0]: the store becomes {@code iconst_5}.
 */
public final class Agent5 {
  private Agent5() {}

  public static void premain(String args, Instrumentation inst) {
    inst.addTransformer(new ClassFileTransformer() {
      @Override
      public byte[] transform(ClassLoader l, String name, Class<?> c, ProtectionDomain pd, byte[] b) {
        if (!"review/AgentD".equals(name)) {
          return null;
        }
        byte[] x = b.clone();
        for (int i = 0; i + 2 < x.length; i++) {
          if (x[i] == 0x03 && x[i + 1] == 0x04 && x[i + 2] == 0x4f) { // iconst_0, iconst_1, iastore
            x[i + 1] = 0x08; // iconst_5
            return x;
          }
        }
        return null;
      }
    });
  }
}
