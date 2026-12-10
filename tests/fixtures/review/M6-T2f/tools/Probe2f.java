// Reviewer driver for M6-T2f, round 1 (docs/reviews/M6-T2f.md). Compiled against the CLI's install (frontend/cli/build/install/achates/lib).
// Usage:
//   java -cp <lib>/* Probe2f asm <out> <listing>...   assembles each listing with the product's assembler (achates.fixture.Assembler, the
//                                                     one `achates fixtures build` uses) into out
//   java -cp <lib>/* Probe2f list <dir> [<prefix>]    every method id (<class>#<name><desc>, dots) of every class file under dir whose
//                                                     class starts with the prefix (default: all but java/ and kotlin/), one per line,
//                                                     sorted by bytes; no <clinit>, abstract or native method
import achates.fixture.Assembler;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.stream.Stream;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;

public final class Probe2f {
    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "asm" -> {
                for (int i = 2; i < args.length; i++) {
                    var problems = Assembler.assemble(Path.of(args[i]), Path.of(args[1]));
                    if (!problems.isEmpty()) {
                        problems.forEach(p -> System.err.println("Probe2f: " + p));
                        System.exit(1);
                    }
                }
            }
            case "list" -> list(Path.of(args[1]), args.length > 2 ? args[2] : null).forEach(System.out::println);
            default -> throw new IllegalArgumentException(args[0]);
        }
    }

    static List<String> list(Path root, String prefix) throws Exception {
        List<Path> files;
        try (Stream<Path> s = Files.walk(root)) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
        List<String> out = new ArrayList<>();
        for (Path f : files) {
            ClassNode cls = new ClassNode();
            new ClassReader(Files.readAllBytes(f)).accept(cls, ClassReader.SKIP_CODE | ClassReader.SKIP_FRAMES);
            if (prefix == null ? cls.name.startsWith("java/") || cls.name.startsWith("kotlin/") : !cls.name.startsWith(prefix)) continue;
            for (var m : cls.methods) {
                if (m.name.equals("<clinit>") || (m.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0) continue;
                out.add(cls.name.replace('/', '.') + "#" + m.name + m.desc);
            }
        }
        out.sort((a, b) -> Arrays.compareUnsigned(a.getBytes(StandardCharsets.UTF_8), b.getBytes(StandardCharsets.UTF_8)));
        return out;
    }
}
