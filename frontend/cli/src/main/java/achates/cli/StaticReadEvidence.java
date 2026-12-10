package achates.cli;

import achates.evidence.EvidenceFile.Check;
import achates.fixture.Resolver;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.FieldVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** Byte-only SR1/SR2 judgment (fixture-format 6.2), independent of the lifter and its IR. */
final class StaticReadEvidence {
    private record Field(String name, String descriptor) {}
    private record Method(String name, String descriptor) {}
    private record Instruction(int opcode, int offset, String owner, Field field) {
        String describe() {
            return "@" + offset + " " + owner + "." + field.name() + ":" + field.descriptor();
        }
    }
    private record Declared(Map<Field, Integer> fields, Map<Method, List<Instruction>> methods) {}

    /** ASM supplies the byte offset before visiting each instruction, including switch and wide instructions. */
    private static final class Reader extends ClassReader {
        private int offset;

        Reader(byte[] bytes) { super(bytes); }

        @Override protected void readBytecodeInstructionOffset(int bytecodeOffset) { offset = bytecodeOffset; }
    }

    private final Map<String, Declared> classes = new LinkedHashMap<>();

    StaticReadEvidence(Path output) throws IOException {
        List<Path> paths;
        try (var files = Files.walk(output)) {
            paths = files.filter(p -> p.toString().endsWith(".class")).sorted().toList();
        }
        for (Path path : paths) {
            Reader reader = new Reader(Files.readAllBytes(path));
            Map<Field, Integer> fields = new LinkedHashMap<>();
            Map<Method, List<Instruction>> methods = new LinkedHashMap<>();
            reader.accept(new ClassVisitor(Opcodes.ASM9) {
                @Override public FieldVisitor visitField(int access, String name, String descriptor, String signature, Object value) {
                    fields.put(new Field(name, descriptor), access);
                    return null;
                }

                @Override public MethodVisitor visitMethod(int access, String name, String descriptor, String signature, String[] exceptions) {
                    List<Instruction> instructions = new ArrayList<>();
                    methods.put(new Method(name, descriptor), instructions);
                    return new MethodVisitor(Opcodes.ASM9) {
                        @Override public void visitFieldInsn(int opcode, String owner, String name, String descriptor) {
                            if (opcode == Opcodes.GETSTATIC || opcode == Opcodes.PUTSTATIC) {
                                instructions.add(new Instruction(opcode, reader.offset, owner, new Field(name, descriptor)));
                            }
                        }
                    };
                }
            }, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
            if (classes.putIfAbsent(reader.getClassName(), new Declared(fields, methods)) != null) {
                throw new IOException("static-read: duplicate class-file name " + reader.getClassName());
            }
        }
    }

    Check check(Resolver.Entry entry) {
        Declared own = classes.get(entry.cls().replace('.', '/'));
        List<Instruction> code = own == null ? null : own.methods().get(new Method(entry.method().name(), entry.method().desc()));
        if (code == null) return result(false, "SR1 failed: no code for the judged method in the build output");
        for (Instruction instruction : code) {
            if (instruction.opcode() == Opcodes.PUTSTATIC) {
                return result(false, "SR2 failed: putstatic " + instruction.describe());
            }
        }
        // First qualifying read in code order; clause (a) precedes clause (b).
        for (Instruction instruction : code) {
            Declared declaring = classes.get(instruction.owner());
            if (declaring == null) continue;
            Integer access = declaring.fields().get(instruction.field());
            if (access == null) continue; // Only the named class's own fields count.
            int required = Opcodes.ACC_STATIC | Opcodes.ACC_FINAL;
            if ((access & required) != required) {
                return result(true, "SR1 (a): getstatic " + instruction.describe() + " (field lacks ACC_STATIC or ACC_FINAL); SR2: no putstatic");
            }
            for (var method : declaring.methods().entrySet()) {
                if (method.getKey().name().equals("<clinit>")) continue;
                for (Instruction writer : method.getValue()) {
                    // L38.2 deliberately ignores the owner named by the putstatic.
                    if (writer.opcode() == Opcodes.PUTSTATIC && writer.field().equals(instruction.field())) {
                        return result(true, "SR1 (b): getstatic " + instruction.describe() + "; writer " + instruction.owner() + "#"
                                + method.getKey().name() + method.getKey().descriptor() + " putstatic " + writer.describe() + "; SR2: no putstatic");
                    }
                }
            }
        }
        return result(false, "SR1 failed: no getstatic of a declared field satisfying (a) or (b) in the build output; SR2: no putstatic");
    }

    private static Check result(boolean pass, String detail) {
        return new Check("static-read", pass ? Check.PASS : Check.FAIL, detail);
    }
}
