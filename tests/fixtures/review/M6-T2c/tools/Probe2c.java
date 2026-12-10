// Reviewer driver for M6-T2c, round 1 (docs/reviews/M6-T2c.md). Compiled against the CLI's install (frontend/cli/build/install/achates/lib).
// Usage:
//   java -cp <lib>/* Probe2c list <dir>              every method id (<class>#<name><desc>, dots) of every class file under dir but those
//                                                     of java.*, one per line, sorted; no <clinit>, abstract or native method
//   java -cp <lib>/* Probe2c asm <listing> <out>     assembles the listing with the product's assembler (achates.fixture.Assembler, the one
//                                                     `achates fixtures build` uses) into out, then `list`s out
//   java -cp <lib>/* Probe2c table                   the product's admitted table (achates.ir.JdkModels.admitted()), one row per line,
//                                                     sorted by the bytes of the id: id, parameter descriptors, result, model, writes, closure
import achates.fixture.Assembler;
import achates.ir.Ir;
import achates.ir.JdkModels;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;

public final class Probe2c {
    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "list" -> list(Path.of(args[1])).forEach(System.out::println);
            case "asm" -> {
                var problems = Assembler.assemble(Path.of(args[1]), Path.of(args[2]));
                if (!problems.isEmpty()) {
                    problems.forEach(p -> System.err.println("Probe2c: " + p));
                    System.exit(1);
                }
                list(Path.of(args[2])).forEach(System.out::println);
            }
            case "table" -> table();
            default -> throw new IllegalArgumentException(args[0]);
        }
    }

    static List<String> list(Path root) throws Exception {
        List<Path> files;
        try (Stream<Path> s = Files.walk(root)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
        List<String> out = new ArrayList<>();
        for (Path f : files) {
            ClassNode cls = new ClassNode();
            new ClassReader(Files.readAllBytes(f)).accept(cls, ClassReader.SKIP_CODE | ClassReader.SKIP_FRAMES);
            if (cls.name.startsWith("java/")) continue;
            for (var m : cls.methods) {
                if (m.name.equals("<clinit>") || (m.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0) continue;
                out.add(cls.name.replace('/', '.') + "#" + m.name + m.desc);
            }
        }
        out.sort(Probe2c::bytes);
        return out;
    }

    static void table() {
        List<JdkModels.Row> rows = new ArrayList<>(JdkModels.admitted());
        rows.sort((a, b) -> bytes(a.id(), b.id()));
        for (var r : rows) {
            System.out.println(r.id() + "\t" + r.params().stream().map(Ir.Type::descriptor).collect(Collectors.joining(",")) + "\t"
                    + r.ret().descriptor() + "\t" + r.model() + "\t" + r.writes() + "\t" + String.join(",", r.closure()));
        }
    }

    static int bytes(String a, String b) {
        return Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8));
    }
}
