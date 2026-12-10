package achates.gen;

import static org.junit.jupiter.api.Assertions.*;

import achates.fixture.Fixture;
import achates.fixture.FixtureError;
import achates.fixture.HeaderParser;
import achates.fixture.Resolver;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.*;
import org.objectweb.asm.tree.analysis.*;

/** Independent bytecode data flow: every allocation/copy size must have finite input work. */
final class AllocationBounds {
  static void check(ClassNode node, Path source, Path classes) throws Exception {
    String ext = source.toString().endsWith(".kt") ? "kt" : "java";
    var parsed = HeaderParser.parse(source.toString(), Files.readString(source), ext);
    assertEquals(List.of(), parsed.errors());
    String primary = "gen/" + source.getFileName().toString().replaceFirst("\\.(java|kt)$", "");
    var fixture = new Fixture(source.getFileName().toString(), source, ext, "gen", primary,
        parsed.header().orElseThrow(), List.of());
    var errors = new ArrayList<FixtureError>();
    var resolved = new Resolver(fixture, classes).resolve(source.toString(), 5, errors);
    assertEquals(List.of(), errors);
    for (var method : node.methods) {
      Set<Integer> boundedSlots = new HashSet<>();
      for (var part : resolved) for (var entry : part.entries()) {
        if (!entry.id().equals(node.name.replace('/', '.') + "#" + method.name + method.desc)) continue;
        for (var bound : part.part().bounds()) {
          assertTrue(bound.lo() < 0 && bound.hi() >= 17 && bound.hi() <= 40,
              "retain negative, shrinking/equal/growing lengths: " + entry.id());
          int parameter = Resolver.paramIndex(entry.method(), bound.target());
          int slot = (method.access & Opcodes.ACC_STATIC) == 0 ? 1 : 0;
          Type[] parameters = Type.getArgumentTypes(method.desc);
          for (int p = 0; p < parameter; p++) slot += parameters[p].getSize();
          boundedSlots.add(slot);
        }
      }
      checkMethod(node.name, method, boundedSlots);
    }
  }

  static void checkMethod(String owner, MethodNode method, Set<Integer> slots) throws Exception {
    var frames = new Analyzer<>(new FiniteSizes(slots)).analyze(owner, method);
    for (int i = 0; i < method.instructions.size(); i++) {
      var instruction = method.instructions.get(i);
      int sizeCount = instruction instanceof MultiANewArrayInsnNode multi ? multi.dims
          : instruction.getOpcode() == Opcodes.NEWARRAY || instruction.getOpcode() == Opcodes.ANEWARRAY ? 1 : 0;
      if (instruction instanceof MethodInsnNode call) {
        if (call.owner.equals("java/util/Arrays") && call.name.equals("copyOf")
            || call.owner.equals("java/lang/System") && call.name.equals("arraycopy")) sizeCount = 1;
      }
      for (int k = 0; k < sizeCount; k++) {
        var frame = frames[i];
        assertNotNull(frame, owner + "#" + method.name + " unreachable size");
        assertTrue(finite(frame.getStack(frame.getStackSize() - 1 - k)),
            owner + "#" + method.name + method.desc + " unbounded allocation/copy size at " + i);
      }
    }
  }

  private static boolean finite(BasicValue value) {
    return value instanceof Size size && size.finite;
  }

  private static final class Size extends BasicValue {
    final boolean finite;
    final boolean mask;
    Size(boolean finite) { this(finite, false); }
    Size(boolean finite, boolean mask) { super(Type.INT_TYPE); this.finite = finite; this.mask = mask; }
    @Override public boolean equals(Object other) { return other instanceof Size size && finite == size.finite && mask == size.mask; }
    @Override public int hashCode() { return Boolean.hashCode(finite) * 31 + Boolean.hashCode(mask); }
  }

  private static final class FiniteSizes extends BasicInterpreter {
    final Set<Integer> slots;
    FiniteSizes(Set<Integer> slots) { super(Opcodes.ASM9); this.slots = slots; }
    private BasicValue size(BasicValue value, boolean finite) {
      return value != null && Type.INT_TYPE.equals(value.getType()) ? new Size(finite) : value;
    }
    @Override public BasicValue newValue(Type type) { return size(super.newValue(type), false); }
    @Override public BasicValue newParameterValue(boolean instance, int local, Type type) {
      return size(super.newParameterValue(instance, local, type), slots.contains(local));
    }
    @Override public BasicValue newOperation(AbstractInsnNode instruction) throws AnalyzerException {
      Integer literal = instruction instanceof IntInsnNode push ? push.operand
          : instruction instanceof LdcInsnNode ldc && ldc.cst instanceof Integer n ? n
          : instruction.getOpcode() >= Opcodes.ICONST_M1 && instruction.getOpcode() <= Opcodes.ICONST_5
              ? instruction.getOpcode() - Opcodes.ICONST_0 : null;
      BasicValue value = super.newOperation(instruction);
      return literal == null ? size(value, false) : new Size(true, literal >= 0 && literal <= 40);
    }
    @Override public BasicValue unaryOperation(AbstractInsnNode instruction, BasicValue value) throws AnalyzerException {
      return size(super.unaryOperation(instruction, value), instruction.getOpcode() == Opcodes.ARRAYLENGTH || finite(value));
    }
    @Override public BasicValue binaryOperation(AbstractInsnNode instruction, BasicValue left, BasicValue right) throws AnalyzerException {
      boolean mask = left instanceof Size a && a.mask || right instanceof Size b && b.mask;
      boolean bounded = finite(left) && finite(right) || instruction.getOpcode() == Opcodes.IAND && mask;
      return size(super.binaryOperation(instruction, left, right), bounded);
    }
    @Override public BasicValue merge(BasicValue left, BasicValue right) {
      return size(super.merge(left, right), finite(left) && finite(right));
    }
  }
}
