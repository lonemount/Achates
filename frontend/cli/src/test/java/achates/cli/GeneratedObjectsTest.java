package achates.cli;

import static org.junit.jupiter.api.Assertions.*;
import achates.fixture.Compilers;
import achates.fixture.SourceSet;
import achates.gen.GenRun;
import achates.gen.Generator;
import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.own.OwnChecker;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.*;

/** Scan every generated method, including constructors and instance methods, under all compilers. */
@Tag("gate")
class GeneratedObjectsTest {
  @TempDir Path tmp;

  @ParameterizedTest
  @ValueSource(strings = {Generator.FEATURES_M4, Generator.FEATURES_M5})
  void everyGeneratedMethodIsAcceptedUnderAllThreeCompilers(String features) throws Exception {
    Path generated = tmp.resolve("generated");
    var options = new Generator.Options(1, 4, "both", features, false);
    var expected = Generator.generate(options).methods();
    GenRun.run(options, generated, null);
    for (String compiler : DiffUnits.seedSetCompilers()) {
      String ext = DiffUnits.SEED_SET_COMPILERS.get(compiler);
      Path classes = Files.createDirectories(tmp.resolve(compiler));
      List<Path> sources;
      try (var files = Files.list(generated.resolve("src/gen"))) {
        sources = files.filter(p -> p.toString().endsWith(ext)).sorted().toList();
      }
      assertEquals(List.of(), SourceSet.compile(compiler, sources, classes, null).errors(), compiler);
      try (var files = Files.walk(classes)) {
        for (Path file : files.filter(p -> p.toString().endsWith(".class")).toList()) {
          checkSize(Files.readAllBytes(file), file.toString());
        }
      }
      ClassPath cp = ClassPath.of(Compilers.classPath(compiler, classes));
      for (int i = 0; i < 4; i++) {
        String owner = String.format("gen.G%04d", i);
        var ids = DiffUnits.generatedIds(cp, owner);
        var ranges = DiffUnits.generatedRanges(sources.get(i), classes);
        if (features.equals(Generator.FEATURES_M5)) {
          String copy = ids.stream().filter(id -> id.startsWith(owner + "#jdkCopy(")).findFirst().orElseThrow();
          assertEquals(1, ranges.size());
          assertEquals(3, ranges.get(copy).size());
          assertNull(ranges.get(copy).get(0));
          assertNull(ranges.get(copy).get(1));
          assertEquals(new achates.diff.DiffInputs.Range(-3, 40), ranges.get(copy).get(2));
        } else assertTrue(ranges.isEmpty());
        assertEquals(expected.stream().map(Generator.MethodInfo::id)
                .filter(id -> id.startsWith(owner + "#") || id.startsWith(owner + "Obj#"))
                .sorted().toList(), ids.stream().sorted().toList(), compiler + " " + features + " " + owner);
        assertTrue(ids.stream().anyMatch(id -> id.contains("Obj#<init>")));
        assertTrue(ids.stream().anyMatch(id -> id.contains("Obj#read")));
        var doc = Lifting.document(cp, ids, Ir.Compiler.valueOf(compiler), false);
        for (var method : doc.methods()) {
          assertInstanceOf(Ir.Lifted.class, method, compiler + " " + features + " " + method);
        }
        String manifest = new String(OwnChecker.check(IrWriter.write(doc)).manifestBytes(), StandardCharsets.UTF_8);
        assertFalse(manifest.contains("\"status\": \"REJECTED\""), compiler + " program " + i + "\n" + manifest);
        assertEquals(ids.size(), doc.methods().size(), compiler);
      }
    }
  }

  /** Check the MethodSize envelope against compiled code, counting pseudo-instructions too. */
  private static void checkSize(byte[] bytes, String file) {
    boolean object = file.endsWith("Obj.class");
    new ClassReader(bytes).accept(new ClassVisitor(Opcodes.ASM9) {
      @Override public MethodVisitor visitMethod(int access, String name, String desc, String signature, String[] exceptions) {
        if (!object && !List.of("make", "use", "relay", "narrow", "fresh").contains(name)) return null;
        return new MethodVisitor(Opcodes.ASM9) {
          int instructions;
          @Override public void visitInsn(int op) { instructions++; }
          @Override public void visitIntInsn(int op, int operand) { instructions++; }
          @Override public void visitVarInsn(int op, int var) { instructions++; }
          @Override public void visitTypeInsn(int op, String type) { instructions++; }
          @Override public void visitFieldInsn(int op, String owner, String name, String desc) { instructions++; }
          @Override public void visitMethodInsn(int op, String owner, String name, String desc, boolean itf) { instructions++; }
          @Override public void visitJumpInsn(int op, Label label) { instructions++; }
          @Override public void visitLdcInsn(Object value) { instructions++; }
          @Override public void visitIincInsn(int var, int increment) { instructions++; }
          @Override public void visitLabel(Label label) { instructions++; }
          @Override public void visitLineNumber(int line, Label start) { instructions++; }
          @Override public void visitFrame(int type, int nLocal, Object[] local, int nStack, Object[] stack) { instructions++; }
          @Override public void visitMaxs(int stack, int locals) {
            assertTrue(instructions <= 100, file + "#" + name + ": instructions " + instructions);
            assertTrue(locals <= 20, file + "#" + name + ": locals " + locals);
            assertTrue(stack <= 16, file + "#" + name + ": stack " + stack);
          }
          @Override public void visitInvokeDynamicInsn(String name, String desc, Handle handle, Object... args) { fail("unexpected invokedynamic " + file); }
          @Override public void visitTableSwitchInsn(int min, int max, Label dflt, Label... labels) { fail("unexpected switch " + file); }
          @Override public void visitLookupSwitchInsn(Label dflt, int[] keys, Label[] labels) { fail("unexpected switch " + file); }
          @Override public void visitMultiANewArrayInsn(String desc, int dims) { fail("unexpected multidimensional allocation " + file); }
        };
      }
    }, 0);
  }
}
