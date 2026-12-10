package achates.jvmrun;

import static org.junit.jupiter.api.Assertions.assertEquals;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.Handle;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

@Tag("fast")
class PropertyWritesTest {
  @Test
  void evidenceCodeNeverWritesOrObtainsTheMutableSystemProperties() throws Exception {
    var violations = new ArrayList<String>();
    for (String module : List.of("jvmrun", "value", "verify", "conformance")) {
      Path classes = Path.of(System.getProperty("achates.properties." + module + ".classes"));
      try (var files = Files.walk(classes)) {
        for (Path file : files.filter(p -> p.toString().endsWith(".class")).toList()) {
          // The entire modules are checked, a conservative superset of the worker/JvmBatch's code.
          byte[] code = Files.readAllBytes(file);
          // Includes descriptors, handles, signatures and reflective class-name literals.
          String constants = new String(code, java.nio.charset.StandardCharsets.ISO_8859_1);
          if (constants.contains("jdk/jfr/") || constants.contains("jdk.jfr."))
            violations.add(file + ": names a jdk.jfr class");
          new ClassReader(code).accept(new ClassVisitor(Opcodes.ASM9) {
            @Override public MethodVisitor visitMethod(int access, String name, String descriptor, String signature, String[] exceptions) {
              return new MethodVisitor(Opcodes.ASM9) {
                private void check(String owner, String method) {
                  if (owner.equals("java/lang/System") && List.of("setProperty", "setProperties", "clearProperty", "getProperties").contains(method)) {
                    violations.add(file + ": " + name + " references System." + method);
                  }
                  if (List.of("java/lang/System", "java/lang/Runtime").contains(owner)
                      && List.of("load", "loadLibrary").contains(method))
                    violations.add(file + ": " + name + " references native loader " + owner + "." + method);
                }
                @Override public void visitMethodInsn(int opcode, String owner, String method, String desc, boolean itf) {
                  check(owner, method);
                }
                @Override public void visitInvokeDynamicInsn(String method, String desc, Handle bootstrap, Object... arguments) {
                  check(bootstrap.getOwner(), bootstrap.getName());
                  for (Object argument : arguments) {
                    if (argument instanceof Handle handle) check(handle.getOwner(), handle.getName());
                  }
                }
              };
            }
          }, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
        }
      }
    }
    assertEquals(List.of(), violations);
  }
}
