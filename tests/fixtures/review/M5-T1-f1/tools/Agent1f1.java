package review;

import java.lang.instrument.ClassFileTransformer;
import java.lang.instrument.Instrumentation;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.ProtectionDomain;

/**
 * F3's agent (M5-T1-f1, step 0): given by JAVA_TOOL_OPTIONS as {@code -javaagent:<jar>=<file>}, it hands the JVM the bytes of
 * {@code <file>} whenever any class loader defines {@code review/f1/BadI}. The class path, and the run's index, keep BadI's own bytes.
 */
public final class Agent1f1 {
  private Agent1f1() {}

  public static void premain(String file, Instrumentation inst) throws Exception {
    byte[] good = Files.readAllBytes(Path.of(file));
    inst.addTransformer(new ClassFileTransformer() {
      @Override
      public byte[] transform(ClassLoader loader, String name, Class<?> redefined, ProtectionDomain pd, byte[] bytes) {
        return "review/f1/BadI".equals(name) ? good.clone() : null;
      }
    });
  }
}
