package achates.conformance;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.verify.Profile;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import java.util.regex.Pattern;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** Verify warmup actually reaches C2 and the native/integer intrinsics, rather than assuming flags suffice. */
@Tag("gate")
@Tag("solo")
class JdkCompilationTest {
  private static boolean identityTrap(String text) {
    var traps = Pattern.compile("<uncommon_trap ([^<>]*[^/])>(.*?)</uncommon_trap>", Pattern.DOTALL).matcher(text);
    while (traps.find()) {
      if (traps.group(1).contains("reason='unstable_if'") && traps.group(2).contains("method='Conf run ")) {
        return true;
      }
    }
    return false;
  }

  @Test
  void allWrappersReachC2AndIntrinsicCallSitesArePresent(@TempDir Path tmp) throws Exception {
    StringBuilder intrinsicLogs = new StringBuilder();
    for (Op op : Ops.all()) {
      if (!JdkInstruction.supports(op)) {
        continue;
      }
      Path classes = Files.createDirectories(tmp.resolve(op.name()));
      Path log = classes.resolve("compilation.xml");
      Instruction.write(op, Set.of(), classes);
      List<String> command = new ArrayList<>(Harness.jvmCommand(Path.of(System.getProperty("java.home")), op, classes, true));
      command.addAll(1, List.of("-XX:+UnlockDiagnosticVMOptions", "-XX:+LogCompilation", "-XX:LogFile=" + log));
      Process p = new ProcessBuilder(command).redirectOutput(classes.resolve("stdout").toFile())
          .redirectError(classes.resolve("stderr").toFile()).start();
      var channel = new achates.verify.EvidenceChannel();
      var frames = channel.connect(p, 10_000);
      List<String> replies = new ArrayList<>();
      if (op.name().startsWith("jdk_arraycopy_")) {
        Path cases = Path.of(JdkCompilationTest.class.getResource("/cases/all").toURI());
        CaseFile file = CaseReader.read(cases.resolve(op.name() + ".case")).file().orElseThrow();
        Rows.RowSet rows = Rows.of(file, Profile.SMOKE, Rows.DEFAULT_SEED);
        String input = Harness.inputLine(op, rows.rows().get(0), rows.pools());
        frames.write(1, input);
        replies.add(frames.read(1).payload());
      }
      frames.finishRequests();
      try {
        assertTrue(p.waitFor(10, TimeUnit.SECONDS), op.name() + " warmup timed out");
        assertEquals(0, p.exitValue(), Files.readString(classes.resolve("stderr")));
        String text = Files.readString(log);
        assertTrue(text.lines().anyMatch(l -> l.startsWith("<nmethod ") && l.contains("compiler='c2'")
            && l.contains("method='Conf run ")), op.name() + " never compiled Conf.run with C2");
        // Runtime trap events have a body; compiler-planned traps are self-closing.
        assertFalse(identityTrap(text), op.name() + " deoptimized its identity branch on the first measured same-array row");
        if (op.name().startsWith("jdk_arraycopy_")) {
          assertEquals(1, replies.size());
        }
        intrinsicLogs.append(text);
      } finally {
        p.destroyForcibly();
        channel.close();
      }
    }
    String log = intrinsicLogs.toString();
    for (String intrinsic : List.of("_arraycopy", "_numberOfLeadingZeros_i", "_bitCount_l")) {
      assertTrue(log.contains("<intrinsic id='" + intrinsic + "'"), "no compiled call of " + intrinsic);
    }
  }

  @Test
  void aWarmupWithOnlyDistinctArraysIsDetected(@TempDir Path tmp) throws Exception {
    Op op = Ops.find("jdk_arraycopy_i").orElseThrow();
    Instruction.write(op, Set.of(), tmp);
    Path cls = tmp.resolve("Conf.class");
    ClassWriter writer = new ClassWriter(ClassWriter.COMPUTE_MAXS | ClassWriter.COMPUTE_FRAMES);
    new ClassReader(Files.readAllBytes(cls)).accept(new ClassVisitor(Opcodes.ASM9, writer) {
      @Override
      public MethodVisitor visitMethod(int access, String name, String desc, String sig, String[] exn) {
        MethodVisitor method = super.visitMethod(access, name, desc, sig, exn);
        if (!name.equals("warm")) {
          return method;
        }
        return new MethodVisitor(Opcodes.ASM9, method) {
          @Override
          public void visitInsn(int opcode) {
            if (opcode == Opcodes.IAND) {
              // Plant the old one-sided warmup without changing the measured operation.
              super.visitInsn(Opcodes.POP);
              super.visitInsn(Opcodes.POP);
              super.visitInsn(Opcodes.ICONST_0);
            } else {
              super.visitInsn(opcode);
            }
          }
        };
      }
    }, 0);
    Files.write(cls, writer.toByteArray());
    Path log = tmp.resolve("compilation.xml");
    List<String> command = new ArrayList<>(Harness.jvmCommand(Path.of(System.getProperty("java.home")), op, tmp, true));
    command.addAll(1, List.of("-XX:+UnlockDiagnosticVMOptions", "-XX:+LogCompilation", "-XX:LogFile=" + log));
    Process p = new ProcessBuilder(command).redirectOutput(tmp.resolve("stdout").toFile())
        .redirectError(tmp.resolve("stderr").toFile()).start();
    var channel = new achates.verify.EvidenceChannel();
    try {
      var frames = channel.connect(p, 10_000);
      frames.write(1, "{\"v\":\"achates-value/0.1\",\"args\":[[1,2,3],0,[],1,2,true]}");
      String reply = frames.read(1).payload();
      frames.finishRequests();
      assertTrue(p.waitFor(10, TimeUnit.SECONDS));
      assertEquals(0, p.exitValue(), Files.readString(tmp.resolve("stderr")));
      assertTrue(reply.contains("\"ok\":[1,1,2]"));
      assertTrue(identityTrap(Files.readString(log)), "the biased warmup control did not expose its cold identity branch");
    } finally {
      p.destroyForcibly();
      channel.close();
    }
  }
}
